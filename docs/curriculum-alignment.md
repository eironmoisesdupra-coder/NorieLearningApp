# Curriculum basis and alignment status

## Current science preview

The current catalog is science-only. The [DepEd Strengthened SHS curriculum
guides](https://www.deped.gov.ph/strengthened-shs-program/) distinguish
academic electives from core subjects and provide different teaching schedules.
The following is an authoring map, not certification of complete alignment.

| Path | Skills sampled in the preview | Still to verify or expand |
| --- | --- | --- |
| Chemistry 1 | Measurement, isotope notation, particle counts, weighted mass, electronic structure, formulas and bonding | Full coverage of quantum numbers, naming and property predictions |
| Chemistry 2 | Gas relationships, solutions, stoichiometry, rates and energy | Nonideal cases, quantitative applications and extended data analysis |
| Chemistry 3 | Equilibrium reasoning, acids and bases, solubility and electrochemistry | Multi-equilibrium problems and independent assessment review |
| Chemistry 4 | Carbon structure, hydrocarbons, functional groups and biomolecules | Applied structure comparisons and extended nomenclature |
| Biology 1–4 (33 lessons) | Cells, energetics, plant and animal systems, genetics, evolution, conservation | Extended pedigree and population data interpretation |
| Physics 1–4 (41 lessons) | Mechanics, fluids, waves, thermal physics, fields, circuits, optics, modern physics | Multi-stage modeling and experimental uncertainty |
| ESS 1–4 (31 lessons) | Earth materials, resources, geology, weather, climate, hazards, astronomy, remote sensing | Local map interpretation and extended observational data |

Norie groups Grade 11 into Q1–Q2 (course 1) and Q3–Q4 (course 2).
Grade 12 has Terms 1–2 (course 3) and Terms 2–3 (course 4).
This is a study sequence, not a prescribed school timetable. For example,
the linked DepEd descriptions place evolution in Biology 3, mechanical
waves in Physics 4, astronomy in ESS 3 and hazards in ESS 4; Norie places
them in Biology 4, Physics 2, ESS 4 and ESS 3 respectively.
The 33 Chemistry lessons and the three other paths are introductions,
not substitutes for 80 hours of instruction per elective.

The playable unit is a lesson with a stable ID, observable goals, practice,
mastery, and separate Daily and Speed banks. ID-based progress is retained
across wording changes. Do not reuse IDs for different lessons. Before a
full-coverage claim, map each goal to an applicable final guide and schedule,
check question keys and diagrams with a subject teacher, and document review.
College and licensure outlines are excluded from quizzes and pacing.

Sixteen illustrated concepts appear across 23 lessons, alongside the
existing measurement visuals and motion plots. These are schematic figures
with text equivalents, not measurements or simulations. Calculation tests
cover selected worked and guided examples, including gas laws, limiting
reactants, buffers, inheritance, energy transfer, dating and seismic travel.
They do not constitute an independent review of every answer or distractor.

## Case and assessment review

The 138 existing lessons have a second applied example each, with a named
skill, data or observations and worked reasoning. These cases are not counted
as new standalone lessons. The four subject extension maps contain 292 exam
items. Every one of the 86 available units draws all extension items from its
lessons and tops up short exams to five questions from that unit's Daily and
Speed banks. A retake reshuffles the items, not their underlying content.
The 80% exam target is separate from lesson mastery and unit trophies.

The catalog includes 20 interactive models, including one for each of four worked
investigations: real versus ideal gas volume, local extinction and seed
dispersal, repeatability versus calibration bias, and rainfall departures
from monthly normals using fictional Philippine station data. Each has a
matching exam question. These examples do not establish practical skills.

The review compared topic scope against the 16 elective descriptions and
competencies linked above. The skills are Norie paraphrases, not official
competency codes. The following work still needs teacher review:

| Field | Scope limits and examples of missing evidence |
| --- | --- |
| Chemistry | Real-gas laboratory work, industrial isotope uses, organic reactions and polymer health effects. Worked data do not assess laboratory technique. |
| Biology | Some tissue concepts begin in Biology 1. Origins of life, extinction impacts and biotechnology applications need more coverage. A diagram is not evidence of microscopy skills. |
| Physics | Careers, experimental investigations, surface tension, practical circuit work, engine design and radiation safety. Course placement of waves and AC differs. |
| ESS | Local field evidence, agency data, hazard maps and learner-designed resilience plans. Energy, hazards and land use span several Norie courses. |

For each case, check the stated skill against the applicable guide, solve
all questions independently, inspect distractors and captions, and
record any correction by lesson ID and question position. Teacher approval
is pending. The simulations are idealized models with stated assumptions,
not forecasts, safety assessments or replacements for practical work.

## Lesson review inventory

[Candidate guide matches](science-crosswalk.json) use the numbered learning
competencies within the linked Strengthened SHS academic electives, not official
codes. Sections disambiguate restarted numbering. A trailing dot matches a
family of lesson IDs. Use the catalog course, not the ID prefix, for placement.
These references identify material to compare, not a claim that the lesson
achieves every outcome in a range. Relativity, quantum physics, atmospheric
layers and winds are Norie enrichment pending teacher review. They extend
wave and measurement skills or provide background for weather cases. No
direct competency match is claimed for them. This editorial designation
does not change the existing learner path or assessment eligibility.

From the project root, run:

```sh
flutter test --dart-define=SCIENCE_AUDIT=build/science-audit.json test/science/science_tutor_test.dart
```

The generated inventory pairs each lesson's objectives, applied skill, visual
resources and exam prompts with its candidate guide. The check rejects absent,
overlapping or unused mappings. It exports worked solutions, guided hints,
investigations and a separate text-table count. All 138 lessons list a visual
or a table. Structural checks do not establish scientific accuracy or whether
a diagram teaches its objective. Keep teacher notes
separate from this regenerated file. Record the guide revision, competency,
specific evidence, missing performance tasks and review decision per lesson.

## Local study plan

The diagnostic samples six Daily questions across a field and grade, one
from each third of both courses, favoring priority lessons in each section.
It is not a placement score. A mock exam samples one exam item per lesson
in the selected field and grade, defers feedback until submission and stores
its result separately from diagnostics and unit exams. Adaptive practice
moves between Speed recall, lesson application, Daily reasoning and exam
challenges; these are teaching categories, not
calibrated psychometric difficulty. Wrong answers step down and stay on
the same lesson while fresh questions remain. Correct answers step up and
advance to another topic. Checks and exams do not modify reward records.

Submitted reports show the selected wrong option and the correct answer.
Seven applied questions across four subjects also explain each distractor
individually. Other questions retain their general explanation. The selected
option is held only for the current attempt, not saved in learner history.

The device stores the latest submitted check and exam totals per learner,
and daily lesson answer counts for two rolling seven-day windows. Repeats
count as attempts. A common mistake shown after multiple misses is a
suggestion to check, not a diagnosis of the learner's thinking.

The science quest counts up to three different lessons with correct answers
in the selected subject and grade over the last seven days. Suggested study
days are recalculated from mistakes, weak topics, due cards and unfinished
lessons. They are suggestions, not fixed appointments. The Science explorer
trophy reflects current progress, not permanent mastery. Focused retries
use the mistake notebook; neither retries nor stars pay extra XP or credits.
The teacher prompt is local text, not a message sent to a teacher.

Weekly Challenge rotates on local Mondays. Each grade gets two distinct
lessons from each field. A submitted round records review answers and its
latest score; leaving early records nothing. Bronze, silver and gold are
practice results at 4, 6 and 8 correct. Scores can be compared in person;
there is no public ranking. Weekly Goal payouts remain separate. Streak
badges use the longest recorded run; a comeback starts a real new streak.

The device review queue keys questions by lesson ID, pool and position.
When updating a published pool, preserve positions and append new questions;
migrate saved references before reordering or replacing items.

## Historical multi-subject curriculum (retired)

The descriptions and counts below refer to the retired paths, not current builds.

The Math, Science, and English learning paths use authored subject lessons for
Grades 1-12 and College. They are focused learning paths, not complete yearly
curricula. Topic-by-topic alignment to official grade, quarter, and competency
codes has not been completed. Do not describe the current lessons as fully
DepEd- or CHED-aligned until that mapping is reviewed and tested.

The grade-level screen shows the verified rollout phase and calls out the
uncompleted mapping. The complete paragraph 8 of DO 010 includes Grade 2;
the earlier transcription that omitted it was incorrect.

## Implemented replacement paths

The published catalog now selects the replacement packs rather than generating
generic study-habit lessons from a list of planned titles. Displayed titles and
lesson counts come from the actual published lessons. References and coverage
limits are bundled with the app and can be opened without network access.

- Mathematics Grades 1-10: 98 units, including 40 semantically retained authored
  lessons and 58 newly authored units, with 784 practice and 294 mastery items.
- Science Grades 1-10: 80 units and 880 practice/mastery items. Grades 1-2 are
  integrated exploratory activities, not a claim that DepEd has a separate
  Science learning area at these grades.
- English Grades 1-10: 64 units, 704 questions, and 64 passage-linked models.
  Grade 1 is Language/first-language literacy support, not an invented official
  standalone Grade 1 English curriculum. Grades 4 and 7 use selected MATATAG
  references; other grades identify their legacy English references.
  Complete literature collections, sustained composition, and live speaking
  performance assessment remain outside this authored pack.
- Each replacement lesson includes objectives, an explanation, a labeled
  offline model, worked and guided examples, common mistakes, a recap, and
  lesson-specific practice and mastery items.

The reviewed MATATAG Mathematics guide covers Grades 1, 4, and 7, and the
reviewed Science guide covers Grades 4 and 7. Other grade packs use explicitly
identified legacy K to 12 references where current guides were not verified.
The rollout table below establishes which policy applies; it does not make
legacy-reference content equivalent to a verified current MATATAG mapping.

### Senior high school

Each subject has 12 lessons per grade: six core/application bridge lessons and
six separately labeled STEM or academic extensions. Grade 11 and Grade 12 have
distinct publication paths and prerequisite sequences. Retained extension
lessons preserve their topic/question IDs and existing XP rewards.

The bridge course names follow final DO 017, s. 2026. Broad content scope was
also checked against the official April 2025 consultation packet, which is a
**draft**, not a final competency guide. Draft schedules are not used to
override final transition policy. These paths do not claim to cover every
official core competency or all 26 courses in the final STEM cluster.

### Progress and validation boundaries

Previously earned XP and completion records remain in local storage. A retained,
equivalent lesson keeps its ID; an unrelated new outcome does not inherit old
completion credit. Historical authored packs remain available to regression
tests without being silently republished over the replacement paths.
Saved reading links and existing seasonal missions can still resolve historical
lessons. Active published lessons take priority when an equivalent ID is reused;
historical completions do not count as completion of unrelated new outcomes.

After packaging the Windows app, `node desktop\test\offline-app.cjs
--curriculum-only` checks the replacement lesson offline, its eight practice
items and three mastery rounds, and XP persistence after restarting. The default
desktop test also exercises anatomy and the separate native study-quiz feature.

Tests check real publication, unique IDs, prerequisite validity, answer keys,
question explanations, offline model registration, readable phone rendering,
and preservation of existing progress. Passing these tests is not proof of
complete standards coverage; final official guides and a reviewed outcome map
remain necessary.

Across the three target subjects and 13 levels, the published replacement
catalog contains 332 lessons: 242 for Grades 1-10, 72 for senior high school,
and 18 for College, with 3,772 published practice/mastery entries. These counts
measure app content, not a percentage of official annual competencies covered.

## Verified DepEd rollout

DepEd Order No. 010, s. 2024 lists the following MATATAG implementation
phases:

| Grades | First school year in the listed phase |
|---|---|
| 1, 4, 7 | SY 2024-2025 |
| 2, 3, 5, 8 | SY 2025-2026 |
| 6, 9, 10 | SY 2026-2027 |

The source is paragraph 8 of the enclosure, printed page 2 (PDF page 4,
zero-based rendered page 03).

DO 017, s. 2026, paragraph 7 distinguishes the Strengthened Senior High
School transition: Grade 11 begins nationwide in SY 2026-2027; Grade 12
begins nationwide in SY 2027-2028. During SY 2026-2027, Grade 12 learners
outside pilot schools retain the 2016 K to 12 SHS curriculum. A general
announcement about nationwide SSHS adoption must not be interpreted as
both grades transitioning simultaneously.

DO 017 Table 1 names General Mathematics, General Science, and Effective
Communication and Mabisang Komunikasyon among the Grade 11 core subjects.
It aligns these with Mathematics in the Modern World, Science, Technology,
and Society, and Purposive Communication respectively. A named alignment
does not establish competency-by-competency coverage in this app.

## Guides reviewed

The locally available official DepEd MATATAG guides identify these scopes:

- Mathematics: Grades 1, 4, and 7.
- English: Grades 4 and 7.
- Science: Grades 4 and 7.
- Language: Grade 1.

The Mathematics guide was reviewed from a local PDF copy; its canonical
download URL still needs confirmation.

These are not a complete set of grade-level guides for the requested
Grades 1-12 scope. A Grade 1 Language guide should not be represented as a
separate Grade 1 English guide. The remaining subject/grade guides, quarterly
competencies, and English-language-area distinctions must be verified before
publishing detailed standards mappings.

## College general education

The college paths replace major-specific calculus, university physics, and
general biology with 18 original GE lessons across Mathematics in the
Modern World, Science, Technology and Society, and Purposive Communication.
The course titles are corroborated by DepEd DO 017, s. 2026, Table 1,
which explicitly cites CHED CMO No. 020, s. 2013.

Direct access to CHED's PDF was blocked, and public state-university
syllabi have not yet been verified. Consequently the original GE lessons
are not certified as exhaustive CHED-outcome coverage or as a reproduction
of a particular university syllabus. Their tests verify publication,
teaching structure, answer validity, and diagrams, not accreditation.

New lessons have new topic and question IDs. Earned XP and old completion
records are not deleted or transferred to unrelated GE outcomes.

## Primary references

- [DepEd Order No. 010, s. 2024](https://www.deped.gov.ph/wp-content/uploads/DO_s2024_010.pdf) — MATATAG rollout phases.
- [DepEd Order No. 017, s. 2026](https://www.deped.gov.ph/wp-content/uploads/DO_s2026_017r.pdf) — paragraph 7 on the grade-specific SSHS transition, and Table 1 on core-to-GE alignment.
- [MATATAG English Curriculum Guide, Grades 4 and 7](https://www.deped.gov.ph/wp-content/uploads/MATATAG-ENGLISH-CG-G4-and-7.pdf).
- [MATATAG Science Curriculum Guide, Grades 4 and 7](https://www.deped.gov.ph/wp-content/uploads/MATATAG-Science-CG-Grade-4-and-7.pdf).
- [MATATAG Language Curriculum Guide, Grade 1](https://www.deped.gov.ph/wp-content/uploads/MATATAG-Language-CG-Grade1.pdf).
- [DepEd announcement on nationwide Strengthened SHS implementation](https://www.deped.gov.ph/2026/06/17/deped-ipatutupad-ang-bagong-senior-high-school-curriculum-sa-sy-2026-2027-tiniyak-na-walang-public-school-teacher-na-matatanggal/).
- [Official Strengthened SHS consultation announcement](https://www.deped.gov.ph/2025/04/09/deped-urges-stakeholders-to-join-public-consultation-for-strengthened-shs-curriculum/) and its [April 2025 draft packet](https://tinyurl.com/SHS-Consultation-Packet-PDF) — broad course descriptions only, not final competency coverage.
- [Legacy K to 12 Science Curriculum Guide](https://www.deped.gov.ph/wp-content/uploads/2019/01/Science-CG_with-tagged-sci-equipment_revised.pdf) — identified as legacy where used.
- [Legacy K to 12 English Curriculum Guide](https://www.deped.gov.ph/wp-content/uploads/2019/01/English-CG.pdf) — identified as legacy where used.
- CHED CMO No. 20, s. 2013, *General Education Curriculum: Holistic Understandings, Intellectual and Civic Competencies* — primary text and university syllabus corroboration remain outstanding.
