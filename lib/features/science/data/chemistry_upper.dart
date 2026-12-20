import '../domain/science_lesson.dart';

final List<ScienceUnit> chemistryThree = const [
  ScienceUnit('Chemical Equilibrium', 'K, Q and Le Chatelier’s principle',
      period: 'Term 1', lessons: [_equilibrium]),
  ScienceUnit('Acid–Base Equilibria', 'pH, Ka and Kb, buffers, titration',
      period: 'Term 1', lessons: [_acidBase]),
  ScienceUnit('Solubility Equilibria & Separation',
      'Ksp, common ion effect, separation',
      period: 'Term 2', lessons: [_solubility]),
  ScienceUnit('Electrochemistry', 'Redox, cells, Nernst, electrolysis',
      period: 'Term 2', lessons: [_cells]),
];

final List<ScienceUnit> chemistryFour = const [
  ScienceUnit('Carbon & Organic Structure', 'Bonding, polarity, hybridization',
      period: 'Term 2', lessons: [_carbon]),
  ScienceUnit('Functional Groups & Hydrocarbons',
      'Alkanes, alkenes, alkynes, aromatics',
      period: 'Term 2', lessons: [_hydrocarbons]),
  ScienceUnit('Oxygen & Halogen Compounds',
      'Alkyl halides, alcohols, carbonyls, acids, esters',
      period: 'Term 3', lessons: [_oxygen]),
  ScienceUnit('Biomolecules & Applications',
      'Carbohydrates, lipids, proteins, nucleic acids, green chemistry',
      period: 'Term 3', lessons: [_biomolecules]),
];

const _equilibrium = ScienceLesson(
  id: 'chem3.equilibrium.direction',
  title: 'Which Way Will a Reaction Shift?',
  minutes: 14,
  hook:
      'A sealed soda bottle looks still. Yet carbon dioxide molecules keep crossing the liquid surface in both directions. What keeps the pressure steady?',
  guess: HookGuess(
      'At equilibrium, what balances?',
      ['Reaction rates', 'Numbers of molecules', 'Masses of each species'],
      'Equal forward and reverse rates leave the amounts steady, even when one substance dominates.'),
  goals: [
    'Write a concentration quotient from a balanced equation.',
    'Compare Q with K to predict net change.',
    'Explain the effects of volume, temperature and catalysts.',
  ],
  cards: [
    LearnCard('A moving balance',
        'In a closed system at constant temperature and volume, products can react to remake reactants. At dynamic equilibrium the two rates match. Concentrations stay constant but need not be equal. The equilibrium constant K describes the balance for a particular equation and temperature.',
        quickCheck: QuickCheck(
            'If 12 molecules form per second at equilibrium, how many disappear per second on average?',
            '12 of that same species. Its net change is zero.')),
    LearnCard('Take a snapshot',
        'For 2A(g) ⇌ B(g), Q = [B]/[A]². Brackets mean molar concentration here, so we also write Qc and Kc. Put products above reactants and use coefficients as powers. Omit pure solids and pure liquids. At equilibrium Q equals K. Compare the current ratio with its target:',
        diagram: [
          ('Q < K', 'Net forward: B forms, raising Q.'),
          ('Q = K', 'Rates match; no net change.'),
          ('Q > K', 'Net reverse: B is consumed, lowering Q.')
        ],
        quickCheck: QuickCheck('If [A] alone doubles, what happens to Q?',
            'The denominator quadruples, so Q falls to one quarter.')),
    LearnCard('Disturb the balance',
        'Le Chatelier’s principle predicts a shift that partly counters a disturbance. Removing B lowers Q, so more B forms. Halving the gas volume at fixed temperature doubles both concentrations: Q becomes 2/2² or half its old value. The shift favors the side with fewer gas molecules. Equal gas counts give no volume-driven shift.'),
    LearnCard('Changing the target',
        'Heating favors the direction that absorbs heat. If the forward reaction releases heat (exothermic), warming favors reactants and lowers K. A catalyst speeds both directions and shortens the wait without changing K or the final composition.'),
  ],
  worked: WorkedExample(
    problem:
        'For 2A(g) ⇌ B(g), Kc = 8. At equilibrium [A] = 0.50 M and [B] = 2.0 M. The volume suddenly doubles at fixed temperature. Which way will the reaction shift?',
    steps: [
      'Check the initial ratio: [B]/[A]² = 2.0/0.50² = 8. The temperature stays fixed, so Kc stays 8.',
      'Before any further reaction, the same amounts occupy twice the volume. Both concentrations halve: [A] = 0.25 M and [B] = 1.0 M.',
      'Recalculate Qc = 1.0/0.25² = 16. The numerator halved but the squared denominator fell to a quarter.',
      '16 > 8. Consuming B and forming A lowers the ratio. This also favors the side with more gas particles.'
    ],
    answer: 'Net reverse, toward A. Expansion changed Qc, not Kc.',
  ),
  yourTurn: GuidedProblem(
    hints: [
      'Halving the volume doubles every concentration immediately. Do not change Kc.',
      'Evaluate Qc = [C]/([A][B]) with the new values. Compare with 3, not with 1.'
    ],
    item: ChoiceItem(
        'For A(g) + B(g) ⇌ C(g), Kc = 3. At equilibrium [A] = 0.20 M, [B] = 0.50 M and [C] = 0.30 M. Halve the volume at constant temperature. Which way does the reaction shift?',
        ['Forward', 'Reverse', 'None'],
        'After compression Qc = 0.60/(0.40 × 1.0) = 1.5. Since 1.5 < 3, the reaction forms more C, raising Qc.'),
  ),
  mistakes: [
    CommonMistake(
        'Writing 2[A] for a coefficient of 2.', 'Use [A]² in the quotient.'),
    CommonMistake('Using a large K as proof that a reaction is fast.',
        'K describes equilibrium composition, not the time required to reach it.'),
  ],
  recap:
      'Use present concentrations for Q and equilibrium concentrations for K. A low Q favors products. Temperature can change K; a catalyst cannot.',
  cheatSheet: CheatSheet(
    formulas: [
      ('aA ⇌ bB (gases)', 'Q = [B]ᵇ/[A]ᵃ'),
      ('At equilibrium', 'Q = K')
    ],
    tips: [
      'Balance the equation before choosing powers.',
      'Count only gas coefficients for a compression shift.',
      'Treat heat as a product of an exothermic reaction when predicting a shift.'
    ],
    funFact:
        'Opening soda lowers the CO₂ pressure above the drink. Dissolved CO₂ escapes as the system approaches a new balance.',
  ),
  practice: [
    ChoiceItem(
        'For A(g) ⇌ 2B(g), which ratio is Q?',
        ['[B]²/[A]', '[A]/[B]²', '2[B]/[A]'],
        'The product B has coefficient 2, so square its concentration.'),
    ChoiceItem(
        'For X(s) ⇌ Y(g) + Z(g), which term is omitted?',
        ['X', 'Y', 'Z'],
        'A pure solid has constant activity and contributes no concentration factor.'),
    ChoiceItem(
        'For A(g) ⇌ B(g), equilibrium values are [A] = 0.10 M and [B] = 0.40 M. Find K.',
        ['4', '0.25', '0.04'],
        'At equilibrium K = [B]/[A] = 0.40/0.10.'),
    ChoiceItem(
        'Q = 0.30 and K = 0.10. Which side gains overall?',
        ['Reactants', 'Products', 'Neither'],
        'Q must decrease because it exceeds K.'),
    ChoiceItem(
        'A(g) ⇌ B(g) is at equilibrium. More A enters at fixed volume and temperature. What follows?',
        ['More B forms', 'B is consumed overall', 'K rises'],
        'Increasing the denominator lowers Q, favoring B.'),
    ChoiceItem(
        'Which side does compression favor for A(g) ⇌ 3B(g) at fixed temperature?',
        ['A', 'B', 'Neither'],
        'One gas particle on the left replaces three on the right.'),
    ChoiceItem(
        'The forward reaction absorbs heat. How does warming affect K?',
        ['It rises', 'It falls', 'It stays fixed'],
        'Heat favors the endothermic forward direction, increasing the equilibrium product ratio.'),
    ChoiceItem(
        'What can a catalyst shorten?',
        [
          'Time to equilibrium',
          'The balanced equation',
          'The equilibrium product concentration'
        ],
        'Both reactions speed up without altering the balance.'),
  ],
  mastery: [
    ChoiceItem(
        'For 2X(g) ⇌ Y(g), equilibrium [X] = 0.20 M and [Y] = 0.12 M. Find K.',
        ['3', '0.6', '0.3'],
        'K = 0.12/(0.20)² = 0.12/0.04 = 3.'),
    ChoiceItem(
        'A(g) ⇌ B(g) has K = 0.5. At [A] = 0.8 M and [B] = 0.2 M, what happens?',
        ['B increases', 'A increases', 'No net change'],
        'Q = 0.25 < 0.5, so even with K below one the net reaction is forward.'),
    ChoiceItem(
        'For A(g) + B(g) ⇌ 2C(g) at equilibrium, volume doubles at fixed temperature. Predict the shift.',
        ['None', 'Toward C', 'Toward A and B'],
        'The numerator and denominator both fall to one quarter, leaving Q unchanged.'),
    ChoiceItem(
        'Cooling increases K for a reversible reaction. What does the forward reaction do?',
        ['Releases heat', 'Absorbs heat', 'Has zero heat change'],
        'Cooling favors the heat-releasing direction. A larger K means that direction is forward.'),
    ChoiceItem(
        'A sealed mixture at equilibrium has nine times as much product as reactant. Which claim must hold?',
        [
          'Rates match',
          'The forward rate is nine times greater',
          'The reverse rate is zero'
        ],
        'Unequal amounts can sustain equal reaction rates at equilibrium.'),
  ],
  daily: [
    ChoiceItem(
        'For A(g) + B(g) ⇌ C(g) at equilibrium, the volume halves at fixed temperature. What is Q immediately after compression, before reaction?',
        ['K/2', '2K', 'K'],
        'The numerator doubles but the denominator quadruples, halving the original quotient.'),
    ChoiceItem(
        'Two identical mixtures reach the same equilibrium at the same temperature. One reaches it sooner. Which difference explains both observations?',
        [
          'One has a catalyst',
          'One has a larger K',
          'Only the forward rate increased permanently'
        ],
        'A catalyst accelerates both directions while preserving the equilibrium ratio.'),
  ],
  speed: [
    ChoiceItem('Q < K: net direction?', ['Forward', 'Reverse', 'Neither'],
        'Making products raises the quotient.'),
    ChoiceItem(
        'Which change can alter K for a fixed equation?',
        ['Heating', 'Catalysis', 'Compression at fixed temperature'],
        'The equilibrium constant depends on temperature.'),
    ChoiceItem('Power of [Z] for 3Z(g)?', ['3', '1', '⅓'],
        'The balanced coefficient becomes the exponent.'),
  ],
);

