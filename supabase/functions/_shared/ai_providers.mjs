// Norie AI provider chain, shared by generate-study-set and study-qa.
//
// Plain JavaScript so Deno (edge functions) and Node (tests) both import it.
// Keys and model names come from server secrets only; nothing here runs in
// the app.
//
// Order and on/off come from public.ai_provider_registry (lower priority runs
// first). A provider is used only when it is enabled there, its secrets are
// set, it can handle the source (text vs photo/file), it is not cooling down,
// and it has not reached its daily cap.

const DAY_SECONDS = 24 * 60 * 60;

export const PROVIDERS = {
  openai: {
    label: 'OpenAI',
    kind: 'responses',
    url: () => 'https://api.openai.com/v1/responses',
    keyEnv: 'OPENAI_API_KEY',
    modelEnv: 'OPENAI_MODEL',
    defaultModel: 'gpt-5-nano',
    capabilities: { text: true, files: true, images: true },
    capEnv: 'OPENAI_DAILY_CAP',
    defaultCap: 0, // 0 = no cap; the paid balance has its own hard limit.
  },
  groq: {
    label: 'Groq',
    kind: 'chat',
    url: () => 'https://api.groq.com/openai/v1/chat/completions',
    keyEnv: 'GROQ_API_KEY',
    modelEnv: 'GROQ_MODEL',
    defaultModel: 'openai/gpt-oss-120b',
    capabilities: { text: true, files: false, images: false },
    jsonMode: true,
    extraBody: () => ({ reasoning_effort: 'low' }),
    capEnv: 'GROQ_DAILY_CAP',
    defaultCap: 900, // free plan: 1,000 requests/day
  },
  openrouter: {
    label: 'OpenRouter',
    kind: 'chat',
    url: () => 'https://openrouter.ai/api/v1/chat/completions',
    keyEnv: 'OPENROUTER_API_KEY',
    modelEnv: 'OPENROUTER_MODEL',
    defaultModel: 'openai/gpt-oss-120b:free',
    capabilities: { text: true, files: false, images: false },
    jsonMode: true,
    // Students are mostly minors: only route to hosts that do not keep or
    // train on prompts unless the owner explicitly allows it.
    extraBody: (env) => ({
      provider: {
        data_collection: env.OPENROUTER_ALLOW_DATA_COLLECTION === 'true' ? 'allow' : 'deny',
      },
    }),
    extraHeaders: () => ({ 'X-Title': 'Norie Learning' }),
    capEnv: 'OPENROUTER_DAILY_CAP',
    defaultCap: 45, // free models: 50 requests/day until $10 of credit is bought
  },
  vaaya: {
    label: 'Vaaya',
    kind: 'chat',
    url: () => 'https://vaaya.ai/api/llm/v1/chat/completions',
    keyEnv: 'VAAYA_API_KEY',
    defaultModel: 'openai/gpt-oss-20b:free',
    capabilities: { text: true, files: false, images: false },
    jsonMode: false,
    extraBody: () => ({ max_tokens: 4096 }),
    capEnv: 'VAAYA_DAILY_CAP',
    defaultCap: 90,
    tokenCap: 180000,
  },
  cloudflare: {
    label: 'Cloudflare Workers AI',
    kind: 'chat',
    url: (env) =>
      'https://api.cloudflare.com/client/v4/accounts/' +
      encodeURIComponent(env.CLOUDFLARE_ACCOUNT_ID ?? '') +
      '/ai/v1/chat/completions',
    keyEnv: 'CLOUDFLARE_API_TOKEN',
    requiredEnv: ['CLOUDFLARE_ACCOUNT_ID'],
    modelEnv: 'CLOUDFLARE_MODEL',
    defaultModel: '@cf/openai/gpt-oss-120b',
    capabilities: { text: true, files: false, images: false },
    jsonMode: false,
    capEnv: 'CLOUDFLARE_DAILY_CAP',
    defaultCap: 25, // 10,000 free Neurons/day is roughly 25-30 study sets
  },
};

