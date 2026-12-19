import '../domain/science_lesson.dart';

final List<ScienceUnit> chemistryOne = [
  ScienceUnit('Atomic Structure & Isotopes',
      'Protons, neutrons, electrons, mass number, isotopes',
      period: 'Q1', lessons: [_notation, _isotopes, _ions, _mass]),
  ScienceUnit('Electronic Structure of Atoms',
      'Orbitals, quantum numbers, configurations, periodic trends',
      period: 'Q1', lessons: [_orbitals, _configuration]),
  ScienceUnit(
      'Chemical Formulas & Nomenclature', 'Percent composition and IUPAC names',
      period: 'Q2', lessons: [_names, _composition]),
  ScienceUnit('Chemical Bonding & Properties',
      'Ionic, covalent and metallic bonds; polarity',
      period: 'Q2', lessons: [_bonding, _polarity]),
];

final List<ScienceUnit> chemistryTwo = [
  ScienceUnit('Gases', 'Kinetic theory, gas laws, ideal gas, Dalton’s law',
      period: 'Q3', lessons: [_gasLaws, _mixtures]),
  ScienceUnit('Liquids & Solutions',
      'Intermolecular forces, concentration, colligative properties',
      period: 'Q3', lessons: [_forces, _solutions]),
  ScienceUnit('Chemical Reactions & Stoichiometry',
      'Balancing, moles, limiting reagents, yield',
      period: 'Q3', lessons: [_ratios, _yield]),
  ScienceUnit('Chemical Kinetics', 'Collision theory and rate laws',
      period: 'Q4', lessons: [_collisions, _rates]),
  ScienceUnit(
      'Chemical Thermodynamics', 'Enthalpy, entropy and Gibbs free energy',
      period: 'Q4', lessons: [_enthalpy, _energy]),
];

ChoiceItem _q(String prompt, String answer, String other, String distractor,
        String why) =>
    ChoiceItem(prompt, [answer, other, distractor], why);

ScienceLesson _lesson(
  String id,
  String title, {
  required String hook,
  required ChoiceItem prediction,
  required List<String> goals,
  required List<LearnCard> cards,
  required WorkedExample worked,
  required List<String> hints,
  required ChoiceItem guided,
  required List<CommonMistake> mistakes,
  required String recap,
  required List<(String, String)> formulas,
  required List<ChoiceItem> practice,
  required List<ChoiceItem> mastery,
  required List<ChoiceItem> daily,
  required List<ChoiceItem> speed,
}) =>
    ScienceLesson(
      id: id,
      title: title,
      minutes: 12,
      hook: hook,
      guess: HookGuess(
          prediction.prompt, prediction.options, prediction.explanation),
      goals: goals,
      cards: cards,
      worked: worked,
      yourTurn: GuidedProblem(hints: hints, item: guided),
      mistakes: mistakes,
      recap: recap,
      cheatSheet: CheatSheet(
          formulas: formulas, tips: [for (final m in mistakes) m.right]),
      practice: practice,
      mastery: mastery,
      daily: daily,
      speed: speed,
    );

final _notation = _lesson(
  'chem1.atomic.notation',
  'Reading an atomic symbol',
  hook:
      'A food tracer is labeled ¹³₆C. Two numbers, one letter: which part tells you it is carbon?',
  prediction: _q('Which number identifies carbon?', '6', '13', '7',
      'Every carbon nucleus contains six protons.'),
  goals: [
    'Locate the three subatomic particles and compare their charges.',
    'Read and write a nuclide symbol using proton and nucleon counts.'
  ],
  cards: [
    const LearnCard('Inside the atom',
        'The tiny nucleus holds almost all the mass. It contains positive protons. Most nuclei also contain neutrons, which have no net charge. Light, negative electrons occupy a cloud around the nucleus. In a neutral atom their charge cancels the proton charge.',
        diagram: [
          ('Proton', 'Nucleus · +1 · about 1 u'),
          ('Neutron', 'Nucleus · 0 · about 1 u'),
          ('Electron', 'Cloud · −1 · about 0.00055 u')
        ]),
    const LearnCard('The lower left: Z',
        'Atomic number Z counts protons. Find that whole number on the periodic table to identify the element symbol X. Z = 7 means nitrogen, N. A capital followed by a lowercase letter is one symbol, as in Ne for neon.',
        quickCheck: QuickCheck('How many electrons in neutral nitrogen?',
            'Seven, to cancel the seven positive charges.')),
    const LearnCard('The upper left: A',
        'Mass number A counts all nucleons: protons plus neutrons. In ¹⁹₉F there are 19 nucleons, including 9 protons. Fluorine-19 is another way to write this. The number after the name is A.',
        quickCheck: QuickCheck('Why not count electrons in A?',
            'A counts only particles in the nucleus.')),
  ],
  worked: const WorkedExample(
      problem:
          'Write the symbol of a neutral oxygen atom with 8 protons and 10 neutrons.',
      steps: [
        'Use O for oxygen and put Z = 8 at lower left.',
        'Count the nucleons: 8 + 10 = 18.',
        'Put 18 above 8. The eight electrons do not enter A.'
      ],
      answer: '¹⁸₈O, oxygen-18'),
  hints: [
    'Use the proton count for the lower index.',
    'Add both nuclear counts for the upper index.'
  ],
  guided: _q('Sodium has 11 protons. Which symbol includes 12 neutrons?',
      '²³₁₁Na', '¹²₁₁Na', '²³₁₂Na', 'Z = 11 and A = 11 + 12 = 23.'),
  mistakes: [
    const CommonMistake(
        'Writing A below Z.', 'Put the total above the proton count.'),
    const CommonMistake(
        'Counting all particles for A.', 'Add only protons and neutrons.')
  ],
  recap:
      'Z identifies the element. A counts protons and neutrons; it is not a measured mass.',
  formulas: [
    ('Lower left', 'Z = protons'),
    ('Upper left', 'A = protons + neutrons')
  ],
  practice: [
    _q(
        'Where are electrons?',
        'Outside the nucleus',
        'Inside protons',
        'Only in the nucleus',
        'Electrons occupy a cloud surrounding the nucleus.'),
    _q('What is A in ⁷₃Li?', '7', '3', '4',
        'The upper index gives the total nucleons.'),
    _q('Which has Z = 5?', '¹¹₅B', '⁵₂He', '¹⁰₄Be',
        'Only B shows 5 at lower left.'),
  ],
  mastery: [
    _q('Which particle is neutral and in the nucleus?', 'Neutron', 'Proton',
        'Electron', 'Protons are positive; electrons are negative.'),
    _q('How many protons in ³¹₁₅P?', '15', '31', '16',
        'The lower left index counts protons.'),
    _q('A nucleus has 17 protons and 20 neutrons. Find A.', '37', '17', '20',
        'Both particles count: 17 + 20 = 37.'),
    _q('Which represents magnesium-24, Z = 12?', '²⁴₁₂Mg', '¹²₂₄Mg', '²⁴₂₄Mg',
        '24 is A and 12 is Z.'),
    _q('Neutral ⁴⁰₁₈Ar has how many electrons?', '18', '22', '40',
        'Its 18 protons need 18 electrons for neutrality.'),
  ],
  daily: [
    _q(
        'Two nuclei both have A = 40, but one has 18 protons and one 20. Why are they different elements?',
        'Their Z values differ',
        'Their A values differ',
        'Only one can be neutral',
        'The same total can hide different proton counts; Z determines identity.'),
    _q(
        'A model of neutral ¹⁴₇N has 7 protons, 7 neutrons and 14 electrons. What fixes it?',
        'Remove 7 electrons',
        'Remove all neutrons',
        'Add 7 protons',
        'The nucleus already matches. Seven electrons balance the seven protons.'),
  ],
  speed: [
    _q('Charge of a proton?', '+1', '0', '−1',
        'A proton carries one positive charge.'),
    _q('Z in ⁹₄Be?', '4', '9', '5', 'Read the lower index.'),
    _q('A for 2 protons and 2 neutrons?', '4', '2', '0', '2 + 2 = 4 nucleons.'),
  ],
);

final _isotopes = _lesson(
  'chem1.atomic.isotopes',
  'Isotopes & neutron counts',
  hook:
      'Water molecules can contain different kinds of hydrogen. What changes inside the hydrogen nucleus?',
  prediction: _q(
      'Can two hydrogen atoms have different masses?',
      'Yes, with different neutron counts',
      'No, all atoms are identical',
      'Only with different proton counts',
      'Hydrogen-1 and hydrogen-2 each have one proton but differ by one neutron.'),
  goals: [
    'Calculate missing neutron or mass numbers.',
    'Distinguish isotopes from atoms of different elements.'
  ],
  cards: [
    const LearnCard('Same element, different nuclei',
        'Isotopes have equal proton counts but different neutron counts. All three hydrogen isotopes below have Z = 1. The simplest hydrogen nucleus is just a proton.',
        diagram: [
          ('¹H', '1 proton + 0 neutrons'),
          ('²H', '1 proton + 1 neutron'),
          ('³H', '1 proton + 2 neutrons')
        ]),
    const LearnCard('Subtract the known part',
        'A counts protons and neutrons together. Remove Z from that total to find neutron count N. For ³⁵₁₇Cl, N = 35 − 17 = 18.',
        quickCheck: QuickCheck('What about ³⁷₁₇Cl?', '37 − 17 = 20 neutrons.')),
    const LearnCard('Why chemistry is similar',
        'Neutral isotopes of one element have the same electron count and similar electron arrangements, so they usually form similar bonds. Different masses can still affect motion and reaction rates.',
        quickCheck: QuickCheck('Are ¹⁴₆C and ¹⁴₇N isotopes of each other?',
            'No. Their equal mass numbers do not compensate for different Z.')),
  ],
  worked: const WorkedExample(
      problem: 'Compare ²⁰₁₀Ne and ²²₁₀Ne.',
      steps: [
        'Both nuclei have 10 protons, so both are neon.',
        'Subtract Z: 20 − 10 = 10 and 22 − 10 = 12.',
        'The neutron counts differ by two.'
      ],
      answer: 'These neon isotopes have 10 and 12 neutrons.'),
  hints: [
    'Check Z before comparing masses.',
    'Subtract 8 from each mass number.'
  ],
  guided: _q('How do ¹⁶₈O and ¹⁷₈O differ?', 'One neutron', 'One proton',
      'Eight neutrons', 'They contain 8 and 9 neutrons, with Z fixed at 8.'),
  mistakes: [
    const CommonMistake('Matching A to find isotopes.',
        'Match Z first, then look for different A.'),
    const CommonMistake('Rounding a table average to find N.',
        'Use the mass number of the specified isotope.')
  ],
  recap:
      'Isotopes share Z, not neutron count. A difference in A at fixed Z measures a difference in neutrons.',
  formulas: [('Neutrons', 'N = A − Z'), ('Mass number', 'A = Z + N')],
  practice: [
    _q('Neutrons in ⁶₃Li?', '3', '6', '9', '6 − 3 = 3.'),
    _q('A for Z = 19, N = 20?', '39', '1', '20', 'Add 19 and 20.'),
    _q('Which is an isotope of ²⁸Si with a different mass?', '²⁹Si', '²⁸Al',
        '²⁸Mg', 'The symbol Si fixes the proton count.'),
  ],
  mastery: [
    _q('Neutrons in ⁵⁶₂₆Fe?', '30', '26', '82', '56 − 26 = 30.'),
    _q('A = 39 and N = 20. What is Z?', '19', '59', '20',
        'Subtract neutrons from total nucleons.'),
    _q('Which pair are isotopes of each other?', '¹²C and ¹³C', '¹⁴C and ¹⁴N',
        '¹⁶O and ¹⁹F', 'Only the carbon pair shares Z with different A.'),
    _q(
        'Which is unchanged between neutral ⁶Li and ⁷Li?',
        'Electron count',
        'Nucleon count',
        'Neutron count',
        'Equal proton counts require equal electrons in neutral atoms.'),
    _q('Which nucleus has 15 neutrons?', '²⁹₁₄Si', '³²₁₆S', '²⁷₁₃Al',
        '29 − 14 = 15; the others give 16 and 14.'),
  ],
  daily: [
    _q(
        'A tracer behaves much like ordinary carbon but has two more neutrons than carbon-12. Which label fits?',
        'Carbon-14',
        'Nitrogen-14',
        'Carbon-10',
        'Keeping Z unchanged and adding two neutrons raises A to 14.'),
    _q(
        'Two nuclei both have 10 neutrons. One is ¹⁹F and the other ²⁰Ne. Why not call them isotopes of each other?',
        'Their proton counts are 9 and 10',
        'Their neutron counts differ',
        'Both must be charged',
        'Subtract 10 from each A. Different Z means different elements.'),
  ],
  speed: [
    _q('N in ¹₁H?', '0', '1', '2', '1 − 1 = 0.'),
    _q('Isotopes always share which count?', 'Protons', 'Neutrons', 'Nucleons',
        'Z fixes the element.'),
    _q('N in ¹³₆C?', '7', '6', '13', '13 − 6 = 7.'),
  ],
);

