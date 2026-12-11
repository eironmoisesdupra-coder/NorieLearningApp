import 'anatomy_atlas_quiz_policy.dart';
import 'anatomy_models.dart';

/// A short definition and fun fact for each body system, shown on every atlas
/// quiz item as a clue.
///
/// These are authored, system-level statements. They are deliberately NOT
/// derived from a part's name: part-specific facts must come from the reviewed
/// hint library (see anatomy_hint_library.dart), never from name matching.
class AnatomySystemClue {
  const AnatomySystemClue(this.system, this.definition, this.funFact);

  final AnatomySystemId system;
  final String definition;
  final String funFact;

  static const _clues = <AnatomySystemId, AnatomySystemClue>{
    AnatomySystemId.skeletal: AnatomySystemClue(
        AnatomySystemId.skeletal,
        'Bones form the body’s framework: they support it, protect organs and anchor muscles.',
        'An adult skeleton usually has 206 bones, and bone marrow makes new blood cells.'),
    AnatomySystemId.articular: AnatomySystemClue(
        AnatomySystemId.articular,
        'Joints connect bones, and ligaments are tough bands that hold joints steady.',
        'Synovial fluid lubricates moving joints so cartilage surfaces glide with little friction.'),
    AnatomySystemId.muscular: AnatomySystemClue(
        AnatomySystemId.muscular,
        'Skeletal muscles move the body by contracting and pulling on bones through tendons.',
        'Muscles can only pull, never push, so they work in opposing pairs.'),
    AnatomySystemId.cardiovascular: AnatomySystemClue(
        AnatomySystemId.cardiovascular,
        'The heart is a four-chambered muscular pump that moves blood around the body.',
        'The heart beats roughly 100,000 times a day.'),
    AnatomySystemId.arterial: AnatomySystemClue(
        AnatomySystemId.arterial,
        'Arteries carry blood away from the heart under high pressure.',
        'The aorta is the body’s largest artery.'),
    AnatomySystemId.venous: AnatomySystemClue(
        AnatomySystemId.venous,
        'Veins return blood to the heart.',
        'Many limb veins have one-way valves that stop blood flowing backwards.'),
    AnatomySystemId.nervous: AnatomySystemClue(
        AnatomySystemId.nervous,
        'The brain, spinal cord and nerves carry signals that sense, control and coordinate the body.',
        'Signals in large myelinated nerve fibres can travel faster than 100 metres per second.'),
    AnatomySystemId.lymphatic: AnatomySystemClue(
        AnatomySystemId.lymphatic,
        'The lymphatic system drains excess tissue fluid and helps the body fight infection.',
        'Lymph has no pump of its own; nearby muscle movement pushes it along.'),
    AnatomySystemId.respiratory: AnatomySystemClue(
        AnatomySystemId.respiratory,
        'The airways and lungs bring in oxygen and remove carbon dioxide.',
        'Gas exchange happens in hundreds of millions of tiny air sacs called alveoli.'),
    AnatomySystemId.digestive: AnatomySystemClue(
        AnatomySystemId.digestive,
        'The digestive tract breaks food down and absorbs nutrients into the blood.',
        'Folds and villi give the small intestine a huge surface for absorbing nutrients.'),
    AnatomySystemId.urinary: AnatomySystemClue(
        AnatomySystemId.urinary,
        'The kidneys filter blood and make urine, which the bladder stores.',
        'Each kidney has about a million tiny filtering units called nephrons.'),
    AnatomySystemId.reproductive: AnatomySystemClue(
        AnatomySystemId.reproductive,
        'Reproductive organs make sex cells and hormones and, in females, support pregnancy.',
        'The ovaries and testes are also endocrine glands that release sex hormones.'),
    AnatomySystemId.endocrine: AnatomySystemClue(
        AnatomySystemId.endocrine,
        'Endocrine glands release hormones that travel in the blood to control body functions.',
        'Endocrine glands have no ducts: their hormones go straight into the bloodstream.'),
    AnatomySystemId.integumentary: AnatomySystemClue(
        AnatomySystemId.integumentary,
        'The skin protects the body, helps control temperature and senses touch.',
        'Skin is the body’s largest organ.'),
    AnatomySystemId.sensory: AnatomySystemClue(
        AnatomySystemId.sensory,
        'Sense organs such as the eye and ear turn light, sound and balance into nerve signals.',
        'The stapes, in the middle ear, is the smallest bone in the body.'),
  };

  static AnatomySystemClue? forSystem(AnatomySystemId id) => _clues[id];

  /// The clue for a quiz item, or null when a system clue would give the
  /// answer away (system-membership questions).
  static AnatomySystemClue? forQuestion(AtlasQuizQuestion question) {
    if (question.kind != AtlasQuestionKind.identify) return null;
    for (final system in AnatomySystemId.values) {
      if (question.target.systems.contains(system.name)) return _clues[system];
    }
    return null;
  }
}