// Used when the registry cannot be read: free providers only.
export const DEFAULT_REGISTRY = [
  { provider_key: 'groq', enabled: true, priority: 20 },
  { provider_key: 'openrouter', enabled: true, priority: 30 },
  { provider_key: 'cloudflare', enabled: true, priority: 40 },
];

const clean = (value) => (typeof value === 'string' ? value.trim() : '');

/** What a request needs from a provider: 'text', 'files' or 'images'. */
export function contentNeeds(userContent) {
  let needs = 'text';
  for (const part of userContent ?? []) {
    if (part?.type === 'input_image') return 'images';
    if (part?.type === 'input_file') needs = 'files';
  }
  return needs;
}

/**
 * Orders the providers that can take this request.
 * Returns { chain: [{ key, model, def, cap }], skipped: [{ key, reason }] }.
 */
export function planChain({ env, registry, health = [], usage = [], needs = 'text', now = Date.now() }) {
  const rows = Array.isArray(registry) && registry.length > 0 ? registry : DEFAULT_REGISTRY;
  const coolingDown = new Map(
    health
      .filter((row) => row?.cooldown_until && Date.parse(row.cooldown_until) > now)
      .map((row) => [row.provider_key, row.cooldown_until]),
  );
  const usageToday = new Map((usage ?? []).map((row) => [row.provider_key, row]));

  const chain = [];
  const skipped = [];
  const ordered = [...rows].sort((a, b) => (Number(a.priority) || 100) - (Number(b.priority) || 100));
  for (const row of ordered) {
    const key = row?.provider_key;
    const def = PROVIDERS[key];
    if (!def) continue;
    if (!row.enabled) {
      skipped.push({ key, reason: 'disabled' });
      continue;
    }
    const missing = [def.keyEnv, ...(def.requiredEnv ?? [])].some((name) => !clean(env[name]));
    if (missing) {
      skipped.push({ key, reason: 'not_configured' });
      continue;
    }
    if (!def.capabilities[needs]) {
      skipped.push({ key, reason: 'cannot_read_' + needs });
      continue;
    }
    if (coolingDown.has(key)) {
      skipped.push({ key, reason: 'cooling_down' });
      continue;
    }
    const capRaw = clean(env[def.capEnv]);
    const cap = capRaw === '' ? def.defaultCap : Math.max(0, Math.floor(Number(capRaw)) || 0);
    const daily = usageToday.get(key);
    if (key === 'vaaya') {
      // The public free allowance cannot be shared without separate permission.
      if (env.VAAYA_USE_APPROVED !== 'true' || (capRaw && !/^\d+$/.test(capRaw)) || cap < 1 || cap > def.defaultCap) {
        skipped.push({ key, reason: 'not_configured' });
        continue;
      }
      const counts = daily ? [daily.attempts, daily.input_units, daily.output_units] : [0, 0, 0];
      if (!usage || counts.some((n) => !Number.isSafeInteger(n) || n < 0)) {
        skipped.push({ key, reason: 'usage_unavailable' });
        continue;
      }
      if (counts[1] + counts[2] >= def.tokenCap) {
        skipped.push({ key, reason: 'daily_token_cap' });
        continue;
      }
    }
    if (cap > 0 && Number(daily?.attempts ?? 0) >= cap) {
      skipped.push({ key, reason: 'daily_cap' });
      continue;
    }
    const model = def.modelEnv ? clean(env[def.modelEnv]) || def.defaultModel : def.defaultModel;
    chain.push({ key, model, def, cap });
  }
  return { chain, skipped };
}

/** Flattens Responses-style text parts into one user message. */
export function textFromContent(userContent) {
  const parts = [];
  for (const part of userContent ?? []) {
    if (part?.type !== 'input_text') throw new Error('text_only_provider');
    parts.push(String(part.text ?? ''));
  }
  return parts.join('\n\n');
}