const _acidBase = ScienceLesson(
  id: 'chem3.acidbase.buffers',
  title: 'Reading pH Through a Titration',
  minutes: 15,
  hook:
      'A little base sends the pH of water soaring but barely changes a buffer. What is taking up the added OH⁻?',
  guess: HookGuess(
      'Does every acid–base titration reach equivalence at pH 7?',
      ['No', 'Yes'],
      'The ions left at equivalence can react with water. A weak acid titrated with strong base leaves a basic solution.'),
  goals: [
    'Relate pH to hydronium concentration and Ka to Kb.',
    'Explain how a weak acid and its conjugate base buffer pH.',
    'Calculate equivalence volume and half-equivalence pH.'
  ],
  cards: [
    LearnCard('A tenfold scale',
        'In dilute solutions pH ≈ −log₁₀[H₃O⁺] with concentration in mol/L. At 25 °C, pH + pOH = 14 and pOH ≈ −log₁₀[OH⁻]. For [OH⁻] = 10⁻³ M, pOH is 3 and pH is 11.',
        quickCheck: QuickCheck('How does [H₃O⁺] change from pH 5 to pH 3?',
            'It increases by 10² = 100 times.')),
    LearnCard('A conjugate pair',
        'An acid HA donates H⁺ to water: HA + H₂O ⇌ H₃O⁺ + A⁻. Its strength is measured by Ka = [H₃O⁺][A⁻]/[HA]. Larger Ka means a stronger acid. A⁻ can accept H⁺ from water, making HA and OH⁻. For this conjugate base Kb = [HA][OH⁻]/[A⁻]. At 25 °C, Ka × Kb = 10⁻¹⁴.',
        quickCheck: QuickCheck(
            'If Ka = 10⁻⁶, what is Kb for A⁻ at 25 °C?', '10⁻¹⁴/10⁻⁶ = 10⁻⁸.')),
    LearnCard('Two ways to absorb a disturbance',
        'A buffer contains appreciable amounts of both HA and A⁻. Added H₃O⁺ reacts with A⁻ to form HA; added OH⁻ reacts with HA to form A⁻ and water. Define pKa = −log₁₀Ka. Rearranging Ka gives pH ≈ pKa + log₁₀([A⁻]/[HA]). Equal amounts give pH ≈ pKa. Once one partner runs out, buffering fails.'),
    LearnCard('Follow the moles',
        'A titration uses a solution of known concentration to measure an unknown amount. A monoprotic acid (HA) can donate one proton per molecule. So one mole of OH⁻ neutralizes one mole of HA.\n\nHA + OH⁻ → A⁻ + H₂O\n\nStart with 10 mmol of weak HA. Follow what happens as you add strong base at 25 °C:',
        diagram: [
          ('0 mmol OH⁻', 'Mostly HA; acidic start.'),
          ('5 mmol OH⁻', '5 mmol each of HA and A⁻; pH ≈ pKa.'),
          ('10 mmol OH⁻', 'Equivalence: A⁻ forms OH⁻ in water; pH > 7.'),
          ('12 mmol OH⁻', '2 mmol excess OH⁻ controls pH.')
        ]),
  ],
  worked: WorkedExample(
    problem:
        '25.0 mL of 0.100 M weak HA (Ka = 10⁻⁵) is titrated with 0.200 M strong base supplying one OH⁻ per formula unit. Find the equivalence volume and pH halfway there.',
    steps: [
      'M × mL gives mmol. HA starts at 0.100 × 25.0 = 2.50 mmol.',
      'Equivalence needs 2.50 mmol OH⁻. Volume = 2.50/0.200 = 12.5 mL.',
      'At 6.25 mL, half the HA has become A⁻. The ratio is 1, so pH ≈ −log₁₀(10⁻⁵).'
    ],
    answer: '12.5 mL at equivalence; pH ≈ 5 at half-equivalence.',
  ),
  yourTurn: GuidedProblem(
    hints: [
      'Molarity times milliliters gives mmol. Each mmol of OH⁻ removes one mmol of HA and creates one mmol of A⁻.',
      'Use the remaining HA in the denominator. log₁₀(10) = 1.'
    ],
    item: ChoiceItem(
        '55 mL of 0.20 M weak HA (pKa = 4) reacts with 50 mL of 0.20 M NaOH. Estimate the buffer pH.',
        ['5', '4', '3'],
        'HA starts at 55 × 0.20 = 11 mmol. The 50 × 0.20 = 10 mmol OH⁻ leaves 1 mmol HA and creates 10 mmol A⁻. Their common volume cancels: pH ≈ 4 + log₁₀(10/1) = 5.'),
  ),
  mistakes: [
    CommonMistake('Treating total weak acid concentration as [H₃O⁺].',
        'Weak acids ionize only partially. Use equilibrium concentrations in Ka.'),
    CommonMistake('Using the buffer equation at equivalence.',
        'The original HA has been neutralized. Consider how A⁻ reacts with water.'),
  ],
  recap:
      'A pH step means a tenfold hydronium change. Count neutralized moles first. Half-equivalence gives pKa; equivalence means stoichiometric amounts have reacted.',
  cheatSheet: CheatSheet(
    formulas: [
      ('At 25 °C', 'Ka × Kb = 10⁻¹⁴ for a conjugate pair'),
      ('Buffer', 'pH ≈ pKa + log₁₀([A⁻]/[HA])'),
      ('Amount', 'mmol = M × mL')
    ],
    tips: [
      'Calculate pOH first if given hydroxide.',
      'Use moles in a buffer ratio because both species share one volume.',
      'Check whether either partner is exhausted.'
    ],
    funFact:
        'An indicator can change color because its acid and conjugate base absorb different wavelengths of light.',
  ),
  practice: [
    ChoiceItem('Estimate pH when [H₃O⁺] = 10⁻⁴ M.', ['4', '−4', '10'],
        'The negative logarithm of 10⁻⁴ is 4.'),
    ChoiceItem('At 25 °C, pOH is 5. What is pH?', ['9', '5', '19'],
        'Subtract 5 from 14.'),
    ChoiceItem(
        'Which Ka describes the strongest acid?',
        ['10⁻³', '10⁻⁵', '10⁻⁸'],
        'The largest Ka reflects the greatest tendency to donate a proton.'),
    ChoiceItem('Which species is the conjugate base of H₂CO₃?',
        ['HCO₃⁻', 'CO₃²⁻', 'H₃O⁺'], 'Remove exactly one H⁺ from H₂CO₃.'),
    ChoiceItem('Which buffer partner consumes a small addition of strong base?',
        ['HA', 'A⁻', 'Neither'], 'HA donates a proton to OH⁻ to make water.'),
    ChoiceItem('In a buffer, [A⁻]/[HA] = 0.1 and pKa = 6. Estimate pH.',
        ['5', '7', '6'], 'log₁₀(0.1) = −1, so subtract one from 6.'),
    ChoiceItem(
        'How much HA is in 30 mL of 0.20 M solution?',
        ['6 mmol', '0.006 mmol', '150 mmol'],
        'M × mL gives 0.20 × 30 = 6 mmol.'),
    ChoiceItem(
        'A weak HA titration reaches equivalence at 18 mL of strong base. Where is pH ≈ pKa?',
        ['9 mL', '18 mL', '36 mL'],
        'Half the equivalence volume converts half the acid to its conjugate base.'),
  ],
  mastery: [
    ChoiceItem('At 25 °C, [OH⁻] = 10⁻⁶ M. Estimate pH.', ['8', '6', '−6'],
        'pOH = 6; pH = 14 − 6 = 8.'),
    ChoiceItem(
        'A base has Kb = 2 × 10⁻⁵. Find its conjugate acid’s Ka at 25 °C.',
        ['5 × 10⁻¹⁰', '2 × 10⁻⁹', '5 × 10⁻⁸'],
        'Divide 10⁻¹⁴ by 2 × 10⁻⁵ to get 0.5 × 10⁻⁹.'),
    ChoiceItem(
        'A buffer starts with 6 mmol HA and 4 mmol A⁻. After 1 mmol OH⁻ reacts, where is pH?',
        ['Near pKa', 'One above pKa', 'One below pKa'],
        'HA drops to 5 mmol and A⁻ rises to 5 mmol, giving a ratio of one.'),
    ChoiceItem(
        'What volume of 0.10 M OH⁻ neutralizes 15 mL of 0.20 M monoprotic acid?',
        ['30 mL', '7.5 mL', '15 mL'],
        'There are 3 mmol of acid. Divide by 0.10 mmol/mL to get 30 mL.'),
    ChoiceItem(
        'Why is pH above 7 at weak HA–strong base equivalence at 25 °C?',
        [
          'A⁻ accepts protons from water',
          'Excess strong base is required',
          'HA releases extra protons'
        ],
        'A⁻ + H₂O ⇌ HA + OH⁻ produces hydroxide even without excess titrant.'),
  ],
  daily: [
    ChoiceItem(
        'Two equal-volume buffers use the same acid with equal amounts of HA and A⁻ within each buffer. One contains ten times more of each. Which resists a fixed small acid dose better?',
        ['The concentrated buffer', 'The dilute buffer', 'They resist equally'],
        'Both start near pKa, but the dose consumes a smaller fraction of the larger A⁻ reserve.'),
    ChoiceItem(
        'A weak acid titration reaches equivalence at 40 mL. At 20 mL the pH was 4. What is the estimated Ka?',
        ['10⁻⁴', '10⁻¹⁰', '4'],
        '20 mL marks half-equivalence, so pKa ≈ 4 and Ka ≈ 10⁻⁴.'),
  ],
  speed: [
    ChoiceItem(
        'pH drops by one. [H₃O⁺] becomes…',
        ['10 times larger', '10 times smaller', 'Twice as large'],
        'pH is a negative base-ten logarithm.'),
    ChoiceItem(
        'A proton donor is a…',
        ['Brønsted acid', 'Brønsted base', 'Catalyst by definition'],
        'Acids donate H⁺ and bases accept it.'),
    ChoiceItem('Ka = 10⁻⁷. Find pKa.', ['7', '−7', '14'],
        'pKa is the negative logarithm of Ka.'),
  ],
);

