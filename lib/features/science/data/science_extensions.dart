import '../domain/science_extension.dart';
import '../domain/science_lesson.dart';
import 'biology_extensions.dart';
import 'chemistry_extensions.dart';
import 'earth_extensions.dart';
import 'physics_extensions.dart';

const scienceExtensions = <String, ScienceExtension>{
  ...chemistryExtensions,
  ...biologyExtensions,
  ...physicsExtensions,
  ...earthExtensions,
};

const independentCaseTopics = {
  'chem3.solubility.thresholds': 'Analytical separation and calibration',
  'physics2.waves.standing': 'Air column resonances',
  'earth4.cosmos.galaxies': 'Early universe model comparison',
  'chem1.atomic.isotopes': 'Radioactive decay calculations',
  'chem1.electronic.orbitals': 'Atomic spectra history',
  'bio1.movement.bones': 'Bone remodeling rates',
  'bio1.movement.joints': 'Contact pressure calculations',
  'bio1.movement.muscles': 'Motor unit recruitment',
  'bio3.inheritance.dna': 'Energy stored in seed nutrients',
  'physics2.fluids.statics': 'Hydraulic machinery',
  'physics2.thermal.laws': 'Refrigerator performance',
  'physics4.modern.relativity': 'Stellar spectral shifts',
  'physics4.modern.atom': 'Quark composition',
  'earth2.time.dating': 'Coastal uplift rates',
  'earth3.air.winds': 'Wind turbine energy storage',
  'earth3.climate.evidence': 'Emissions policy and accounting',
  'earth4.solar.geometry': 'Exoplanet transits and orbital periods',
  'earth4.tools.spectra': 'Exoplanet transit depth',
};

ScienceExtension? lessonCase(String id) =>
    independentCaseTopics.containsKey(id) ? null : scienceExtensions[id];

String lessonSkill(ScienceLesson lesson) =>
  lessonCase(lesson.id)?.skill ?? lesson.goals.join(' ');