final _ions = _lesson(
  'chem1.atomic.ions',
  'Ions & electron bookkeeping',
  hook:
      'A sodium atom and a sodium ion have the same nucleus. Why does only one drift toward a negative electrode?',
  prediction: _q(
      'What does Na⁺ lack compared with neutral Na?',
      'One electron',
      'One proton',
      'One neutron',
      'Removing negative charge leaves a positive ion.'),
  goals: [
    'Predict charge after electron gain or loss.',
    'Recover electron counts from signed ionic charges.'
  ],
  cards: [
    const LearnCard('A charge balance',
        'Measure charge in units of the proton charge. Each proton contributes +1 and each electron −1. Neutrons contribute zero. An ion has an imbalance, written at upper right.',
        diagram: [
          ('Na', '11 protons − 11 electrons = 0'),
          ('Na⁺', '11 protons − 10 electrons = +1'),
          ('Cl⁻', '17 protons − 18 electrons = −1')
        ]),
    const LearnCard('Cations lose electrons',
        'When a neutral atom loses electrons it becomes a positive ion, or cation. Magnesium loses two: Mg → Mg²⁺ + 2e⁻. The charges on the right sum to zero.',
        quickCheck: QuickCheck('How many electrons did Al lose to form Al³⁺?',
            'Three. Its nucleus did not change.')),
    const LearnCard('Anions gain electrons',
        'A negative ion is an anion. O + 2e⁻ → O²⁻. To count electrons subtract the signed charge from Z: 8 − (−2) = 10.',
        quickCheck:
            QuickCheck('How many electrons in F⁻, Z = 9?', '9 + 1 = 10.')),
  ],
  worked: const WorkedExample(
      problem: 'Count protons, neutrons and electrons in ⁴⁰₂₀Ca²⁺.',
      steps: [
        'Read Z = 20 protons.',
        'Subtract from A: 40 − 20 = 20 neutrons.',
        'A +2 charge means two fewer electrons than protons: 20 − 2 = 18.'
      ],
      answer: '20 protons, 20 neutrons, 18 electrons'),
  hints: [
    'Start with 16 electrons for neutral sulfur.',
    'A minus sign means extra electrons.'
  ],
  guided: _q('Electrons in S²⁻, Z = 16?', '18', '14', '16',
      '16 − (−2) = 18 electrons.'),
  mistakes: [
    const CommonMistake('Adding electrons for a positive charge.',
        'A positive charge signals an electron deficit.'),
    const CommonMistake('Changing A when an electron leaves.',
        'Only nuclear particles count toward A.')
  ],
  recap:
      'Electron loss makes cations; gain makes anions. The nucleus keeps its identity.',
  formulas: [('Charge', 'q = Z − electron count'), ('Electrons', 'Z − q')],
  practice: [
    _q('Charge of 9 protons and 10 electrons?', '−1', '+1', '0',
        '9 − 10 = −1.'),
    _q('Which is a cation?', 'K⁺', 'Cl⁻', 'Ne',
        'K⁺ has a net positive charge.'),
    _q('A neutral atom loses two electrons. Its charge is…', '+2', '−2', '0',
        'Two positive charges are left unmatched.'),
  ],
  mastery: [
    _q('Electrons in Al³⁺, Z = 13?', '10', '16', '13', '13 − 3 = 10.'),
    _q('Charge of 12 protons and 10 electrons?', '+2', '−2', '+12',
        '12 − 10 = +2.'),
    _q(
        'How does neutral N become N³⁻?',
        'Gains 3 electrons',
        'Loses 3 electrons',
        'Gains 3 protons',
        'Extra electrons supply the negative charge.'),
    _q('Neutrons in ³⁵₁₇Cl⁻?', '18', '19', '17',
        'Charge does not enter 35 − 17.'),
    _q('A +1 ion has 18 electrons. Find Z.', '19', '17', '18',
        'One more proton than electron gives +1.'),
  ],
  daily: [
    _q(
        'Na⁺ (Z = 11) and Mg²⁺ (Z = 12) each have ten electrons. Why is magnesium more positive?',
        'It has an extra proton',
        'It has fewer electrons',
        'It has lost a neutron',
        'With equal negative charges the extra positive charge comes from Z.'),
    _q(
        'An ion with 8 protons and 10 electrons loses one electron. What remains?',
        'A −1 ion',
        'A neutral atom',
        'A +1 ion',
        'Nine electrons still outnumber eight protons by one.'),
  ],
  speed: [
    _q('An anion is…', 'Negative', 'Positive', 'Neutral',
        'It has excess electrons.'),
    _q('Electrons in Li⁺, Z = 3?', '2', '4', '3', '3 − 1 = 2.'),
    _q('Charge for 5 protons, 5 electrons?', '0', '+5', '−5',
        'The charges cancel.'),
  ],
);

final _mass = _lesson(
  'chem1.atomic.mass',
  'Weighted atomic mass',
  hook:
      'A periodic table gives chlorine about 35.45 u per atom. How can a nucleus contain a fraction of a neutron?',
  prediction: _q(
      'What does the decimal describe?',
      'A sample average',
      'A fractional neutron',
      'The proton count',
      'A mixture can have a noninteger mean even when each nucleon count is whole.'),
  goals: [
    'Convert isotope percentages to fractions.',
    'Calculate and check a weighted mean in atomic mass units (u).'
  ],
  cards: [
    const LearnCard('Count atoms, not grams',
        'Abundance here is the fraction of atoms of an element belonging to one isotope. A 75% abundance means 75 in every 100 atoms on average. All fractions together must equal 1.',
        diagram: [
          ('Model sample', '100 atoms'),
          ('Light: 10 u', '75 atoms → 0.75'),
          ('Heavy: 12 u', '25 atoms → 0.25')
        ]),
    const LearnCard('Weight each contribution',
        'Multiply each isotope mass by its fraction and add. For the model: 10 × 0.75 + 12 × 0.25 = 10.5 u. This gives the same result as dividing the total mass by 100 atoms.',
        quickCheck: QuickCheck('Why not simply average 10 and 12?',
            'That would give both isotopes equal weight.')),
    const LearnCard('Check the answer',
        'The mean lies between the masses and, for two isotopes, nearer the more abundant one. Real isotope masses in u need not equal integer mass numbers. Use supplied measured masses when available.',
        quickCheck: QuickCheck('Could the model average be 12.4 u?',
            'No, even its heaviest atom is only 12 u.')),
  ],
  worked: const WorkedExample(
      problem:
          'A model element has 80% atoms of mass 20 u and 20% of mass 22 u. Find the mean.',
      steps: [
        'Convert to 0.80 and 0.20. Their sum is 1.',
        'Multiply: 0.80 × 20 = 16 and 0.20 × 22 = 4.4.',
        'Add 16 + 4.4. The mean should be near 20.'
      ],
      answer: '20.4 u'),
  hints: [
    'The heavier isotope accounts for the remaining 40%.',
    'Add 0.60 × 30 and 0.40 × 32.'
  ],
  guided: _q('A sample has 60% atoms of 30 u and the rest 32 u. Mean?',
      '30.8 u', '31.2 u', '31 u', '18 + 12.8 = 30.8 u.'),
  mistakes: [
    const CommonMistake(
        'Multiplying directly by 80.', 'Divide percentages by 100 first.'),
    const CommonMistake('Dividing the weighted sum by two.',
        'Fractions already account for the entire population.')
  ],
  recap:
      'Each isotope contributes its mass times its fraction of atoms. Sum once and check the range.',
  formulas: [
    ('Fraction', 'f = percent ÷ 100'),
    ('Mean mass', 'm₁f₁ + m₂f₂ + …')
  ],
  practice: [
    _q('Convert 8% to a fraction.', '0.08', '0.8', '8', '8 ÷ 100 = 0.08.'),
    _q('Two isotope fractions: 0.37 and what?', '0.63', '0.73', '0.37',
        '1 − 0.37 = 0.63.'),
    _q('Contribution of 40 u at 25%?', '10 u', '20 u', '1 u',
        '40 × 0.25 = 10.'),
  ],
  mastery: [
    _q('Equal numbers of 6 u and 8 u atoms. Mean?', '7 u', '6 u', '14 u',
        'Half of each mass sums to 7 u.'),
    _q('90% at 10 u, 10% at 11 u. Mean?', '10.1 u', '10.9 u', '10.5 u',
        '9 + 1.1 = 10.1.'),
    _q('Fractions are 0.2, 0.35 and one unknown. Find it.', '0.45', '0.55',
        '0.65', '1 − 0.2 − 0.35 = 0.45.'),
    _q('Masses 24 and 26 u average 25.6 u. Which is more abundant?', '26 u',
        '24 u', 'Equal amounts', 'The mean lies closer to 26.'),
    _q('Which mean is possible for a mixture of 50 and 53 u atoms?', '52.1 u',
        '49.9 u', '53.5 u', 'Only 52.1 lies inside the range.'),
  ],
  daily: [
    _q(
        'A mixture of 10 and 14 u atoms averages 11 u. What fraction is heavy?',
        '25%',
        '50%',
        '75%',
        'The mean rises 1 u across a 4 u gap, so the heavy fraction is 1/4.'),
    _q(
        'Two samples contain the same two isotopes. One has a higher mean. What changed?',
        'A larger fraction is heavy',
        'There are simply more atoms',
        'Each proton weighs more',
        'Scaling up both counts equally preserves the mean; a higher heavy fraction raises it.'),
  ],
  speed: [
    _q('Fraction for 45%?', '0.45', '4.5', '0.045', 'Divide by 100.'),
    _q('Total isotope fractions?', '1', '10', '0',
        'All atoms together represent 100%.'),
    _q('50% of 18 u?', '9 u', '18 u', '36 u', 'Multiply by 0.5.'),
  ],
);

final _orbitals = _lesson(
  'chem1.electronic.orbitals',
  'Orbitals & quantum numbers',
  hook:
      'An electron does not trace a tiny planetary orbit. Its address describes a probability pattern instead.',
  prediction: _q(
      'Can two electrons share one orbital?',
      'Yes, with opposite spins',
      'No, never',
      'Yes, only with matching spins',
      'Opposite spins keep their sets of four quantum numbers different.'),
  goals: [
    'Interpret four quantum numbers.',
    'Calculate subshell capacity and reject impossible addresses.'
  ],
  cards: [
    const LearnCard('Shell and shape',
        'An orbital describes where an electron is likely to be found. Shell number n starts at 1. Within it, the subshell number ℓ runs from 0 to n − 1. The letters s, p, d and f stand for ℓ = 0, 1, 2 and 3. An s orbital is spherical; a p orbital has two lobes.',
        diagram: [
          ('n = 1', 'ℓ = 0 → 1s'),
          ('n = 2', 'ℓ = 0, 1 → 2s, 2p'),
          ('n = 3', 'ℓ = 0, 1, 2 → 3s, 3p, 3d')
        ]),
    const LearnCard('Orbitals in a subshell',
        'The magnetic number mℓ labels orbitals and takes integer values from −ℓ through +ℓ. For p, the values −1, 0 and +1 describe three orbitals, not three shells.',
        quickCheck: QuickCheck(
            'How many values for ℓ = 2?', 'Five: −2, −1, 0, 1 and 2.')),
    const LearnCard('Two spin states',
        'Spin projection ms is +½ or −½. The Pauli principle forbids two electrons in one atom from sharing all four numbers. Each orbital therefore fits just two electrons.',
        quickCheck: QuickCheck('How many electrons fit in a p subshell?',
            'Three orbitals × two = six.')),
  ],
  worked: const WorkedExample(
      problem: 'Is (3, 2, −1, +½) possible in order n, ℓ, mℓ, ms?',
      steps: [
        'For n = 3, ℓ may be 0, 1 or 2.',
        'ℓ = 2 means 3d. The range −2 to +2 includes −1.',
        'The spin is one of the two allowed values.'
      ],
      answer: 'Yes, a 3d electron.'),
  hints: [
    'Translate d into ℓ = 2.',
    'Count magnetic values and double for spin.'
  ],
  guided: _q('Capacity of 4d?', '10 electrons', '5 electrons', '8 electrons',
      'Five d orbitals each hold two electrons.'),
  mistakes: [
    const CommonMistake('Allowing 2d.', 'ℓ must be smaller than n.'),
    const CommonMistake('Treating each p lobe as an orbital.',
        'Both lobes belong to one orbital.')
  ],
  recap:
      'n and ℓ identify the subshell, mℓ selects an orbital, and ms distinguishes spin states.',
  formulas: [('Orbitals', '2ℓ + 1'), ('Subshell capacity', '2(2ℓ + 1)')],
  practice: [
    _q('ℓ for 3p?', '1', '3', '2', 'The letter p sets ℓ = 1.'),
    _q('Which subshell exists?', '3d', '1p', '3f', 'Only 3d has ℓ below n.'),
    _q('Allowed spin projection?', '−½', '0', '+1', 'Only ±½ work.'),
  ],
  mastery: [
    _q('Largest ℓ for n = 4?', '3', '4', '5', 'Subtract one from n.'),
    _q('Which mℓ is impossible for p?', '+2', '0', '−1', 'p spans −1 to +1.'),
    _q('How many orbitals in 4f?', '7', '14', '4', 'ℓ = 3 gives 2 × 3 + 1.'),
    _q('Which pair can share one orbital?', '↑↓', '↑↑', '↓↓',
        'Opposite spins satisfy Pauli.'),
    _q('Total capacity of 2s and 2p?', '8', '4', '6',
        'One s and three p orbitals hold eight electrons.'),
  ],
  daily: [
    _q(
        'A student assigns (2, 2, 0, +½). Which single change makes this possible?',
        'Raise n to 3',
        'Set mℓ to 1',
        'Reverse spin',
        'The error is ℓ = n. Shell 3 allows ℓ = 2.'),
    _q(
        'Why do 2p and 5p have equal capacity despite different sizes?',
        'Both have ℓ = 1',
        'They share n',
        'Both contain five orbitals',
        'Equal ℓ means three magnetic states and two spins per state.'),
  ],
  speed: [
    _q('Orbitals in s?', '1', '2', '3', 'Only mℓ = 0.'),
    _q('First shell with p?', '2', '1', '3', 'ℓ = 1 needs n ≥ 2.'),
    _q('ℓ for f?', '3', '4', '2', 's, p, d, f start at zero.'),
  ],
);

