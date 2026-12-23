// node scripts/verify_ai_quota_database.mjs <pglite/dist/index.js>
// Runs the real AI quota and provider-health migrations in PostgreSQL (PGlite):
// free users get 3 AI study sets per week, paid plans keep a daily limit,
// Ask Norie stays daily, and provider health is server-only.
import assert from 'node:assert/strict';
import {readFileSync, readdirSync} from 'node:fs';
import {pathToFileURL} from 'node:url';

const {PGlite} = await import(pathToFileURL(process.argv[2]).href);
const db = new PGlite();
const migrations = new URL('../supabase/migrations/', import.meta.url);
const load = (name) => readFileSync(new URL(name, migrations), 'utf8');

await db.exec(`
  create role anon;
  create role authenticated;
  create role service_role;
  create schema auth;
  create table auth.users(id uuid primary key);
  create function auth.uid() returns uuid language sql stable as
    $$ select nullif(current_setting('request.jwt.claim.sub',true),'')::uuid $$;
  grant usage on schema auth, public to authenticated, service_role;
  grant execute on function auth.uid() to authenticated;
`);
// Same updated_at trigger as 001 (the rest of 001 is unrelated to AI quota).
await db.exec(`
  create function public.set_norie_updated_at() returns trigger language plpgsql as
    $$ begin new.updated_at = now(); return new; end; $$;
`);
for (const name of ['006_ai_study_sets.sql', '008_norie_ai_core.sql', '009_norie_ai_core_security_hardening.sql']) {
  await db.exec(load(name));
}
const migration = readdirSync(migrations).find((n) => n.endsWith('_ai_weekly_quota_free_providers.sql'));
assert.ok(migration, 'weekly quota migration exists');
await db.exec(load(migration));
const vaaya = load('20261223090000_vaaya_provider.sql');
await db.exec(vaaya);

const ids = {
  fresh: '00000000-0000-0000-0000-0000000000a1',
  earlier: '00000000-0000-0000-0000-0000000000a2',
  lastWeek: '00000000-0000-0000-0000-0000000000a3',
  plus: '00000000-0000-0000-0000-0000000000a4',
};
await db.exec(`insert into auth.users values ${Object.values(ids).map((id) => `('${id}')`).join(',')}`);

const {week_start: weekStart, today} = (await db.query(
  "select date_trunc('week', current_date::timestamp)::date::text as week_start, current_date::text as today",
)).rows[0];

const consume = async (id, kind = 'generation') => {
  await db.exec('set role service_role');
  const row = (await db.query('select public.consume_ai_credit_for_user($1, $2, 1) as r', [id, kind])).rows[0].r;
  await db.exec('reset role');
  return row;
};
const refund = async (id) => {
  await db.exec('set role service_role');
  await db.query("select public.refund_ai_credit_for_user($1, 'generation', 1)", [id]);
  await db.exec('reset role');
};

// 1. A new free user gets three study sets for the whole week.
for (let i = 1; i <= 3; i++) {
  const r = await consume(ids.fresh);
  assert.equal(r.allowed, true, `free set ${i} allowed`);
  assert.equal(r.period, 'week');
  assert.equal(r.remaining, 3 - i);
}
const blocked = await consume(ids.fresh);
assert.equal(blocked.allowed, false, 'fourth set in a week is refused');
assert.equal(blocked.limit, 3);
assert.equal(blocked.period_start, weekStart);
assert.equal(
  blocked.resets_on,
  (await db.query("select ($1::date + 7)::text as d", [weekStart])).rows[0].d,
  'resets the next Monday',
);

// A failed generation gives the credit back.
await refund(ids.fresh);
assert.equal((await consume(ids.fresh)).allowed, true, 'refunded credit can be used again');

// 2. Sets made earlier this week count toward the limit.
await db.query(
  'insert into public.ai_daily_usage (user_id, usage_date, generation_credits_used) values ($1, $2, 2)',
  [ids.earlier, weekStart],
);
assert.equal((await consume(ids.earlier)).allowed, true);
assert.equal((await consume(ids.earlier)).allowed, false, 'earlier days in the same week count');

// 3. Last week does not count.
await db.query(
  "insert into public.ai_daily_usage (user_id, usage_date, generation_credits_used) values ($1, $2::date - 1, 3)",
  [ids.lastWeek, weekStart],
);
const fresh = await consume(ids.lastWeek);
assert.equal(fresh.allowed, true, 'a new week starts with a full allowance');
assert.equal(fresh.used, 1);