export function buildRequest(entry, env, { systemPrompt, userContent, json = false }) {
  const { def, model } = entry;
  const headers = {
    Authorization: 'Bearer ' + clean(env[def.keyEnv]),
    'Content-Type': 'application/json',
    ...(def.extraHeaders?.(env) ?? {}),
  };

  if (def.kind === 'responses') {
    const body = {
      model,
      input: [
        { role: 'system', content: [{ type: 'input_text', text: systemPrompt }] },
        { role: 'user', content: userContent },
      ],
    };
    if (json) body.text = { format: { type: 'json_object' } };
    return { url: def.url(env), headers, body };
  }

  const body = {
    model,
    messages: [
      { role: 'system', content: systemPrompt },
      { role: 'user', content: textFromContent(userContent) },
    ],
    ...(def.extraBody?.(env) ?? {}),
  };
  if (json && def.jsonMode) body.response_format = { type: 'json_object' };
  return { url: def.url(env), headers, body };
}

const positive = (value) => {
  const n = Number(value ?? 0);
  return Number.isFinite(n) && n > 0 ? Math.round(n) : null;
};

/** Pulls the answer text and token counts out of either API shape. */
export function readResponse(entry, data) {
  if (entry.def.kind === 'responses') {
    let text = typeof data?.output_text === 'string' ? data.output_text : '';
    if (!text) {
      outer: for (const item of data?.output ?? []) {
        for (const content of item?.content ?? []) {
          if (content?.type === 'output_text' && typeof content?.text === 'string') {
            text = content.text;
            break outer;
          }
        }
      }
    }
    return {
      text,
      inputUnits: positive(data?.usage?.input_tokens),
      outputUnits: positive(data?.usage?.output_tokens),
    };
  }
  const message = data?.choices?.[0]?.message;
  let text = typeof message?.content === 'string' ? message.content : '';
  if (!text && Array.isArray(message?.content)) {
    text = message.content.map((part) => part?.text ?? '').join('');
  }
  return {
    text,
    inputUnits: positive(data?.usage?.prompt_tokens),
    outputUnits: positive(data?.usage?.completion_tokens),
  };
}

function secondsUntilNextUtcDay(now) {
  const date = new Date(now);
  const next = Date.UTC(date.getUTCFullYear(), date.getUTCMonth(), date.getUTCDate() + 1);
  return Math.max(60, Math.ceil((next - now) / 1000));
}

/**
 * Decides what a failed call means: a short code for logs, and how long to
 * leave the provider alone. Request-specific failures (too large, bad output)
 * do not cool the provider down.
 */
export function classifyFailure({ status = 0, bodyText = '', retryAfter = null, now = Date.now() }) {
  const lower = String(bodyText).toLowerCase();
  if (status === 0) return { code: 'network_error', cooldownSeconds: 60 };
  if (status === 408 || status === 504) return { code: 'timeout', cooldownSeconds: 60 };
  if (
    status === 413 ||
    lower.includes('request too large') ||
    lower.includes('context length') ||
    lower.includes('context_length') ||
    lower.includes('maximum context')
  ) {
    return { code: 'request_too_large', cooldownSeconds: 0 };
  }
  if (status === 401 || status === 403) return { code: 'auth_failed', cooldownSeconds: 6 * 3600 };
  if (
    status === 402 ||
    lower.includes('insufficient_quota') ||
    lower.includes('insufficient credits') ||
    lower.includes('billing')
  ) {
    return { code: 'out_of_credit', cooldownSeconds: 6 * 3600 };
  }
  if (status === 429) {
    const daily =
      lower.includes('per day') ||
      lower.includes('daily') ||
      lower.includes('rpd') ||
      lower.includes('tpd') ||
      lower.includes('free-models-per-day') ||
      lower.includes('neurons');
    const hinted = Number(retryAfter);
    if (Number.isFinite(hinted) && hinted > 0) {
      return { code: daily ? 'daily_quota' : 'rate_limited', cooldownSeconds: Math.min(Math.ceil(hinted), DAY_SECONDS) };
    }
    return daily
      ? { code: 'daily_quota', cooldownSeconds: secondsUntilNextUtcDay(now) }
      : { code: 'rate_limited', cooldownSeconds: 60 };
  }
  if (status === 404) return { code: 'model_unavailable', cooldownSeconds: 3600 };
  if (status >= 500) return { code: 'provider_down', cooldownSeconds: 120 };
  return { code: 'bad_request', cooldownSeconds: 0 };
}