final _configuration = _lesson(
  'chem1.electronic.configuration',
  'Filling orbitals & periodic trends',
  hook:
      'Sodium readily loses one electron while neon holds its electrons tightly. Their configurations explain the contrast.',
  prediction: _q(
      'Which neutral atom is larger: Na or Ne?',
      'Na',
      'Ne',
      'Equal size',
      'Sodium starts a new occupied shell outside the neon core.'),
  goals: [
    'Build ground-state configurations through argon.',
    'Explain trends in atomic size and first ionization energy.'
  ],
  cards: [
    const LearnCard('Fill lower energies first',
        'Start with Z electrons for a neutral atom. For the first 18 elements fill 1s, 2s, 2p, 3s, then 3p. Superscripts count electrons. Electrons in the highest occupied shell are the valence electrons for these elements.',
        diagram: [
          ('Ne · 10', '1s² 2s² 2p⁶'),
          ('Na · 11', '[Ne] 3s¹'),
          ('Mg · 12', '[Ne] 3s²')
        ]),
    const LearnCard('Spread before pairing',
        'Hund’s rule: occupy equal-energy orbitals singly with parallel spins first. Nitrogen ends in 2p³: [↑] [↑] [↑]. Oxygen adds a fourth electron: [↑↓] [↑] [↑].',
        quickCheck: QuickCheck('How many unpaired electrons in oxygen?',
            'Two, in separate p orbitals.')),
    const LearnCard('Pull versus distance',
        'Across a period, more protons pull on the same outer shell with little extra shielding. Radius generally falls and first ionization energy (energy to remove an electron from a gaseous atom) rises, with exceptions. Down a group, extra shells and shielding usually reverse these trends.',
        quickCheck: QuickCheck(
            'Which holds its outer electron more loosely, Li or Na?',
            'Na: its electron is farther out and more shielded.')),
  ],
  worked: const WorkedExample(
      problem: 'Find the configuration and valence count of chlorine, Z = 17.',
      steps: [
        'Fill 1s² 2s² 2p⁶: ten electrons, written [Ne].',
        'Seven remain. Place two in 3s and five in 3p.',
        'Count all electrons with n = 3.'
      ],
      answer: '[Ne] 3s² 3p⁵; seven valence electrons'),
  hints: ['Use ten electrons for [Ne].', 'Fill 3s before 3p.'],
  guided: _q('Ground state of silicon, Z = 14?', '[Ne] 3s² 3p²', '[Ne] 3s⁴',
      '[Ne] 3s¹ 3p³', 'Four electrons follow [Ne]; 3s fills with two.'),
  mistakes: [
    const CommonMistake(
        'Pairing the first two p electrons.', 'Use separate p orbitals first.'),
    const CommonMistake('Counting only the last subshell as valence.',
        'Include both outer s and p electrons.')
  ],
  recap:
      'Fill by energy, spread equal-energy electrons before pairing, and compare nuclear pull with shielding.',
  formulas: [
    ('Through Ar', '1s → 2s → 2p → 3s → 3p'),
    ('Neutral atom', 'Sum of exponents = Z')
  ],
  practice: [
    _q('First subshell after 2p?', '3s', '3p', '2d',
        '3s starts the next shell.'),
    _q('Valence count of [Ne] 3s² 3p¹?', '3', '1', '13',
        'The third shell holds 2 + 1.'),
    _q('Larger atomic radius: Li or K?', 'K', 'Li', 'Equal',
        'K occupies more shells in the same group.'),
  ],
  mastery: [
    _q('Ground state of carbon, Z = 6?', '1s² 2s² 2p²', '1s² 2s⁴', '1s² 2p⁴',
        'Fill both s subshells before 2p.'),
    _q('Unpaired electrons in ground-state 2p³?', '3', '1', '0',
        'Each orbital gets one electron first.'),
    _q('Neutral [Ne] 3s² 3p⁴ has Z = ?', '16', '6', '14', '10 + 2 + 4 = 16.'),
    _q('Smaller atom across period 3: Na or Cl?', 'Cl', 'Na', 'Equal',
        'Cl has stronger effective nuclear pull.'),
    _q('Higher first ionization energy: F or Cl?', 'F', 'Cl', 'Equal',
        'F has fewer shells and less shielding.'),
  ],
  daily: [
    _q(
        'Why does Na lose an electron more easily than Ne despite having one more proton?',
        'The new 3s electron is shielded',
        'Na has fewer shells',
        'Ne has no valence electrons',
        'The extra electron lies outside a filled core, farther from the nucleus.'),
    _q(
        'Two diagrams for 2p² show [↑↓][ ][ ] and [↑][↑][ ]. Why favor the second for the ground state?',
        'It follows Hund’s rule',
        'The first exceeds orbital capacity',
        'The second has more electrons',
        'Both contain two electrons, but separate equal-energy orbitals fill first.'),
  ],
  speed: [
    _q('Electrons in [Ne]?', '10', '8', '12', '2 + 2 + 6 = 10.'),
    _q('Valence electrons in 1s² 2s¹?', '1', '2', '3',
        'Only one is in shell 2.'),
    _q('Radius generally down a group?', 'Increases', 'Decreases',
        'Stays fixed', 'Occupied shells are added.'),
  ],
);

final _names = _lesson(
  'chem1.formulas.names',
  'From names to formulas',
  hook:
      'Iron(III) chloride and phosphorus trichloride both contain three chlorines per formula. Their names encode different information.',
  prediction: _q(
      'What does (III) tell you about iron?',
      'Its oxidation state is +3',
      'There are three iron atoms',
      'It contains three neutrons',
      'Here each iron ion carries a 3+ charge.'),
  goals: [
    'Balance ionic formulas including grouped ions.',
    'Name simple ionic and binary molecular compounds.'
  ],
  cards: [
    const LearnCard('Match charges',
        'Name the positive ion first and change a single-element anion ending to -ide. Magnesium chloride contains Mg²⁺ and Cl⁻. The smallest neutral ratio is one to two: MgCl₂. A subscript of one is omitted.',
        diagram: [
          ('Mg²⁺', '1 × (+2) = +2'),
          ('Cl⁻', '2 × (−1) = −2'),
          ('MgCl₂', 'Net charge = 0')
        ]),
    const LearnCard('Keep groups intact',
        'A polyatomic ion like nitrate, NO₃⁻, keeps its name and internal subscripts. Use parentheses for repeated groups: Ca(NO₃)₂. For variable-charge metals show the oxidation state: FeCl₂ is iron(II) chloride.',
        quickCheck: QuickCheck(
            'How many O atoms in Ca(NO₃)₂?', 'Two groups of three give six.')),
    const LearnCard('Two nonmetals',
        'In simple binary molecular names, prefixes count atoms: mono-, di-, tri-, tetra-, penta- for 1–5. Usually omit mono- on the first element. The second ends in -ide: CO is carbon monoxide; N₂O₄ is dinitrogen tetroxide.',
        quickCheck:
            QuickCheck('What is CO₂?', 'Carbon dioxide: two oxygen atoms.')),
  ],
  worked: const WorkedExample(
      problem: 'Write aluminum sulfate from Al³⁺ and SO₄²⁻.',
      steps: [
        'The smallest shared charge magnitude is 6.',
        'Use two Al³⁺ for +6 and three sulfate ions for −6.',
        'Put parentheses around sulfate before adding the 3.'
      ],
      answer: 'Al₂(SO₄)₃'),
  hints: [
    'Each oxide ion has charge −2.',
    'Divide the required positive charge by two iron ions.'
  ],
  guided: _q('Name Fe₂O₃ with O²⁻.', 'Iron(III) oxide', 'Iron(II) oxide',
      'Iron(I) oxide', 'Three oxides total −6, so each iron contributes +3.'),
  mistakes: [
    const CommonMistake('Writing Ca₂O₂.',
        'Reduce ion counts to the smallest neutral ratio, CaO.'),
    const CommonMistake('Changing nitrate to NO₆.',
        'Repeat the entire NO₃⁻ group using parentheses.')
  ],
  recap:
      'Ionic formulas balance charge. Molecular prefixes instead preserve actual atom counts.',
  formulas: [
    ('Ionic check', 'Total positive + total negative = 0'),
    ('Prefixes', 'di = 2, tri = 3, tetra = 4')
  ],
  practice: [
    _q('Combine K⁺ and O²⁻.', 'K₂O', 'KO₂', 'KO', 'Two K⁺ balance one oxide.'),
    _q(
        'Name NaCl.',
        'Sodium chloride',
        'Sodium chlorine',
        'Monosodium monochloride',
        'A single-element anion takes -ide; ionic names omit count prefixes here.'),
    _q('Formula for sulfur dioxide?', 'SO₂', 'S₂O', 'SO',
        'Di- counts the oxygen atoms.'),
  ],
  mastery: [
    _q('Formula from Al³⁺ and O²⁻?', 'Al₂O₃', 'Al₃O₂', 'AlO',
        'Two +3 and three −2 sum to zero.'),
    _q('Name CuCl₂ with Cl⁻.', 'Copper(II) chloride', 'Copper(I) chloride',
        'Copper(II) chlorine', 'Two chlorides need Cu²⁺.'),
    _q('Formula from Mg²⁺ and OH⁻?', 'Mg(OH)₂', 'MgOH₂', 'Mg₂OH',
        'Two entire hydroxide groups are required.'),
    _q(
        'Name N₂O.',
        'Dinitrogen monoxide',
        'Nitrogen dioxide',
        'Nitrogen oxide(II)',
        'Two nitrogen atoms and one oxygen set the prefixes.'),
    _q('O atoms in Al₂(SO₄)₃?', '12', '7', '4', '3 × 4 = 12.'),
  ],
  daily: [
    _q(
        'Why would CaNO₃ be wrong for Ca²⁺ and NO₃⁻?',
        'It leaves a net +1 charge',
        'Nitrate must become nitride',
        'It has too many nitrates',
        'One more nitrate is needed, giving Ca(NO₃)₂.'),
    _q(
        'A label reads iron(III) oxide. Why is Fe₃O wrong for O²⁻?',
        'Three Fe³⁺ cannot balance one oxide',
        'III counts oxygen atoms directly',
        'Iron must be negative',
        'III refers to each iron. Two +3 ions balance three −2 ions.'),
  ],
  speed: [
    _q('Prefix for three?', 'Tri-', 'Di-', 'Tetra-', 'Tri- means three.'),
    _q('Name for Cl⁻?', 'Chloride', 'Chlorine', 'Chlorate',
        'This monatomic anion takes -ide.'),
    _q('Net charge of Na₂O?', '0', '+2', '−2',
        'Two sodium ions balance oxide.'),
  ],
);

final _composition = _lesson(
  'chem1.formulas.composition',
  'Percent composition & simplest ratios',
  hook:
      'Two of the three atoms in water are hydrogen, yet hydrogen supplies only about a ninth of its mass.',
  prediction: _q('Which contributes more mass to H₂O?', 'Oxygen', 'Hydrogen',
      'Equal masses', 'One O weighs about sixteen times as much as one H.'),
  goals: [
    'Find molar mass and percent by mass.',
    'Convert mass data to a simplest whole-number formula.'
  ],
  cards: [
    const LearnCard('Mass per mole',
        'A mole counts about 6.022 × 10²³ entities. Atomic masses in u give the same numerical values to classroom precision in grams per mole. Multiply each molar mass by its atom count and add. Use rounded values here.',
        diagram: [
          ('H₂O: H', '2 × 1 = 2 g/mol'),
          ('H₂O: O', '1 × 16 = 16 g/mol'),
          ('Total', '18 g/mol')
        ]),
    const LearnCard('Part over whole',
        'Mass percent = element contribution divided by compound molar mass, times 100. Hydrogen in water contributes 2/18 × 100 ≈ 11.1%. All percentages should total about 100%.',
        quickCheck:
            QuickCheck('Oxygen percentage in water?', '100 − 11.1 = 88.9%.')),
    const LearnCard('Work backward',
        'For percentages imagine 100 g. Divide each element mass by its molar mass to find moles. Divide all amounts by the smallest. If a ratio ends in 1.5, double every ratio before writing the empirical (simplest) formula.',
        quickCheck:
            QuickCheck('Simplify C₆H₁₂O₆.', 'CH₂O: divide each count by six.')),
  ],
  worked: const WorkedExample(
      problem: 'Find percent carbon in CO₂. Use C = 12, O = 16 g/mol.',
      steps: [
        'Oxygen contributes 2 × 16 = 32 g/mol.',
        'Total = 12 + 32 = 44 g/mol.',
        'Carbon fraction = 12/44. Multiply by 100.'
      ],
      answer: 'About 27.3% carbon by mass'),
  hints: [
    'Divide each mass by the corresponding molar mass.',
    'Compare the resulting mole counts.'
  ],
  guided: _q(
      'A sample contains 24 g C and 6 g H. Use 12 and 1 g/mol. Empirical formula?',
      'CH₃',
      'C₄H',
      'C₂H₆',
      '2 mol C to 6 mol H reduces to 1:3.'),
  mistakes: [
    const CommonMistake('Using atom fraction for mass percent.',
        'Weight counts by molar mass.'),
    const CommonMistake('Rounding 1.5 down to 1.',
        'Multiply all ratios by two to clear halves.')
  ],
  recap:
      'Use mass fractions for percentages and mole ratios for formula subscripts.',
  formulas: [
    ('Mass %', '100 × part mass ÷ total mass'),
    ('Moles', 'n = mass ÷ molar mass')
  ],
  practice: [
    _q('Molar mass of O₂ if O = 16 g/mol?', '32 g/mol', '16 g/mol', '8 g/mol',
        'Two oxygens contribute 2 × 16.'),
    _q('A 40 g sample contains 10 g N. Percent N?', '25%', '40%', '10%',
        '10/40 × 100 = 25%.'),
    _q('Simplify H₂O₂ to an empirical formula.', 'HO', 'H₂O', 'HO₂',
        'Divide both counts by two.'),
  ],
  mastery: [
    _q('Molar mass of NH₃ if N = 14 and H = 1 g/mol?', '17 g/mol', '15 g/mol',
        '45 g/mol', '14 + 3 × 1 = 17.'),
    _q('Percent H in CH₄ if C = 12 and H = 1 g/mol?', '25%', '80%', '6.25%',
        '4/16 × 100 = 25%.'),
    _q('Only C and O are present. C is 43%. Percent O?', '57%', '43%', '67%',
        'Subtract from 100%.'),
    _q('Simplest formula for 3 mol N and 6 mol O?', 'NO₂', 'N₂O', 'N₃O₆',
        'Divide both by three.'),
    _q('Ratio Fe:O = 1:1.5. Empirical formula?', 'Fe₂O₃', 'FeO₂', 'Fe₃O₂',
        'Double both terms.'),
  ],
  daily: [
    _q(
        'Why do C₂H₄ and C₃H₆ have equal carbon mass percentages?',
        'Both reduce to CH₂',
        'They have equal molar masses',
        'Both have equal numbers of carbon atoms',
        'Scaling all counts multiplies both part and total by the same factor.'),
    _q(
        'A compound has equal masses of C and O (12 and 16 g/mol). Which has more atoms?',
        'C',
        'O',
        'Equal counts',
        'The smaller molar mass gives more moles for equal grams.'),
  ],
  speed: [
    _q('5 g out of 20 g?', '25%', '5%', '20%', 'One quarter is 25%.'),
    _q('Simplest ratio 4:8?', '1:2', '2:1', '1:4', 'Divide by four.'),
    _q('H atoms in one NH₃?', '3', '1', '4', 'Read the subscript after H.'),
  ],
);