// 4. Paid plans keep their daily limit.
await db.query(
  "insert into public.ai_user_entitlements (user_id, plan, daily_generation_limit) values ($1, 'plus', 2)",
  [ids.plus],
);
await db.query(
  "insert into public.ai_daily_usage (user_id, usage_date, generation_credits_used) values ($1, current_date - 1, 2)",
  [ids.plus],
);
const p1 = await consume(ids.plus);
assert.equal(p1.period, 'day');
assert.equal(p1.allowed, true, 'yesterday does not count for a daily plan');
assert.equal((await consume(ids.plus)).allowed, true);
assert.equal((await consume(ids.plus)).allowed, false, 'daily plan limit still applies');

// 5. Ask Norie stays at 15 per day for free users.
for (let i = 0; i < 15; i++) assert.equal((await consume(ids.fresh, 'qa')).allowed, true);
const qa = await consume(ids.fresh, 'qa');
assert.equal(qa.allowed, false);
assert.equal(qa.period, 'day');
assert.equal(qa.limit, 15);

// 6. The learner's quota view.
await db.query("select set_config('request.jwt.claim.sub', $1, false)", [ids.earlier]);
await db.exec('set role authenticated');
let quota = (await db.query('select public.get_my_ai_quota() as q')).rows[0].q;
assert.equal(quota.plan, 'free');
assert.equal(quota.generation_period, 'week');
assert.equal(quota.generation_used, 3);
assert.equal(quota.generation_limit, 3);
assert.equal(quota.generation_remaining, 0);
assert.equal(quota.usage_date, today);
assert.equal(quota.file_sources_available, false, 'paid OpenAI is off, so no photo/file sets');
assert.equal(quota.image_sources_available, false);
await assert.rejects(
  db.query("select public.consume_ai_credit_for_user($1, 'generation', 1)", [ids.earlier]),
  /permission denied/,
  'learners cannot spend credits directly',
);
await assert.rejects(
  db.query("select public.record_ai_provider_attempt('groq', true)"),
  /permission denied/,
  'learners cannot write provider health',
);
await assert.rejects(db.query('select * from public.ai_provider_health'), /permission denied/);
await assert.rejects(db.query('select * from public.ai_provider_daily_usage'), /permission denied/);
await db.exec('reset role');

// 7. Registry: free providers on, paid OpenAI off but first in line when enabled.
const registry = (await db.query(
  'select provider_key, enabled, priority from public.ai_provider_registry order by priority, provider_key',
)).rows;
const byKey = Object.fromEntries(registry.map((r) => [r.provider_key, r]));
assert.deepEqual(
  ['groq', 'openrouter', 'cloudflare'].map((k) => [byKey[k].enabled, byKey[k].priority]),
  [[true, 20], [true, 30], [true, 40]],
);
assert.equal(byKey.openai.enabled, false);
assert.equal(byKey.openai.priority, 10);
assert.equal(byKey.vaaya.enabled, false);
await db.exec("update public.ai_provider_registry set priority = 65 where provider_key = 'vaaya'");
await db.exec(vaaya);
assert.equal((await db.query("select priority from public.ai_provider_registry where provider_key = 'vaaya'")).rows[0].priority, 65);

await db.exec("update public.ai_provider_registry set enabled = true where provider_key = 'openai'");
await db.exec('set role authenticated');
quota = (await db.query('select public.get_my_ai_quota() as q')).rows[0].q;
assert.equal(quota.file_sources_available, true, 'enabling paid OpenAI turns photo/file sets back on');
assert.equal(quota.image_sources_available, true);
await db.exec('reset role');

// 8. Provider health: failures cool a provider down, success clears it.
await db.exec('set role service_role');
await db.query("select public.record_ai_provider_attempt('groq', false, 'daily_quota', 3600)");
await db.query("select public.record_ai_provider_attempt('groq', false, 'rate_limited', 60)");
await db.exec('reset role');
let health = (await db.query(
  "select cooldown_until > now() + interval '50 minutes' as long_wait, last_error_code from public.ai_provider_health where provider_key = 'groq'",
)).rows[0];
assert.equal(health.long_wait, true, 'a short cooldown never shortens a longer one');
assert.equal(health.last_error_code, 'rate_limited');
await db.exec('set role service_role');
await db.query("select public.record_ai_provider_attempt('groq', true, null, 0, 1200, 400)");
await db.exec('reset role');
health = (await db.query(
  "select cooldown_until, last_success_at is not null as ok from public.ai_provider_health where provider_key = 'groq'",
)).rows[0];
assert.equal(health.cooldown_until, null);
assert.equal(health.ok, true);
const usage = (await db.query(
  "select attempts, successes, failures, input_units::int as input_units from public.ai_provider_daily_usage where provider_key = 'groq'",
)).rows[0];
assert.deepEqual(usage, {attempts: 3, successes: 1, failures: 2, input_units: 1200});

console.log('AI quota database checks passed: weekly free limit, daily paid limit, daily Ask Norie, provider health.');
