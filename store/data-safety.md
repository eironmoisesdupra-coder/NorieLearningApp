# NorieLearning: Play Data safety review

Unsubmitted worksheet. Reconcile against the signed Android build, backend configuration, SDK inventory and actual network behavior. For each row record enabled status, fields sent off device, recipient, collection and sharing classification, optionality, purpose, encryption in transit, retention, deletion and evidence. Do not infer Play exemptions from the word "optional" or from offline support.

| Feature | Data to verify | Destination and purpose to verify |
| --- | --- | --- |
| Offline lessons and backups | Answers, activity, mastery, XP, settings, study content | Local storage, OS backup rules and user-selected export targets; distinguish local use from sync |
| Account and recovery | Email, user ID, profile, authentication and request metadata | Supabase Auth, email delivery and logs for account access |
| Sync and social features | Progress, activity, display name, scores, classroom identifiers | Supabase records, leaderboard visibility and classroom participants |
| Study sources and AI | Documents, images, extracted text, prompts, generated exercises, usage counters | Study storage and configured inference routes; review OpenAI, Groq, OpenRouter and Cloudflare including fallback routing and downstream model hosts |
| Optional online science tutor | Typed question and lesson reading text; authenticated quota and request metadata | Supabase and configured AI providers. Check per-request confirmation, provider retention and downstream processing. Offline search needs no provider. |
| Classroom and diagnostics | Camera permission, join codes, LAN messages, device identifiers and crash logs if present | Check Android separately from desktop; distinguish on-device scanning, local network transfer and external telemetry |

## Android source review (not a signed-build audit)

The [manifest template](../branding/android/AndroidManifest.xml) declares these permissions. Compare the final merged manifest, including plugin additions, with this list. Record device, OS, version, outcome and evidence for each check.

| Declaration | Intended purpose and remaining check |
| --- | --- |
| INTERNET | Account services, connected study tools and classroom transfers. Test core lessons in airplane mode. The template permits cleartext for local HTTP classrooms; verify cloud destinations use HTTPS and restrict cleartext before production where feasible. |
| CAMERA | Optional classroom QR entry per [classroom guide](../docs/implementation/classroom-lan.md). Scanner dependency present but runtime invocation not confirmed. Prove opt-in and manual entry after denial on Android, or remove unused access before release. |
| POST_NOTIFICATIONS | [Reminders](../lib/features/goals/data/norie_study_reminders.dart) request permission before enabling. Test refusal, revocation, disabling reminders and lock-screen content on a shared phone. |
| RECEIVE_BOOT_COMPLETED | Notification plugin rescheduling. Verify a restart restores enabled notifications only and no previous learner's reminders appear after switching accounts. |

Profile > Learning data works offline. Only after reviewing the public pages, supply `--dart-define=NORIE_PRIVACY_URL=<HTTPS policy>` and `--dart-define=NORIE_DELETION_URL=<HTTPS request page>`. Neither setting enables deletion. Retest the links signed out, including when the network is unavailable.

## Child privacy release decision

Do not invite minors until the owner confirms target ages and countries and reviews applicable guardian consent, Google Play Families obligations, school authorization and provider age limits. Document whether accounts, AI uploads, public rankings and classroom sharing are permitted for each audience. Restrict or disable unsupported features before distribution. A warning is not consent. Test using fictional records only, including denial, withdrawal and a guardian deletion request. Verify local generator notes, browser caches and exported backups separately from cloud deletion.

## Owner sign-off

1. Confirm legal operator, monitored contact, applicable regions, age groups, child safeguards, store disclosures, SDK terms, retention periods and backup expiry. Remove unused feature wording from the [draft notices](privacy-draft.md). Publish reviewed accessible pages and link them in-app and in Console before enabling connected testing.
2. Keep `NORIE_ACCOUNT_DELETION` off in client and function until staging review. With authorization use disposable test accounts only. Verify consent, cancellation, staff restrictions, nested uploads, partial failures and retries, cloud row cleanup, retained records, other sessions, offline devices and that a second learner is unchanged. Verify the outside-app request route independently. A successful simulated call is not evidence of erasure.
3. Recheck Play target API, unique version code, signing and update compatibility, app access instructions, permissions, ads, purchases, audience, rating, Data safety, support, screenshots, icon, feature graphic and device reports against the exact AAB. Follow the [listing draft](play-store-listing-template.md) and [beta checklist](../docs/implementation/science-beta.md). Record evidence separately from this draft.