final _bonding = _lesson(
  'chem1.bonding.properties',
  'Bonds, structures & properties',
  hook:
      'Salt crystals and copper both contain charged particles. Only one conducts electricity as a solid.',
  prediction: _q('Which solid conducts?', 'Copper', 'Salt', 'Both equally',
      'Copper has mobile electrons; ions in solid salt are locked in position.'),
  goals: [
    'Distinguish ionic, covalent and metallic structures.',
    'Use mobile charge and attractions to predict properties.'
  ],
  cards: [
    const LearnCard('Ionic lattices',
        'Electron transfer can form ions. The ionic bond is the attraction between opposite charges throughout a repeating lattice. Strong attractions give many salts high melting points. A shift that lines up like charges causes repulsion and fracture.',
        diagram: [
          ('NaCl solid', 'Fixed ions → poor conductor'),
          ('Molten NaCl', 'Mobile ions → conducts'),
          ('NaCl in water', 'Separated mobile ions → conducts')
        ]),
    const LearnCard('Covalent sharing',
        'A covalent bond shares electron pairs between nuclei. Ice consists of discrete H₂O molecules. Melting separates neighbors without breaking O–H bonds. In diamond, bonds connect carbon atoms throughout a network, making it very hard.',
        quickCheck: QuickCheck(
            'Why not predict low melting points for all covalent solids?',
            'Networks require breaking strong bonds, unlike most molecular solids.')),
    const LearnCard('Metallic bonding',
        'Metal atoms contribute electrons shared across many positive cores. These delocalized electrons carry current. Layers can slide while still attracted to the electrons, so many metals bend or flatten without shattering.',
        quickCheck: QuickCheck('What carries current in a copper wire?',
            'Mobile electrons, not the positive cores.')),
  ],
  worked: const WorkedExample(
      problem:
          'An unknown brittle solid insulates as a solid but conducts when molten. Which model fits?',
      steps: [
        'Current requires moving charge.',
        'Melting frees charges that were fixed in the solid.',
        'Brittleness also fits repulsion between shifted ion layers.'
      ],
      answer: 'An ionic lattice is the best fit.'),
  hints: [
    'Check whether the solid already has mobile charge.',
    'Think about sliding layers.'
  ],
  guided: _q(
      'A conducting solid can be drawn into wire. Best model?',
      'Metallic',
      'Ionic',
      'Simple molecular',
      'Mobile electrons allow conduction and bonding persists as layers move.'),
  mistakes: [
    const CommonMistake('Calling electron transfer the bond.',
        'The attraction between ions holds the lattice together.'),
    const CommonMistake('Assuming charge guarantees current.',
        'Charge carriers must be free to move.')
  ],
  recap:
      'Look for mobile charges to explain conductivity and identify the attractions disrupted by melting or bending.',
  formulas: [
    ('Ionic', 'Opposite ions attract'),
    ('Covalent', 'Shared pairs'),
    ('Metallic', 'Cores + delocalized electrons')
  ],
  practice: [
    _q('Bond within H₂?', 'Covalent', 'Metallic', 'Ionic',
        'Two H atoms share a pair.'),
    _q('Current carriers in molten salt?', 'Ions', 'Neutrons',
        'Neutral molecules', 'Ions can move in the liquid.'),
    _q(
        'Why can salt shatter?',
        'Like charges align after a shift',
        'Electrons flow freely',
        'All ions become neutral',
        'Adjacent like charges repel.'),
  ],
  mastery: [
    _q('What binds Na⁺ to Cl⁻?', 'Electrical attraction', 'Shared nuclei',
        'Magnetic poles', 'Opposite charges attract.'),
    _q('Which is a covalent network?', 'Diamond', 'Ice', 'Copper',
        'Carbon bonds continue throughout diamond.'),
    _q(
        'Why is solid NaCl a poor conductor?',
        'Ions cannot travel freely',
        'No charged particles exist',
        'All electrons are mobile',
        'The lattice holds ions in place.'),
    _q(
        'Which model explains metal sheets bending?',
        'Sliding cores remain bonded by shared electrons',
        'Separated gas molecules',
        'Alternating fixed ions repel',
        'Metallic attraction persists across sliding layers.'),
    _q('What mostly weakens on melting ice?', 'Attractions between molecules',
        'O–H covalent bonds', 'Nuclear forces', 'The molecules remain water.'),
  ],
  daily: [
    _q(
        'Sugar and salt both dissolve, but only salt greatly improves water conductivity. Why?',
        'Salt supplies mobile ions',
        'Sugar molecules stop water moving',
        'Salt releases free protons only',
        'Dissolved sugar remains neutral, while salt separates into charged particles.'),
    _q(
        'A solid is hard, insulating and strongly bonded in every direction by shared pairs. Which model fits?',
        'Covalent network',
        'Metallic crystal',
        'Small neutral molecules',
        'Extended shared bonds explain hardness without requiring mobile charge.'),
  ],
  speed: [
    _q('Bond in copper?', 'Metallic', 'Ionic', 'Molecular',
        'Electrons spread across metal cores.'),
    _q('Shared pair bond?', 'Covalent', 'Ionic', 'Nuclear',
        'Two nuclei attract the shared pair.'),
    _q('Mobile in a metal wire?', 'Electrons', 'Protons', 'Nuclei',
        'Delocalized electrons carry current.'),
  ],
);

final _polarity = _lesson(
  'chem1.bonding.polarity',
  'Lewis structures, shape & polarity',
  hook:
      'Both water and carbon dioxide contain polar bonds. Only one has a permanent molecular dipole.',
  prediction: _q('Which is polar?', 'H₂O', 'CO₂', 'Neither',
      'Bent water has bond dipoles that do not cancel.'),
  goals: [
    'Count electron regions to predict simple shapes.',
    'Combine bond dipoles to classify molecular polarity.'
  ],
  cards: [
    const LearnCard('Draw the electrons',
        'A Lewis diagram uses lines for shared pairs and dots for lone pairs. Count valence electrons, connect outer atoms to the center, then distribute remaining pairs. H needs two electrons; C, N and O usually need eight. Make multiple bonds if needed.',
        diagram: [
          ('Water budget', '2 × 1 + 6 = 8 electrons'),
          ('H–O–H', 'Two bonds use 4 electrons'),
          ('Remaining 4', 'Two lone pairs on oxygen')
        ]),
    const LearnCard('Repelling regions',
        'In the VSEPR model electron regions spread apart. Each single, double or triple bond counts as one region; each lone pair adds one. Two regions point opposite ways, three form a flat triangle, four a tetrahedron. Name molecular shape using atoms only.',
        quickCheck: QuickCheck(
            'Four regions with two lone pairs and two bonds?',
            'Bent, as in water.')),
    const LearnCard('Which way is the pull?',
        'Electronegativity measures attraction for bonding electrons. In O–H, O pulls harder and is partially negative. Picture a dipole arrow toward O. Equal opposite arrows cancel; angled arrows may leave a net pull.',
        quickCheck:
            QuickCheck('Is Cl–Cl polar?', 'No. Identical atoms pull equally.')),
  ],
  worked: const WorkedExample(
      problem: 'Why is CO₂ nonpolar?',
      steps: [
        'Use 4 + 2 × 6 = 16 electrons. O=C=O uses eight; two lone pairs on each O use eight more.',
        'Two bonding regions and no lone pairs on C give a straight line.',
        'Both O atoms pull equally in opposite directions.'
      ],
      answer: 'The two bond dipoles cancel.'),
  hints: [
    'Count the two O–H bonds and two lone pairs.',
    'Do the arrows point exactly opposite ways?'
  ],
  guided: _q(
      'Shape and polarity of water?',
      'Bent and polar',
      'Linear and nonpolar',
      'Bent and nonpolar',
      'Its angled O–H pulls leave a net dipole toward O.'),
  mistakes: [
    const CommonMistake('Counting a double bond twice for shape.',
        'Count one direction to each bonded atom.'),
    const CommonMistake('Calling every molecule with polar bonds polar.',
        'Check the directions and sizes of all pulls.')
  ],
  recap:
      'Draw electrons, count regions, locate the atoms and add bond pulls in their actual directions.',
  formulas: [
    ('2 / 3 / 4 regions', 'Linear / triangular / tetrahedral arrangement'),
    ('Nonpolar molecule', 'Net dipole = 0')
  ],
  practice: [
    _q('Electrons in one Lewis line?', '2', '1', '4', 'It represents a pair.'),
    _q('Regions in a triple bond?', '1', '2', '3',
        'It points toward one atom.'),
    _q('More electronegative end of O–H?', 'O', 'H', 'Neither',
        'O attracts shared electrons more strongly.'),
  ],
  mastery: [
    _q('Total valence electrons of NH₃ (N = 5, H = 1)?', '8', '6', '5',
        '5 + 3 × 1 = 8.'),
    _q('Four bonding regions, no lone pairs. Shape?', 'Tetrahedral', 'Linear',
        'Bent', 'Four regions spread in three dimensions.'),
    _q('Two regions without lone pairs give which angle?', '180°', '90°',
        '120°', 'Opposite directions maximize separation.'),
    _q('Which bond is nonpolar?', 'O=O', 'O–H', 'C=O',
        'The same element pulls equally at both ends.'),
    _q('Equal opposite polar bonds give what net dipole?', 'Zero',
        'Twice one pull', 'One pull', 'Equal opposite vectors cancel.'),
  ],
  daily: [
    _q(
        'A symmetric linear molecule has two equal bond dipoles. What happens if it bends while the pulls stay equal?',
        'A net dipole appears',
        'Both bonds become nonpolar',
        'Cancellation stays exact',
        'The arrows are no longer opposite.'),
    _q(
        'Why can a linear molecule with unlike end atoms be polar?',
        'Opposite pulls can differ in size',
        'All linear molecules are polar',
        'Its bonds must be bent',
        'Only equal, opposite vectors cancel completely.'),
  ],
  speed: [
    _q('Shape of CO₂?', 'Linear', 'Bent', 'Pyramidal',
        'Two regions surround C.'),
    _q('Lone pairs on O in H₂O?', '2', '1', '0',
        'Four electrons remain outside bonds.'),
    _q('Is H₂ polar?', 'No', 'Yes', 'Only at one end',
        'Both H atoms pull equally.'),
  ],
);