const _solubility = ScienceLesson(
  id: 'chem3.solubility.thresholds',
  title: 'Which Salt Precipitates First?',
  minutes: 14,
  hook:
      'Two dissolved ions share one solution. Can one be collected as a solid while the other stays dissolved? The key is finding a window between two saturation points.',
  guess: HookGuess(
      'Does the salt with smaller Ksp always precipitate first?',
      ['No', 'Yes'],
      'The starting ion concentrations also determine when each ion product reaches its limit.'),
  goals: [
    'Relate Ksp to molar solubility.',
    'Predict precipitation and the common ion effect.',
    'Find a concentration range for selective precipitation.'
  ],
  cards: [
    LearnCard('Saturated does not mean motionless',
        'At saturation, ions leave a solid as fast as dissolved ions return. For MX₂(s) ⇌ M²⁺ + 2X⁻, the solubility product is Ksp = [M²⁺][X⁻]² in a dilute solution. Molar solubility s means moles of salt dissolved per liter. In pure water, assume no other sources or reactions of these ions.',
        diagram: [
          ('1 mol MX₂', 'Releases 1 mol M²⁺ and 2 mol X⁻.'),
          ('s mol/L dissolves', '[M²⁺] = s and [X⁻] = 2s.'),
          ('At saturation', 'Ksp = s(2s)² = 4s³.')
        ],
        quickCheck: QuickCheck(
            'For a 1:1 salt MX in pure water, what is Ksp in terms of s?',
            'Both ion concentrations equal s, so Ksp = s².')),
    LearnCard('Compare before predicting',
        'Qsp uses the same expression as Ksp but with current ion concentrations. First account for dilution. If equal volumes add and only one solution supplies X⁻, its amount is now spread through twice the volume. Halve its concentration before squaring it for MX₂. Spectator counterions balance charge but do not react in this model.\n\nQsp < Ksp means unsaturated: more solid can dissolve if present. Equality marks saturation. Above Ksp precipitation is favored, though crystals may take time to appear.',
        quickCheck: QuickCheck('Why not put the mass of solid into Qsp?',
            'A pure solid has constant activity. Only dissolved ion concentrations appear here.')),
    LearnCard('An ion already present',
        'For MX with Ksp = 10⁻⁸, pure water gives s = 10⁻⁴ M. If another salt maintains [X⁻] at 0.010 M, saturation requires [M⁺] = 10⁻⁸/0.010 = 10⁻⁶ M. The shared X⁻ suppresses dissolution without changing Ksp at fixed temperature.'),
    LearnCard('Separate by thresholds',
        'For competing 1:1 salts AX and BX, calculate each threshold [X⁻] = Ksp/[cation] before precipitation. Between thresholds only the first salt is favored to precipitate. Filtration separates that solid from the solution, but some of its ions remain dissolved. Assume negligible volume change and no other reactions.'),
  ],
  worked: WorkedExample(
    problem:
        'A solution initially has 0.010 M A⁺ and 0.10 M B⁺. Ksp values are 10⁻⁹ for AX and 10⁻⁶ for BX. Free [X⁻] is maintained at 10⁻⁶ M with negligible volume change. Which solid is favored and what percentage of A⁺ leaves solution at equilibrium?',
    steps: [
      'AX reaches saturation at 10⁻⁹/0.010 = 10⁻⁷ M X⁻.',
      'BX reaches saturation at 10⁻⁶/0.10 = 10⁻⁵ M X⁻.',
      '10⁻⁶ is above the AX threshold but below the BX threshold.',
      'With AX present, [A⁺] = 10⁻⁹/10⁻⁶ = 0.001 M. This is 0.001/0.010 = 10% of the initial concentration.'
    ],
    answer:
        'Only AX precipitates. 10% of A⁺ stays dissolved, so 90% leaves solution.',
  ),
  yourTurn: GuidedProblem(
    hints: [
      'Equal volumes double the volume available to each ion. Halve both starting concentrations before comparing with Ksp.',
      'For MX₂, Qsp = [M²⁺][X⁻]². Square only the diluted X⁻ concentration.'
    ],
    item: ChoiceItem(
        'MX₂ has Ksp = 10⁻⁷. Equal volumes of 0.010 M M²⁺ and 0.0080 M X⁻ solutions combine. Assume additive volumes and spectator counterions. What is predicted?',
        ['Unsaturated', 'Exactly saturated', 'Precipitation favored'],
        'After dilution, Qsp = 0.0050 × 0.0040² = 8 × 10⁻⁸ < Ksp. Using the original concentrations would incorrectly predict precipitation.'),
  ),
  mistakes: [
    CommonMistake('Using [X⁻] = s for MX₂ in pure water.',
        'Each dissolved unit contributes two X⁻, so [X⁻] = 2s.'),
    CommonMistake('Treating total added X⁻ as free X⁻ after precipitation.',
        'Ions in solid are no longer dissolved. Use free ion concentrations.'),
  ],
  recap:
      'Write the dissolution equation. Use coefficients to find ion concentrations and powers. Compare Qsp with Ksp or solve for the threshold of each salt.',
  cheatSheet: CheatSheet(
    formulas: [
      ('MX in pure water', 'Ksp = s²'),
      ('MX₂ in pure water', 'Ksp = 4s³'),
      ('MX threshold', '[X⁻] = Ksp/[M⁺]')
    ],
    tips: [
      'Use concentrations in the final volume.',
      'A common ion lowers solubility, not Ksp.',
      'Check both limits of a separation window.'
    ],
    funFact:
        'Mineral scale can appear when water evaporates and the remaining dissolved ions become concentrated enough to exceed a solubility limit.',
  ),
  practice: [
    ChoiceItem(
        'What is Ksp for A₂B(s) ⇌ 2A⁺ + B²⁻?',
        ['[A⁺]²[B²⁻]', '[A⁺][B²⁻]²', '2[A⁺][B²⁻]'],
        'The coefficient of A⁺ becomes its exponent.'),
    ChoiceItem(
        'MX dissolves to 0.003 M at saturation in pure water. Find Ksp.',
        ['9 × 10⁻⁶', '6 × 10⁻³', '3 × 10⁻³'],
        'Each ion is 0.003 M; multiply the two concentrations.'),
    ChoiceItem(
        'If MX₂ dissolves at 0.004 mol/L in pure water, find [X⁻].',
        ['0.008 M', '0.002 M', '0.004 M'],
        'Every mole of MX₂ gives two moles of X⁻.'),
    ChoiceItem(
        'Which describes Qsp = Ksp?',
        ['Saturated', 'Unsaturated', 'Supersaturated'],
        'The dissolved ions are at the saturation limit.'),
    ChoiceItem(
        'A solid is present and Qsp is half of Ksp. What is favored?',
        ['Dissolution', 'Precipitation', 'No net change'],
        'More ions can enter solution before saturation.'),
    ChoiceItem(
        'Which dissolved salt provides a common ion for AX without adding A⁺?',
        ['BX', 'BY', 'CZ'],
        'BX supplies the shared X⁻ ion.'),
    ChoiceItem(
        'For AX with Ksp = 10⁻⁸ and [A⁺] = 0.10 M, find the X⁻ threshold.',
        ['10⁻⁷ M', '10⁻⁹ M', '10⁻⁴ M'],
        'Divide Ksp by the given cation concentration.'),
    ChoiceItem(
        'After a precipitate forms, what can ordinary filtration collect?',
        [
          'Solid crystals larger than the pores',
          'All free ions',
          'Only the solvent molecules'
        ],
        'A filter traps particles large enough to be retained; dissolved ions pass through.'),
  ],
  mastery: [
    ChoiceItem('MX₂ has Ksp = 4 × 10⁻⁹. Find s in pure water.',
        ['10⁻³ M', '2 × 10⁻³ M', '10⁻⁹ M'], '4s³ = 4 × 10⁻⁹, so s³ = 10⁻⁹.'),
    ChoiceItem(
        'For AX, [A⁺] = 10⁻³ M, [X⁻] = 10⁻⁵ M and Ksp = 10⁻⁹. Compare Qsp to Ksp.',
        ['Ten times larger', 'Equal', 'Ten times smaller'],
        'The product is 10⁻⁸, ten times 10⁻⁹.'),
    ChoiceItem(
        'At saturation with MX solid, free [X⁻] triples at fixed temperature. How does equilibrium [M⁺] change?',
        ['Falls to one third', 'Triples', 'Stays fixed'],
        'The product [M⁺][X⁻] must stay constant.'),
    ChoiceItem(
        'AX and BX reach saturation at free [X⁻] of 2 × 10⁻⁶ and 8 × 10⁻⁶ M respectively. Which value favors only AX precipitation from the starting mixture?',
        ['5 × 10⁻⁶ M', '10⁻⁷ M', '10⁻⁵ M'],
        'Only 5 × 10⁻⁶ lies strictly between the thresholds.'),
    ChoiceItem(
        'AX solid remains at equilibrium. Ksp = 6 × 10⁻⁹ and [X⁻] = 0.003 M. How much A⁺ is dissolved?',
        ['2 × 10⁻⁶ M', 'Zero', '1.8 × 10⁻¹¹ M'],
        'Residual [A⁺] = Ksp/[X⁻] = 2 × 10⁻⁶ M.'),
  ],
  daily: [
    ChoiceItem(
        'AX has Ksp = 10⁻¹⁰ and [A⁺] = 10⁻⁵ M. BX has Ksp = 10⁻⁸ and [B⁺] = 0.10 M. As free X⁻ rises from zero, which reaches saturation first?',
        ['BX', 'AX', 'Both together'],
        'BX needs only 10⁻⁷ M X⁻, while AX needs 10⁻⁵ M despite its smaller Ksp.'),
    ChoiceItem(
        'A saturated solution of MX₂ without solid is diluted to twice its volume. Before any reaction, what is Qsp?',
        ['Ksp/8', 'Ksp/2', 'Ksp/4'],
        'Each concentration halves. One M²⁺ factor and two X⁻ factors give (½)³.'),
  ],
  speed: [
    ChoiceItem(
        'Qsp > Ksp favors…',
        ['Precipitation', 'Dissolution', 'No net change'],
        'The ion product exceeds saturation.'),
    ChoiceItem('Molar solubility unit?', ['mol/L', 'g/mol', 'mol/s'],
        'It measures dissolved moles per liter.'),
    ChoiceItem('MX: Ksp = 10⁻⁶. Pure-water s?', ['10⁻³ M', '10⁻⁶ M', '10⁻¹² M'],
        'For a 1:1 salt, take the square root.'),
  ],
);

