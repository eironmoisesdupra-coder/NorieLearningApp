-- Free AI launch: free users get 3 AI study sets per week (not per day), and
-- study generation runs on a chain of free providers (Groq -> OpenRouter ->
-- Cloudflare Workers AI). OpenAI stays registered as the paid tier but is
-- switched off until it is funded; enabling its registry row makes it primary.
-- Ask Norie (Q&A) keeps its daily allowance.
--
-- Weeks follow the existing UTC usage dates: they start Monday 00:00 UTC
-- (Monday 08:00 in the Philippines).

alter table public.ai_user_entitlements
  add column if not exists weekly_generation_limit integer not null default 3
    check (weekly_generation_limit >= 0);

comment on column public.ai_user_entitlements.weekly_generation_limit is
  'AI study sets per UTC week for the free plan. Paid plans use daily_generation_limit.';

-- Every credit is written to today's usage row, so locking that row serializes
-- concurrent requests from the same user even when the limit spans a week.
create or replace function public.consume_ai_credit_for_user(
  p_user_id uuid,
  p_kind text,
  p_cost integer default 1
)
returns jsonb
language plpgsql
security definer
set search_path = public
as $$
declare
  v_plan text;
  v_daily_generation_limit integer;
  v_weekly_generation_limit integer;
  v_qa_limit integer;
  v_period text := 'day';
  v_period_start date := current_date;
  v_resets_on date := current_date + 1;
  v_used integer := 0;
  v_limit integer := 0;
  v_allowed boolean := false;
begin
  if p_user_id is null or p_cost is null or p_cost < 1
      or p_kind is null or p_kind not in ('generation', 'qa') then
    raise exception 'invalid_ai_credit_request';
  end if;

  select plan, daily_generation_limit, weekly_generation_limit, daily_qa_limit
    into v_plan, v_daily_generation_limit, v_weekly_generation_limit, v_qa_limit
  from public.ai_user_entitlements
  where user_id = p_user_id;

  v_plan := coalesce(v_plan, 'free');

  insert into public.ai_daily_usage (user_id, usage_date)
  values (p_user_id, current_date)
  on conflict (user_id, usage_date) do nothing;

  perform 1
  from public.ai_daily_usage
  where user_id = p_user_id and usage_date = current_date
  for update;

  if p_kind = 'generation' then
    if v_plan = 'free' then
      v_period := 'week';
      v_limit := coalesce(v_weekly_generation_limit, 3);
      v_period_start := date_trunc('week', current_date::timestamp)::date;
      v_resets_on := v_period_start + 7;
    else
      v_limit := coalesce(v_daily_generation_limit, 3);
    end if;

    select coalesce(sum(generation_credits_used), 0)::integer
      into v_used
    from public.ai_daily_usage
    where user_id = p_user_id
      and usage_date between v_period_start and current_date;

    v_allowed := (v_used + p_cost) <= v_limit;
    if v_allowed then
      update public.ai_daily_usage
      set generation_credits_used = generation_credits_used + p_cost,
          updated_at = now()
      where user_id = p_user_id and usage_date = current_date;
      v_used := v_used + p_cost;
    end if;
  else
    v_limit := coalesce(v_qa_limit, 15);

    select qa_credits_used
      into v_used
    from public.ai_daily_usage
    where user_id = p_user_id and usage_date = current_date;

    v_allowed := (v_used + p_cost) <= v_limit;
    if v_allowed then
      update public.ai_daily_usage
      set qa_credits_used = qa_credits_used + p_cost,
          updated_at = now()
      where user_id = p_user_id and usage_date = current_date;
      v_used := v_used + p_cost;
    end if;
  end if;

  return jsonb_build_object(
    'allowed', v_allowed,
    'kind', p_kind,
    'plan', v_plan,
    'period', v_period,
    'period_start', v_period_start,
    'resets_on', v_resets_on,
    'used', v_used,
    'limit', v_limit,
    'remaining', greatest(v_limit - v_used, 0),
    'usage_date', current_date
  );
