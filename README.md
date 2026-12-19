# Norie Learning

**Play. Learn. Grow Further.**

Norie Learning is an offline-first science learning app. The built-in lessons
are senior high previews, not a complete syllabus or a board-exam reviewer.

## Playable science

- Chemistry 1–4: measurement, atomic structure, bonding, reactions,
  equilibria, electrochemistry, and organic chemistry.
- Biology 1–4: cells, energetics, organ systems, movement with the Anatomy
  Lab, genetics, evolution and ecology.
- Physics 1–4: motion, forces, fluids, waves, heat, electricity, magnetism,
  optics and modern physics.
- ESS 1–4: Earth materials, resources, tectonics, geologic history,
  oceans, weather, hazards, astronomy and satellite observations.

Learn lists 138 playable lessons. Filter by Grade 11 (Q1–Q4) or Grade 12
(Terms 1–3). The college outline is planned only.
See [curriculum status](docs/curriculum-alignment.md) for review limits.

Open a field and choose **My Grade 11 plan & starting check** (or Grade 12).
The optional check samples three lessons from each course. Today's plan puts
unresolved errors ahead of other weak topics, due reviews and new lessons.
It links to earlier foundations where needed. The roadmap and weekly report
are for the selected grade, even when a quarter or term is selected.

Each lesson includes an applied case. Finish every lesson in a unit to unlock
its cumulative exam. Exams and starting checks show feedback on submission;
six-question adaptive practice gives feedback immediately. Leaving these
activities early discards the attempt. They update review and the local
report, not XP, credits, completion or mastery. Progress from earlier builds
is not backfilled into the report.

Use the interactive model in each grade plan to vary one quantity, inspect
the graph and test a prediction. The eight examples cover gas pressure,
buffer pH, forearm leverage, trophic energy, free fall, current, radioactive
decay and stellar luminosity.

Choose one or both grades and mixed science or a single field in Challenge. Daily Challenge draws
five reasoning questions; Speed Quiz draws ten short questions in 60 seconds.
Both prioritize finished lessons, with weaker topics first. If the pool is
too small, **Starter practice** labels questions from new lessons. Results
link back to the lessons. Changing fields does not reset daily rewards.

Search Learn by lesson title, unit, course or concept. Due today and Mistakes
offer up to ten questions at a time without extra XP. A missed question stays
available until corrected. Successful reviews return after 1, 3, 7, 14 and
then 30 days; early retries do not extend the interval. These schedules are
local to the device and separated by learner. Challenges favor due questions
from completed lessons in the selected mode, field and grade.

Biology 2 links directly to the stomach, aortic arch, left kidney, spleen
and cerebellum in the bundled atlas. Filter unit trophies by field in Progress.

## Product direction

Norie Learning combines professional educational UX with game-like progression:

- Structured lessons and learning paths
- Active-recall quizzes and interactive challenges
- XP, levels, streaks, achievements, and mastery
- Responsive Android and web experiences
- Hierarchical subjects and specialized fields
- Professional learning tracks in later milestones

## Planned stack

- **Figma** — UI/UX and design system
- **Flutter** — Android and web
- **Flame** — interactive educational minigames
- **Supabase** — authentication, data, progress, and realtime features
- **GitHub** — source control and releases

## Development workflow

`main` is the stable branch. Active implementation should be developed in feature branches and reviewed before merging.

## Current milestone

Build the first complete learning loop:

**Home → Subject → Lesson → Quiz → Challenge → Results → XP**

Status: foundation phase.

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

Home, built-in science lessons, practice, challenges,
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