/** Raised by an `accept` callback when a provider answered but the output is unusable. */
export class RejectedOutput extends Error {
  constructor(code) {
    super(code);
    this.code = code;
  }
}

/** Raised when every provider in the chain failed or none could be tried. */
export class ChainFailed extends Error {
  constructor(failures, skipped) {
    super('ai_chain_failed');
    this.failures = failures;
    this.skipped = skipped;
  }
}

/**
 * Calls one provider. Never throws for HTTP or network problems; returns
 * { ok, status, bodyText, data, retryAfter }.
 */
export async function callProvider(entry, env, request, { fetchImpl = fetch, timeoutMs = 40000 } = {}) {
  const { url, headers, body } = buildRequest(entry, env, request);
  let response;
  try {
    response = await fetchImpl(url, {
      method: 'POST',
      headers,
      body: JSON.stringify(body),
      signal: AbortSignal.timeout(timeoutMs),
    });
  } catch (error) {
    const timedOut = error?.name === 'TimeoutError' || error?.name === 'AbortError';
    return { ok: false, status: timedOut ? 408 : 0, bodyText: String(error?.message ?? ''), data: null, retryAfter: null };
  }
  const bodyText = await response.text().catch(() => '');
  if (!response.ok) {
    return {
      ok: false,
      status: response.status,
      bodyText,
      data: null,
      retryAfter: response.headers?.get?.('retry-after') ?? null,
    };
  }
  try {
    return { ok: true, status: response.status, bodyText: '', data: JSON.parse(bodyText), retryAfter: null };
  } catch (_) {
    return { ok: false, status: 502, bodyText: 'invalid provider json', data: null, retryAfter: null };
  }
}

/**
 * Tries each provider in order until `accept(text, entry)` returns a value.
 * `record(key, success, errorCode, cooldownSeconds, inputUnits, outputUnits)`
 * is awaited after every attempt and must not throw (log and continue).
 * The whole chain stays inside `budgetMs` so the app (90 s timeout) gets an
 * answer back.
 */
export async function runChain({
  plan,
  env,
  request,
  accept,
  record = async () => {},
  fetchImpl = fetch,
  maxAttempts = 3,
  budgetMs = 80000,
  attemptTimeoutMs = 40000,
  minAttemptMs = 10000,
  clock = () => Date.now(),
}) {
  const started = clock();
  const failures = [];
  let attempts = 0;
  for (const entry of plan.chain) {
    if (attempts >= maxAttempts) break;
    const remaining = budgetMs - (clock() - started);
    if (remaining < minAttemptMs) break;
    attempts += 1;

    let result;
    try {
      result = await callProvider(entry, env, request, {
        fetchImpl,
        timeoutMs: Math.min(attemptTimeoutMs, remaining),
      });
    } catch (_error) {
      // Only reachable if the request itself cannot be built (e.g. a photo
      // reached a text-only provider); planChain prevents that.
      failures.push({ key: entry.key, code: 'request_build_failed', status: 0 });
      await record(entry.key, false, 'request_build_failed', 0, null, null);
      continue;
    }

    if (!result.ok) {
      const { code, cooldownSeconds } = classifyFailure({
        status: result.status,
        bodyText: result.bodyText,
        retryAfter: result.retryAfter,
        now: clock(),
      });
      console.error('Norie AI provider failed', entry.key, entry.model, result.status, code, String(result.bodyText).slice(0, 400));
      failures.push({ key: entry.key, code, status: result.status });
      await record(entry.key, false, code, cooldownSeconds, null, null);
      continue;
    }

    const { text, inputUnits, outputUnits } = readResponse(entry, result.data);
    try {
      if (!String(text ?? '').trim()) throw new RejectedOutput('empty_output');
      const value = await accept(String(text), entry);
      await record(entry.key, true, null, 0, inputUnits, outputUnits);
      return {
        provider: entry.key,
        model: entry.model,
        value,
        inputUnits,
        outputUnits,
        attempts,
        failures,
      };
    } catch (error) {
      const code = error instanceof RejectedOutput ? error.code : 'invalid_output';
      console.error('Norie AI provider output rejected', entry.key, entry.model, code);
      failures.push({ key: entry.key, code, status: result.status, rejected: true });
      await record(entry.key, false, code, 0, inputUnits, outputUnits);
    }
  }
  throw new ChainFailed(failures, plan.skipped);
}