const _cells = ScienceLesson(
  id: 'chem3.electrochemistry.cells',
  title: 'From Electron Transfer to Voltage',
  minutes: 15,
  hook:
      'A battery can run a device, but charging reverses the energy flow. Which electrode reactions change, and what determines the available voltage?',
  guess: HookGuess(
      'Does doubling a balanced cell equation double its voltage?',
      ['No', 'Yes'],
      'Twice the reaction transfers twice the charge and twice the energy. Energy per charge, the voltage, stays the same.'),
  goals: [
    'Trace electrons and ions through a galvanic cell.',
    'Calculate standard and nonstandard cell potentials.',
    'Relate electrical charge to the amount formed in electrolysis.'
  ],
  cards: [
    LearnCard('Split the redox reaction',
        'Oxidation loses electrons and raises oxidation number. Reduction gains electrons and lowers it. In Zn + Cu²⁺ → Zn²⁺ + Cu, zinc goes from 0 to +2 and copper from +2 to 0. Zn is the reducing agent because it supplies the electrons.',
        diagram: [
          ('Anode', 'Zn(s) → Zn²⁺(aq) + 2e⁻'),
          ('External wire', 'Electrons travel from Zn to Cu.'),
          ('Cathode', 'Cu²⁺(aq) + 2e⁻ → Cu(s)'),
          (
            'Salt bridge',
            'Anions move toward Zn; cations toward Cu to maintain charge balance.'
          )
        ],
        quickCheck: QuickCheck(
            'How many electrons cancel in the overall reaction as written?',
            'Two lost by Zn equal two gained by Cu²⁺.')),
    LearnCard('Read a potential table',
        'A galvanic cell converts a spontaneous reaction into electrical energy. The anode is negative and the cathode positive. Using tabulated reduction potentials, subtract the anode value from the cathode value. A positive E°cell means the written direction is spontaneous under standard conditions. Do not multiply potentials by balancing coefficients.',
        quickCheck: QuickCheck(
            'Which half-reaction runs as reduction in a spontaneous standard cell?',
            'The one with the more positive reduction potential.')),
    LearnCard('Account for concentration',
        'At 25 °C the Nernst equation is E = E° − (0.0592 V/n) log₁₀Q. Here n counts electrons transferred in the balanced reaction. For the zinc–copper cell, Q ≈ [Zn²⁺]/[Cu²⁺] in dilute solution. Pure metals are omitted. As products accumulate, Q rises and voltage falls. At equilibrium Q = K and E = 0.'),
    LearnCard('Drive a reaction with current',
        'Electrolysis uses external energy to drive a nonspontaneous reaction. The anode is now positive but still oxidizes; the negative cathode reduces. Current I in amperes times time t in seconds gives charge in coulombs. Divide by the Faraday constant F ≈ 96,500 C/mol to get moles of electrons. For M²⁺ + 2e⁻ → M, divide again by two for moles of metal at 100% current efficiency.'),
  ],
  worked: WorkedExample(
    problem:
        'For Zn + Cu²⁺ → Zn²⁺ + Cu, standard reduction potentials are +0.34 V for Cu²⁺/Cu and −0.76 V for Zn²⁺/Zn. Estimate E at 25 °C for [Zn²⁺] = 0.010 M and [Cu²⁺] = 0.00010 M. Assume ideal behavior.',
    steps: [
      'Copper ions are reduced. E°cell = 0.34 − (−0.76) = 1.10 V.',
      'Omit pure solids. Q ≈ [Zn²⁺]/[Cu²⁺] = 0.010/0.00010 = 100. More product relative to reactant should lower the voltage.',
      'Each zinc atom loses two electrons to one copper ion, so n = 2. Separately, log₁₀(100) = 2.',
      'E = 1.10 − (0.0592/2) × 2 = 1.0408 V.'
    ],
    answer: 'About 1.04 V. The forward reaction is still favored.',
  ),
  yourTurn: GuidedProblem(
    hints: [
      'Convert minutes to seconds. Charge in coulombs equals current in amperes times seconds.',
      'Convert charge to moles of electrons using 96,500 C/mol.',
      'Each mole of M²⁺ needs two moles of electrons.'
    ],
    item: ChoiceItem(
        'In an ideal cell, a constant 1.93 A flows for 25.0 min. All charge goes to M²⁺ + 2e⁻ → M. How much M forms? Use F = 96,500 C/mol.',
        ['0.0150 mol', '0.0300 mol', '0.000250 mol'],
        '25.0 min = 1,500 s. Charge = 1.93 × 1,500 = 2,895 C. This transfers 2,895/96,500 = 0.0300 mol electrons, enough for 0.0300/2 = 0.0150 mol M.'),
  ),
  mistakes: [
    CommonMistake('Calling the anode negative in every cell.',
        'Identify oxidation first. An electrolytic anode is positive.'),
    CommonMistake('Reversing the anode sign and then subtracting it again.',
        'Use both values as tabulated reductions and subtract once.'),
  ],
  recap:
      'Oxidation occurs at the anode, reduction at the cathode. Subtract reduction potentials, correct for Q, and count electron moles to predict electrolytic amounts.',
  cheatSheet: CheatSheet(
    formulas: [
      ('Standard cell', 'E° = E°red,cathode − E°red,anode'),
      ('25 °C', 'E = E° − (0.0592 V/n) log₁₀Q'),
      ('Electron moles', 'It/F')
    ],
    tips: [
      'Cancel equal electron counts.',
      'Omit pure solids from Q.',
      'Convert minutes to seconds before multiplying by amperes.'
    ],
    funFact:
        'Even two electrodes made of the same metal can produce voltage if their metal ion concentrations differ.',
  ),
  practice: [
    ChoiceItem(
        'In Fe²⁺ → Fe³⁺ + e⁻, what occurs?',
        ['Oxidation', 'Reduction', 'Neutralization'],
        'Iron loses an electron and its oxidation number rises.'),
    ChoiceItem(
        'Which reactant is reduced in Zn + Cu²⁺ → Zn²⁺ + Cu?',
        ['Cu²⁺', 'Zn', 'Neither'],
        'Cu²⁺ gains two electrons to become neutral Cu.'),
    ChoiceItem(
        'Which particles carry charge through a salt bridge?',
        ['Ions', 'Free electrons', 'Neutral metal atoms'],
        'Moving ions prevent charge buildup in each half-cell.'),
    ChoiceItem(
        'What happens to the zinc anode mass during spontaneous Zn–Cu discharge?',
        ['Decreases', 'Increases', 'Stays fixed'],
        'Zn atoms leave as Zn²⁺ ions.'),
    ChoiceItem(
        'Standard reductions are +0.50 V and +0.20 V. Find the spontaneous E°cell.',
        ['0.30 V', '0.70 V', '−0.30 V'],
        'The higher potential is the cathode: 0.50 − 0.20 = 0.30 V.'),
    ChoiceItem(
        'What is Q for Zn(s) + Cu²⁺ → Zn²⁺ + Cu(s) in dilute solution?',
        ['[Zn²⁺]/[Cu²⁺]', '[Cu²⁺]/[Zn²⁺]', '[Zn²⁺][Cu²⁺]'],
        'Divide dissolved product by dissolved reactant and omit the metals.'),
    ChoiceItem(
        'At Q = 1, how does E compare with E°?',
        ['Equal', 'Higher', 'Lower'],
        'log₁₀(1) = 0, so the correction vanishes.'),
    ChoiceItem(
        'How much charge passes at 2 A for 3 minutes?',
        ['360 C', '6 C', '90 C'],
        'Convert 3 minutes to 180 seconds and multiply by 2 C/s.'),
  ],
  mastery: [
    ChoiceItem('For 2M + 3X²⁺ → 2M³⁺ + 3X, what is n?', ['6', '3', '2'],
        'Two M atoms each lose three electrons; three X²⁺ ions each gain two.'),
    ChoiceItem(
        'Cathode and anode reduction potentials are −0.10 V and −0.80 V respectively. Find E°cell.',
        ['+0.70 V', '−0.90 V', '−0.70 V'],
        'Subtract the anode value: −0.10 − (−0.80) = +0.70 V.'),
    ChoiceItem(
        'At 25 °C, E° = 0.50 V, n = 2 and Q = 0.01. Estimate E.',
        ['0.56 V', '0.44 V', '0.50 V'],
        'log₁₀Q = −2, so the correction adds 0.0592 V.'),
    ChoiceItem(
        'Which description fits a powered electrolytic cathode?',
        ['Negative; reduction', 'Positive; oxidation', 'Negative; oxidation'],
        'The power source supplies electrons to the negative cathode, where ions can gain them.'),
    ChoiceItem(
        'At full efficiency, 19,300 C reduces M⁺ to M. How many moles form? Use F = 96,500 C/mol.',
        ['0.20', '0.10', '2.0'],
        '19,300/96,500 = 0.20 mol electrons. One electron reduces each M⁺.'),
  ],
  daily: [
    ChoiceItem(
        'In a Zn–Cu cell, [Cu²⁺] falls tenfold while [Zn²⁺] stays fixed at 25 °C. What happens to E for Zn + Cu²⁺ → Zn²⁺ + Cu?',
        ['Drops about 0.030 V', 'Rises about 0.030 V', 'Drops about 0.059 V'],
        'Q increases tenfold, raising log₁₀Q by one. Subtract 0.0592/2 V.'),
    ChoiceItem(
        'Equal charge reduces M²⁺ in one cell and X³⁺ in another, both to metals at full efficiency. Which gives more moles of metal?',
        ['M, by a factor of 1.5', 'X, by a factor of 1.5', 'Equal amounts'],
        'For the same electron amount, the mole ratio is (1/2)/(1/3) = 3/2.'),
  ],
  speed: [
    ChoiceItem(
        'Where does oxidation occur?',
        ['Anode', 'Cathode', 'Salt bridge'],
        'Anodes release electrons by oxidation.'),
    ChoiceItem('Cell potential at equilibrium?', ['0 V', '1 V', 'Always E°'],
        'There is no net driving force at equilibrium.'),
    ChoiceItem(
        'Which process needs an external power supply?',
        ['Electrolysis', 'Galvanic discharge', 'Spontaneous redox'],
        'Electrolysis drives a reaction against its spontaneous direction.'),
  ],
);

