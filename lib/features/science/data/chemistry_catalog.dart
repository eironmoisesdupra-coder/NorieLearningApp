import '../domain/science_lesson.dart';
import 'chemistry1_measurement.dart';

/// Chemistry courses by level, following the SSHS Chemistry 1–4 outline
/// Ronaldo chose as the lesson basis (see the project plan doc).
class ChemistryCatalog {
  ChemistryCatalog._();

  static const grade11 = [
    ScienceCourse('Chemistry 1', 'Foundations, atoms & bonding', [
      ScienceUnit(Chemistry1Measurement.unitTitle,
          'Density, accuracy, notation, significant figures, conversions',
          lessons: Chemistry1Measurement.lessons),
      ScienceUnit('Atomic Structure & Isotopes',
          'Protons, neutrons, electrons, mass number, isotopes'),
      ScienceUnit('Electronic Structure of Atoms',
          'Orbitals, quantum numbers, configurations, periodic trends'),
      ScienceUnit('Chemical Formulas & Nomenclature',
          'Percent composition and IUPAC names'),
      ScienceUnit('Chemical Bonding & Properties',
          'Ionic, covalent and metallic bonds; polarity'),
    ]),
    ScienceCourse('Chemistry 2', 'Gases, solutions & reactions', [
      ScienceUnit('Gases', 'Kinetic theory, gas laws, ideal gas, Dalton’s law'),
      ScienceUnit('Liquids & Solutions',
          'Intermolecular forces, concentration, colligative properties'),
      ScienceUnit('Chemical Reactions & Stoichiometry',
          'Balancing, moles, limiting reagents, yield'),
      ScienceUnit('Chemical Kinetics', 'Collision theory and rate laws'),
      ScienceUnit(
          'Chemical Thermodynamics', 'Enthalpy, entropy and Gibbs free energy'),
    ]),
  ];

  static const grade12 = [
    ScienceCourse('Chemistry 3', 'Equilibria & electrochemistry', [
      ScienceUnit('Chemical Equilibrium', 'K, Q and Le Chatelier’s principle'),
      ScienceUnit('Acid–Base Equilibria', 'pH, Ka and Kb, buffers, titration'),
      ScienceUnit('Solubility Equilibria & Separation',
          'Ksp, common ion effect, separation'),
      ScienceUnit('Electrochemistry', 'Redox, cells, Nernst, electrolysis'),
    ]),
    ScienceCourse('Chemistry 4', 'Organic chemistry & biomolecules', [
      ScienceUnit(
          'Carbon & Organic Structure', 'Bonding, polarity, hybridization'),
      ScienceUnit('Functional Groups & Hydrocarbons',
          'Alkanes, alkenes, alkynes, aromatics'),
      ScienceUnit('Oxygen & Halogen Compounds',
          'Alkyl halides, alcohols, carbonyls, acids, esters'),
      ScienceUnit('Biomolecules & Applications',
          'Carbohydrates, lipids, proteins, nucleic acids, green chemistry'),
    ]),
  ];

  static List<ScienceCourse> forLevel(String level) => switch (level) {
        'Grade 11' => grade11,
        'Grade 12' => grade12,
        _ => const [],
      };

  static Iterable<ScienceLesson> get allLessons => [...grade11, ...grade12]
      .expand((course) => course.units)
      .expand((unit) => unit.lessons);
}