final _gasLaws = _lesson(
  'chem2.gases.laws',
  'Moving particles & gas laws',
  hook:
      'A sealed flexible bag looks puffier on a mountain even without adding air.',
  prediction: _q(
      'If outside pressure falls at constant temperature, a flexible gas sample…',
      'Expands',
      'Shrinks',
      'Loses molecules',
      'It expands until its pressure balances the surroundings.'),
  goals: [
    'Explain pressure and temperature with particle motion.',
    'Solve changes of state for a fixed amount of ideal gas.'
  ],
  cards: [
    const LearnCard('A collision model',
        'Ideal gas particles move randomly, occupy negligible space and have no attractions. Elastic collisions conserve total kinetic energy. Impacts on walls cause pressure. Mean translational kinetic energy is proportional to absolute temperature T in kelvin.',
        diagram: [
          ('Smaller volume', 'More frequent wall impacts → P rises at fixed T'),
          ('Higher T', 'Faster, harder impacts → P rises at fixed V'),
          ('Kelvin', 'T = °C + 273.15')
        ]),
    const LearnCard('Hold one variable fixed',
        'For fixed moles, Boyle’s law gives P × V constant at fixed T. Charles’s law gives V/T constant at fixed P. At fixed V, P/T is constant. Use absolute pressure and temperature.',
        quickCheck: QuickCheck('Double V at fixed T?',
            'Pressure halves because PV stays constant.')),
    const LearnCard('Combine changes',
        'For a closed ideal gas, compare PV/T before and after. Isolate the unknown. In a volume calculation multiply the old volume by old pressure over new pressure and new temperature over old temperature.',
        quickCheck: QuickCheck('Why not use Celsius ratios?',
            'Zero Celsius is not zero absolute temperature.')),
  ],
  worked: const WorkedExample(
      problem:
          'A fixed amount of ideal gas occupies 3 L at 100 kPa and 300 K. It changes to 150 kPa and 450 K. Find V₂ and explain why a higher pressure need not mean a smaller volume.',
      steps: [
        'Rearrange P₁V₁/T₁ = P₂V₂/T₂ to isolate V₂ = V₁ × (P₁/P₂) × (T₂/T₁). Both ratios are unitless.',
        'Imagine compression at 300 K first: 3 L × 100/150 = 2 L. Pressure goes up, so volume falls.',
        'Now imagine heating at 150 kPa: 2 L × 450/300 = 3 L. Heating offsets the compression.',
        'Check: PV/T is 100 × 3/300 = 1 kPa·L/K initially and 150 × 3/450 = 1 kPa·L/K finally.'
      ],
      answer:
          '3 L. Pressure and absolute temperature rose by the same factor.'),
  hints: [
    'Convert both Celsius temperatures to kelvin by adding 273.',
    'At fixed amount, V₂ = V₁ × (P₁/P₂) × (T₂/T₁).',
    'Pressure doubles but absolute temperature rises by only 20%. Should the gas occupy more or less space?'
  ],
  guided: _q(
      'A fixed amount of ideal gas occupies 5 L at 100 kPa and 27 °C. Find its volume at 200 kPa and 87 °C. Use 0 °C ≈ 273 K.',
      '3 L',
      '6 L',
      '12 L',
      'The temperatures are 300 K and 360 K. Compression alone gives 5 × 100/200 = 2.5 L. Heating then gives 2.5 × 360/300 = 3 L.'),
  mistakes: [
    const CommonMistake(
        'Doubling °C to double kinetic energy.', 'Use kelvin ratios.'),
    const CommonMistake('Making P and V rise together at fixed T.',
        'For fixed moles, keep their product constant.')
  ],
  recap:
      'Kelvin temperature tracks mean translational kinetic energy. At fixed temperature, expanding a closed gas lowers its pressure. Use absolute pressure and temperature in gas laws.',
  formulas: [
    ('Combined law', 'P₁V₁/T₁ = P₂V₂/T₂'),
    ('Kelvin', 'T = °C + 273.15')
  ],
  practice: [
    _q('27 °C is about…', '300 K', '246 K', '27 K', '27 + 273.15 ≈ 300.'),
    _q('Source of gas pressure?', 'Wall impacts', 'Particle color',
        'Attraction to the floor only', 'Impacts exert force over area.'),
    _q('Double T in kelvin at fixed n and V. Pressure?', 'Doubles', 'Halves',
        'Unchanged', 'P/T stays constant.'),
  ],
  mastery: [
    _q('2 L at 90 kPa expands to 6 L at fixed n,T. New P?', '30 kPa', '270 kPa',
        '45 kPa', '90 × 2/6 = 30.'),
    _q('4 L at 400 K cools to 300 K at fixed n,P. New V?', '3 L', '5.33 L',
        '1 L', '4 × 300/400 = 3.'),
    _q('At fixed n,V, 80 kPa at 200 K becomes what at 300 K?', '120 kPa',
        '40 kPa', '53 kPa', '80 × 300/200 = 120.'),
    _q(
        'What stays constant for a fixed ideal gas as P, V and T vary together?',
        'PV/T',
        'PT/V',
        'PVT',
        'Pressure times volume scales with kelvin temperature.'),
    _q(
        'Same T for helium and neon. Same mean…',
        'Translational kinetic energy',
        'Speed',
        'Particle mass',
        'Mean translational energy depends on T, not mass.'),
  ],
  daily: [
    _q(
        'A sealed rigid container cools. Why does its pressure fall?',
        'Wall impacts become less frequent and weaker',
        'Molecules disappear',
        'Volume expands',
        'Lower T means less mean kinetic energy at fixed volume.'),
    _q(
        'For fixed moles both P and V double. What must happen to T?',
        'Quadruple',
        'Double',
        'Stay fixed',
        'PV grows by 2 × 2, so kelvin T must grow fourfold.'),
  ],
  speed: [
    _q('0 °C is about…', '273 K', '0 K', '100 K', 'Add 273.15.'),
    _q('Boyle’s fixed temperature product?', 'PV', 'P/V', 'P + V',
        'P varies inversely with V.'),
    _q('Fixed n,T: halve V. Pressure?', 'Doubles', 'Halves', 'Unchanged',
        'PV stays constant.'),
  ],
);

final _mixtures = _lesson(
  'chem2.gases.mixtures',
  'Ideal gas & partial pressures',
  hook:
      'Air has one total pressure, yet oxygen supplies only a fraction of it.',
  prediction: _q(
      'If a gas makes up 20% of ideal air molecules, what share of pressure does it supply?',
      '20%',
      '80%',
      'Depends only on mass',
      'At shared volume and temperature, pressure scales with molecule count.'),
  goals: [
    'Solve PV = nRT with compatible units.',
    'Use Dalton’s law and mole fractions for ideal mixtures.'
  ],
  cards: [
    const LearnCard('Add the amount',
        'The ideal gas law PV = nRT connects pressure P, volume V, amount n in moles and kelvin temperature T. Use R ≈ 8.31 L·kPa/(mol·K) for liters and kPa. Low pressures and high temperatures often favor ideal behavior.',
        diagram: [
          ('1 mol at 300 K', 'nRT ≈ 2493 L·kPa'),
          ('Volume 24.93 L', 'P ≈ 100 kPa'),
          ('Volume 49.86 L', 'P ≈ 50 kPa')
        ]),
    const LearnCard('Share the space',
        'Each ideal gas contributes the pressure it would exert alone in the entire container. Dalton’s law adds these partial pressures. If a gas sample includes water vapor, subtract its pressure to get dry gas pressure.',
        quickCheck: QuickCheck(
            'Total 101 kPa, water vapor 3 kPa. Dry gas?', '98 kPa.')),
    const LearnCard('Use mole fraction',
        'Divide moles of one component by all moles to get its mole fraction x. Because each gas shares T and V, multiplying x by total pressure gives its partial pressure.',
        quickCheck: QuickCheck('1 mol He mixed with 3 mol Ne: helium fraction?',
            '1/(1 + 3) = 0.25.')),
  ],
  worked: const WorkedExample(
      problem:
          '2 mol He and 1 mol Ne share 24.93 L at 300 K. Find total and neon pressure. Use R = 8.31.',
      steps: [
        'Total amount = 3 mol.',
        'P = 3 × 8.31 × 300/24.93 = 300 kPa.',
        'Neon represents one third of the moles.'
      ],
      answer: '300 kPa total; 100 kPa neon'),
  hints: [
    'Find total moles first.',
    'Multiply the oxygen fraction by total pressure.'
  ],
  guided: _q('2 mol O₂ and 6 mol N₂ at 120 kPa total. Oxygen pressure?',
      '30 kPa', '40 kPa', '90 kPa', '2/8 × 120 = 30 kPa.'),
  mistakes: [
    const CommonMistake('Using atm with R = 8.31 L·kPa/(mol·K).',
        'Convert pressure to kPa for this R.'),
    const CommonMistake('Dividing by moles of the other gas.',
        'Use total moles in the denominator.')
  ],
  recap:
      'PV = nRT applies to each ideal component and the whole mixture. Mole fraction gives pressure fraction.',
  formulas: [
    ('Gas law', 'PV = nRT'),
    ('Partial pressure', 'Pᵢ = (nᵢ/n total) × P total')
  ],
  practice: [
    _q('Partial pressures 35 and 65 kPa. Total?', '100 kPa', '30 kPa', '50 kPa',
        'Add both contributions.'),
    _q('3 mol out of 5 mol gives x = ?', '0.6', '1.67', '0.3', '3/5 = 0.6.'),
    _q('Rearrange for volume.', 'nRT/P', 'P/nRT', 'nRP/T', 'Divide PV by P.'),
  ],
  mastery: [
    _q('1 mol at 300 K in 8.31 L, R = 8.31 L·kPa/(mol·K). Find P.', '300 kPa',
        '100 kPa', '8.31 kPa', '8.31 cancels, leaving 300.'),
    _q('Find n if PV = 4986 L·kPa and RT = 2493 L·kPa/mol.', '2 mol', '0.5 mol',
        '3 mol', 'Divide PV by RT.'),
    _q('Wet gas pressure 99 kPa includes 4 kPa vapor. Dry pressure?', '95 kPa',
        '103 kPa', '4 kPa', 'Subtract the vapor contribution.'),
    _q('Gas fraction 0.3 at 200 kPa. Partial pressure?', '60 kPa', '140 kPa',
        '30 kPa', '0.3 × 200 = 60.'),
    _q(
        'When is ideal behavior most likely?',
        'Low P, high T',
        'High P, low T',
        'Near condensation',
        'Separated, energetic particles are less affected by attractions.'),
  ],
  daily: [
    _q(
        'Add neon to helium at fixed T and V. What happens to helium partial pressure?',
        'Unchanged',
        'Increases with total pressure',
        'Falls to zero',
        'Helium’s own nRT/V is unchanged despite a smaller mole fraction.'),
    _q(
        'Equal moles of light helium and heavy argon share an ideal mixture. Which contributes more pressure?',
        'Neither; contributions match',
        'Argon',
        'Helium',
        'Both have the same n, T and V in PV = nRT.'),
  ],
  speed: [
    _q('Gas law temperature unit?', 'K', '°C', '°F',
        'The gas law requires absolute temperature.'),
    _q('Half of 90 kPa?', '45 kPa', '180 kPa', '9 kPa', '0.5 × 90 = 45.'),
    _q('Sum of gas mole fractions?', '1', '0', '10',
        'All component moles sum to the total.'),
  ],
);

final _forces = _lesson(
  'chem2.liquids.forces',
  'Attractions between molecules',
  hook:
      'Water beads on wax. A tiny droplet can hold its shape because its molecules attract one another.',
  prediction: _q(
      'What does a water molecule lose as it evaporates?',
      'Many attractions to neighbors',
      'One oxygen atom',
      'Both covalent bonds',
      'Vapor still contains H₂O molecules, now farther apart.'),
  goals: [
    'Identify dispersion, dipole and hydrogen-bond attractions.',
    'Relate intermolecular forces to boiling, evaporation and solubility.'
  ],
  cards: [
    const LearnCard('Temporary and permanent poles',
        'All molecules have London dispersion forces: momentary electron shifts induce dipoles in neighbors. Larger, more easily distorted clouds often give stronger dispersion. Polar molecules also orient positive ends toward negative ends in dipole–dipole attractions.',
        diagram: [
          ('CH₄', 'Nonpolar → dispersion'),
          ('HCl', 'Polar → dispersion + dipole forces'),
          ('H₂O', 'Also forms hydrogen bonds')
        ]),
    const LearnCard('Hydrogen bonding',
        'When H is bonded to N, O or F, it can be strongly attracted to a lone pair on nearby N, O or F. In O–H···O, the solid line is covalent and the dots show a hydrogen bond between molecules.',
        quickCheck: QuickCheck('Can CH₄ form hydrogen bonds with itself?',
            'No. Its H atoms are attached to carbon.')),
    const LearnCard('From attractions to properties',
        'Stronger attractions make escape into vapor harder. At equal temperature this often lowers vapor pressure. Boiling occurs when vapor pressure reaches external pressure. Polar water stabilizes ions by pointing its O end toward cations and H ends toward anions, but mixes poorly with nonpolar oil.',
        quickCheck: QuickCheck(
            'At a lower external pressure, when can a liquid boil?',
            'At a lower temperature, since less vapor pressure is required.')),
  ],
  worked: const WorkedExample(
      problem:
          'Why does ethanol, CH₃CH₂OH, boil higher than dimethyl ether, CH₃OCH₃, at equal pressure?',
      steps: [
        'Both have the same formula and similar mass, and both are polar.',
        'Only ethanol has O–H groups to donate hydrogen bonds to neighbors.',
        'Separating ethanol molecules requires more energy.'
      ],
      answer:
          'Ethanol’s intermolecular hydrogen bonds raise its boiling point.'),
  hints: [
    'Look for H directly attached to O.',
    'Compare the ease of escaping into vapor.'
  ],
  guided: _q(
      'Which has stronger self-association through hydrogen bonds?',
      'H₂O',
      'H₂S',
      'CH₄',
      'Water has both O–H bonds and available lone pairs on oxygen.'),
  mistakes: [
    const CommonMistake('Calling the internal O–H bond a hydrogen bond.',
        'Look for the attraction from H to a neighboring lone pair.'),
    const CommonMistake('Assuming nonpolar molecules never attract.',
        'Dispersion acts even between nonpolar particles.')
  ],
  recap:
      'Identify available attractions, then ask how easily molecules can separate or interact with a solvent.',
  formulas: [
    ('Boiling condition', 'Vapor pressure = external pressure'),
    ('Hydrogen bond', 'O–H···O')
  ],
  practice: [
    _q('Attraction present in all molecules?', 'Dispersion', 'Hydrogen bonding',
        'Permanent dipole forces', 'All electron clouds fluctuate.'),
    _q('Which end of water points toward Na⁺?', 'Oxygen', 'Hydrogen', 'Neither',
        'Oxygen is partially negative.'),
    _q(
        'Main force between nonpolar I₂ molecules?',
        'Dispersion',
        'Hydrogen bonding',
        'Ionic bonding',
        'Temporary dipoles induce neighboring dipoles.'),
  ],
  mastery: [
    _q('Which can hydrogen-bond to itself?', 'NH₃', 'CO₂', 'CH₄',
        'N–H bonds and a lone pair allow neighboring attractions.'),
    _q(
        'Why is dispersion often stronger in larger similar molecules?',
        'Their electron clouds distort more easily',
        'They are always ionic',
        'They have no electrons',
        'Distortion creates stronger temporary dipoles.'),
    _q(
        'Stronger attractions in comparable liquids usually give…',
        'Lower vapor pressure at equal T',
        'Lower boiling point at equal pressure',
        'More rapid evaporation at equal T',
        'Fewer molecules escape.'),
    _q(
        'Why does water mix poorly with oil?',
        'Oil cannot replace strong water attractions well',
        'Oil has no intermolecular forces',
        'Water is nonpolar',
        'Nonpolar oil cannot substitute effectively for water’s hydrogen-bond network.'),
    _q(
        'What breaks most directly when molecular water boils?',
        'Intermolecular attractions',
        'O–H covalent bonds',
        'Atomic nuclei',
        'Vaporization separates intact molecules.'),
  ],
  daily: [
    _q(
        'Two similar liquids have vapor pressures 20 and 40 kPa at one temperature. Which likely has stronger attractions?',
        'The 20 kPa liquid',
        'The 40 kPa liquid',
        'They must match',
        'Lower equilibrium vapor pressure suggests fewer molecules can escape at that temperature.'),
    _q(
        'Why does water boil at lower temperature on a mountain even though O–H bonds are unchanged?',
        'External pressure is lower',
        'Oxygen loses electrons',
        'Hydrogen bonds become covalent',
        'The vapor pressure needed to match the surroundings is lower.'),
  ],
  speed: [
    _q('Is water polar?', 'Yes', 'No', 'Only as ice',
        'Its bent dipoles do not cancel.'),
    _q('H-bond donor group?', 'O–H', 'C–H in methane', 'C=O alone',
        'Hydrogen bonded to oxygen can donate.'),
    _q('Intermolecular means…', 'Between molecules', 'Within a nucleus',
        'Inside one atom', 'Inter- means between.'),
  ],
);

