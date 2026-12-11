# Norie Learning

**The science app that carries a Filipino learner from Grade 11 STEM to passing their PRC board exam.**

## Who it's for

- Grade 11 and 12 STEM students (DepEd SHS science)
- College students in science and health sciences programs
- Board exam reviewees, starting with the Nurse Licensure Exam (NLE)

## What it does

- Short, offline-first science lessons: Biology, Chemistry, Physics, Earth Science
- Active-recall quizzes with spaced review (FSRS) so you remember what you studied
- A 3D anatomy atlas for Anatomy & Physiology
- AI study sets and Q&A grounded in your own notes and readings
- XP, streaks and mastery tracking, without ads

Free for students. A paid **Board Pass** per exam season is planned for
board-track content (first: NLE, from February 2027).

## Launch roadmap

| Month | Goal |
|---|---|
| Dec 2026 | Clear Play Store gates, closed test with 30 learners |
| Jan 2027 | Biology and A&P depth: 500 RN-reviewed NLE-style questions, Taglish explanations |
| Feb 2027 | Board Pass beta. Gate: 10 paying users |

Chemistry, Physics, and the MedTech, Pharmacy and Chemistry boards follow on
the same structure.

## Product focus switch

Store builds show only science for Grade 11, Grade 12 and College. Frozen
features (leagues, shop, membership, seasonal events, LAN classroom) and the
Grade 1-10 Math, English, Filipino and Araling Panlipunan content stay in the
code but are hidden. To see everything during development:

```bash
flutter run --dart-define=NORIE_SCIENCE_FOCUS=false
```

See `lib/core/product/norie_product_focus.dart`.

## Stack

- **Flutter**: Android (primary), web, Windows
- **Supabase**: accounts, cloud sync, storage, edge functions
- **GitHub Actions**: CI, signed releases, GitHub Pages site

## Development workflow

`develop` is the integration branch. Work in feature branches and open pull
requests into `develop`.

Android identity is fixed: `ph.norielearning.app`. Never change
`applicationId` after the first Play Store upload.

## In-app guide

The first visit to Home opens the complete app guide. The question-mark buttons
on Home, Learn, Challenge, Progress, and Profile open searchable contents with
the relevant section ready to continue. The menu provides **Start Tutorial**
and **Help & Support**; asking Norie for a tutorial also starts the full guide.

There are 18 chapters covering navigation, subject/grade paths, lessons and
activities, quiz controls, AI generation, the study library and card editing,
spaced review, source Q&A, both anatomy viewers, challenges, results/rewards,
progress/mastery, profile, accounts/sync, shop/membership, sound settings, and
offline troubleshooting. Content distinguishes working controls from previews
and local-only behavior from cloud functionality.

Use **Contents** to search or jump, **Back** to revisit a step, **Next** to
continue, and **Close** to return to the app. The guide opens temporary previews
of the relevant screens, highlights registered areas, and shows category paths.
**Focus area** scrolls to the highlighted control; the Atlas camera step also
demonstrates focusing on a femur. Closing restores the screen underneath,
including in-progress work. Overview topics without a specific control highlight
their destination screen. The guide never generates questions, spends credits,
or submits answers. Close it before trying an underlying control. Completion or closing
suppresses automatic replay on this device; manual replay remains available.

The catalog lives in `lib/core/mascot/tutorial/norie_tutorial_models.dart`.
Update the relevant chapter when changing a user-facing workflow, and run
`flutter test test/norie_tutorial_test.dart test/app_smoke_test.dart`.

## Anatomy Atlas Quiz

Quiz opens a setup screen for body systems, reference, length (5/10/20),
difficulty and question kind. **Every part** includes available systems and
references. Shorter sessions retain free catalog-group clues. A group clue is
not an independently verified part description. In actual 20-question sessions,
reviewed specific hints remain unavailable and cost zero credits. Answer
feedback remains free. Paid activation requires qualified exact-structure
content and a durable idempotent debit/reveal transaction.

Camera and music controls recenter the structure and toggle music. Quiz models
retain original atlas material colors and shading. Guided study resumes locally;
if its saved snapshot is unreadable or incompatible, **Retry loading saved
study** leaves the original data intact. Other offline lessons and atlas
exploration remain available while that saved guide needs recovery.

## Background music

Five bundled CC0 ambient/piano recordings by The Cynic Project rotate after the
first tap or key press, with a random starting track and 2.5-second crossfades.
All five play before the rotation repeats. Settings provides separate music and
sound-effect volume/mute controls and quieter music during lessons.

Tracks: Synthwave 4k, Vaporware, Lifewave 2k, Synthwave 15k, and Synthwave 421k.
See [soundtrack credits and licensing](assets/audio/music/README.md).
No streaming service is needed. Installed packages bundle the files; published
web builds must finish their initial online asset cache before offline use.

## Offline learning

Home, built-in Mathematics/Science/English lessons, practice, challenges,
progress, and mascot tutorials open without signing in. Local learning starts
before optional account and cloud services connect. Downloaded curriculum is
read locally while updates happen in the background.

AI quiz generation, source uploads, and Ask Norie require internet and an account.
Generated quizzes loaded on this device are saved with their questions and
explanations for offline replay. Quiz results are saved locally immediately;
account-owned attempts are queued for upload with stable IDs when cloud access
returns. Each learner's study cache is separate, and completion XP is awarded
once per saved set on this device.

On Android, learning assets are bundled at installation. The web app needs an
initial online visit long enough to finish downloading its offline cache,
including anatomy models and learning assets. Keep the browser's site storage
to retain offline access and progress. Sign-in and cloud synchronization still
require a connection.

## Windows offline app

The Windows 64-bit package bundles the existing Flutter app and its rendering
engine. Extract the whole ZIP and run `NorieLearning.exe`; keep the other files
alongside it. Learning and anatomy work on the first launch without internet.
Progress is retained for the current Windows user when the app closes.
AI quiz generation, uploads, sign-in and cloud sync still need internet.

To build on Windows with Flutter, Node 24 and Microsoft Edge installed:

```powershell
flutter create --platforms=web --project-name norie_learning .
Copy-Item branding/web/* web/ -Force
& 'C:/Program Files/Git/bin/bash.exe' scripts/fetch_anatomy_assets.sh
flutter build web --release --base-href "/" --no-web-resources-cdn
Set-Location desktop
npm ci
npm test
npm run package:windows
npm run test:offline
```

Output: `build/windows-desktop/NorieLearning-win32-x64/`. The offline integration
test launches the packaged executable with an isolated profile and blocked
internet access, completes a lesson quiz and challenge, checks anatomy, then
closes and reopens it to verify saved XP. Windows Desktop CI builds, tests and
uploads the complete portable ZIP.