end;
$$;

revoke all on function public.consume_ai_credit_for_user(uuid, text, integer)
  from public, anon, authenticated;
grant execute on function public.consume_ai_credit_for_user(uuid, text, integer)
  to service_role;

create or replace function public.get_my_ai_quota()
returns jsonb
language plpgsql
security invoker
set search_path = public
as $$
declare
  v_user_id uuid := auth.uid();
  v_plan text;
  v_daily_generation_limit integer;
  v_weekly_generation_limit integer;
  v_qa_limit integer;
  v_generation_limit integer;
  v_generation_period text := 'day';
  v_period_start date := current_date;
  v_resets_on date := current_date + 1;
  v_generation_used integer := 0;
  v_qa_used integer := 0;
  v_files boolean := false;
  v_images boolean := false;
begin
  if v_user_id is null then
    raise exception 'not_authenticated';
  end if;

  select plan, daily_generation_limit, weekly_generation_limit, daily_qa_limit
    into v_plan, v_daily_generation_limit, v_weekly_generation_limit, v_qa_limit
  from public.ai_user_entitlements
  where user_id = v_user_id;

  v_plan := coalesce(v_plan, 'free');
  v_qa_limit := coalesce(v_qa_limit, 15);

  if v_plan = 'free' then
    v_generation_period := 'week';
    v_generation_limit := coalesce(v_weekly_generation_limit, 3);
    v_period_start := date_trunc('week', current_date::timestamp)::date;
    v_resets_on := v_period_start + 7;
  else
    v_generation_limit := coalesce(v_daily_generation_limit, 3);
  end if;

  select coalesce(sum(generation_credits_used), 0)::integer
    into v_generation_used
  from public.ai_daily_usage
  where user_id = v_user_id
    and usage_date between v_period_start and current_date;

  select coalesce(max(qa_credits_used), 0)::integer
    into v_qa_used
  from public.ai_daily_usage
  where user_id = v_user_id and usage_date = current_date;

  -- RLS on the registry only shows enabled providers.
  select
    coalesce(bool_or(coalesce((capabilities ->> 'files')::boolean, false)), false),
    coalesce(bool_or(coalesce((capabilities ->> 'images')::boolean, false)), false)
    into v_files, v_images
  from public.ai_provider_registry
  where enabled = true;

  return jsonb_build_object(
    'plan', v_plan,
    'usage_date', current_date,
    'generation_period', v_generation_period,
    'generation_period_start', v_period_start,
    'generation_resets_on', v_resets_on,
    'generation_used', v_generation_used,
    'generation_limit', v_generation_limit,
    'generation_remaining', greatest(v_generation_limit - v_generation_used, 0),
    'qa_used', v_qa_used,
    'qa_limit', v_qa_limit,
    'qa_remaining', greatest(v_qa_limit - v_qa_used, 0),
    'file_sources_available', v_files,
    'image_sources_available', v_images
  );
end;
$$;

revoke all on function public.get_my_ai_quota() from public, anon;
grant execute on function public.get_my_ai_quota() to authenticated;

-- Free providers. Lower priority runs first. Text only: photo and file sources
-- need a provider with files/images capability (OpenAI).
insert into public.ai_provider_registry (
  provider_key, display_name, enabled, priority, provider_class, capabilities
)
values
  ('groq', 'Groq (free tier)', true, 20, 'cloud',
    '{"text":true,"files":false,"images":false,"structured_output":true,"free_tier":true}'::jsonb),
  ('openrouter', 'OpenRouter (free models)', true, 30, 'cloud',
    '{"text":true,"files":false,"images":false,"structured_output":true,"free_tier":true}'::jsonb),
  ('cloudflare', 'Cloudflare Workers AI (free allocation)', true, 40, 'cloud',
    '{"text":true,"files":false,"images":false,"structured_output":false,"free_tier":true}'::jsonb)
