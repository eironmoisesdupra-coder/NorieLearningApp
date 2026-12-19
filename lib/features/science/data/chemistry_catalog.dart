import '../domain/science_lesson.dart';
import 'chemistry1_measurement.dart';
import 'chemistry_lower.dart';
import 'chemistry_upper.dart';
import 'biology.dart';
import 'physical_sciences.dart';
import 'physics_path.dart';

/// Where a lesson sits in the catalog, and what comes after it.
class ScienceLessonPlace {
  const ScienceLessonPlace(
      this.category, this.course, this.unit, this.lesson, this.next);

  final String category;
  final ScienceCourse course;
  final ScienceUnit unit;
  final ScienceLesson lesson;
  String get level => ScienceCatalog.branches[category]!.indexOf(course) < 2
      ? 'Grade 11'
      : 'Grade 12';

  /// The next written lesson in catalog order, or null at the end.
  final ScienceLessonPlace? next;
}

/// Chemistry courses by level, following the SSHS Chemistry 1–4 outline
/// Ronaldo chose as the lesson basis (see the project plan doc).
class ChemistryCatalog {
  ChemistryCatalog._();

  static final grade11 = [
    ScienceCourse('Chemistry 1', 'Foundations, atoms & bonding', [
      const ScienceUnit(Chemistry1Measurement.unitTitle,
          'Density, accuracy, notation, significant figures, conversions',
          period: 'Q1', lessons: Chemistry1Measurement.lessons),
      ...chemistryOne,
    ]),
    ScienceCourse('Chemistry 2', 'Gases, solutions & reactions', chemistryTwo),
  ];

  static final grade12 = [
    ScienceCourse(
        'Chemistry 3', 'Equilibria & electrochemistry', chemistryThree),
    ScienceCourse(
        'Chemistry 4', 'Organic chemistry & biomolecules', chemistryFour),
  ];

  /// College chemistry, organised by the five areas of the PRC Chemist
  /// Licensure Examination, which also match the CHED BS Chemistry core
  /// courses (CMO No. 47, s. 2017). Exam weights are from the PRC exam
  /// programme. Lessons are placeholders until each unit is written.
  static const collegeNote =
      'Planned only · College chemistry and board review are not yet available. These outlines do not count toward your study plan.';

