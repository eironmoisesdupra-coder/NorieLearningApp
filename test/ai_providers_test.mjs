import test from 'node:test';
import assert from 'node:assert/strict';
import {
  ChainFailed,
  RejectedOutput,
  buildRequest,
  classifyFailure,
  contentNeeds,
  explainFailure,
  loadProviderState,
  planChain,
  readResponse,
  runChain,
  textFromContent,
} from '../supabase/functions/_shared/ai_providers.mjs';

const freeEnv = {
  GROQ_API_KEY: 'gk',
  OPENROUTER_API_KEY: 'ok',
  CLOUDFLARE_API_TOKEN: 'ck',
  CLOUDFLARE_ACCOUNT_ID: 'acct',
};
const registry = [
  { provider_key: 'gemma', enabled: false, priority: 10 },
  { provider_key: 'openai', enabled: false, priority: 10 },
  { provider_key: 'groq', enabled: true, priority: 20 },
  { provider_key: 'openrouter', enabled: true, priority: 30 },
  { provider_key: 'cloudflare', enabled: true, priority: 40 },
];
const textRequest = {
  systemPrompt: 'Return JSON.',
  userContent: [
    { type: 'input_text', text: 'Create up to 5 items.' },
    { type: 'input_text', text: 'SOURCE MATERIAL:\nWater freezes into ice.' },
  ],
  json: true,
};

const keys = (plan) => plan.chain.map((entry) => entry.key);
const reasons = (plan) => Object.fromEntries(plan.skipped.map((s) => [s.key, s.reason]));

function jsonResponse(body, status = 200, headers = {}) {
  return new Response(typeof body === 'string' ? body : JSON.stringify(body), {
    status,
    headers: { 'content-type': 'application/json', ...headers },
  });
}
const chatOk = (content) => jsonResponse({
  choices: [{ message: { content } }],
  usage: { prompt_tokens: 120, completion_tokens: 40 },
});

test('free chain runs Groq, then OpenRouter, then Cloudflare; paid OpenAI stays off', () => {
  const plan = planChain({ env: { ...freeEnv, OPENAI_API_KEY: 'sk' }, registry });
  assert.deepEqual(keys(plan), ['groq', 'openrouter', 'cloudflare']);
  assert.equal(reasons(plan).openai, 'disabled');
  assert.equal(plan.chain[0].model, 'openai/gpt-oss-120b');
  assert.equal(plan.chain[1].model, 'openai/gpt-oss-120b:free');
  assert.equal(plan.chain[2].model, '@cf/openai/gpt-oss-120b');
});

test('missing registry falls back to the free providers', () => {
  assert.deepEqual(keys(planChain({ env: freeEnv, registry: null })), ['groq', 'openrouter', 'cloudflare']);
});

test('providers without secrets are skipped, including Cloudflare without an account id', () => {
  const plan = planChain({ env: { GROQ_API_KEY: 'gk', CLOUDFLARE_API_TOKEN: 'ck' }, registry });
  assert.deepEqual(keys(plan), ['groq']);
  assert.equal(reasons(plan).openrouter, 'not_configured');
  assert.equal(reasons(plan).cloudflare, 'not_configured');
});

test('enabling OpenAI in the registry makes it the paid primary', () => {
  const paid = registry.map((row) => (row.provider_key === 'openai' ? { ...row, enabled: true } : row));
  const plan = planChain({ env: { ...freeEnv, OPENAI_API_KEY: 'sk', OPENAI_MODEL: 'gpt-5-mini' }, registry: paid });
  assert.deepEqual(keys(plan), ['openai', 'groq', 'openrouter', 'cloudflare']);
  assert.equal(plan.chain[0].model, 'gpt-5-mini');
});