on conflict (provider_key) do update set
  display_name = excluded.display_name,
  priority = excluded.priority,
  provider_class = excluded.provider_class,
  capabilities = excluded.capabilities,
  updated_at = now();

-- Paid tier: first in line when enabled, off until the account is funded.
update public.ai_provider_registry
set enabled = false, priority = 10, updated_at = now()
where provider_key = 'openai';

-- Provider health and daily attempt counts (server only). Lets the edge
-- functions skip a provider that is out of quota instead of waiting on it.
create table if not exists public.ai_provider_health (
  provider_key text primary key,
  cooldown_until timestamptz,
  last_error_code text,
  last_failure_at timestamptz,
  last_success_at timestamptz,
  updated_at timestamptz not null default now()
);

create table if not exists public.ai_provider_daily_usage (
  provider_key text not null,
  usage_date date not null default current_date,
  attempts integer not null default 0 check (attempts >= 0),
  successes integer not null default 0 check (successes >= 0),
  failures integer not null default 0 check (failures >= 0),
  input_units bigint not null default 0 check (input_units >= 0),
  output_units bigint not null default 0 check (output_units >= 0),
  updated_at timestamptz not null default now(),
  primary key (provider_key, usage_date)
);

alter table public.ai_provider_health enable row level security;
alter table public.ai_provider_daily_usage enable row level security;
revoke all on public.ai_provider_health from public, anon, authenticated;
revoke all on public.ai_provider_daily_usage from public, anon, authenticated;

create or replace function public.record_ai_provider_attempt(
  p_provider text,
  p_success boolean,
  p_error_code text default null,
  p_cooldown_seconds integer default 0,
  p_input_units integer default null,
  p_output_units integer default null
)
returns void
language plpgsql
security definer
set search_path = public
as $$
begin
  if p_provider is null or length(trim(p_provider)) = 0 or p_success is null then
    raise exception 'invalid_ai_provider_attempt';
  end if;

  insert into public.ai_provider_daily_usage as u (
    provider_key, usage_date, attempts, successes, failures, input_units, output_units
  )
  values (
    p_provider,
    current_date,
    1,
    case when p_success then 1 else 0 end,
    case when p_success then 0 else 1 end,
    greatest(coalesce(p_input_units, 0), 0),
    greatest(coalesce(p_output_units, 0), 0)
  )
  on conflict (provider_key, usage_date) do update set
    attempts = u.attempts + 1,
    successes = u.successes + excluded.successes,
    failures = u.failures + excluded.failures,
    input_units = u.input_units + excluded.input_units,
    output_units = u.output_units + excluded.output_units,
    updated_at = now();

  insert into public.ai_provider_health as h (
    provider_key, cooldown_until, last_error_code, last_failure_at, last_success_at
  )
  values (
    p_provider,
    case
      when not p_success and coalesce(p_cooldown_seconds, 0) > 0
        then now() + make_interval(secs => least(p_cooldown_seconds, 172800))
      else null
    end,
    case when p_success then null else left(p_error_code, 120) end,
    case when p_success then null else now() end,
    case when p_success then now() else null end
  )
  on conflict (provider_key) do update set
    cooldown_until = case
      when p_success then null
      when coalesce(p_cooldown_seconds, 0) > 0
        then greatest(
          coalesce(h.cooldown_until, now()),
          now() + make_interval(secs => least(p_cooldown_seconds, 172800))
        )
      else h.cooldown_until
    end,
    last_error_code = case when p_success then h.last_error_code else left(p_error_code, 120) end,
    last_failure_at = case when p_success then h.last_failure_at else now() end,
    last_success_at = case when p_success then now() else h.last_success_at end,
    updated_at = now();
end;
$$;

revoke all on function public.record_ai_provider_attempt(text, boolean, text, integer, integer, integer)
  from public, anon, authenticated;
grant execute on function public.record_ai_provider_attempt(text, boolean, text, integer, integer, integer)
  to service_role;