final _solutions = _lesson(
  'chem2.liquids.solutions',
  'Concentration & colligative changes',
  hook:
      'Salt lowers the freezing point of water. The number of dissolved particles matters more than their size.',
  prediction: _q(
      'At equal low molality, which usually lowers freezing point more?',
      'NaCl',
      'Sugar that stays molecular',
      'Both equally',
      'NaCl forms two ions per formula unit in the ideal limit.'),
  goals: [
    'Calculate molarity, dilution and molality.',
    'Predict boiling elevation and freezing depression using dissolved particle counts.'
  ],
  cards: [
    const LearnCard('Moles per liter',
        'A solution is uniform. The solute dissolves in the solvent. Molarity M divides solute moles by liters of final solution. Adding only solvent leaves solute moles unchanged, so M₁V₁ = M₂V₂.',
        diagram: [
          ('Before', '0.20 mol / 0.50 L = 0.40 M'),
          ('Add solvent', 'Solute stays at 0.20 mol'),
          ('After', '0.20 mol / 1.00 L = 0.20 M')
        ]),
    const LearnCard('Moles per kilogram',
        'Molality m instead divides solute moles by kilograms of solvent alone. A solution containing 0.30 mol solute in 600 g water is 0.30/0.600 = 0.50 mol/kg. Mass does not change with thermal expansion.',
        quickCheck: QuickCheck('Which denominator is used in molarity?',
            'Liters of the whole solution.')),
    const LearnCard('Count particles',
        'In dilute ideal solutions a nonvolatile solute lowers solvent vapor pressure, raises boiling point and lowers freezing point. Multiply molality by solvent constant K and particle factor i. Ideally sugar has i = 1 and NaCl has i = 2. Actual values can differ because ions interact.',
        quickCheck: QuickCheck('Ideal i for CaCl₂?',
            'Three: one calcium ion and two chloride ions.')),
  ],
  worked: const WorkedExample(
      problem:
          'Find the freezing point of 0.10 mol NaCl in 0.50 kg water. Assume i = 2, Kf = 1.86 °C·kg/mol and pure water freezes at 0 °C.',
      steps: [
        'Molality = 0.10/0.50 = 0.20 mol/kg.',
        'Freezing depression = iKf m = 2 × 1.86 × 0.20 = 0.744 °C.',
        'Subtract the depression from the pure freezing point.'
      ],
      answer: 'About −0.74 °C'),
  hints: [
    'Divide 0.15 mol by 0.50 kg.',
    'Use i = 1 and add the elevation to 100 °C.'
  ],
  guided: _q(
      '0.15 mol sugar in 0.50 kg water. Kb = 0.50 °C·kg/mol. Normal boiling point if pure water boils at 100 °C?',
      '100.15 °C',
      '99.85 °C',
      '100.30 °C',
      'Elevation = 1 × 0.50 × 0.30 = 0.15 °C.'),
  mistakes: [
    const CommonMistake(
        'Using mL directly for mol/L.', 'Convert mL to L before dividing.'),
    const CommonMistake('Adding freezing depression.', 'Subtract ΔTf; add ΔTb.')
  ],
  recap:
      'M uses solution volume; m uses solvent mass. Colligative changes scale with effective particle molality.',
  formulas: [
    ('Molarity', 'M = n/V in mol/L'),
    ('Dilution', 'M₁V₁ = M₂V₂'),
    ('Changes', 'ΔTf = iKf m; ΔTb = iKb m')
  ],
  practice: [
    _q('0.25 mol in 500 mL solution. M?', '0.50 M', '0.125 M', '0.0005 M',
        '500 mL = 0.500 L; divide 0.25 by 0.500.'),
    _q('0.60 mol in 2 kg solvent. Molality?', '0.30 mol/kg', '1.2 mol/kg',
        '3.33 mol/kg', '0.60/2 = 0.30.'),
    _q('What stays fixed in simple dilution?', 'Moles of solute', 'Volume',
        'Molarity', 'Only solvent is added.'),
  ],
  mastery: [
    _q('Moles in 0.40 L of 2.0 M solution?', '0.80 mol', '5.0 mol', '0.20 mol',
        'n = MV = 2.0 × 0.40.'),
    _q('100 mL of 3 M diluted to 600 mL. Final M?', '0.5 M', '18 M', '3 M',
        '3 × 100/600 = 0.5.'),
    _q('Mass denominator for molality?', 'kg solvent', 'kg solution',
        'g solute', 'Exclude the dissolved solute mass.'),
    _q('Ideal i for K₂SO₄ separating into 2 K⁺ and SO₄²⁻?', '3', '2', '7',
        'Two cations plus one anion.'),
    _q('Sugar at 0.4 mol/kg with Kf = 2 °C·kg/mol. Freezing depression?',
        '0.8 °C', '5 °C', '0.2 °C', 'i = 1 so 1 × 2 × 0.4 = 0.8.'),
  ],
  daily: [
    _q(
        'A sealed solution expands slightly on warming. Which concentration decreases?',
        'Molarity only',
        'Molality only',
        'Both',
        'Volume increases but moles and solvent mass stay fixed.'),
    _q(
        'Which ideal sugar molality matches the freezing change of 0.10 mol/kg NaCl in water?',
        '0.20 mol/kg',
        '0.05 mol/kg',
        '0.10 mol/kg',
        'NaCl yields two particles per unit, so sugar needs twice the molality.'),
  ],
  speed: [
    _q('250 mL in liters?', '0.25 L', '2.5 L', '0.025 L', 'Divide by 1000.'),
    _q('Molarity unit?', 'mol/L', 'mol/kg', 'g/mol',
        'Moles per liter of solution.'),
    _q('Ideal i of glucose?', '1', '2', '6', 'Each molecule stays intact.'),
  ],
);

final _ratios = _lesson(
  'chem2.reactions.ratios',
  'Balanced equations & mole ratios',
  hook: 'A chemical equation is both an atom inventory and a recipe in moles.',
  prediction: _q(
      'May you balance an equation by changing H₂O into H₂O₂?',
      'No, it changes the substance',
      'Yes, both contain oxygen',
      'Only for liquids',
      'A coefficient changes amount. A subscript changes composition.'),
  goals: [
    'Balance equations by conserving each element.',
    'Convert between grams, moles and particles using a balanced ratio.'
  ],
  cards: [
    const LearnCard('Count each side',
        'Reactants appear left of the arrow and products right. Atoms rearrange rather than disappear. A coefficient multiplies every atom in its formula. In photosynthesis a simplified net equation is 6CO₂ + 6H₂O → C₆H₁₂O₆ + 6O₂.',
        diagram: [
          ('Carbon', 'Left 6 → right 6'),
          ('Hydrogen', 'Left 12 → right 12'),
          ('Oxygen', 'Left 12 + 6 → right 6 + 12')
        ]),
    const LearnCard('Choose coefficients',
        'For Mg + O₂ → MgO, balance oxygen first by putting 2 before MgO. Then balance magnesium with 2 before Mg. Check: 2Mg + O₂ → 2MgO. Use the smallest whole-number set.',
        quickCheck: QuickCheck('How many O atoms in 3O₂?', '3 × 2 = 6.')),
    const LearnCard('Bridge with moles',
        'A mole is about 6.022 × 10²³ specified particles. Divide grams by molar mass to find moles. Multiply by the wanted coefficient over the given coefficient. Convert back to grams with the new molar mass, or to particles with the mole count constant.',
        quickCheck: QuickCheck('How many molecules in 0.50 mol O₂?',
            'About 3.011 × 10²³ molecules.')),
  ],
  worked: const WorkedExample(
      problem:
          'In 2Mg + O₂ → 2MgO, what mass of MgO corresponds to 12 g Mg with excess O₂? Use 24 and 40 g/mol for Mg and MgO.',
      steps: [
        '12 g ÷ 24 g/mol = 0.50 mol Mg.',
        'Multiply by 2 mol MgO / 2 mol Mg = 1.',
        '0.50 mol MgO × 40 g/mol = 20 g. Oxygen supplies the extra mass.'
      ],
      answer: '20 g MgO'),
  hints: [
    'Divide grams of CO₂ by its molar mass before using the equation.',
    'Six moles of CO₂ correspond to one mole of glucose. Convert the glucose amount back to grams.'
  ],
  guided: _q(
      '6CO₂ + 6H₂O → C₆H₁₂O₆ + 6O₂. Theoretical glucose mass from 132 g CO₂ with enough water? Use 44 g/mol for CO₂ and 180 g/mol for glucose.',
      '90 g',
      '22 g',
      '540 g',
      '132/44 = 3 mol CO₂. The 6:1 mole ratio gives 3/6 = 0.5 mol glucose, or 0.5 × 180 = 90 g. The ratio does not apply directly to grams.'),
  mistakes: [
    const CommonMistake(
        'Changing a formula to balance atoms.', 'Adjust coefficients only.'),
    const CommonMistake('Applying coefficients to grams directly.',
        'Convert grams to moles before using the ratio.')
  ],
  recap:
      'Balance atoms first. Move from grams to moles, apply the coefficient ratio, then convert to the requested unit.',
  formulas: [
    ('Moles', 'n = mass / molar mass'),
    (
      'Conversion',
      'n wanted = n given × wanted coefficient / given coefficient'
    ),
    ('Particles', 'N ≈ n × 6.022 × 10²³ per mol')
  ],
  practice: [
    _q('O atoms in 2CO₂?', '4', '2', '3',
        'The coefficient doubles both oxygens.'),
    _q('Moles in 88 g CO₂ at 44 g/mol?', '2 mol', '0.5 mol', '44 mol',
        '88 ÷ 44 = 2.'),
    _q('Mg:O₂ mole ratio in 2Mg + O₂ → 2MgO?', '2:1', '1:2', '2:2',
        'Read the reactant coefficients.'),
  ],
  mastery: [
    _q('Which balances Fe + O₂ → Fe₂O₃ in that order?', '4, 3, 2', '2, 3, 1',
        '1, 1, 1', 'Both sides then have four Fe and six O.'),
    _q('H atoms in 3Ca(OH)₂?', '6', '3', '2',
        'Each unit has two H; three units have six.'),
    _q('Mass of 0.25 mol water at 18 g/mol?', '4.5 g', '72 g', '18 g',
        'Multiply 0.25 by 18.'),
    _q('CaCO₃ → CaO + CO₂. CO₂ from 2.5 mol CaCO₃ at completion?', '2.5 mol',
        '5 mol', '7.5 mol', 'The ratio is one to one.'),
    _q(
        'O atoms in 1 mol O₂?',
        'About 1.204 × 10²⁴',
        'About 6.022 × 10²³',
        'About 3.011 × 10²³',
        'Each of the 6.022 × 10²³ molecules contains two atoms.'),
  ],
  daily: [
    _q(
        'Why can 10 g of metal form more than 10 g of oxide without violating conservation?',
        'Oxygen adds mass',
        'Atoms gain extra protons',
        'The equation creates mass',
        'The reactant mass includes the oxygen taken up.'),
    _q(
        'In 2A → B, A is 30 g/mol and B is 60 g/mol. Why does 60 g A give 60 g B rather than 30 g?',
        'Half as many moles each weigh twice as much',
        'The coefficient ratio is 1:1',
        'Molar masses do not matter',
        '2 mol A become 1 mol B. Both amounts weigh 60 g.'),
  ],
  speed: [
    _q('C atoms in 5CO₂?', '5', '10', '1', 'Five molecules each have one C.'),
    _q('Moles in 36 g at 18 g/mol?', '2', '18', '0.5', '36 ÷ 18 = 2.'),
    _q('Which changes when balancing?', 'Coefficients', 'Element symbols',
        'Subscripts', 'Keep each substance unchanged.'),
  ],
);