/**
 * Turns a failed chain into what the learner sees.
 * `needs` is what the source required ('text', 'files', 'images').
 * @param {{ failures?: Array<{ key: string, code: string, status?: number, rejected?: boolean }>,
 *   skipped?: Array<{ key: string, reason: string }>, needs?: string, chainLength?: number,
 *   task?: 'generate' | 'ask' }} options
 */
export function explainFailure({ failures = [], skipped = [], needs = 'text', chainLength = 0, task = 'generate' }) {
  if (chainLength === 0) {
    const cannotRead = skipped.some((s) => s.reason.startsWith('cannot_read_'));
    if (needs !== 'text' && cannotRead) {
      let message;
      if (task === 'ask') {
        message = 'Ask Norie cannot read photo or file sources right now. It works on study sets made from pasted notes or .txt files.';
      } else if (needs === 'images') {
        message = 'Photo study sets are not available right now. Type or paste the text from your notes instead.';
      } else {
        message = 'PDF, Word and PowerPoint study sets are not available right now. Paste the text from your notes, or upload a .txt file.';
      }
      return { code: 'source_type_unavailable', status: 422, message };
    }
    const anyConfigured = skipped.some((s) => s.reason !== 'not_configured' && s.reason !== 'disabled');
    if (!anyConfigured) {
      return {
        code: 'ai_not_configured',
        status: 503,
        message: 'The Norie AI provider is not configured yet.',
      };
    }
  }

  if (failures.length > 0 && failures.every((f) => f.code === 'no_supported_questions')) {
    return {
      code: 'no_supported_questions',
      status: 422,
      message: 'The source did not support enough grounded questions.',
    };
  }
  if (failures.length > 0 && failures.every((f) => f.code === 'request_too_large')) {
    return {
      code: 'source_too_long',
      status: 422,
      message: 'This source is too long for the free AI. Try a shorter part of your notes.',
    };
  }
  return {
    code: 'ai_busy',
    status: 503,
    message: "Norie's AI helpers are busy right now. You were not charged. Try again in a few minutes, or use the built-in quizzes.",
  };
}

/** Reads registry, health and today's usage. Falls back to defaults on any error. */
export async function loadProviderState(admin) {
  const today = new Date().toISOString().slice(0, 10);
  try {
    const [registry, health, usage] = await Promise.all([
      admin.from('ai_provider_registry').select('provider_key,enabled,priority'),
      admin.from('ai_provider_health').select('provider_key,cooldown_until'),
      admin.from('ai_provider_daily_usage').select('provider_key,attempts,input_units,output_units').eq('usage_date', today),
    ]);
    return {
      registry: registry.error ? null : registry.data,
      health: health.error ? [] : health.data ?? [],
      usage: usage.error ? null : usage.data ?? null,
    };
  } catch (error) {
    console.error('Norie AI provider state unavailable', error?.message ?? error);
    return { registry: null, health: [], usage: [] };
  }
}

/** Records an attempt; logs instead of throwing so a DB hiccup never fails a request. */
export function attemptRecorder(admin) {
  return async (key, success, errorCode, cooldownSeconds, inputUnits, outputUnits) => {
    try {
      const { error } = await admin.rpc('record_ai_provider_attempt', {
        p_provider: key,
        p_success: success,
        p_error_code: errorCode,
        p_cooldown_seconds: cooldownSeconds ?? 0,
        p_input_units: inputUnits,
        p_output_units: outputUnits,
      });
      if (error) console.error('Norie AI attempt not recorded', key, error.message);
    } catch (error) {
      console.error('Norie AI attempt not recorded', key, error?.message ?? error);
    }
  };
}
