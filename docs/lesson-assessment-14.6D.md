# Science lesson assessment: 14.6D

**14.6D baseline.** The [138-lesson worksheet](lesson-assessment-14.6D.csv) and original findings below describe the catalog before refinement. They are not a learner trial or a certification of scientific accuracy.

## 14.6D+ follow-up

Eight lessons now introduce the identified terms before use. The 139 arithmetic-only explanations were rewritten; the same screen now flags zero. The charging and standing-wave examples also explain how to choose the relationship. Six new exam items replace the three off-scope pairs below, with separate review IDs. Coaching and study plans use the lesson objectives when the original case is excluded. These changes address the identified findings, not a manual sign-off on every item.

### Learner walkthrough (not yet conducted)

After the relevant lesson, ask the learner to explain the idea in their own words and solve a new example without hints. Show only the prompt column. Record the first explanation, any requested help and the first point of confusion without recording names. Then offer a single cue and note whether the learner can explain the correction.

| Prompt | Evidence for facilitator |
|---|---|
| Blood travels from the heart to the lungs. Is the vessel an artery or a vein? What decides? | Artery: direction away from the heart, not oxygen content. |
| Rain enters soil and stays there overnight. Has it left the drainage basin? | No. Infiltration moves water into soil storage, not across the outlet. |
| A 4 m string fixed at both ends has one loop. Waves travel at 48 m/s. Find the frequency and predict the effect of two loops. | One loop spans half a wavelength, so 48 m/s divided by 8 m gives 6 Hz. Two loops at the same speed give 12 Hz. |
| An ideal gas in a sealed cylinder doubles in volume at constant temperature. Initial absolute pressure is 160 kPa. What changes if the volume instead stays fixed and kelvin temperature doubles? | At fixed temperature, PV is constant, giving 80 kPa. At fixed volume, P/T is constant, giving 320 kPa from the original state. |
| Equal volumes containing 0.004 M M²⁺ and 0.020 M X⁻ separately mix. Volumes add and other ions do not react. For MX₂ with Ksp = 4 × 10⁻⁷, is precipitation favored? | Both concentrations halve before substitution. Qsp = 0.002 × (0.010)² = 2 × 10⁻⁷, below Ksp. No precipitation is favored. |
| Which observation would you use to investigate extra gravity in a galaxy: outer orbital speeds or distant supernova brightness? Why? | Outer speeds test the mass needed to maintain orbits. Distant supernova measurements instead trace expansion history. |

Record **independent** only for a correct result with a sound reason, **prompted** for success after a cue, and **revisit** for unresolved reasoning or a correct guess. Review recurring errors by lesson and retest with different numbers or examples. Keep this separate from in-app mastery, XP and saved records.

## Coverage

| Subject | Lessons | Question entries | Card checks | Typed numeric items | Arithmetic-only explanations |
|---|---:|---:|---:|---:|---:|
| Chemistry | 33 | 596 | 71 | 51 | 0 |
| Biology | 33 | 541 | 39 | 0 | 0 |
| Physics | 41 | 681 | 82 | 260 | 136 |
| Earth & Space | 31 | 548 | 62 | 23 | 3 |
| Total | 138 | 2366 | 254 | 334 | 139 |

Screened the active catalog by lesson, using the question pools in `tool/lesson_scope.dart` (guided, practice, mastery, daily, speed and active exam cards). Entries are not necessarily unique. Card checks are additional and ungraded. The opening prediction is intentionally before teaching; it is not a failure. Compared checks against cards up to that point, and guided items against earlier examples, without assuming a later summary or optional hint was read. Checked selected flags against source text. The screen does not establish that every explanation, distractor, image or key is valid.

For the arithmetic screen, count only NumericItem explanations matching `^[\d\s.,()×÷+*/^−=-]+$`. This flags 26 guided, 43 practice and 70 mastery entries across 37 lessons. Not a failure count: simple subtraction may need little more, while an explanation containing letters can still be inadequate. Biology uses choices even for some calculations. No exact trimmed, case-insensitive mastery prompt repeats from practice or guided work were found within a lesson. This does not exclude near-duplicates.

## Priority findings

### 1. Assess only the stated skill

