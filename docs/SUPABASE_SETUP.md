# Supabase setup for Norie Learning

Norie remains local-first. If Supabase is not configured, the app continues using device/browser storage.

## 1. Create or connect a Supabase project

Apply:

`supabase/migrations/001_accounts_cloud_sync.sql`

This creates:
- `profiles` for learner display names.
- `learner_state` for the versioned Norie progression JSON.
- Row Level Security policies so an authenticated user can only read/write their own rows.
- A signup trigger that creates the learner profile from auth metadata.

## 2. Authentication

Enable Email authentication in Supabase Auth.

Email confirmation can stay enabled. When enabled, a newly created account may need to confirm its email before a session becomes available and cloud sync starts.

## 3. GitHub deployment secrets

In the GitHub repository, add these Actions secrets:

- `SUPABASE_URL`
- `SUPABASE_ANON_KEY`

Use the project URL and public anon/publishable key. Never place a Supabase service-role key in the Flutter app or GitHub Pages build.

The workflows pass those values through Dart compile-time defines.

## 4. Local development

Use:

```bash
flutter run \
  --dart-define=SUPABASE_URL="https://YOUR_PROJECT.supabase.co" \
  --dart-define=SUPABASE_ANON_KEY="YOUR_PUBLIC_ANON_KEY"
```

Without the defines, Account shows local-only mode and the rest of Norie remains functional.

## Sync behavior

- Local progress is loaded first.
- When a user signs in, Norie checks `learner_state`.
- If no cloud row exists, current local progress is uploaded.
- If cloud data is newer than local data, cloud data is restored.
- Otherwise local data is uploaded.
- Later local progression changes are debounced and uploaded automatically.
- Manual **Sync Now** is available on the Account screen.

The synced state includes XP, lesson/session counts, answer statistics, subjects explored, streak dates, Challenge history, weekly rewards, Speed Quiz best score, onboarding state, and topic mastery/weak-topic evidence.

## Edge function deploys (GitHub Actions)

`.github/workflows/supabase-deploy.yml` deploys edge functions automatically
when a merge into `develop` changes them. A change to
`supabase/functions/_shared/` redeploys every function that imports it.

One-time setup, in GitHub > Settings > Secrets and variables > Actions:

- `SUPABASE_ACCESS_TOKEN`: create at supabase.com/dashboard/account/tokens
- `SUPABASE_PROJECT_ID`: the project ref (the part before `.supabase.co`)
- `SUPABASE_DB_PASSWORD`: only needed if you run migrations from GitHub

Until the first two exist, the workflow skips itself. To deploy by hand, open
Actions > Supabase deploy > Run workflow and list the functions.

## Migration history

Older migrations were applied by hand in the SQL editor, so the project's CLI
migration history is probably empty. Because of that, migrations never run
automatically. Two ways to apply a new one:

1. **Simplest:** open the new file in `supabase/migrations/`, paste it into the
   Supabase SQL editor and run it.
2. **From GitHub:** Run workflow with `migrations = preview`. It lists what would
   run. The workflow refuses to apply anything dated on or before
   2026-12-05 00:00 (the hand-applied ones). If old files show up in the preview,
   mark the ones that really exist in the database as applied, once, from a
   computer with the Supabase CLI:
   `supabase migration repair --status applied <version> ...`
   then run the workflow with `migrations = apply`.

## AI provider secrets (edge functions)

Set in Supabase > Project Settings > Edge Functions > Secrets. Any one provider
is enough; the others are backups, tried in order.

| Secret | Where to get it |
|---|---|
| `GROQ_API_KEY` | console.groq.com > API Keys. Also turn on Zero Data Retention in Settings > Data Controls. |
| `OPENROUTER_API_KEY` | openrouter.ai > Keys |
| `CLOUDFLARE_API_TOKEN` | dash.cloudflare.com > My Profile > API Tokens, template "Workers AI" |
| `CLOUDFLARE_ACCOUNT_ID` | dash.cloudflare.com, right side of the account home page |

Optional: `GROQ_MODEL`, `OPENROUTER_MODEL`, `CLOUDFLARE_MODEL`, and
`GROQ_DAILY_CAP` / `OPENROUTER_DAILY_CAP` / `CLOUDFLARE_DAILY_CAP`.

### Optional Vaaya text fallback (disabled)

**Do not pool a personal free allowance for learners.** [Vaaya terms §11](https://vaaya.ai/terms#free-llm)
prohibit sharing or reselling it. Obtain explicit permission for this use and review
minors' privacy, retention, downstream processing and disclosures before enabling.
Text may include learner questions, notes and extracted document passages. Raw files
and images are excluded. Never put the key in Flutter or source control.

1. Apply `20261223090000_vaaya_provider.sql` and deploy both `generate-study-set`
   and `study-qa`. The migration inserts a disabled row at priority 50. The existing
   three-attempt limit stays in effect; earlier unavailable routes leave room for Vaaya.
2. Only after approval, set Supabase secrets `VAAYA_API_KEY` and `VAAYA_USE_APPROVED=true`.
   The route is pinned to `openai/gpt-oss-20b:free`, with `max_tokens` 4096.
3. Enable with `update public.ai_provider_registry set enabled = true where provider_key = 'vaaya';`
   and verify with synthetic text first. Set `enabled = false` to stop routing.

Norie skips Vaaya at 90 attempts (lower with `VAAYA_DAILY_CAP`, integer 1–90)
or 180,000 recorded input plus output tokens per UTC day, and when usage cannot be read.
These are preflight checks, not reservations: concurrent calls, missing usage reports
and other consumers can exceed them. The [provider allowance](https://vaaya.ai/free-llm-api)
is separate: 200,000 tokens/day resetting at midnight India time (18:30 UTC),
30 requests/minute per eligible account. Provider limits still apply. No learner
quota changes or automatic purchases.

### Optional paid OpenAI tier

Set `OPENAI_API_KEY` (and `OPENAI_MODEL`, default `gpt-5-nano`),
then run `update ai_provider_registry set enabled = true where provider_key = 'openai';`.
OpenAI then goes first, and photo/PDF/Word study sets come back.