  static const college = [
    ScienceCourse('Inorganic Chemistry',
        'Board exam 25% · periodicity, bonding, coordination', [
      ScienceUnit('Atomic Structure & Periodicity',
          'Configurations, shielding, periodic trends',
          planned: [
            'Quantum numbers and electron configurations',
            'Effective nuclear charge and shielding',
            'Periodic trends: size, ionization energy, electron affinity',
            'Electronegativity scales',
          ]),
      ScienceUnit('Bonding & Structure', 'Lewis, VSEPR, VB and MO theory',
          planned: [
            'Lewis structures and formal charge',
            'VSEPR and molecular shapes',
            'Valence bond theory and hybridization',
            'Molecular orbital theory',
            'Ionic solids and lattice energy',
          ]),
      ScienceUnit('Acids, Bases & Redox', 'Brønsted, Lewis, HSAB, potentials',
          planned: [
            'Brønsted and Lewis acids and bases',
            'Hard and soft acids and bases (HSAB)',
            'Redox reactions and standard potentials',
            'Latimer and Frost diagrams',
          ]),
      ScienceUnit('Main-Group Chemistry', 'The s- and p-block elements',
          planned: [
            'Hydrogen, alkali and alkaline earth metals',
            'Groups 13–14: boron, carbon, silicon',
            'Groups 15–16: nitrogen, phosphorus, oxygen, sulfur',
            'Halogens and noble gases',
          ]),
      ScienceUnit('Transition Metals & Coordination',
          'Complexes, crystal field theory, organometallics',
          planned: [
            'Coordination compounds and nomenclature',
            'Isomerism in complexes',
            'Crystal field theory and color',
            'Magnetism and the spectrochemical series',
            'Organometallics and the 18-electron rule',
          ]),
    ]),
    ScienceCourse('Analytical Chemistry',
        'Board exam 25% · quantitative and instrumental analysis', [
      ScienceUnit(
          'Analytical Data & Statistics', 'Errors, statistics, calibration',
          planned: [
            'Errors, mean and standard deviation',
            'Confidence intervals and the Q-test',
            'Calibration curves and detection limits',
            'Sampling and sample preparation',
          ]),
      ScienceUnit('Gravimetric & Titrimetric Analysis',
          'Weighing and titration methods',
          planned: [
            'Gravimetric analysis',
            'Acid–base titrations',
            'Complexometric (EDTA) titrations',
            'Redox titrations',
            'Precipitation titrations',
          ]),
      ScienceUnit(
          'Equilibria in Analysis', 'Activity, buffers, polyprotic acids',
          planned: [
            'Activity and ionic strength',
            'Systematic treatment of equilibrium',
            'Buffers and polyprotic acids',
          ]),
      ScienceUnit(
          'Electroanalytical Methods', 'Potentiometry, coulometry, voltammetry',
          planned: [
            'Potentiometry and ion-selective electrodes',
            'Electrogravimetry and coulometry',
            'Voltammetry',
          ]),
      ScienceUnit('Spectroscopic Methods', 'UV–Vis, atomic, IR, fluorescence',
          planned: [
            'Beer–Lambert law and UV–Vis spectroscopy',
            'Atomic absorption and emission',
            'Infrared spectroscopy',
            'Fluorescence',
          ]),
      ScienceUnit('Separations', 'Extraction and chromatography', planned: [
        'Extraction',
        'Principles of chromatography',
        'Gas chromatography',
        'High-performance liquid chromatography (HPLC)',
        'Mass spectrometry as a detector',
      ]),
    ]),
    ScienceCourse('Physical Chemistry',
        'Board exam 20% · thermodynamics, kinetics, quantum', [
      ScienceUnit('Gases & Kinetic Theory', 'Ideal and real gases', planned: [
        'Ideal and real gases',
        'The van der Waals equation',
        'Kinetic molecular theory and speed distributions',
      ]),
      ScienceUnit('Thermodynamics', 'The three laws, Gibbs energy', planned: [
        'First law: work, heat and enthalpy',
        'Thermochemistry and Hess’s law',
        'Second and third laws: entropy',
        'Gibbs and Helmholtz energies',
      ]),
      ScienceUnit('Phase & Chemical Equilibria',
          'Phase diagrams, solutions, equilibrium',
          planned: [
            'Phase diagrams and the Clapeyron equation',
            'Solutions and colligative properties',
            'Chemical equilibrium and ΔG°',
            'Temperature dependence: the van ’t Hoff equation',
          ]),
      ScienceUnit('Electrochemistry', 'Cells, Nernst, conductance', planned: [
        'Electrochemical cells and the Nernst equation',
        'Conductance of electrolytes',
      ]),
      ScienceUnit('Chemical Kinetics', 'Rate laws, Arrhenius, mechanisms',
          planned: [
            'Rate laws and integrated rate laws',
            'The Arrhenius equation and activation energy',
            'Reaction mechanisms and the steady-state approximation',
            'Catalysis and enzyme kinetics',
          ]),
      ScienceUnit(
          'Quantum Chemistry & Spectroscopy', 'Introductory quantum theory',
          planned: [
            'Particle in a box',
            'The hydrogen atom and orbitals',
            'Rotational and vibrational spectroscopy',
          ]),
    ]),
    ScienceCourse(
        'Organic Chemistry', 'Board exam 15% · structure, reactions, spectra', [
      ScienceUnit('Structure & Bonding', 'Resonance, functional groups, pKa',
          planned: [
            'Hybridization and resonance',
            'Functional groups and IUPAC nomenclature',
            'Acidity and basicity of organic compounds',
          ]),
      ScienceUnit('Stereochemistry', 'Conformations and chirality', planned: [
        'Conformations of alkanes and cyclohexane',
        'Chirality and R/S configuration',
        'Enantiomers, diastereomers and meso compounds',
      ]),
      ScienceUnit(
          'Reactions & Mechanisms', 'Substitution, elimination, addition',
          planned: [
            'Substitution: SN1 and SN2',
            'Elimination: E1 and E2',
            'Addition to alkenes and alkynes',
            'Electrophilic aromatic substitution',
            'Reactions of carbonyl compounds',
          ]),
      ScienceUnit('Spectroscopic Identification', 'IR, NMR, mass spectra',
          planned: [
            'Infrared spectroscopy',
            '¹H and ¹³C NMR spectroscopy',
            'Mass spectrometry',
            'Solving combined spectra problems',
          ]),
      ScienceUnit('Polymers & Synthesis', 'Polymers and multistep synthesis',
          planned: [
            'Polymers',
            'Multistep synthesis strategies',
          ]),
    ]),
    ScienceCourse(
        'Biochemistry', 'Board exam 15% · biomolecules and metabolism', [
      ScienceUnit('Proteins & Enzymes', 'Structure, kinetics, inhibition',
          planned: [
            'Amino acids and peptide bonds',
            'Protein structure',
            'Enzyme kinetics: Michaelis–Menten',
            'Enzyme inhibition and regulation',
          ]),
      ScienceUnit('Carbohydrates & Lipids', 'Sugars, fats, membranes',
          planned: [
            'Monosaccharides and glycosidic bonds',
            'Polysaccharides',
            'Lipids and membranes',
          ]),
      ScienceUnit('Nucleic Acids', 'DNA, RNA and gene expression', planned: [
        'DNA and RNA structure',
        'Replication, transcription and translation',
      ]),
      ScienceUnit('Metabolism', 'How cells get and use energy', planned: [
        'Bioenergetics and ATP',
        'Glycolysis',
        'The citric acid cycle',
        'Oxidative phosphorylation',
        'Lipid and amino acid metabolism',
      ]),
    ]),
  ];
}