- **Which Salt Precipitates First?** The objectives cover solubility, common ions and precipitation thresholds. Both active exam questions instead measure other skills: colorimeter calibration and paper chromatography. The case discusses calibration but does not teach chromatography. Move the case and both items to a separate analytical methods context, including its coaching skill. Replace them with comparing Qsp to Ksp after dilution and choosing the concentration interval where only one solid precipitates. Preserve retired question IDs separately. See [objectives](../lib/features/science/data/chemistry_upper.dart#L347) and [exam](../lib/features/science/data/chemistry_extensions.dart#L722).
- **Travelling & Standing Waves.** Both exam items use air columns. The case explains one closed end, but the objective names string harmonics. Keep the comparison as optional enrichment only; assess a string with fixed ends and identify one versus two loops. Explain that the fundamental is the lowest frequency (one loop here). Do not imply all resonators obey the same boundary conditions. See [case](../lib/features/science/data/physics_extensions.dart#L447) and [guided question](../lib/features/science/data/physics_waves_heat.dart#L274).
- **Testing Expansion and Hidden Mass.** The redshift and relic radiation questions are related to cosmology, but a learner can answer both without using the nearby Hubble relation or distinguishing evidence for dark matter from accelerated expansion. Replace the pair with a nearby speed estimate and a comparison of rotation/lensing evidence with distant supernova observations. Keep early-universe model comparison in the origins unit. See [exam](../lib/features/science/data/earth_extensions.dart#L797).

### 2. Teach the distinction before naming it in a question

| Lesson | Evidence | Smallest useful revision |
|---|---|---|
| [Double Circulation](../lib/features/science/data/biology_systems.dart#L260) | First check asks why a pulmonary vein is a vein. The lung route appears on card two. | Before the check: arteries carry blood away from the heart; veins return it. A pulmonary vein brings oxygen-rich blood from a lung to the left atrium. Direction, not oxygen content, determines the name. |
| [Kidney Function](../lib/features/science/data/biology_systems.dart#L370) | The process is described, but the first check calls the fluid filtrate. | Name the filtered fluid in the capsule. Trace glucose from filtrate back into blood to distinguish filtrate from urine. |
| [Speciation](../lib/features/science/data/biology_ecology.dart#L163) | The example names prezygotic isolation. The guided answer requires postzygotic. | Pair the labels before the question: different mating seasons can prevent a zygote forming; sterile hybrid offspring show a barrier after formation. |
| [Water balance](../lib/features/science/data/earth_one.dart#L999) | Card two asks whether infiltration leaves the basin. Card three defines it. | Define infiltration as water entering soil before the check. Contrast storage inside the basin with streamflow across its boundary. |
| [Rock textures](../lib/features/science/data/earth_one.dart#L483) | The process is explained but the guided response requires the class name. | Label sandstone as sedimentary and quartzite as metamorphic in the existing sequence. Ask the learner to transfer that distinction to marble. |
| [Ideal gases](../lib/features/science/data/physics_waves_heat.dart#L625) | The worked example holds volume fixed. Guided work switches to an isothermal expansion; the first hint supplies the meaning. | Define isothermal as constant temperature. Contrast fixed volume with fixed temperature before asking which quantities cancel. |
| [Precipitation](../lib/features/science/data/chemistry_upper.dart#L398) | Guided work introduces additive volumes and spectator counterions together. | Say the volumes add and the other ions do not react in this model. Explain why doubling the total volume halves each starting concentration before squaring the anion concentration. |

### 3. Make feedback useful after a mistake

The [reader](../lib/features/science/presentation/science_lesson_player.dart#L1239) displays the authored explanation. Numbering steps cannot recover missing reasoning. Start with guided and mastery items requiring model selection, a sign convention, ratios or a unit conversion. Do not pad simple recall questions.

- [Charging current](../lib/features/science/data/physics_electromagnetism.dart#L455): `6/3.` should explain that an initially uncharged ideal capacitor has zero voltage at the instant charging begins. The full 6 V is across the 3 ohm resistor, so initial current is 6 V / 3 ohms = 2 A. As capacitor voltage rises, current falls. Do not apply the initial value to the whole charge cycle.
- **Standing waves:** a 3 m fixed string in its lowest mode fits half a wavelength. A full wavelength is 6 m, so 60 m/s divided by 6 m gives 10 Hz. A second loop doubles the frequency at the same speed and length. This bridges the worked second harmonic to the guided first harmonic.
- **Slab geometry:** before `(95 - 20)/(130 - 30)`, explain that the angle is measured from horizontal. Divide the change in depth by the horizontal separation, not the final depth by final position. Both lengths are in km; the ratio 0.75 has no unit.

## Preserve scientific precision

Retain the density lesson's fully submerged, insoluble condition for displacement. For floating, compare average object density with the actual fluid; the 1 g/mL water value is approximate. Preserve absolute pressure and kelvins in gas-law ratios, the system's sign convention in thermodynamics, and the nearby expansion-flow qualification in astronomy. The existing density and galaxy examples show useful unit cancellation. The 13 existing academic-depth checks passed; they cover selected calculations, not every scientific claim.

## Acceptance criteria

1. For every scored item, name the objective and the earlier explanation or example supporting its decisive step. If neither exists, teach that step or move the item. Do not count its own correction as prior teaching.
2. For quick checks, use only previously explained terms or define new words in the prompt. Keep the opening guess ungraded.
3. For challenging calculations, require a reason for the relationship, substitution with units, and an interpreted answer. Verify the key independently and preserve assumptions, signs and precision.
4. In a learner walkthrough, ask for an explanation in the learner's own words and a fresh, same-scope example without hints. Record where they need help. Passing automated tests is not evidence of comprehension.