test('photos and files only go to providers that can read them', () => {
  assert.equal(contentNeeds(textRequest.userContent), 'text');
  assert.equal(contentNeeds([{ type: 'input_file' }]), 'files');
  assert.equal(contentNeeds([{ type: 'input_file' }, { type: 'input_image' }]), 'images');

  const free = planChain({ env: freeEnv, registry, needs: 'images' });
  assert.deepEqual(keys(free), []);
  assert.equal(reasons(free).groq, 'cannot_read_images');
  const failure = explainFailure({ skipped: free.skipped, needs: 'images', chainLength: 0 });
  assert.equal(failure.code, 'source_type_unavailable');
  assert.equal(failure.status, 422);
  assert.match(failure.message, /Photo/);
  assert.match(
    explainFailure({ skipped: free.skipped, needs: 'files', chainLength: 0, task: 'ask' }).message,
    /Ask Norie/,
  );

  const paid = registry.map((row) => (row.provider_key === 'openai' ? { ...row, enabled: true } : row));
  assert.deepEqual(keys(planChain({ env: { ...freeEnv, OPENAI_API_KEY: 'sk' }, registry: paid, needs: 'files' })), ['openai']);
});

test('cooling-down providers and providers at their daily cap are skipped', () => {
  const now = Date.parse('2026-12-05T03:00:00Z');
  const plan = planChain({
    env: { ...freeEnv, CLOUDFLARE_DAILY_CAP: '10' },
    registry,
    now,
    health: [
      { provider_key: 'groq', cooldown_until: '2026-12-05T03:05:00Z' },
      { provider_key: 'openrouter', cooldown_until: '2026-12-05T02:00:00Z' },
    ],
    usage: [
      { provider_key: 'openrouter', attempts: 44 },
      { provider_key: 'cloudflare', attempts: 10 },
    ],
  });
  assert.deepEqual(keys(plan), ['openrouter']);
  assert.equal(reasons(plan).groq, 'cooling_down');
  assert.equal(reasons(plan).cloudflare, 'daily_cap');

  const capped = planChain({ env: freeEnv, registry, usage: [{ provider_key: 'openrouter', attempts: 45 }] });
  assert.equal(reasons(capped).openrouter, 'daily_cap');
});

test('no configured provider reports ai_not_configured; providers all resting reports ai_busy', () => {
  const none = planChain({ env: {}, registry });
  assert.equal(explainFailure({ skipped: none.skipped, chainLength: 0 }).code, 'ai_not_configured');
  const resting = planChain({
    env: freeEnv,
    registry,
    health: ['groq', 'openrouter', 'cloudflare'].map((provider_key) => ({ provider_key, cooldown_until: '2999-01-01T00:00:00Z' })),
  });
  const busy = explainFailure({ skipped: resting.skipped, chainLength: 0 });
  assert.equal(busy.code, 'ai_busy');
  assert.equal(busy.status, 503);
  assert.match(busy.message, /not charged/);
});

const vaayaRow = { provider_key: 'vaaya', enabled: true, priority: 50 };
const vaayaEnv = { VAAYA_API_KEY: 'vk', VAAYA_USE_APPROVED: 'true' };
const vaayaPlan = (options = {}) => planChain({ env: vaayaEnv, registry: [vaayaRow], ...options });

test('Vaaya needs explicit approval, a registry opt-in, a key and text input', () => {
  assert.deepEqual(keys(vaayaPlan({ registry: null })), []);
  assert.deepEqual(keys(vaayaPlan({ registry: [{ ...vaayaRow, enabled: false }] })), []);
  assert.deepEqual(keys(vaayaPlan({ env: { VAAYA_API_KEY: 'vk' } })), []);
  assert.deepEqual(keys(vaayaPlan({ env: { VAAYA_USE_APPROVED: 'true' } })), []);
  for (const needs of ['files', 'images']) assert.deepEqual(keys(vaayaPlan({ needs })), []);
});