abstract final class ScienceCatalog {
  static const levels = ['Grade 11', 'Grade 12'];
  static final branches = {
    'Chemistry': [...ChemistryCatalog.grade11, ...ChemistryCatalog.grade12],
    'Biology': biologyCourses,
    'Physics': physicsPath,
    'Earth & Space': earthCourses,
  };

  static List<ScienceCourse> forLevel(String field, String level) {
    final courses = branches[field]!;
    return switch (level) {
      'Grade 11' => courses.take(2).toList(),
      'Grade 12' => courses.skip(2).toList(),
      'College' when field == 'Chemistry' => ChemistryCatalog.college,
      _ => throw ArgumentError('Unknown level for $field: $level'),
    };
  }

  static final places = _index();
  static Iterable<ScienceLesson> get allLessons =>
      places.values.map((p) => p.lesson);
  static ScienceLessonPlace? locate(String id) => places[id];

  static Map<String, ScienceLessonPlace> _index() {
    final result = <String, ScienceLessonPlace>{};
    for (final branch in branches.entries) {
      final entries = [
        for (final course in branch.value)
          for (final unit in course.units)
            for (final lesson in unit.lessons) (course, unit, lesson),
      ];
      ScienceLessonPlace? next;
      for (final (course, unit, lesson) in entries.reversed) {
        if (result.containsKey(lesson.id)) {
          throw StateError('Duplicate Science lesson ID: ${lesson.id}');
        }
        next = ScienceLessonPlace(branch.key, course, unit, lesson, next);
        result[lesson.id] = next;
      }
    }
    return Map.unmodifiable({
      for (final courses in branches.values)
        for (final course in courses)
          for (final unit in course.units)
            for (final lesson in unit.lessons) lesson.id: result[lesson.id]!,
    });
  }
}