const _carbon = ScienceLesson(
  id: 'chem4.carbon.geometry',
  title: 'From a Carbon Formula to a 3D Shape',
  minutes: 13,
  hook:
      'A flat drawing shows four bonds around carbon in methane. If those bonds really formed a flat cross, their angles would be 90°. The measured angle is about 109.5°. Where do the bonds point?',
  guess: HookGuess(
      'Can a molecule have polar bonds but no overall dipole?',
      ['Yes', 'No'],
      'If equal bond dipoles point in directions that cancel, the whole molecule is nonpolar.'),
  goals: [
    'Check carbon valence and count sigma and pi bonds.',
    'Assign hybridization and local shape to a carbon atom.',
    'Combine bond dipoles to predict molecular polarity.'
  ],
  cards: [
    LearnCard('Count bonds two ways',
        'A typical neutral carbon in a stable organic molecule has four shared electron pairs. A single bond has one end-to-end overlap (sigma, σ). A double bond adds one sideways overlap (pi, π); a triple adds two. In CH₂=CH₂ each carbon makes two C–H bonds and a double bond to its neighbor. Count the shared C=C only once for the whole molecule.',
        quickCheck: QuickCheck('How many σ and π bonds are in ethene, CH₂=CH₂?',
            'Four C–H and one C–C σ bond give five σ, plus one π.')),
    LearnCard('Count directions for shape',
        'Hybridization describes how orbitals combine to point toward neighboring atoms. For carbon with no lone pairs, count each bonded neighbor once, even across a multiple bond. Electron regions spread apart. Unhybridized p orbitals can overlap sideways to make π bonds.',
        diagram: [
          ('4 neighbors · sp³', 'CH₄: tetrahedral, about 109.5°.'),
          (
            '3 neighbors · sp²',
            'Each C in CH₂=CH₂: trigonal planar, about 120°.'
          ),
          ('2 neighbors · sp', 'Each C in HC≡CH: linear, 180°.')
        ],
        quickCheck: QuickCheck(
            'What is the shape at the middle carbon in CH₃–CH=CH₂?',
            'Trigonal planar: the two carbons and one hydrogen make three neighbors.')),
    LearnCard('Why rotation differs',
        'Rotation around an isolated C–C single bond can preserve its end-to-end overlap. Twisting a C=C would disrupt the sideways overlap of parallel p orbitals. That restriction can keep groups on the same side or opposite sides of a double bond.'),
    LearnCard('Add the dipole arrows',
        'A more electronegative atom attracts bonding electrons more strongly. In a C–Cl bond the chlorine end is partly negative. Picture an arrow pointing toward Cl. In tetrahedral CCl₄ four identical arrows cancel by symmetry. In CH₃Cl the other bonds cannot balance the C–Cl pull, so the molecule is polar.'),
  ],
  worked: WorkedExample(
    problem:
        'For methanal, H₂C=O, find the carbon geometry, bond counts and molecular polarity.',
    steps: [
      'Carbon has two H neighbors and one O neighbor. Three directions mean sp² and a trigonal plane.',
      'Two C–H bonds and the σ part of C=O give three σ bonds. The double bond adds one π.',
      'O attracts electrons more strongly than C. No opposite C=O cancels that pull.'
    ],
    answer: 'Trigonal planar at carbon, three σ and one π; polar toward O.',
  ),
  yourTurn: GuidedProblem(
    hints: [
      'Read each carbon separately from left to right.',
      'A triple bond still points toward just one neighboring atom. Count each connected pair once for σ, then count the extra overlaps for π.'
    ],
    item: ChoiceItem(
        'In CH₃–C≡CH, identify the middle carbon’s hybridization and count σ and π bonds in the whole molecule.',
        ['sp; 6 σ, 2 π', 'sp²; 6 σ, 1 π', 'sp; 8 σ, 2 π'],
        'The middle carbon has two neighbors, so it is linear and sp. Four C–H and two carbon-to-carbon connections give six σ bonds. The triple bond adds two π bonds, not two more σ bonds.'),
  ),
  mistakes: [
    CommonMistake('Counting a double bond as two directions.',
        'It contains two shared pairs but only one neighboring atom.'),
    CommonMistake('Calling every molecule with a polar bond polar.',
        'Combine the bond pulls in three dimensions to check cancellation.'),
  ],
  recap:
      'Use bond order to check valence, neighbors to assign geometry and the whole shape to combine dipoles. Each bonded pair of atoms contributes one σ bond.',
  cheatSheet: CheatSheet(
    formulas: [
      ('C–C / C=C / C≡C', 'One σ plus 0 / 1 / 2 π'),
      ('4 / 3 / 2 directions', 'sp³ / sp² / sp')
    ],
    tips: [
      'Include hidden H neighbors.',
      'Count a shared bond once per molecule.',
      'Check both bond identity and symmetry before canceling dipoles.'
    ],
    funFact:
        'In diamond each carbon has four tetrahedral neighbors. In a graphite sheet each has three planar neighbors.',
  ),
  practice: [
    ChoiceItem(
        'In CH₃–CH₂–CH₃, how many H atoms are on the middle carbon?',
        ['2', '3', '1'],
        'Two single bonds to carbon leave two bonds for hydrogen.'),
    ChoiceItem('How many π bonds are in one C≡C?', ['2', '3', '1'],
        'One of the three bonds is σ; the other two are π.'),
    ChoiceItem('Count all σ bonds in CH₃–CH₃.', ['7', '6', '8'],
        'Six C–H bonds and one C–C bond are all σ.'),
    ChoiceItem(
        'What angle is expected around an sp² carbon?',
        ['120°', '180°', '90°'],
        'Three planar directions divide a full turn into roughly three equal angles.'),
    ChoiceItem(
        'Which carbon has two bonded neighbors?',
        ['A carbon in HC≡CH', 'The carbon in CH₄', 'A carbon in CH₂=CH₂'],
        'Each ethyne carbon is bonded to one hydrogen and one carbon.'),
    ChoiceItem(
        'What is disrupted when one end of C=C twists relative to the other?',
        ['Sideways p overlap', 'The number of protons', 'All C–H bonds'],
        'The parallel orbitals needed for a π bond lose alignment.'),
    ChoiceItem(
        'O is more electronegative than C. Which end of C–O is partly negative?',
        ['O', 'C', 'Neither'],
        'O draws shared electron density toward itself.'),
    ChoiceItem(
        'Why does CCl₄ have zero net dipole?',
        [
          'Four identical pulls cancel',
          'C–Cl bonds are nonpolar',
          'The molecule is flat'
        ],
        'Identical bonds in a regular tetrahedron balance in three dimensions.'),
  ],
  mastery: [
    ChoiceItem(
        'Find the hybridization of the C bonded to O in CH₃–C(=O)–CH₃.',
        ['sp²', 'sp³', 'sp'],
        'Two carbon neighbors and one oxygen give three bonding directions.'),
    ChoiceItem(
        'Count all bonds in HC≡CH by type.',
        ['3 σ and 2 π', '2 σ and 3 π', '5 σ and 0 π'],
        'Two C–H and one C–C σ bond accompany the two π bonds.'),
    ChoiceItem(
        'Which shape describes the first carbon in CH₃–CH=CH₂?',
        ['Tetrahedral', 'Linear', 'Trigonal planar'],
        'Three H atoms and one C give four directions at the first carbon.'),
    ChoiceItem(
        'O=C=O has two identical polar bonds and a linear arrangement. What is the net dipole?',
        ['Zero', 'Toward the left O', 'Toward the right O'],
        'The two equal bond pulls oppose one another at 180°.'),
    ChoiceItem(
        'Which is polar despite tetrahedral carbon geometry?',
        ['CH₃Cl', 'CCl₄', 'CH₄'],
        'Only CH₃Cl has a distinct substituent that leaves the bond dipoles unbalanced.'),
  ],
  daily: [
    ChoiceItem(
        'The central carbon of H₂C=C=CH₂ has two double bonds. Which assignment satisfies both geometry and bond count?',
        ['sp with two π bonds', 'sp³ with no π bonds', 'sp² with one π bond'],
        'Two neighbors define a linear center. Each double bond contributes one π bond.'),
    ChoiceItem(
        'A tetrahedral molecule changes from four identical C–F bonds to three C–F bonds and one C–H. Why can its dipole change without changing the basic shape?',
        [
          'The bond pulls no longer match',
          'The carbon must become linear',
          'All four bonds become double'
        ],
        'Cancellation requires equal pulls in the symmetric arrangement. Replacing one F breaks that balance.'),
  ],
  speed: [
    ChoiceItem('Methane carbon hybridization?', ['sp³', 'sp²', 'sp'],
        'Four bonded neighbors give sp³.'),
    ChoiceItem('Ideal sp bond angle?', ['180°', '120°', '109.5°'],
        'Two directions point oppositely.'),
    ChoiceItem('σ bonds in a single C=C link?', ['1', '2', '0'],
        'A double bond contains one σ and one π.'),
  ],
);