test('Vaaya stops at recorded usage thresholds and fails closed on invalid budgets', async () => {
  const daily = { provider_key: 'vaaya', attempts: 89, input_units: 160000, output_units: 19999 };
  assert.deepEqual(keys(vaayaPlan({ usage: [daily] })), ['vaaya']);
  assert.equal(reasons(vaayaPlan({ usage: [{ ...daily, attempts: 90 }] })).vaaya, 'daily_cap');
  assert.equal(reasons(vaayaPlan({ usage: [{ ...daily, output_units: 20000 }] })).vaaya, 'daily_token_cap');
  for (const cap of ['0', '91', '1.5', 'bad']) {
    assert.deepEqual(keys(vaayaPlan({ env: { ...vaayaEnv, VAAYA_DAILY_CAP: cap } })), []);
  }
  const state = await loadProviderState({ from: (table) => ({ select: () => {
    if (table === 'ai_provider_daily_usage') return { eq: () => ({ error: 'offline' }) };
    return { data: table === 'ai_provider_registry' ? [...registry, vaayaRow] : [] };
  } }) });
  const plan = vaayaPlan({ ...state, env: { ...freeEnv, ...vaayaEnv } });
  assert.equal(reasons(plan).vaaya, 'usage_unavailable');
  assert.deepEqual(keys(plan), ['groq', 'openrouter', 'cloudflare']);
});

test('Vaaya fallback pins free chat and records returned token usage', async () => {
  const env = { ...vaayaEnv, GROQ_API_KEY: 'gk', VAAYA_MODEL: 'vaaya/mid' };
  const records = [];
  const result = await runChain({
    env, plan: vaayaPlan({ env, registry: [...registry, vaayaRow] }), request: textRequest,
    fetchImpl: async (url, init) => {
      if (url.includes('groq')) return jsonResponse({}, 429);
      assert.equal(url, 'https://vaaya.ai/api/llm/v1/chat/completions');
      assert.equal(init.headers.Authorization, 'Bearer vk');
      const body = JSON.parse(init.body);
      assert.equal(body.model, 'openai/gpt-oss-20b:free');
      assert.equal(body.max_tokens, 4096);
      assert.match(body.messages[1].content, /Water freezes/);
      return chatOk('{"title":"Ice"}');
    },
    accept: (text) => JSON.parse(text), record: async (...args) => records.push(args),
  });
  assert.equal(result.value.title, 'Ice');
  assert.deepEqual(records[1], ['vaaya', true, null, 0, 120, 40]);
});

test('requests match each provider API', () => {
  const plan = planChain({ env: freeEnv, registry });
  const [groq, openrouter, cloudflare] = plan.chain;

  const g = buildRequest(groq, freeEnv, textRequest);
  assert.equal(g.url, 'https://api.groq.com/openai/v1/chat/completions');
  assert.equal(g.headers.Authorization, 'Bearer gk');
  assert.deepEqual(g.body.response_format, { type: 'json_object' });
  assert.equal(g.body.reasoning_effort, 'low');
  assert.equal(g.body.messages[0].role, 'system');
  assert.equal(g.body.messages[1].content, 'Create up to 5 items.\n\nSOURCE MATERIAL:\nWater freezes into ice.');

  const o = buildRequest(openrouter, freeEnv, textRequest);
  assert.equal(o.url, 'https://openrouter.ai/api/v1/chat/completions');
  assert.deepEqual(o.body.provider, { data_collection: 'deny' });
  assert.equal(o.headers['X-Title'], 'Norie Learning');
  const allowed = buildRequest(openrouter, { ...freeEnv, OPENROUTER_ALLOW_DATA_COLLECTION: 'true' }, textRequest);
  assert.deepEqual(allowed.body.provider, { data_collection: 'allow' });

  const c = buildRequest(cloudflare, freeEnv, textRequest);
  assert.equal(c.url, 'https://api.cloudflare.com/client/v4/accounts/acct/ai/v1/chat/completions');
  assert.equal(c.body.response_format, undefined);

  const qa = buildRequest(groq, freeEnv, { ...textRequest, json: false });
  assert.equal(qa.body.response_format, undefined);

  const paidEnv = { ...freeEnv, OPENAI_API_KEY: 'sk' };
  const paid = planChain({ env: paidEnv, registry: [{ provider_key: 'openai', enabled: true, priority: 1 }] });
  const r = buildRequest(paid.chain[0], paidEnv, { ...textRequest, userContent: [{ type: 'input_file', file_data: 'x' }] });
  assert.equal(r.url, 'https://api.openai.com/v1/responses');
  assert.deepEqual(r.body.text, { format: { type: 'json_object' } });
  assert.equal(r.body.input[1].content[0].type, 'input_file');
  assert.equal(r.body.model, 'gpt-5-nano');

  assert.throws(() => textFromContent([{ type: 'input_image' }]), /text_only_provider/);
});