final _yield = _lesson(
  'chem2.reactions.yield',
  'Limiting reactants & percent yield',
  hook:
      'A plant has abundant water but little available carbon dioxide. Even ideal conversion cannot make unlimited glucose.',
  prediction: _q(
      'Is the reactant with fewer moles always limiting?',
      'No, compare required ratios',
      'Yes, always',
      'Only the heavier one limits',
      'A reactant may be needed in a much larger proportion.'),
  goals: [
    'Identify a limiting reactant and calculate excess remaining.',
    'Distinguish theoretical, actual and percent yield.'
  ],
  cards: [
    const LearnCard('Compare complete reaction amounts',
        'In a balanced equation divide available moles of each reactant by its coefficient. The smallest result limits the reaction. Equal results for two reactants in a two-reactant equation mean neither is left over at completion.',
        diagram: [
          ('2A + B → 3C', 'Available: 6 mol A, 4 mol B'),
          ('A capacity', '6/2 = 3'),
          ('B capacity', '4/1 = 4 → B is excess')
        ]),
    const LearnCard('Use the limiting amount',
        'Multiply the smallest quotient by the product coefficient for theoretical yield. In the diagram 3 × 3 = 9 mol C. Find unused B by subtracting what reacted: 4 − 3 × 1 = 1 mol.',
        quickCheck: QuickCheck('Would adding more B alone increase yield?',
            'No, A still runs out first.')),
    const LearnCard('Compare actual recovery',
        'Theoretical yield assumes complete conversion as written and no losses. Actual yield is measured. Percent yield compares actual with theoretical in matching units. Loss during separation or competing reactions can lower it.',
        quickCheck: QuickCheck('How can an apparent yield exceed 100%?',
            'Residual solvent or impurities can inflate the measured mass.')),
  ],
  worked: const WorkedExample(
      problem:
          'CaCl₂ + 2NaHCO₃ → CaCO₃ + 2NaCl + CO₂ + H₂O. With 3 mol CaCl₂ and 4 mol NaHCO₃, find theoretical CaCO₃ mass and percent yield if 160 g is recovered. Use 100 g/mol for CaCO₃.',
      steps: [
        'CaCl₂ alone could supply 3 × 1/1 = 3 mol CaCO₃. NaHCO₃ alone could supply 4 × 1/2 = 2 mol CaCO₃.',
        'Choose the smaller amount. NaHCO₃ limits production even though more moles of it were available.',
        'Convert before comparing masses: 2 mol × 100 g/mol = 200 g theoretical CaCO₃.',
        'Yield = 100 × 160 g/200 g = 80%. Both masses refer to the same product.'
      ],
      answer: '200 g theoretical CaCO₃; 80% yield.'),
  hints: [
    'Compare the number of reaction units possible: 8/2 from A versus 3/1 from B.',
    'Multiply the smaller result by the coefficient of C. That maximum, not the starting amount of B, is the denominator for yield.'
  ],
  guided: _q(
      '2A + B → 3C. Starting with 8 mol A and 3 mol B, 7.2 mol C is recovered. Percent yield?',
      '80%',
      '60%',
      '90%',
      'A could supply 4 reaction units but B supplies only 3. The maximum is 3 × 3 = 9 mol C, not 12 mol. Yield = 100 × 7.2/9 = 80%.'),
  mistakes: [
    const CommonMistake('Comparing raw masses.',
        'Convert to moles and divide by coefficients.'),
    const CommonMistake('Dividing theoretical by actual.',
        'Put measured yield on top and the predicted maximum below.')
  ],
  recap:
      'The smallest reactant quotient sets the maximum. Actual yield divided by that product maximum gives recovery fraction.',
  formulas: [
    ('Reaction amount', 'Minimum of n / coefficient'),
    ('Yield %', '100 × actual / theoretical')
  ],
  practice: [
    _q('A + B → C with 5 mol A and 2 mol B. Limiting?', 'B', 'A',
        'Neither in excess', 'The one-to-one reaction runs out of B first.'),
    _q('12 g recovered from 15 g predicted. Yield?', '80%', '125%', '20%',
        '100 × 12/15 = 80.'),
    _q('7 mol available, 5 mol consumed. Leftover?', '2 mol', '12 mol', '5 mol',
        'Subtract consumption from available amount.'),
  ],
  mastery: [
    _q('3A + B → C with 6 mol A and 3 mol B. Which limits?', 'A', 'B',
        'Exact proportions', '6/3 = 2 is below 3/1.'),
    _q('A + 2B → C with 4 mol A and 8 mol B. Excess at completion?', 'None',
        '4 mol B', '2 mol A', 'Both quotients equal 4.'),
    _q('A + 2B → C with 5 mol A and 6 mol B. A left at completion?', '2 mol',
        '3 mol', '1 mol', 'B permits 3 mol A to react, leaving 5 − 3.'),
    _q('Maximum yield 40 g at 75% recovery. Actual mass?', '30 g', '10 g',
        '53.3 g', '0.75 × 40 = 30.'),
    _q('Actual yield 9 g at 60%. Theoretical mass?', '15 g', '5.4 g', '6 g',
        '9/0.60 = 15.'),
  ],
  daily: [
    _q(
        'For 2A + B → C, a sample has 4 mol A and 5 mol B. Which addition increases the maximum C?',
        '2 mol A',
        '2 mol B',
        'Neither',
        'A permits only 2 mol C; adding A allows 3 while B is still plentiful.'),
    _q(
        'A wet solid weighs 11 g but the maximum dry product is 10 g. Why not report 110% pure product?',
        'Water contributes to the measured mass',
        'The theoretical yield must be zero',
        'Extra atoms formed',
        'Only dry product belongs in the numerator.'),
  ],
  speed: [
    _q('5 g actual out of 10 g predicted?', '50%', '200%', '5%', '5/10 = 0.5.'),
    _q('Predicted maximum is…', 'Theoretical yield', 'Actual yield', 'Excess',
        'It assumes ideal completion.'),
    _q('6 mol divided by coefficient 3?', '2 mol', '18 mol', '3 mol',
        '6/3 = 2.'),
  ],
);

final _collisions = _lesson(
  'chem2.kinetics.collisions',
  'Collision theory & reaction rates',
  hook:
      'Food changes more slowly in a refrigerator. Cooling affects more than how often particles meet.',
  prediction: _q(
      'Does every collision produce a reaction?',
      'No, energy and orientation matter',
      'Yes, if particles touch',
      'No, only identical particles react',
      'A collision must reach the activation barrier in a suitable orientation.'),
  goals: [
    'Calculate average disappearance and formation rates.',
    'Explain temperature, concentration, surface area and catalyst effects.'
  ],
  cards: [
    const LearnCard('Measure a change',
        'Square brackets mean molar concentration. Divide concentration change by elapsed time to measure a rate. A consumed reactant has negative change; use a minus sign to report positive disappearance rate. A forming product has positive change.',
        diagram: [
          ('Time 0 s', '[A] = 0.80 M'),
          ('Time 10 s', '[A] = 0.50 M'),
          ('Disappearance', '(0.80 − 0.50)/10 = 0.030 M/s')
        ]),
    const LearnCard('Effective collisions',
        'Reactants must meet in an orientation that allows bonds to rearrange and with enough energy to overcome activation energy Ea. More particles per volume often increase encounters. Smaller pieces of the same solid expose more area for reactions at the surface.',
        quickCheck: QuickCheck(
            'Why can a collision fail even with enough energy?',
            'The reacting sites may face away from one another.')),
    const LearnCard('Temperature versus catalyst',
        'Heating usually increases the fraction of encounters energetic enough to react. A catalyst offers a different pathway with a lower barrier and is regenerated overall. It speeds forward and reverse processes without changing the energies of reactants or products.',
        quickCheck: QuickCheck('Which lowers Ea: warming or a catalyst?',
            'A catalyst changes the pathway. Warming changes the energy distribution.')),
  ],
  worked: const WorkedExample(
      problem:
          'In 2A → B, [A] falls from 0.70 to 0.30 M in 20 s. Find average A disappearance and B formation rates at constant volume.',
      steps: [
        'A consumed = 0.70 − 0.30 = 0.40 M.',
        'A disappears at 0.40/20 = 0.020 M/s.',
        'Two A give one B, so B forms half as quickly.'
      ],
      answer: 'A: 0.020 M/s; B: 0.010 M/s'),
  hints: [
    'Subtract the initial product concentration from the final one.',
    'Elapsed time is 25 − 5 seconds.'
  ],
  guided: _q(
      'Product rises from 0.10 M at 5 s to 0.40 M at 25 s. Average formation rate?',
      '0.015 M/s',
      '0.012 M/s',
      '0.020 M/s',
      '(0.40 − 0.10)/(25 − 5) = 0.015 M/s.'),
  mistakes: [
    const CommonMistake('Using final clock time as the interval.',
        'Subtract start time from end time.'),
    const CommonMistake('Saying a catalyst adds heat.',
        'It provides a pathway with lower activation energy.')
  ],
  recap:
      'Rates track concentration changes per time. More encounters, a larger energetic fraction or a lower barrier can speed reaction.',
  formulas: [
    ('Disappearance', '−Δ[reactant]/Δt'),
    ('Formation', 'Δ[product]/Δt')
  ],
  practice: [
    _q('A product gains 0.6 M in 3 s. Rate?', '0.2 M/s', '1.8 M/s', '5 M/s',
        'Divide 0.6 by 3.'),
    _q('What is Ea?', 'Activation energy', 'Final product mass',
        'Concentration', 'It describes the reaction energy barrier.'),
    _q(
        'Why can a powder react faster than a block of equal mass?',
        'More exposed surface',
        'More total atoms',
        'Higher molar mass',
        'More sites are accessible for collisions.'),
  ],
  mastery: [
    _q(
        '[A] drops from 1.0 to 0.4 M in 30 s. Average disappearance?',
        '0.020 M/s',
        '−0.020 M/s',
        '0.033 M/s',
        'Use (1.0 − 0.4)/30 for positive disappearance.'),
    _q('A → 2B at fixed volume. A disappears at 0.3 M/s. B forms at…',
        '0.6 M/s', '0.15 M/s', '0.3 M/s', 'Each A gives two B.'),
    _q(
        'What changes when a catalyst is used?',
        'Reaction pathway',
        'Net chemical equation',
        'Product energy level',
        'A different route lowers the barrier.'),
    _q(
        'Why does warming usually speed reaction?',
        'More collisions exceed Ea',
        'Ea always becomes zero',
        'All orientations become correct',
        'Higher T increases the high-energy fraction.'),
    _q(
        'More reactant particles in the same volume often raise rate by…',
        'Increasing encounter frequency',
        'Removing activation energy',
        'Changing atom identities',
        'Particles meet more frequently.'),
  ],
  daily: [
    _q(
        'Two routes have the same start and end energies but peaks 40 and 70 kJ/mol above the start. Which favors faster reaction with similar encounter factors?',
        '40 kJ/mol route',
        '70 kJ/mol route',
        'Always equal rates',
        'More encounters can cross the lower barrier at the same temperature.'),
    _q(
        'A product rises by 0.20 M in the first 5 s and 0.10 M in the next 5 s. What changed?',
        'Average rate halved',
        'Average rate doubled',
        'Rate stayed constant',
        'Equal intervals show a fall from 0.040 to 0.020 M/s.'),
  ],
  speed: [
    _q('Rate unit for M per second?', 'M/s', 'M·s', 's/M',
        'Divide concentration by time.'),
    _q('Does a catalyst lower Ea?', 'Yes', 'No', 'Only by cooling',
        'It enables an alternative path.'),
    _q('Time from 4 s to 12 s?', '8 s', '12 s', '16 s', '12 − 4 = 8.'),
  ],
);

final _rates = _lesson(
  'chem2.kinetics.laws',
  'Finding a rate law from data',
  hook:
      'Doubling one concentration quadruples a reaction rate. Doubling another makes no difference. Can one equation explain both?',
  prediction: _q('Which dependence gives a fourfold rate when [A] doubles?',
      '[A]²', '[A]', '[A]⁰', 'The concentration factor is squared: 2² = 4.'),
  goals: [
    'Infer reaction orders by comparing initial rates.',
    'Find the rate constant with units and predict rate changes.'
  ],
  cards: [
    const LearnCard('Measure initial rates',
        'A rate law such as rate = k[A]ᵐ[B]ⁿ describes how concentrations affect rate. At fixed temperature and catalyst, k is constant. Measure near the start so reactant concentrations are known. Here concentrations are M and rates M/s.',
        diagram: [
          ('Run 1', 'A 0.10 · B 0.10 → 0.002'),
          ('Run 2', 'A 0.20 · B 0.10 → 0.008'),
          ('Run 3', 'A 0.20 · B 0.20 → 0.008')
        ]),
    const LearnCard('Isolate one change',
        'Compare runs 1 and 2. Only A doubles, and rate grows by four: m = 2. Runs 2 and 3 hold A fixed; doubling B changes nothing, so n = 0. Overall order is m + n = 2.',
        quickCheck: QuickCheck(
            'If doubling only A doubles rate, what is m?', 'One: 2¹ = 2.')),
    const LearnCard('Solve for k',
        'Insert one complete run into the measured law. Here rate = k[A]², so k = 0.002/(0.10)² = 0.20 M⁻¹ s⁻¹. The units make the rate come out in M/s. Orders are experimental, not generally the coefficients of the overall equation.',
        quickCheck: QuickCheck(
            'Does zero order in B mean B cannot be a reactant?',
            'No. Its concentration does not affect rate in the measured range.')),
  ],
  worked: const WorkedExample(
      problem:
          'Doubling only A doubles rate; doubling only B quadruples it. Find k if [A] = 0.50 M, [B] = 0.20 M and rate = 0.060 M/s.',
      steps: [
        'A is first order and B second: rate = k[A][B]².',
        'The concentration product is 0.50 × 0.20² = 0.020 M³.',
        'Divide 0.060 M/s by 0.020 M³.'
      ],
      answer: 'k = 3.0 M⁻² s⁻¹'),
  hints: [
    'At fixed temperature k cancels when comparing the new and original rates.',
    'Square the factor for A but not the factor for B. Multiply the combined factor by the original rate.'
  ],
  guided: _q(
      'For rate = k[A]²[B], the initial rate is 0.030 M/s. At the same temperature, double [A] and halve [B]. New initial rate?',
      '0.060 M/s',
      '0.120 M/s',
      '0.030 M/s',
      'Doubling [A] multiplies the rate by 2² = 4. Halving [B] gives a net factor of 4 × 0.5 = 2. The new rate is 2 × 0.030 = 0.060 M/s.'),
  mistakes: [
    const CommonMistake(
        'Comparing runs where both concentrations vary to isolate A.',
        'Hold B fixed to read the A effect directly.'),
    const CommonMistake('Using the same k units for every order.',
        'Divide rate units by the concentration units raised to overall order.')
  ],
  recap:
      'Compare matched runs, infer exponents, substitute one run to find k, then use concentration factors to predict changes.',
  formulas: [
    ('Rate', 'k[A]ᵐ[B]ⁿ'),
    ('Overall order', 'm + n'),
    ('Rate factor', '(A factor)ᵐ × (B factor)ⁿ')
  ],
  practice: [
    _q('Double A alone, rate unchanged. Order in A?', '0', '1', '2', '2⁰ = 1.'),
    _q('Order of k[A][B]?', '2', '1', '0', 'Add 1 + 1.'),
    _q('For rate = k[A], k units if rate is M/s?', 's⁻¹', 'M/s', 'M⁻¹ s⁻¹',
        'Divide M/s by M.'),
  ],
  mastery: [
    _q('Only A triples and rate rises ninefold. Order in A?', '2', '3', '9',
        '3² = 9.'),
    _q('Rate = k[B]². Halve B. Rate becomes…', 'One quarter', 'Half', 'Double',
        '0.5² = 0.25.'),
    _q('Rate = k[A]. At 0.30 M the rate is 0.060 M/s. Find k.', '0.20 s⁻¹',
        '5 s⁻¹', '0.018 s⁻¹', '0.060/0.30 = 0.20.'),
    _q('Overall order in k[A]²[B]³?', '5', '6', '3', 'Sum the exponents.'),
    _q(
        'What establishes an overall reaction’s rate law?',
        'Measured rate data',
        'Product masses alone',
        'Balanced coefficients alone',
        'The mechanism determines the dependence; use experiments.'),
  ],
  daily: [
    _q(
        'A and B both double and rate quadruples. Can you conclude A is second order?',
        'No, each could be first order',
        'Yes, always',
        'No, A must be zero order',
        'Two first-order factors also give 2 × 2. Hold B fixed to distinguish them.'),
    _q(
        'A rate law says k[A]². Which offsets doubling A to keep the same rate?',
        'Reduce k to one quarter',
        'Halve k',
        'Double k',
        'The concentration term grows fourfold, so k must shrink fourfold.'),
  ],
  speed: [
    _q('Exponent for first order?', '1', '0', '2',
        'First order is linear in that concentration.'),
    _q('Double a second-order factor?', '×4', '×2', '×8',
        'Square the doubling factor.'),
    _q('Overall order of rate = k?', '0', '1', '2',
        'No concentration dependence appears.'),
  ],
);