const _hydrocarbons = ScienceLesson(
  id: 'chem4.hydrocarbons.families',
  title: 'Reading and Naming Hydrocarbon Skeletons',
  minutes: 14,
  hook:
      'Propene and cyclopropane both have formula C₃H₆. One has a double bond; the other has only single bonds. Where did the same two hydrogens go?',
  guess: HookGuess('Does C₄H₈ prove a compound has a C=C bond?', ['No', 'Yes'],
      'A ring can replace two C–H bonds with one C–C bond, giving the same hydrogen count as one double bond.'),
  goals: [
    'Classify hydrocarbons by their bonds and rings.',
    'Name simple chains with one multiple bond or a methyl branch.',
    'Explain why a molecular formula can describe different structures.'
  ],
  cards: [
    LearnCard('Look for the reactive feature',
        'Hydrocarbons contain only carbon and hydrogen. A functional group is a structural feature associated with characteristic reactions. The π bond in an alkene allows addition: two new bonds form as C=C becomes C–C. Compare open chains with n carbon atoms and no other multiple bonds.',
        diagram: [
          ('Alkane · CₙH₂ₙ₊₂', 'CH₃–CH₃: ethane, single bonds only.'),
          ('Alkene · CₙH₂ₙ', 'CH₂=CH₂: ethene, one double bond.'),
          ('Alkyne · CₙH₂ₙ₋₂', 'HC≡CH: ethyne, one triple bond.')
        ],
        quickCheck: QuickCheck(
            'What is the open-chain alkane formula for n = 5?',
            'C₅H₁₂ because 2(5) + 2 = 12.')),
    LearnCard('Read the parent chain',
        'For these examples, choose the longest continuous chain containing the multiple bond if present. The roots for 1 to 6 carbons are meth-, eth-, prop-, but-, pent- and hex-. Use -ane, -ene or -yne. Number from the end nearer the multiple bond. Its position is the smaller number of the two bonded carbons. CH₃–CH₂–CH=CH₂ is but-1-ene.',
        quickCheck: QuickCheck(
            'Where does the triple bond start in CH₃–C≡C–CH₃?',
            'Carbon 2 from either end: but-2-yne.')),
    LearnCard('Branches and rings',
        'For an alkane with one branch, number the longest chain to give the branch the smaller position. A –CH₃ branch is methyl: CH₃–CH(CH₃)–CH₃ is 2-methylpropane. It has the same formula as butane but different connectivity. Such structures are constitutional isomers. Closing one ring removes two H relative to an open alkane.'),
    LearnCard('Aromatic rings',
        'Benzene, C₆H₆, has six planar sp² carbons. Six π electrons are shared around the ring rather than locked in three separate double bonds. All six C–C bonds are equivalent. Substitution of a ring H can preserve this aromatic system; simple addition would disrupt it. A ring alone, as in cyclohexane, does not make a molecule aromatic.'),
  ],
  worked: WorkedExample(
    problem: 'Name CH₃–CH(CH₃)–CH=CH₂ and check its molecular formula.',
    steps: [
      'The longest chain containing C=C has four carbons: butene.',
      'Count from CH₂ so the double bond starts at 1. The methyl branch is on carbon 3.',
      'Five carbons total in an open chain with one double bond give 2 × 5 = 10 H.'
    ],
    answer: '3-methylbut-1-ene, C₅H₁₀.',
  ),
  yourTurn: GuidedProblem(
    hints: [
      'Count all five carbons along the chain.',
      'Compare triple-bond positions from both ends and choose the smaller one. Check the hydrogen count against 2n − 2 for an open chain with one triple bond.'
    ],
    item: ChoiceItem(
        'Name CH₃–CH₂–C≡C–CH₃ and give its molecular formula.',
        ['Pent-2-yne, C₅H₈', 'Pent-3-yne, C₅H₈', 'Pent-2-yne, C₅H₁₀'],
        'Five carbons give pent-. From the right the triple bond begins at 2, not 3. The two triple-bonded carbons have no attached H here: 3 + 2 + 0 + 0 + 3 = 8.'),
  ),
  mistakes: [
    CommonMistake(
        'Choosing the parent by counting every carbon in a branched molecule.',
        'Trace one continuous chain without visiting any carbon twice.'),
    CommonMistake('Treating every six-carbon ring as benzene.',
        'Aromatic benzene has a shared π system. Cyclohexane has only single bonds.'),
  ],
  recap:
      'Inspect connectivity before using a formula. Choose the parent, number the multiple bond, then locate branches. Rings and double bonds each reduce the alkane hydrogen count by two.',
  cheatSheet: CheatSheet(
    formulas: [
      ('Open alkane', 'H = 2n + 2'),
      ('One ring or C=C', 'Subtract 2 H'),
      ('One C≡C', 'Subtract 4 H')
    ],
    tips: [
      'Use -yne for a triple bond.',
      'Give a multiple bond priority over a methyl branch in these examples.',
      'Compare connectivity, not drawing orientation, when checking isomers.'
    ],
    funFact:
        'The two constitutional isomers of C₄H₁₀ have different boiling points even though they have the same molar mass.',
  ),
  practice: [
    ChoiceItem('Which is a hydrocarbon?', ['C₂H₆', 'C₂H₅OH', 'CH₃Cl'],
        'Only C₂H₆ contains just C and H.'),
    ChoiceItem(
        'Which feature identifies an alkene in an open chain with one multiple bond?',
        ['C=C', 'C≡C', 'C–O'],
        'An alkene contains a carbon–carbon double bond.'),
    ChoiceItem(
        'What is the molecular formula of hexane?',
        ['C₆H₁₄', 'C₆H₁₂', 'C₆H₁₀'],
        'An open saturated chain has 2(6) + 2 = 14 H.'),
    ChoiceItem('Which name fits CH₃–CH₂–CH₃?', ['Propane', 'Propene', 'Butane'],
        'Three carbons give prop- and only single bonds give -ane.'),
    ChoiceItem(
        'What is the double-bond position in CH₃–CH=CH–CH₃?',
        ['2', '1', '3'],
        'The double bond joins carbons 2 and 3; use the lower number.'),
    ChoiceItem('Which branch is methyl?', ['–CH₃', '–CH₂CH₃', '–OH'],
        'A methyl group has one carbon and three hydrogens.'),
    ChoiceItem(
        'Compared with an open alkane, how many H are lost on closing one ring?',
        ['2', '1', '4'],
        'Each end replaces one C–H bond with the new connection between carbons.'),
    ChoiceItem(
        'Which observation supports delocalization in benzene?',
        [
          'Six equal C–C bond lengths',
          'Alternating long and short C–C bonds',
          'Six tetrahedral carbons'
        ],
        'Sharing π electrons around the ring makes all its carbon links equivalent.'),
  ],
  mastery: [
    ChoiceItem(
        'Name CH₃–CH₂–CH₂–CH=CH₂.',
        ['Pent-1-ene', 'Pent-4-ene', 'Pent-1-yne'],
        'Count five carbons from the double-bond end to give position 1.'),
    ChoiceItem(
        'Which structure is 2-methylbutane?',
        ['CH₃–CH(CH₃)–CH₂–CH₃', 'CH₃–CH₂–CH₂–CH₂–CH₃', 'CH₃–CH(CH₃)–CH₃'],
        'Look for a four-carbon parent and a methyl branch on carbon 2.'),
    ChoiceItem(
        'An open chain has six carbons, one triple bond and no other multiple bonds. How many H?',
        ['10', '12', '14'],
        'Start at 14 for hexane and subtract four for the triple bond.'),
    ChoiceItem(
        'How are cyclopropane and propene related?',
        [
          'Constitutional isomers',
          'Identical connectivity',
          'Different molecular formulas'
        ],
        'Both are C₃H₆ but only cyclopropane has all three carbon atoms joined in a ring.'),
    ChoiceItem(
        'Why is substituting a benzene ring H different from adding across a ring π bond?',
        [
          'Substitution can retain aromaticity',
          'Substitution must open the ring',
          'Addition always preserves all six π electrons'
        ],
        'The substituted ring can keep its continuous system of overlapping p orbitals.'),
  ],
  daily: [
    ChoiceItem(
        'An unknown C₅H₁₀ hydrocarbon has only C–C single bonds. What must its skeleton contain?',
        ['One ring', 'Two rings', 'No rings'],
        'An open alkane would have 12 H. One ring accounts for the two missing H without a multiple bond.'),
    ChoiceItem(
        'Compare CH₃–CH₂–CH=CH₂ with CH₂=CH–CH₂–CH₃. Why should they receive the same name?',
        [
          'The same chain is reversed',
          'All C₄H₈ compounds share a name',
          'The double bond moved to the middle'
        ],
        'Numbering from the closer end gives but-1-ene in both drawings.'),
  ],
  speed: [
    ChoiceItem('Root for a five-carbon chain?', ['Pent-', 'But-', 'Hex-'],
        'Pent- identifies five parent carbons.'),
    ChoiceItem('Family of HC≡CH?', ['Alkyne', 'Alkene', 'Alkane'],
        'The carbon pair shares a triple bond.'),
    ChoiceItem('Aromatic example?', ['Benzene', 'Cyclohexane', 'Propane'],
        'Benzene has six delocalized π electrons in a planar ring.'),
  ],
);