test('responses are read from both API shapes', () => {
  const chat = { def: { kind: 'chat' } };
  assert.deepEqual(readResponse(chat, { choices: [{ message: { content: '{"a":1}' } }], usage: { prompt_tokens: 9, completion_tokens: 3 } }),
    { text: '{"a":1}', inputUnits: 9, outputUnits: 3 });
  assert.equal(readResponse(chat, { choices: [{ message: { content: [{ text: 'a' }, { text: 'b' }] } }] }).text, 'ab');
  const responses = { def: { kind: 'responses' } };
  assert.deepEqual(readResponse(responses, {
    output: [{ content: [{ type: 'output_text', text: 'hi' }] }],
    usage: { input_tokens: 5, output_tokens: 0 },
  }), { text: 'hi', inputUnits: 5, outputUnits: null });
});

test('failures are classified with sensible cooldowns', () => {
  const now = Date.parse('2026-12-05T23:00:00Z');
  assert.deepEqual(classifyFailure({ status: 429, bodyText: 'Rate limit reached for requests per minute' }),
    { code: 'rate_limited', cooldownSeconds: 60 });
  assert.deepEqual(classifyFailure({ status: 429, bodyText: 'Rate limit reached for tokens per day (TPD)', now }),
    { code: 'daily_quota', cooldownSeconds: 3600 });
  assert.deepEqual(classifyFailure({ status: 429, bodyText: 'free-models-per-day', retryAfter: '300' }),
    { code: 'daily_quota', cooldownSeconds: 300 });
  assert.equal(classifyFailure({ status: 413, bodyText: '' }).cooldownSeconds, 0);
  assert.equal(classifyFailure({ status: 400, bodyText: 'Request too large for model' }).code, 'request_too_large');
  assert.deepEqual(classifyFailure({ status: 401 }), { code: 'auth_failed', cooldownSeconds: 21600 });
  assert.equal(classifyFailure({ status: 429, bodyText: '{"error":{"code":"insufficient_quota"}}' }).code, 'out_of_credit');
  assert.equal(classifyFailure({ status: 402 }).code, 'out_of_credit');
  assert.equal(classifyFailure({ status: 404 }).code, 'model_unavailable');
  assert.equal(classifyFailure({ status: 503 }).code, 'provider_down');
  assert.equal(classifyFailure({ status: 408 }).code, 'timeout');
  assert.equal(classifyFailure({ status: 0 }).code, 'network_error');
  assert.deepEqual(classifyFailure({ status: 400, bodyText: 'bad' }), { code: 'bad_request', cooldownSeconds: 0 });
});