final _enthalpy = _lesson(
  'chem2.thermo.enthalpy',
  'Heat flow, enthalpy & Hess’s law',
  hook:
      'When a dissolving solid makes water colder, energy has moved. The sign depends on which part you call the system.',
  prediction: _q(
      'A process absorbs heat from water. Is its heat positive or negative?',
      'Positive',
      'Negative',
      'Always zero',
      'Heat entering the chosen system is positive.'),
  goals: [
    'Determine heat flow from temperature data.',
    'Reverse, scale and add equations to calculate enthalpy changes.'
  ],
  cards: [
    const LearnCard('Choose the system',
        'The reaction is the system; the solution around it can serve as surroundings. At constant pressure with only expansion work, heat into the system equals enthalpy change ΔH. Exothermic processes release heat; endothermic processes absorb it.',
        diagram: [
          ('Exothermic', 'System → heat → surroundings; ΔH < 0'),
          ('Endothermic', 'Surroundings → heat → system; ΔH > 0'),
          ('No other heat exchange', 'q system = −q surroundings')
        ]),
    const LearnCard('Read the thermometer',
        'For a sample without a phase change, q = mcΔT. Use mass m, specific heat c and final minus initial temperature. Water needs about 4.18 J to warm 1 g by 1 °C. If only the water takes up reaction heat, reverse its heat sign to find reaction heat.',
        quickCheck: QuickCheck('What sign is water’s q when it cools?',
            'Negative because ΔT is negative.')),
    const LearnCard('Add paths',
        'Enthalpy is a state function: only endpoints matter. Hess’s law lets you add steps and cancel identical intermediates. Reversing a step reverses ΔH. Multiplying an equation by a factor multiplies ΔH by that factor.',
        quickCheck: QuickCheck('A → B has ΔH = −30 kJ. What about 2B → 2A?',
            '+60 kJ: reverse and double.')),
  ],
  worked: const WorkedExample(
      problem:
          'A 0.10 mol reaction warms 100 g water from 21 to 26 °C at constant pressure. Use c = 4.18 J/(g·°C) and neglect other heat changes.',
      steps: [
        'Water warms by 5 °C. Its heat is 100 × 4.18 × 5 = 2090 J.',
        'Reaction heat = −2090 J = −2.09 kJ.',
        'Divide by 0.10 mol to report per mole.'
      ],
      answer: 'ΔH = −20.9 kJ/mol; exothermic'),
  hints: [
    'Reverse C → B to obtain B → C.',
    'Cancel B and add the signed changes.'
  ],
  guided: _q(
      'A → B releases 40 kJ and C → B releases 15 kJ. ΔH for A → C?',
      '−25 kJ',
      '−55 kJ',
      '+25 kJ',
      '−40 + 15 = −25 kJ after reversing the second step.'),
  mistakes: [
    const CommonMistake('Giving water and reaction the same heat sign.',
        'Heat gained by one is lost by the other when isolated together.'),
    const CommonMistake('Reversing a step but keeping ΔH.',
        'Change the sign whenever the arrow reverses.')
  ],
  recap:
      'Track heat from the system’s viewpoint. Enthalpy changes add when equations add.',
  formulas: [
    ('Sample heat', 'q = mc(T final − T initial)'),
    ('Hess’s law', 'ΔH total = sum of step changes')
  ],
  practice: [
    _q('A process releases heat at constant pressure. ΔH?', 'Negative',
        'Positive', 'Always zero', 'Heat leaves the system.'),
    _q('A sample cools from 28 to 23 °C. ΔT?', '−5 °C', '+5 °C', '51 °C',
        '23 − 28 = −5.'),
    _q('Reverse a +12 kJ equation. New ΔH?', '−12 kJ', '+12 kJ', '0 kJ',
        'Reversing swaps the endpoints.'),
  ],
  mastery: [
    _q('50 g with c = 4 J/(g·°C) warms by 3 °C. Heat gained?', '600 J', '200 J',
        '150 J', '50 × 4 × 3 = 600.'),
    _q('Only surroundings lose 2 kJ to a system. System heat?', '+2 kJ',
        '−2 kJ', '0 kJ', 'The system receives 2 kJ.'),
    _q('A → B: +20 kJ; B → C: −55 kJ. A → C?', '−35 kJ', '+75 kJ', '−75 kJ',
        'Add +20 and −55.'),
    _q('A reaction has ΔH = −8 kJ as written. Triple it. ΔH?', '−24 kJ',
        '+24 kJ', '−8 kJ', 'Heat scales with reaction amount.'),
    _q('0.50 mol absorbs 3 kJ at constant pressure. Molar ΔH?', '+6 kJ/mol',
        '−6 kJ/mol', '+1.5 kJ/mol', 'Divide +3 by 0.50.'),
  ],
  daily: [
    _q(
        'A reaction warms two equal water samples by 2 °C each instead of one by 4 °C. How does total heat gained compare?',
        'The same',
        'Double',
        'Half',
        'Twice the mass times half the temperature change leaves mcΔT unchanged.'),
    _q(
        'A catalyst changes a reaction pathway. Why does ΔH stay fixed for the same starting and ending states?',
        'Enthalpy depends only on endpoints',
        'The catalyst eliminates heat flow',
        'The barrier must stay fixed',
        'Different intermediate steps add to the same total enthalpy change.'),
  ],
  speed: [
    _q('Heat absorbed is…', 'Positive', 'Negative', 'Zero',
        'Heat enters the system.'),
    _q('1000 J in kJ?', '1 kJ', '10 kJ', '0.1 kJ', 'Divide by 1000.'),
    _q('ΔT from 20 to 27 °C?', '+7 °C', '−7 °C', '47 °C',
        'Final minus initial.'),
  ],
);

final _energy = _lesson(
  'chem2.thermo.gibbs',
  'Entropy & Gibbs free energy',
  hook:
      'Ice can melt in a warm room while absorbing heat. Energy release alone cannot tell us which direction is favored.',
  prediction: _q(
      'Can an endothermic process be spontaneous?',
      'Yes, if the entropy term is large enough',
      'No, never',
      'Only if temperature is zero',
      'At constant T and P a sufficiently positive TΔS can make ΔG negative.'),
  goals: [
    'Predict the sign of simple entropy changes.',
    'Use ΔG to predict favored direction and temperature dependence.'
  ],
  cards: [
    const LearnCard('Ways to arrange energy and matter',
        'Entropy S is related to the number of microscopic arrangements compatible with a macroscopic state. For equally likely arrangements, S grows with the logarithm of their number, not the number itself. A gas typically has more accessible arrangements than the same amount of liquid.',
        diagram: [
          ('Melting', 'More accessible arrangements → ΔS > 0'),
          ('Condensing', 'Less freedom of motion → ΔS < 0'),
          ('Gas expansion', 'More possible positions → ΔS > 0')
        ]),
    const LearnCard('Combine system and surroundings',
        'A spontaneous process increases total entropy of system plus surroundings. At fixed temperature and pressure, use the system’s Gibbs change ΔG = ΔH − TΔS. A negative value favors forward change; positive favors reverse; zero indicates equilibrium.',
        quickCheck: QuickCheck('Does negative ΔG imply fast change?',
            'No. Activation barriers control speed.')),
    const LearnCard('Temperature can change the outcome',
        'Use kelvin and matching energy units. Positive ΔS makes −TΔS more negative as T rises. If ΔH and ΔS are both positive, high T can favor the forward process. With both negative, low T favors it. Treat ΔH and ΔS as approximately constant over a modest range.',
        quickCheck: QuickCheck(
            'Convert 80 J/(mol·K) to kJ/(mol·K).', '0.080 kJ/(mol·K).')),
  ],
  worked: const WorkedExample(
      problem:
          'Estimate ΔG for melting ice at 280 K using ΔH = +6.0 kJ/mol and ΔS = +22 J/(mol·K).',
      steps: [
        'Convert ΔS to +0.022 kJ/(mol·K).',
        'TΔS = 280 × 0.022 = 6.16 kJ/mol.',
        'ΔG = 6.0 − 6.16 = −0.16 kJ/mol.'
      ],
      answer: 'Melting is favored under these conditions.'),
  hints: [
    'Convert 50 J to 0.050 kJ. Set ΔG = 0 to find the boundary temperature ΔH/ΔS.',
    'For positive ΔS, increasing T subtracts a larger TΔS. Test a temperature on either side.'
  ],
  guided: _q(
      'Assume ΔH = +20 kJ/mol and ΔS = +50 J/(mol·K) stay constant. When is the forward change favored?',
      'Above 400 K',
      'Below 400 K',
      'Only at 400 K',
      'ΔG = 20 − 0.050T in kJ/mol. It vanishes at 20/0.050 = 400 K. At 300 K it is +5; at 500 K it is −5. Only above the boundary is ΔG negative.'),
  mistakes: [
    const CommonMistake(
        'Mixing J and kJ.', 'Convert both terms to the same energy unit.'),
    const CommonMistake('Calling a favored change instantaneous.',
        'ΔG predicts direction, not reaction rate.')
  ],
  recap:
      'More equally likely microscopic arrangements mean higher entropy. At constant T and P, the sign of ΔG predicts favored direction.',
  formulas: [
    ('Gibbs change', 'ΔG = ΔH − TΔS'),
    ('At ΔG = 0', 'T = ΔH/ΔS if ΔS ≠ 0 and the ratio is positive')
  ],
  practice: [
    _q('Entropy of water on freezing?', 'Decreases', 'Increases',
        'Always unchanged', 'Ice has fewer accessible arrangements.'),
    _q('ΔG = 0 at fixed T and P indicates…', 'Equilibrium', 'Forward favored',
        'Reverse favored', 'Neither direction has a net driving force.'),
    _q('100 J/(mol·K) in kJ/(mol·K)?', '0.100', '10', '1000',
        'Divide by 1000.'),
  ],
  mastery: [
    _q(
        'An ideal gas expands freely into more space at fixed T. Its entropy…',
        'Increases',
        'Decreases',
        'Stays fixed',
        'More positions are accessible.'),
    _q('ΔH = −10 kJ/mol, ΔS = +0.020 kJ/(mol·K), T = 300 K. ΔG?', '−16 kJ/mol',
        '−4 kJ/mol', '+16 kJ/mol', '−10 − 300 × 0.020 = −16.'),
    _q('At fixed T,P, positive ΔG favors…', 'Reverse change', 'Forward change',
        'Neither direction', 'The reverse change has negative ΔG.'),
    _q(
        'Which signs guarantee negative ΔG at positive T?',
        'ΔH negative, ΔS positive',
        'ΔH positive, ΔS negative',
        'Both positive',
        'Both terms then lower ΔG.'),
    _q('ΔH = 12 kJ/mol and ΔS = 0.040 kJ/(mol·K). Estimate ΔG = 0 temperature.',
        '300 K', '480 K', '30 K', '12/0.040 = 300 K.'),
  ],
  daily: [
    _q(
        'If ΔH and ΔS are both negative and nearly constant, why can warming stop favoring the forward change?',
        'The positive −TΔS term grows',
        'ΔH must become positive',
        'The activation energy vanishes',
        'At high enough T the entropy penalty can exceed the enthalpy decrease.'),
    _q(
        'A change has ΔG < 0 but is barely detectable over a day. What reconciles these observations?',
        'A large activation barrier',
        'A positive ΔG is required',
        'The system must be at equilibrium',
        'Thermodynamic favorability does not ensure frequent effective collisions.'),
  ],
  speed: [
    _q('Temperature scale for ΔG?', 'Kelvin', 'Celsius', 'Fahrenheit',
        'T must be absolute.'),
    _q('ΔS for vaporization?', 'Positive', 'Negative', 'Zero',
        'Gas molecules have more accessible positions.'),
    _q('ΔG sign for forward favorability?', 'Negative', 'Positive', 'Zero',
        'At fixed T and P, forward change lowers Gibbs energy.'),
  ],
);