const _oxygen = ScienceLesson(
  id: 'chem4.functional.neighbors',
  title: 'Reading the Neighbors of Oxygen and Halogens',
  minutes: 14,
  hook:
      'Ethanol and dimethyl ether both have formula C₂H₆O. At ordinary room temperature and pressure one is a liquid and the other is a gas. What can their structural formulas tell us?',
  guess: HookGuess(
      'Which pure substance can form O–H hydrogen bonds between its own molecules?',
      ['CH₃CH₂OH', 'CH₃OCH₃', 'Both'],
      'Only ethanol has H bonded directly to O. Ether oxygen can accept a hydrogen bond but lacks an O–H donor.'),
  goals: [
    'Distinguish alkyl halides, alcohols and ethers.',
    'Classify a carbonyl by its directly attached atoms.',
    'Use hydrogen bonding to compare physical properties.'
  ],
  cards: [
    LearnCard('Start with single bonds',
        'An alkyl halide has a halogen such as F, Cl, Br or I bonded to a saturated carbon. CH₃CH₂Cl is chloroethane. Replacing Cl in the drawing with –OH gives the alcohol ethanol, CH₃CH₂OH. In an ether, oxygen connects two carbon groups, as in CH₃–O–CH₃. Neither of those carbons has a double bond to oxygen.',
        quickCheck: QuickCheck('Is CH₃CH₂Br an alcohol?',
            'No. The saturated carbon bears Br, making this an alkyl halide.')),
    LearnCard('Find C=O, then look beside it',
        'A carbonyl is a carbon double-bonded to oxygen. Ignore that oxygen for a moment and inspect the other two attachments on the carbonyl carbon. R and R′ below represent carbon groups. Check for a directly attached single-bonded O first.',
        diagram: [
          ('–OH attached', 'R–C(=O)–OH: carboxylic acid, e.g. ethanoic acid.'),
          ('–OR′ attached', 'R–C(=O)–OR′: ester, e.g. methyl ethanoate.'),
          ('H and R attached', 'R–C(=O)–H: aldehyde, e.g. ethanal.'),
          ('Two carbon groups', 'R–C(=O)–R′: ketone, e.g. propanone.')
        ],
        quickCheck: QuickCheck('What is CH₃C(=O)CH₃?',
            'Propanone, a ketone. Both neighbors beside C=O are carbon atoms.')),
    LearnCard('Unpack condensed formulas',
        '–CHO at the end of CH₃CHO means –C(=O)H. The –COOH in CH₃COOH means –C(=O)OH. Its O–H is part of a carboxyl group that can donate H⁺. In CH₃COOCH₃ the single-bonded O leads instead to another carbon, making an ester. A molecule can also contain several distinct groups.'),
    LearnCard('Predict how molecules attract',
        'An O–H bond can donate a hydrogen bond to a lone pair on a nearby oxygen. Separating molecules then takes extra energy. Ethanol boils at about 78 °C versus −25 °C for dimethyl ether at 1 atm. Carbonyl oxygen can accept hydrogen bonds from water. A long nonpolar carbon chain, however, can limit water solubility even when an –OH is present.'),
  ],
  worked: WorkedExample(
    problem:
        'CH₃CH₂COOH and CH₃COOCH₃ have formula C₃H₆O₂. Which can donate an O–H hydrogen bond, and what are their families?',
    steps: [
      'Expand the first ending to –C(=O)–OH. The carbonyl carbon bears –OH: carboxylic acid.',
      'Expand the second to –C(=O)–O–CH₃. The oxygen leads to a methyl group: ester.',
      'Only the acid contains an O–H bond. The ester can accept a hydrogen bond from water but cannot donate one.'
    ],
    answer: 'The carboxylic acid is the donor; its ester isomer lacks O–H.',
  ),
  yourTurn: GuidedProblem(
    hints: [
      'Find the C=O and inspect its two remaining bonds.',
      'Check whether the –OH is attached to the carbonyl carbon or a different carbon. Count the H on oxygen as well as those on carbon.'
    ],
    item: ChoiceItem(
        'Which groups and molecular formula fit HO–CH₂–C(=O)–CH₃?',
        [
          'Alcohol and ketone, C₃H₆O₂',
          'Carboxylic acid only, C₃H₆O₂',
          'Alcohol and ketone, C₃H₅O₂'
        ],
        'The –OH is on CH₂, not the carbonyl carbon. The carbonyl has carbon neighbors on both sides, so it is a ketone. The H count is 1 + 2 + 0 + 3 = 6. The formula alone would not rule out a carboxylic acid.'),
  ),
  mistakes: [
    CommonMistake('Labeling every –OH an alcohol.',
        'When –OH is directly attached to C=O, classify the whole –COOH group as a carboxylic acid.'),
    CommonMistake('Calling any C–O–C link an ether.',
        'Look for an adjacent carbonyl: –C(=O)–O–C is an ester link.'),
  ],
  recap:
      'Read bonds rather than counting oxygen atoms. Locate C=O and its neighbors. Check separately for O–H donors and for oxygens that can accept hydrogen bonds.',
  cheatSheet: CheatSheet(
    formulas: [
      ('Alcohol / alkyl halide', 'Saturated C–OH / C–X'),
      ('Aldehyde / ketone', 'R–CHO / R–CO–R′'),
      ('Acid / ester', 'R–COOH / R–COO–R′')
    ],
    tips: [
      'Expand condensed endings before classifying.',
      'Trace the single-bonded oxygen to H or C.',
      'Compare molecules of similar size when reasoning about boiling points.'
    ],
    funFact:
        'Many fruit aromas include esters. Changing the carbon group on either side of the ester link can change the odor.',
  ),
  practice: [
    ChoiceItem('Which is an alkyl halide?', ['CH₃CH₂I', 'CH₃CH₂OH', 'CH₃CHO'],
        'Iodine is a halogen bonded to a saturated carbon.'),
    ChoiceItem(
        'What is the family of CH₃CH₂CH₂OH?',
        ['Alcohol', 'Ether', 'Acid'],
        'An –OH is bonded to a saturated carbon.'),
    ChoiceItem(
        'Which structure contains a carbonyl?',
        ['CH₃C(=O)H', 'CH₃OCH₃', 'CH₃CH₂Cl'],
        'The carbonyl feature is a C=O double bond.'),
    ChoiceItem('Which is an aldehyde?', ['CH₃CH₂CHO', 'CH₃COCH₃', 'CH₃COOH'],
        'The –CHO carbon has H and a carbon group beside its double-bonded oxygen.'),
    ChoiceItem(
        'In a ketone, what attaches to the carbonyl carbon besides oxygen?',
        ['Two carbon atoms', 'Two hydrogen atoms', 'An –OH and a carbon'],
        'The ketone carbonyl is flanked by carbon groups.'),
    ChoiceItem(
        'Which ending marks a carboxylic acid?',
        ['–COOH', '–CH₂OH', '–CHO'],
        'The carbonyl and hydroxyl share one carbon.'),
    ChoiceItem(
        'Which is an ester?',
        ['CH₃COOCH₂CH₃', 'CH₃CH₂OCH₃', 'CH₃CH₂COOH'],
        'The –C(=O)–O– link leads to a carbon group.'),
    ChoiceItem(
        'Why can a ketone oxygen accept a hydrogen bond from water?',
        ['It has lone pairs', 'It has an O–H bond', 'Its carbon is saturated'],
        'An oxygen lone pair can interact with a partly positive H on water.'),
  ],
  mastery: [
    ChoiceItem(
        'What distinguishes CH₃CH₂CHO from CH₃COCH₃?',
        [
          'Only the former has H on the carbonyl carbon',
          'Only the latter has C=O',
          'Only the former has O–H'
        ],
        'Propanal has a –CHO end. Propanone has two carbon groups around C=O.'),
    ChoiceItem(
        'Which pair of groups occurs in ClCH₂CH₂OH?',
        [
          'Alkyl halide and alcohol',
          'Ester and alcohol',
          'Alkyl halide and aldehyde'
        ],
        'One saturated carbon bears Cl and the other bears –OH. No C=O is present.'),
    ChoiceItem(
        'H–C(=O)–O–CH₃ contains a carbonyl H. Why classify it as an ester?',
        [
          'The same carbon bears –OCH₃',
          'Every carbonyl H makes an aldehyde',
          'It has an O–H group'
        ],
        'The –C(=O)–O–C arrangement identifies an ester even when the other attachment is H.'),
    ChoiceItem(
        'Which should boil higher at the same pressure: CH₃CH₂CH₂OH or CH₃OCH₂CH₃?',
        ['The alcohol', 'The ether', 'Both must boil together'],
        'These isomers have equal mass, but only the alcohol can donate hydrogen bonds between its own molecules.'),
    ChoiceItem(
        'Which alcohol is likely more soluble in water, CH₃OH or CH₃(CH₂)₇OH?',
        ['CH₃OH', 'CH₃(CH₂)₇OH', 'Exactly equal'],
        'Both have one –OH, but the much shorter nonpolar portion of methanol interferes less with mixing.'),
  ],
  daily: [
    ChoiceItem(
        'A molecule has formula C₂H₄O₂, contains C=O and has no O–H. Which structure fits all clues?',
        ['HCOOCH₃', 'CH₃COOH', 'CH₃OCH₃'],
        'H–C(=O)–O–CH₃ has two oxygens and no hydroxyl. The acid has O–H and the ether lacks C=O.'),
    ChoiceItem(
        'A molecule accepts a hydrogen bond from water but cannot donate an O–H hydrogen bond. Which structure explains this?',
        ['CH₃COCH₃', 'CH₃CH₂OH', 'CH₃COOH'],
        'The ketone has an oxygen with lone pairs and no O–H. Both alternatives contain an O–H donor.'),
  ],
  speed: [
    ChoiceItem('Family of CH₃Cl?', ['Alkyl halide', 'Alcohol', 'Ketone'],
        'Cl is attached to a saturated carbon.'),
    ChoiceItem('Which bond defines a carbonyl?', ['C=O', 'C–O', 'O–H'],
        'Carbon is double-bonded to oxygen.'),
    ChoiceItem(
        'CH₃COOH belongs to which family?',
        ['Carboxylic acids', 'Esters', 'Ethers'],
        'Its –COOH includes a carbonyl bonded to –OH.'),
  ],
);

