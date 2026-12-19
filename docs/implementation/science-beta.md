# Science beta: evidence checklist

Use synthetic learners and non-production accounts. Record build number, source revision, artifact hash, platform, screen size, text scale, scenario, expected and actual results, and pass/fail/blocked. Keep names, emails, lesson notes and account identifiers out of screenshots. Retest failures on the same configuration after fixes.

## Local rehearsal

From the repository root with Python 3, Deno, Flutter and Dart available, run `flutter pub get` once. Use `python tool/screen-lab/beta.py` for focused learner and recovery tests or `python tool/screen-lab/beta.py --full` for all Flutter tests, analysis, asset checks and a clean web build. Both include simulated deletion and a store manifest schema check. Nothing is uploaded. Inspect the numbered logs in the printed run folder locally; never send raw logs to volunteers.

Use `python tool/screen-lab/start.py --port 48731 --web build/beta-RUN/web`, replacing the last argument with the printed candidate path. Open http://127.0.0.1:48731/lab.html in a separate browser profile per synthetic learner. Expand Beta testing. Check the date, completed status, individual results and script match. The latest run replaces the dashboard report; a focused run does not identify a web build. A matching script is not proof that all cached assets match. Use a fresh origin for each candidate.

Choose Test 16 viewports after startup. The sweep checks iframe dimensions, Flutter presence and document width, not internal canvas clipping, native memory, FPS or hardware speed. DOM ready is not lesson-ready time. Inspect the rendered controls manually. Fill in manual checks only after observing them. Download report exports JSON locally; review and redact free text before sharing, then clear feedback between testers. A green run never grants release approval.

1. At 320 x 568, open Learn, choose a science field and Grade 11, then select My Grade 11 plan & starting check. Rotate mid-check. Confirm the question and selection survive and no feedback appears before submission.
2. Submit a check with one deliberate mistake. Confirm the plan points to the affected lesson and submission does not award lesson XP. Check another grade and field for leaked results.
3. Compare the weekly report against known answer counts. With no earlier answers, expect no trend. With 3/4 this week and 1/2 previously, expect a rise of 25 percentage points. Use seeded test data, not device clock changes.
4. At tablet and phone sizes, open Profile > Learning data. Check the sync message against the build configuration. Confirm Close returns to Profile. Repeat with enlarged system text on Android.

## External verification required

- Teacher review: sample each field and grade, then review every unresolved curriculum reference. Record lesson and question IDs, objective alignment, scientific correctness, diagram readability, distractor feedback, corrections and reviewer sign-off. A passing automated inventory is not approval.
- Android: use a physical-device lab or volunteer testers for low-, mid- and high-end devices. Record model, RAM, OS, cold start time, frame stalls, memory use, crashes, and offline lesson completion after backgrounding and relaunch. Check airplane mode before first lesson on a fresh install.
- Upgrade: install two consecutively numbered builds with the same application ID and signing identity without clearing data. Compare separate guest and account-owned learners, including offline restart. Only guest XP should reset on a known upgrade; credits, mastery and claimed rewards should persist. Repeat a same-build restart after earning XP.
- Privacy: before inviting external learners, verify the published policy, support contact, account deletion and data declarations against actual services and retained records. Signing out is not deletion.

Run `dart tool/store_readiness.dart store/readiness.json --check-schema --json-report build/store-readiness-report.json`. Review `ready` and `blockers`, not only the command exit code. This checklist is not release evidence or permission to publish.

## Closed testing kit (do not send yet)

Require owner approval, reviewed privacy and deletion routes, a working private support channel, an installable signed track build, teacher triage and no unresolved crash, privacy or progress-loss defects. Confirm the developer account's [Play testing requirements](https://support.google.com/googleplay/android-developer/answer/14151465?hl=en) in Console. For affected personal accounts created after 13 November 2023, maintain at least 12 genuine testers continuously opted in for 14 days before applying for production access. Aim for 15-20 adult volunteers. Automation and public reviews do not count.

Invitation draft: "Would you try NorieLearning's offline science lessons on your Android phone? This is a private test. Please stay opted in for 14 consecutive days if possible, use the app on several days and give honest feedback. Participation is voluntary; you may leave at any time. Read [policy] before joining via [Play opt-in]. Send issues privately to [support]. Please use fictional study material and do not send passwords or student records."

- Days 1-3: confirm opt-in and installation; try a diagnostic and one lesson. Record phone class, Android version, build and any blocked step.
- Days 4-10: repeat offline, rotate, enlarge text and reopen. Ask which explanation was unclear and what answer seemed incorrect. Collect expected vs actual results privately.
- Days 11-14: retest fixes, check saved progress after a track update and confirm continuous enrollment in Console. Extend testing if the threshold is not met.
- Keep enrollment emails out of the repo and feedback log. Restrict access and agree a deletion date before collection. Track anonymized issue ID, impact, reproduction, fix build and retest. Summarize real participation, feedback and changes for the production access application.