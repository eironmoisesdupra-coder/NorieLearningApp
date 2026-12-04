# Google Play Data Safety: draft answers

Draft, based on the code on `develop` at the time of writing. Re-check before
submitting if features change. Privacy policy URL:
https://eironmoisesdupra-coder.github.io/NorieLearningApp/privacy.html

## Overview

| Question | Answer |
|---|---|
| Does the app collect or share user data? | Yes, collects. Does not share (processors acting for us don't count as sharing). |
| Is all data encrypted in transit? | Yes (HTTPS to Supabase and the AI providers: Groq, OpenRouter, Cloudflare Workers AI, and OpenAI when the paid tier is on). |
| Can users request deletion? | Yes, in-app (Account > Delete my account) and via https://eironmoisesdupra-coder.github.io/NorieLearningApp/delete-account.html |

## Data types collected

| Play category | Type | Collected | Shared | Optional? | Purposes |
|---|---|---|---|---|---|
| Personal info | Email address | Yes | No | Optional (app works without account) | Account management |
| Personal info | Name (display name) | Yes | No | Optional | Account management, App functionality |
| Personal info | User IDs | Yes | No | Optional | Account management |
| App activity | Other user-generated content (uploaded study sources) | Yes | No | Optional | App functionality |
| App activity | Other actions (lesson progress, quiz answers, XP) | Yes | No | Optional | App functionality |
| Files and docs | Files and docs | Yes | No | Optional | App functionality |

Not collected: location, contacts, photos/videos (camera QR scan stays on
device), audio, health, financial info, device or other IDs, crash logs,
diagnostics, web browsing.

## AI providers (processors, not "sharing")

Study material sent for AI study sets and Ask Norie goes to service providers
that process it for us, so Play does not count it as shared:

- Groq: services agreement bars training on inputs/outputs. May log
  requests up to 30 days for troubleshooting or abuse checks; turn on Zero
  Data Retention in Groq Console > Settings > Data Controls.
- OpenRouter: requests send `data_collection: "deny"`, so only hosts that do
  not store or train on prompts are used.
- Cloudflare Workers AI: no training on customer content, no retention.
- OpenAI (paid tier, off at launch): API data not used for training by default.

Only the study text and question are sent; never name, email or user ID.
If a provider is added or removed, update this list and privacy.html.

## Target audience and content

- Target age group: 16-17 and 18+. Do **not** select under 13. Selecting 13-15
  pulls the app into the Families policy.
- Ads: No ads.
- Content rating questionnaire: Education category; no violence, sexual
  content, gambling, or user-to-user chat. Leagues show automatic nicknames
  only, so answer "users can interact" = No.

## Before submitting

- [ ] Replace placeholder support@norielearning.ph everywhere
- [ ] Deploy `delete-account` edge function
- [ ] Confirm Pages site is live at both URLs above
- [ ] Turn on Zero Data Retention in the Groq console
- [ ] Have someone familiar with the Data Privacy Act review privacy.html