const _biomolecules = ScienceLesson(
  id: 'chem4.biomolecules.links',
  title: 'Biomolecular Links and Greener Materials',
  minutes: 15,
  hook:
      'Rice starch and plant cellulose both contain long chains of glucose. Why can people digest the starch but not the cellulose? A small change at a link can change how a material behaves.',
  guess: HookGuess(
      'Does a plant-based package automatically produce less waste?',
      ['No', 'Yes'],
      'The source matters, but so do material yield, energy use, service life and the disposal options actually available.'),
  goals: [
    'Connect the building blocks and links of four biomolecule families to their roles.',
    'Explain why linkage geometry or molecular shape matters.',
    'Compare material routes by atom economy and practical trade-offs.'
  ],
  cards: [
    LearnCard('Carbohydrates: the link matters',
        'Monosaccharides such as glucose can join through glycosidic links. Starch stores glucose in plants. Its main chains use α(1→4) links, joining carbon 1 of one glucose to carbon 4 of another. Cellulose has β(1→4) links, giving straight chains that hydrogen-bond into strong fibers. Human digestive enzymes can split starch links but lack the right fit for cellulose.',
        quickCheck: QuickCheck(
            'Would counting glucose units alone distinguish these chains?',
            'No. You need the orientation of the glycosidic links.')),
    LearnCard('Lipids: water and shape',
        'A triglyceride stores energy in three fatty acid chains joined to glycerol by ester links. A cis C=C bends a chain, reducing close packing and often lowering the melting point. A typical membrane phospholipid has a polar phosphate-containing head and two nonpolar tails. In water the heads face water on both sides of a bilayer while tails gather inside.',
        diagram: [
          ('Outside water', 'Polar heads contact water.'),
          (
            'Bilayer center',
            'Nonpolar tails from both layers face each other.'
          ),
          ('Inside water', 'Polar heads face the cell interior.')
        ],
        quickCheck: QuickCheck(
            'Where would a nonpolar molecule tend to partition in this membrane?',
            'Into the tail-rich interior rather than the watery surfaces.')),
    LearnCard('Proteins: sequence becomes shape',
        'A peptide bond, –C(=O)–NH– in a simple example, joins the carboxyl group of one amino acid to the amino group of another. A linear chain of n amino acids has n − 1 peptide links. Side groups interact as the chain folds. A change in shape can disrupt an enzyme’s binding site even when its peptide links remain intact.'),
    LearnCard('Nucleic acids: a readable sequence',
        'Each nucleotide contains a sugar, phosphate and nitrogenous base. Phosphodiester links build the sugar–phosphate backbone. In double-stranded DNA, hydrogen bonds pair A with T and G with C across strands. RNA contains ribose instead of deoxyribose and usually U instead of T. Base order carries information; the backbone holds the sequence together.'),
    LearnCard('Account for material before waste forms',
        'Green chemistry aims to prevent waste and reduce hazards. Atom economy is 100 × theoretical mass of desired product divided by total reactant mass in a balanced equation, using stoichiometric amounts. It measures where atoms can go, not actual yield. A fair material comparison also checks energy, solvent waste, durability and disposal for the same service.'),
  ],
  worked: WorkedExample(
    problem:
        'Two routes make a packaging ingredient. Balanced amounts for route A give 162 g desired product and 18 g by-product. Route B gives 162 g desired product and 54 g by-product. Which has higher atom economy?',
    steps: [
      'Apply mass conservation. Total reactant masses are 162 + 18 = 180 g and 162 + 54 = 216 g.',
      'Route A: 100 × 162/180 = 90%. Route B: 100 × 162/216 = 75%.',
      'A directs a larger fraction of reactant mass into the target. Atom economy is not a count of atoms. No energy or actual yield data are given.'
    ],
    answer:
        'A has higher atom economy by 15 percentage points. This alone cannot establish the greener route overall.',
  ),
  yourTurn: GuidedProblem(
    hints: [
      'For atom economy, add the theoretical product and by-product masses to reconstruct total reactant mass.',
      'For percent yield, compare recovered mass with theoretical target mass. The two percentages have different denominators.'
    ],
    item: ChoiceItem(
        'A balanced reaction predicts 200 g target and 50 g by-product from stoichiometric amounts. Only 150 g target is recovered. Find atom economy and percent yield, in that order.',
        ['80% and 75%', '75% and 80%', '60% and 75%'],
        'Reactants total 200 + 50 = 250 g. Atom economy = 100 × 200/250 = 80%. Yield = 100 × 150/200 = 75%. The 60% ratio compares actual target with all reactants, not theoretical target.'),
  ),
  mistakes: [
    CommonMistake(
        'Calling all long biological molecules chains of identical monomers.',
        'A triglyceride is a glycerol joined to three fatty acids, not a repeating chain like starch.'),
    CommonMistake('Confusing atom economy with percent yield.',
        'Atom economy uses the balanced equation. Yield compares actual product with theoretical product.'),
  ],
  recap:
      'Sugar links affect digestibility, lipid shape affects packing, peptide sequences guide folding, and nucleotide sequences store information. Track atom use alongside energy, hazards and end of life.',
  cheatSheet: CheatSheet(
    formulas: [
      ('One linear peptide', 'Links = amino acids − 1'),
      ('DNA across strands', 'A ↔ T and G ↔ C'),
      ('Atom economy', '100 × theoretical target mass / total reactant mass')
    ],
    tips: [
      'Distinguish ester –COO– from peptide –CONH–.',
      'Separate backbone bonds from base pairing.',
      'Compare packaging per equal service, not simply per gram.'
    ],
    funFact:
        'Cotton fibers are mostly cellulose. Their strength comes partly from interactions between neighboring glucose chains.',
  ),
  practice: [
    ChoiceItem(
        'Which building block repeats in cellulose?',
        ['Glucose', 'Amino acid', 'Nucleotide'],
        'Cellulose consists of glucose units joined by β(1→4) links.'),
    ChoiceItem(
        'Which link connects sugars in a starch chain?',
        ['Glycosidic', 'Peptide', 'Phosphodiester'],
        'Glycosidic bonds connect monosaccharides into larger carbohydrates.'),
    ChoiceItem(
        'How many ester links join the three fatty acids in a triglyceride to glycerol?',
        ['3', '2', '1'],
        'Each fatty acid forms one ester link to glycerol.'),
    ChoiceItem(
        'Which chain feature usually interferes with close packing?',
        [
          'A cis double bond',
          'A straight saturated chain',
          'No carbon–carbon double bonds'
        ],
        'A cis double bond introduces a bend in the fatty acid chain.'),
    ChoiceItem(
        'What joins adjacent amino acids in a protein backbone?',
        ['A peptide bond', 'An ester bond', 'A base pair'],
        'A carboxyl and amino group connect through an amide called a peptide bond.'),
    ChoiceItem(
        'Which component distinguishes a nucleotide from a sugar plus a base alone?',
        ['Phosphate', 'Fatty acid', 'Peptide'],
        'A nucleotide contains all three: sugar, base and phosphate.'),
    ChoiceItem(
        'Which base usually replaces thymine in RNA?',
        ['Uracil', 'Guanine', 'Cytosine'],
        'RNA normally uses U where DNA uses T.'),
    ChoiceItem(
        'Which data determine atom economy?',
        [
          'Balanced amounts and molar masses',
          'Actual product mass alone',
          'Reaction time and temperature'
        ],
        'Balanced stoichiometry gives the theoretical fraction of input mass in the target.'),
  ],
  mastery: [
    ChoiceItem(
        'Why can human enzymes that digest starch fail to digest cellulose?',
        [
          'The glucose links differ in orientation',
          'Cellulose is made of amino acids',
          'Starch has no covalent links'
        ],
        'An enzyme that fits an α link need not fit the β link of cellulose.'),
    ChoiceItem(
        'Which arrangement stabilizes a phospholipid bilayer in water?',
        [
          'Heads outward to water, tails inward',
          'Tails outward to water, heads inward',
          'All heads on one side only'
        ],
        'Polar heads interact with water on both surfaces; nonpolar tails cluster away from it.'),
    ChoiceItem(
        'A single unbranched peptide contains 18 amino acids and no rings. How many peptide bonds join them?',
        ['17', '18', '19'],
        'The first amino acid begins the chain and 17 more each require one link.'),
    ChoiceItem(
        'Which links remain along each DNA strand when complementary base pairs separate without backbone damage?',
        [
          'Phosphodiester bonds',
          'Hydrogen bonds between paired bases',
          'Peptide bonds'
        ],
        'Phosphodiester links hold each sugar–phosphate backbone together independently.'),
    ChoiceItem(
        'A balanced equation gives 72 g target and 8 g by-product. Only 54 g target is actually recovered. What is the atom economy?',
        ['90%', '75%', '67.5%'],
        'Theoretical atom economy is 72/(72 + 8) × 100 = 90%. The 54 g recovery gives a separate 75% yield.'),
  ],
  daily: [
    ChoiceItem(
        'An enzyme loses activity after its shape changes, but its amino acid order is unchanged. Which explanation fits?',
        [
          'The binding site no longer fits its substrate',
          'All peptide bonds must have broken',
          'Its amino acids became sugars'
        ],
        'Folding determines the binding site. Interactions can change without breaking the peptide backbone.'),
    ChoiceItem(
        'Two routes make equally durable film. Route A has higher atom economy but needs much more electricity. Which conclusion is justified?',
        [
          'A uses reactant atoms more efficiently; compare energy impacts too',
          'A must have lower total emissions',
          'B must produce more film per batch'
        ],
        'Atom economy tracks the fraction of reactant mass in the target, not electricity sources, emissions or batch size.'),
  ],
  speed: [
    ChoiceItem(
        'DNA partner of G?', ['C', 'T', 'A'], 'Guanine pairs with cytosine.'),
    ChoiceItem('Plant glucose storage polymer?', ['Starch', 'Cellulose', 'DNA'],
        'Plants store glucose in starch; cellulose supports cell walls.'),
    ChoiceItem(
        'Typical triglyceride backbone?',
        ['Glycerol', 'Ribose', 'Glucose'],
        'Three fatty acids attach to glycerol through ester bonds.'),
  ],
);