test('chain falls through a rate-limited provider and records every attempt', async () => {
  const plan = planChain({ env: freeEnv, registry });
  const calls = [];
  const records = [];
  const fetchImpl = async (url, init) => {
    calls.push({ url, body: JSON.parse(init.body) });
    if (url.includes('groq')) return jsonResponse({ error: { message: 'tokens per day' } }, 429);
    return chatOk('Sure! {"title":"Ice","questions":[1]}');
  };
  const result = await runChain({
    plan,
    env: freeEnv,
    request: textRequest,
    fetchImpl,
    record: async (...args) => records.push(args),
    accept: (text) => JSON.parse(text.slice(text.indexOf('{'))),
  });
  assert.equal(result.provider, 'openrouter');
  assert.equal(result.model, 'openai/gpt-oss-120b:free');
  assert.deepEqual(result.value, { title: 'Ice', questions: [1] });
  assert.equal(result.inputUnits, 120);
  assert.equal(result.attempts, 2);
  assert.equal(calls.length, 2);
  assert.equal(records[0][0], 'groq');
  assert.equal(records[0][1], false);
  assert.equal(records[0][2], 'daily_quota');
  assert.ok(records[0][3] > 0, 'daily quota cools Groq down until the next UTC day');
  assert.deepEqual(records[1], ['openrouter', true, null, 0, 120, 40]);
});

test('unusable output moves to the next provider without cooling the first one down', async () => {
  const plan = planChain({ env: freeEnv, registry });
  const records = [];
  let n = 0;
  const result = await runChain({
    plan,
    env: freeEnv,
    request: textRequest,
    fetchImpl: async () => chatOk(++n === 1 ? 'not json' : '{"ok":true}'),
    record: async (...args) => records.push(args),
    accept: (text) => {
      try {
        return JSON.parse(text);
      } catch {
        throw new RejectedOutput('invalid_json');
      }
    },
  });
  assert.equal(result.provider, 'openrouter');
  assert.deepEqual(records[0].slice(0, 4), ['groq', false, 'invalid_json', 0]);
});

test('when every provider fails the learner is told and nothing is hidden', async () => {
  const plan = planChain({ env: freeEnv, registry });
  await assert.rejects(
    runChain({
      plan,
      env: freeEnv,
      request: textRequest,
      fetchImpl: async () => chatOk('{"questions":[]}'),
      accept: () => {
        throw new RejectedOutput('no_supported_questions');
      },
    }),
    (error) => {
      assert.ok(error instanceof ChainFailed);
      assert.equal(error.failures.length, 3);
      assert.equal(explainFailure({ failures: error.failures, chainLength: 3 }).code, 'no_supported_questions');
      return true;
    },
  );

  await assert.rejects(
    runChain({ plan, env: freeEnv, request: textRequest, fetchImpl: async () => { throw new TypeError('fetch failed'); }, accept: (t) => t }),
    (error) => {
      assert.deepEqual(error.failures.map((f) => f.code), ['network_error', 'network_error', 'network_error']);
      assert.equal(explainFailure({ failures: error.failures, chainLength: 3 }).code, 'ai_busy');
      return true;
    },
  );

  await assert.rejects(
    runChain({ plan, env: freeEnv, request: textRequest, fetchImpl: async () => jsonResponse('too big', 413), accept: (t) => t }),
    (error) => explainFailure({ failures: error.failures, chainLength: 3 }).code === 'source_too_long',
  );
});

test('the chain stops early so the app gets an answer before its 90 second timeout', async () => {
  const plan = planChain({ env: freeEnv, registry });
  let now = 0;
  const seen = [];
  await assert.rejects(runChain({
    plan,
    env: freeEnv,
    request: textRequest,
    clock: () => now,
    budgetMs: 80000,
    fetchImpl: async (url) => {
      seen.push(url);
      now += 39000; // each provider is slow and then fails
      return jsonResponse('down', 503);
    },
    accept: (t) => t,
  }), ChainFailed);
  assert.equal(seen.length, 2, 'third provider is skipped once under 10 seconds remain');

  let calls = 0;
  await assert.rejects(runChain({
    plan,
    env: freeEnv,
    request: textRequest,
    maxAttempts: 1,
    fetchImpl: async () => {
      calls += 1;
      return jsonResponse('down', 503);
    },
    accept: (t) => t,
  }), ChainFailed);
  assert.equal(calls, 1);
});
