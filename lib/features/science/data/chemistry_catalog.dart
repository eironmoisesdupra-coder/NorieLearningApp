import '../domain/science_lesson.dart';
import 'chemistry1_measurement.dart';

/// Where a lesson sits in the catalog, and what comes after it.
class ScienceLessonPlace {
  const ScienceLessonPlace(this.course, this.unit, this.lesson, this.next);

  final ScienceCourse course;
  final ScienceUnit unit;
  final ScienceLesson lesson;

  /// The next written lesson in catalog order, or null at the end.
  final ScienceLessonPlace? next;
}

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

  /// College chemistry, organised by the five areas of the PRC Chemist
  /// Licensure Examination, which also match the CHED BS Chemistry core
  /// courses (CMO No. 47, s. 2017). Exam weights are from the PRC exam
  /// programme. Lessons are placeholders until each unit is written.
  static const collegeNote =
      'Built around the 5 areas of the PRC Chemist Licensure Exam. Lessons unlock as they are written.';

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

  static List<ScienceCourse> forLevel(String level) => switch (level) {
        'Grade 11' => grade11,
        'Grade 12' => grade12,
        'College' => college,
        _ => const [],
      };

  static Iterable<ScienceLesson> get allLessons => [
        ...grade11,
        ...grade12,
        ...college
      ].expand((course) => course.units).expand((unit) => unit.lessons);

  /// Finds a lesson by id; null when the lesson no longer exists.
  static ScienceLessonPlace? locate(String id) {
    final entries = [
      for (final course in [...grade11, ...grade12, ...college])
        for (final unit in course.units)
          for (final lesson in unit.lessons) (course, unit, lesson),
    ];
    final at = entries.indexWhere((e) => e.$3.id == id);
    if (at < 0) return null;
    ScienceLessonPlace? next;
    if (at + 1 < entries.length) {
      final n = entries[at + 1];
      next = ScienceLessonPlace(n.$1, n.$2, n.$3, null);
    }
    final e = entries[at];
    return ScienceLessonPlace(e.$1, e.$2, e.$3, next);
  }
}
