# NorieLearning visual audit: 14.6A

Local working tree on `feat/science-curriculum-challenges`, based on
`017d43d3723fdf25c919f68f259b26ace7dd489b`. The commit alone does not
contain this update. This is not store acceptance evidence.

## Phone findings

Release web preview at 320 x 640. Measurements are browser semantic bounds
in logical pixels with controls scrolled into view. Screenshots and test
reports are local under `build/audit146/`, not distributed with this report.

| Surface | Observation and outcome |
| --- | --- |
| Home | Menu grew from 42 square to 48; help and Shop from 40 square to 48. Start lesson grew from 42 to 50 high, exam date from 40 to 48. All five navigation items measured 56 x 54. |
| Learn and lesson | Inspected subject list and Mass, Volume & Density entry. Search measured 48 high. Recheck subject routing and lesson close on a fresh profile. |
| Challenge and quiz | The arena label now wraps; decorative trophy yields space at narrow widths or large text. Opened Daily Challenge; Check answer measured 48 high. |
| Progress | Current rank and next rank now fit. Science trophy names and counts can grow vertically. Confirmed full Solubility Equilibria & Separation and Functional Groups & Hydrocarbons labels in the rebuilt preview. Inspected achievements and earned count. |
| Profile | Studio action measured 48 high. Dark foreground on violet improves flat-color contrast from 3.96:1 to 4.75:1. |
| Shop and settings | Inspected zero balance, filters, inventory, settings and accessibility controls. Added bottom and side safe-area protection to accessibility settings. |
| Anatomy | Inspected lab entry, loading and live skeleton with controls. No geometry or hotspot changes. |
| Startup and feedback | Browser update Close grew from 44 to 48 high. Observed offline-ready, empty mastery, no sessions and zero reviews. Save failure covered by widget test, not live fault injection. |

## Shared design

Standard density, padded Material targets and 48 logical pixel minimums
replace compact defaults. Interactive chunky cards request a minimum height;
badges opt into wrapping. Shared heading weights, body line heights, button
labels, input focus outlines and dialog surfaces retain Norie's existing
palette and offline fonts. Existing motion timing and reduced-motion handling
remain in place. Parent constraints and custom controls still need spot checks.

## Verification and follow-up

- Flutter analysis clean, release web build passed, 837 tests passed on the
  final full run. One earlier run returned exit code 1 instead of 2 for a
  malformed anatomy authoring input. Passed isolated and on rerun; cause
  unknown. Capture subprocess stderr if repeated. No assertion changed there.
- Two-tab update, progress persistence and offline reload passed before the
  final trophy-only edit. Widget tests exercise 320 x 640 at 160% text,
  high contrast and reduced motion. These do not certify all rendered states.
- Repeat at 320 x 640 and 360 x 740 with a fresh learner. Remeasure Browse
  lessons, AI notes and lesson close. Check keyboard focus, screen reader,
  gradients, high contrast, enlarged text and error recovery end to end.
- At 768 x 1024 and 1280 x 800, navigation bounds matched the viewport after
  reload but screenshots did not consistently match those bounds. Verify
  actual painting on independent tablet and desktop displays before sign-off.
- Validate Android system insets, navigation modes, TalkBack and performance
  on physical hardware. Android SDK unavailable locally. Windows staging did
  not produce an executable, so packaged offline startup remains unverified.
- No release gates changed. CI, signed packages and Play readiness remain open.