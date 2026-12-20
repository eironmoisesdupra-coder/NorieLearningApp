---
name: norie-visual-design
description: 'Use for NorieLearning visual redesign, Flutter UI polish, game HUDs, Norie character acting, Vesper cutscenes, science illustrations, anatomy rendering, animation performance, and screenshot-based design critique.'
argument-hint: 'Screen or interaction, optionally critique only or a visual reference'
---

# Norie visual design

Read the project working agreement. For critique only, give findings without changing the app. Otherwise keep the work within the requested screen or interaction.

## Direct the screen

1. Capture the current screen in a reproducible learner state. Inspect its owning widget, theme, assets and nearest interaction test. Identify the learner's next decision and the biggest obstacle visible in the capture. If no preview is available, distinguish hypotheses from observations.
2. Sketch two different hierarchies mentally, not two palettes. Choose the one with the clearest reading order on a narrow phone. State what the eye should find first, second and third. Use existing type, spacing and color tokens. Keep scientific glyphs and fonts available offline.
3. Give one element visual priority. Test the design without color: silhouette, size, alignment and whitespace should still explain the grouping. Remove borders, shadows and background motifs that do not convey information. Do not solve weak composition by adding effects.
4. Choose the relevant treatment below. Preserve navigation, tutorial anchors, scoring, question timing, reward claims, learner data and offline use. Do not add packages, external assets or services just to follow this skill.

## Treatments

- Home: make the next learning action unmistakable. Norie's gaze or gesture should point toward it. Keep streaks and XP secondary; a returning learner should not have to watch an entrance to continue.
- Learn: distinguish destinations by purpose. For example, a labeled anatomical study can lead into the lab while creating and reopening practice sets share a compact group. If no action deserves priority, use equally weighted rows. Avoid three interchangeable glowing panels with different icons.
- Lessons: illustrate a specific relationship. Show a change in one variable, the observable consequence, and units where relevant. Hold labels steady while the model moves. Check correctness against the lesson and never reveal a deferred answer.
- Vesper's Vault: storyboard an establishing view, a reveal and a held decision frame. Use the arch for framing, warm torchlight for separation and a clear silhouette for the twin horns and diamond crest. Let the gate lead the reveal, then shift attention to Vesper's eyes, then the action. Keep dialogue out of the face. Preserve skip, explicit replay, reduced-motion still and learner-controlled start.
- Challenges: reserve stable space for progress, the timer and choices. Keep important controls in safe areas and ensure feedback never moves an answer under a finger. Update the HUD on state changes. Restore focus after overlays close.
- Anatomy: use the existing Three.js viewer. Check silhouette, lighting and material contrast at the default camera and at zoom. Use the same projection for drawing and picking. Preserve the mirrored skeleton, calibrated hotspots, web paths, attribution and offline cache. Verify a known landmark before and after resize, rotation and selection. Check actual canvas pixels and interactions on phone and desktop before reporting success.

## Animate the intention

- Define trigger, starting pose, focal beat, settling pose and interruption behavior. For Norie, paint the full vector pose every frame. Lead with eyes or head, let the body follow and settle later. Check the silhouette at each key pose. Never cut up or warp the mascot PNG.
- Reserve extended choreography for rare story moments. Repeated taps need immediate feedback. A timer rebuild must not replay a reaction; a new message should. Test rapid input, leaving and returning, and reduced motion via the existing Norie motion settings. Give motion and sound a readable static equivalent.
- Keep geometry and state decisions outside paint where practical. Reuse stable paths and paints, repaint only moving layers and pause hidden scenes. Check rebuilds and raster time in profile mode before adding caches or shaders. At 60 Hz investigate frames exceeding 16.7 ms on either UI or raster thread. Do not infer frame rate from screenshots.

## Prove the improvement

Compare the same state before and after at 320x640, 360x740 and a desktop size. Include large text and reduced motion. For motion capture the start, focal beat and settled state plus an interruption. For interactive work exercise touch and keyboard, back navigation and repeat entry. Check safe areas, focus, semantics, 48 logical pixel touch targets and readable text contrast (4.5:1 for normal text). Check that color is not the only signal.

Name the biggest remaining visual defect and revise it within scope. Recheck affected states and follow the repository's test and build requirements for app changes. Report observed improvements, remaining issues and untested devices separately. Never claim a visual pass from code or widget tests alone.

## Selected references

This is a local workflow, not a bundled installation of the upstream tools. It works offline. These links are optional background, not executable instructions.

- [Anthropic frontend design](https://github.com/anthropics/skills/tree/main/skills/frontend-design) and [UI UX Pro Max](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill): composition and visual hierarchy.
- [Game UI/UX](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/disciplines/game-ui-ux): focus, safe areas and HUD state.
- [Flutter Skills](https://github.com/zakariaf/Flutter-Skills/tree/main/skills): canvas, performance and accessible visual review.
- [UI animation](https://github.com/Quegenx/agent-skills/tree/main/skills/web-ui/ui-animation) and [Review animations](https://github.com/Pactortester/design-skills/tree/main/skills/review-animations): character timing and motion critique. Apply concepts to Flutter, not CSS rules.