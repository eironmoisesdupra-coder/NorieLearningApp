import '../domain/numeric_answer.dart';
import '../domain/science_lesson.dart';

/// Chemistry 1 · Unit 1 · Scientific Measurement (Grade 11).
///
/// Every numeric answer here is recomputed independently in
/// test/science/chemistry1_measurement_answers_test.dart.
class Chemistry1Measurement {
  Chemistry1Measurement._();

  static const unitTitle = 'Scientific Measurement';

  static const lessons = [density, accuracy, notation, sigFigs, conversions];

  static const density = ScienceLesson(
    id: 'chem1.measurement.density',
    title: 'Mass, Volume & Density',
    daily: [
      ChoiceItem(
          'A sealed hollow ball has a mass of 60 g and an outside volume of 100 cm³. What happens when released under fresh water?',
          ['It rises', 'It sinks', 'It stays at that depth'],
          'The average density, including the air inside, is 0.60 g/cm³. That is less than fresh water.'),
      ChoiceItem(
          'A 36 g mineral takes a water reading from 12 to 24 mL when submerged. Which calculation gives its density in g/mL?',
          ['36 ÷ (24 − 12)', '36 ÷ 24', '(24 − 12) ÷ 36'],
          'Use only the displaced water: 12 mL. The mass per mL is 36 ÷ 12 = 3 g/mL.'),
    ],
    speed: [
      ChoiceItem('Density of 12 g in 4 mL?', ['3 g/mL', '48 g/mL', '8 g/mL'],
          'Divide 12 g by 4 mL.'),
      ChoiceItem(
          'What does TARE do on a balance?',
          [
            'Zeros the display',
            'Measures volume',
            'Changes grams to kilograms'
          ],
          'Zero the display with the empty container on the pan.'),
      ChoiceItem('Which equals 7 cm³?', ['7 mL', '7 L', '7 g'],
          'Each cubic centimetre equals one millilitre.'),
    ],
    minutes: 12,
    hook:
        'Picture a 1-kilo bag of rice next to a 1-kilo pile of cotton. The cotton pile is huge, the rice bag is small, and they weigh exactly the same. That difference between “how much stuff” and “how much space” has a name: density.',
    guess: HookGuess(
      'Which has more mass: 1 kg of rice or 1 kg of cotton?',
      ['They have the same mass', 'The rice', 'The cotton'],
      'Same mass: both are 1 kg! The rice just packs it into a much smaller space, so rice is denser. That’s today’s lesson.',
    ),
    goals: [
      'Tell mass, volume and density apart and use the right units.',
      'Calculate density from mass and volume.',
      'Find the volume of an irregular solid by water displacement.',
    ],
    cards: [
      LearnCard('Mass',
          'Mass is the amount of matter in an object. Measure it with a balance, in grams (g) or kilograms (kg). Mass does not change with location: 1 kg of rice is still 1 kg on the Moon.',
          figure: _balanceFigure),
      LearnCard('Volume',
          'Volume is the space an object takes up. For a box-shaped solid, multiply length × width × height (cm³). Liquids use mL, and 1 mL = 1 cm³. For an irregular solid, use water displacement: the rise in water level is its volume.',
          figure: _meniscusFigure,
          quickCheck: QuickCheck(
              'A pebble makes the water rise from 40 mL to 46 mL. What is its volume?',
              '6 mL, which is the same as 6 cm³.')),
      LearnCard('Density',
          'Density is mass per unit volume: d = m ÷ V. Use g/cm³ for solids and g/mL for liquids. Density shows how tightly matter is packed, so it helps identify a substance.',
          visual: 'density-cubes',
          quickCheck: QuickCheck(
              'Two cubes are the same size, but cube A is heavier. Which is denser?',
              'Cube A: more mass packed into the same volume.')),
      LearnCard('Float or sink?',
          'Fresh water has a density of about 1.00 g/mL. A submerged object rises if its average density is lower, and sinks if higher. Ice (0.92 g/cm³) floats. Even a steel ship can float: the hull encloses air, lowering its average density.',
          figure: _densityColumnFigure,
          quickCheck: QuickCheck(
              'Cooking oil is about 0.92 g/mL. Does it float or sink on water?',
              'It floats, which is why oil sits on top of water in a pan.')),
    ],
    worked: WorkedExample(
      problem:
          'An aluminum block measures 2.0 cm × 3.0 cm × 5.0 cm and has a mass of 81 g. What is its density?',
      steps: [
        'Volume = 2.0 cm × 3.0 cm × 5.0 cm = 30. cm³',
        'Density = mass ÷ volume = 81 g ÷ 30. cm³',
        'Density = 2.7 g/cm³, which matches aluminum (2.70 g/cm³).',
      ],
      answer: '2.7 g/cm³',
    ),
    yourTurn: GuidedProblem(
      hints: [
        'Volume = final level − initial level = 50.0 mL − 30.0 mL = 20.0 mL = 20.0 cm³.',
        'Density = 52.0 g ÷ 20.0 cm³.',
      ],
      item: NumericItem(
        'A stone with a mass of 52.0 g is dropped into a graduated cylinder. The water rises from 30.0 mL to 50.0 mL. What is the stone’s density?',
        NumericKey(2.60),
        'V = 50.0 − 30.0 = 20.0 cm³, so d = 52.0 g ÷ 20.0 cm³ = 2.60 g/cm³.',
        unit: 'g/cm³',
      ),
    ),
    mistakes: [
      CommonMistake('Using the final water level (50.0 mL) as the volume.',
          'Subtract: volume = final level − initial level.'),
      CommonMistake('Dividing volume by mass (V ÷ m).',
          'Density is mass ÷ volume: d = m ÷ V.'),
      CommonMistake('Mixing units, like kg with cm³.',
          'Convert first so the units match: g with cm³ or mL.'),
    ],
    recap:
        'Density = mass ÷ volume. For g/cm³, use grams and cm³ (1 mL = 1 cm³). Displacement gives the volume of a fully submerged, insoluble solid. For floating, compare average density with the liquid.',
    cheatSheet: CheatSheet(
      formulas: [
        ('Density', 'd = m ÷ V'),
        ('Mass', 'm = d × V'),
        ('Volume', 'V = m ÷ d'),
        ('Displacement', 'V = final level − initial level'),
        ('Units', '1 mL = 1 cm³'),
      ],
      tips: [
        'Triangle trick: draw a triangle with m on top and d, V on the bottom. Cover the one you want: m = d × V, d = m ÷ V, V = m ÷ d.',
        'Float or sink? Compare with water: below 1.00 g/mL floats, above sinks.',
        'Density doesn’t care about size. Cut a gold bar in half and each half is still 19.3 g/cm³.',
        'Match the requested units: for g/cm³ convert kg to grams before dividing.',
      ],
      funFact:
          'Osmium is the densest naturally occurring element, at about 22.6 g/cm³. A 1-liter carton filled with osmium would weigh about 22.6 kg!',
    ),
    practice: [
      ChoiceItem(
          'Which instrument measures mass?',
          ['Balance', 'Graduated cylinder', 'Ruler', 'Thermometer'],
          'A balance measures mass. A graduated cylinder measures volume.'),
      ChoiceItem('1 mL is equal to:', ['1 cm³', '10 cm³', '1 m³', '1 L'],
          'By definition, 1 mL = 1 cm³.'),
      NumericItem(
          'A copper cube measures 2.00 cm on each side. What is its volume?',
          NumericKey(8.00),
          'V = 2.00 cm × 2.00 cm × 2.00 cm = 8.00 cm³.',
          unit: 'cm³'),
      NumericItem('A 45.0 g object has a volume of 5.00 cm³. Find its density.',
          NumericKey(9.00), 'd = 45.0 g ÷ 5.00 cm³ = 9.00 g/cm³.',
          unit: 'g/cm³'),
      NumericItem(
          'A liquid has a mass of 79.0 g and a volume of 100. mL. Find its density.',
          NumericKey(0.790),
          'd = 79.0 g ÷ 100. mL = 0.790 g/mL.',
          unit: 'g/mL'),
      ChoiceItem(
          'A plastic block has a density of 0.85 g/cm³. In water it will:',
          ['Float', 'Sink', 'Sink, then rise', 'Dissolve'],
          '0.85 g/cm³ is less than water’s 1.00 g/mL, so it floats.'),
      NumericItem(
          'Water rises from 25.0 mL to 31.5 mL when a key is added. What is the key’s volume?',
          NumericKey(6.5),
          'V = 31.5 mL − 25.0 mL = 6.5 mL = 6.5 cm³.',
          unit: 'cm³'),
      NumericItem(
          'Gold has a density of 19.3 g/cm³. What is the mass of 2.00 cm³ of gold?',
          NumericKey(38.6),
          'm = d × V = 19.3 g/cm³ × 2.00 cm³ = 38.6 g.',
          unit: 'g'),
    ],
    mastery: [
      NumericItem(
          'A block measures 4.0 cm × 2.5 cm × 2.0 cm and has a mass of 54 g. Find its density.',
          NumericKey(2.7),
          'V = 4.0 × 2.5 × 2.0 = 20. cm³, so d = 54 g ÷ 20. cm³ = 2.7 g/cm³.',
          unit: 'g/cm³'),
      ChoiceItem(
          'Which property best helps identify an unknown pure solid?',
          ['Density', 'Mass', 'Volume', 'Shape'],
          'Mass and volume depend on the sample’s size; density does not.'),
      NumericItem(
          'A metal sample with a mass of 158 g displaces 20.0 mL of water. Find its density.',
          NumericKey(7.90),
          'd = 158 g ÷ 20.0 cm³ = 7.90 g/cm³.',
          unit: 'g/cm³'),
      ChoiceItem(
          'Two cubes are the same size. Cube A has twice the mass of cube B. Compared with B, cube A’s density is:',
          [
            'Twice as large',
            'Half as large',
            'The same',
            'Four times as large'
          ],
          'Same volume, twice the mass: d = m ÷ V doubles.'),
      NumericItem(
          'An object has a density of 2.50 g/cm³ and a mass of 75.0 g. What is its volume?',
          NumericKey(30.0),
          'V = m ÷ d = 75.0 g ÷ 2.50 g/cm³ = 30.0 cm³.',
          unit: 'cm³'),
    ],
  );

  static const accuracy = ScienceLesson(
    id: 'chem1.measurement.accuracy-precision',
    title: 'Accuracy, Precision & Error',
    daily: [
      ChoiceItem(
          'A 20 g reference gives 23.0, 23.1 and 23.0 g. What should you investigate first?',
          [
            'Calibration or zero offset',
            'Large random scatter',
            'Changing the reference to 23 g'
          ],
          'The small spread suggests good precision, but the consistent offset suggests a systematic error.'),
      ChoiceItem(
          'The accepted length is 80 cm. A student reports 84 cm. What is the absolute percent error?',
          ['5%', '4%', '105%'],
          'Divide the 4 cm difference by 80 cm, then multiply by 100%.'),
    ],
    speed: [
      ChoiceItem(
          'Tight grouping of readings indicates…',
          ['Precision', 'Accuracy alone', 'High density'],
          'Precision describes agreement among repeats.'),
      ChoiceItem(
          'Close to the reference value means…',
          ['Accurate', 'Heavy', 'Necessarily precise'],
          'Accuracy compares the result with the reference.'),
      ChoiceItem(
          'A fixed +3 g offset is what type of error?',
          ['Systematic', 'Random', 'Rounding only'],
          'The same bias shifts every reading.'),
    ],
    minutes: 12,
    hook:
        'Your bathroom scale says 52.0 kg every single morning. Super consistent! Then the clinic’s calibrated scale says 54.5 kg. So was your scale ever right?',
    guess: HookGuess(
      'Three readings agree perfectly. Does that prove they are correct?',
      ['Not necessarily', 'Yes, they must be correct'],
      'Not necessarily! Readings can agree with each other (precise) and still all miss the true value (not accurate). Today you’ll learn to tell the two apart.',
    ),
    goals: [
      'Tell accuracy and precision apart.',
      'Identify random and systematic errors.',
      'Calculate percent error and suggest ways to improve a measurement.',
    ],
    cards: [
      LearnCard('Accuracy',
          'Accuracy is how close a measurement is to the true or accepted value.'),
      LearnCard('Precision',
          'Precision is how close repeated measurements are to each other. Readings can be precise but not accurate, like darts clustered far from the bullseye.',
          visual: 'precision-targets',
          quickCheck: QuickCheck(
              'Darts land in a tight cluster in the top corner, far from the bullseye. Accurate, precise, or both?',
              'Precise but not accurate: they agree with each other, not with the target.')),
      LearnCard('Random error',
          'Random errors scatter readings unpredictably, such as reading a scale from a slightly different angle each time or air drafts on a balance. Repeat the measurement and average to reduce them.',
          figure: _draftShieldFigure),
      LearnCard('Systematic error',
          'Systematic errors shift every reading the same way, such as a balance that was not zeroed or a worn ruler. Averaging does not fix them: calibrate or zero the instrument.',
          figure: _zeroBalanceFigure,
          quickCheck: QuickCheck(
              'A balance shows 0.50 g with nothing on it. What should you do?',
              'Zero (tare) it before weighing. Otherwise every reading is 0.50 g too high.')),
      LearnCard('Percent error',
          'Absolute percent error = |measured − accepted| ÷ |accepted| × 100%. For a zero reference this is undefined; report the absolute difference instead.',
          quickCheck: QuickCheck(
              'You measure 9.0 g; the accepted value is 10.0 g. Percent error?',
              '|9.0 − 10.0| ÷ 10.0 × 100% = 10%.')),
    ],
    worked: WorkedExample(
      problem:
          'The accepted density of aluminum is 2.70 g/cm³. A student measures 2.61 g/cm³. Find the percent error.',
      steps: [
        'Difference = |2.61 − 2.70| = 0.09 g/cm³',
        'Divide by the accepted value: 0.09 ÷ 2.70 = 0.033',
        'Multiply by 100%: percent error = 3.3%',
      ],
      answer: '3.3%',
    ),
    yourTurn: GuidedProblem(
      hints: [
        'Average the readings: (9.21 + 9.20 + 9.22) ÷ 3 = 9.21 g.',
        'Percent error = |9.21 − 10.00| ÷ 10.00 × 100%.',
      ],
      item: NumericItem(
        'A 10.00 g reference mass is weighed three times: 9.21 g, 9.20 g and 9.22 g. What is the percent error of their average?',
        NumericKey(7.9),
        'Average = 9.21 g. |9.21 − 10.00| ÷ 10.00 × 100% = 7.9%. Precise, but not accurate: likely a systematic error.',
        unit: '%',
      ),
    ),
    mistakes: [
      CommonMistake('Thinking “precise” means “accurate”.',
          'Close readings can all be wrong the same way. Compare with the true value to judge accuracy.'),
      CommonMistake('Averaging to fix a systematic error.',
          'Averaging only reduces random error. Calibrate or zero the instrument.'),
      CommonMistake('Dividing by the measured value in percent error.',
          'Divide by the accepted value.'),
    ],
    recap:
        'Accuracy: close to the true value. Precision: close to each other. Random error scatters readings (repeat and average). Systematic error biases results (check calibration). Absolute percent error = |measured − accepted| ÷ |accepted| × 100% for a nonzero reference.',
    cheatSheet: CheatSheet(
      formulas: [
        ('Absolute percent error', '|measured − accepted| ÷ |accepted| × 100%'),
        ('Average', 'sum of readings ÷ number of readings'),
      ],
      tips: [
        'Accuracy = Aim: did you hit the true value? Precision = Pack: are the readings packed together?',
        'Random error → repeat and average. Systematic error → calibrate or zero. Averaging can’t fix a shifted instrument.',
        'For a zero reference, report the absolute difference instead of a percentage.',
        'Tare first! Press zero on the balance before every weighing.',
      ],
      funFact:
          'Until 2019, the official kilogram was a metal cylinder kept in a vault near Paris. Since 20 May 2019, it has been defined by a constant of nature, the Planck constant, so it can never drift.',
    ),
    practice: [
      ChoiceItem(
          'An object is really 5.50 cm long. Readings of 5.01, 5.02 and 5.01 cm are:',
          [
            'Precise but not accurate',
            'Accurate but not precise',
            'Accurate and precise',
            'Neither accurate nor precise'
          ],
          'They agree closely (precise) but are far from 5.50 cm (not accurate).'),
      ChoiceItem(
          'A balance shows 0.12 g with nothing on it. This causes:',
          [
            'A systematic error',
            'A random error',
            'Better precision',
            'No error'
          ],
          'Every reading is 0.12 g too high: a systematic error. Zero the balance.'),
      ChoiceItem(
          'Which best reduces random error?',
          [
            'Repeat the measurement and average',
            'Measure only once',
            'Round every reading',
            'Use an unzeroed balance'
          ],
          'Random errors partly cancel out when you average several readings.'),
      NumericItem(
          'Accepted value 50.0 g; measured 48.0 g. Find the percent error.',
          NumericKey(4.0),
          '|48.0 − 50.0| ÷ 50.0 × 100% = 4.0%.',
          unit: '%'),
      NumericItem(
          'Water’s boiling point is measured as 98.5 °C; the accepted value is 100.0 °C. Find the percent error.',
          NumericKey(1.5),
          '|98.5 − 100.0| ÷ 100.0 × 100% = 1.5%.',
          unit: '%'),
      ChoiceItem(
          'Readings of 2.1, 2.9 and 2.5 g for a true value of 2.5 g are:',
          [
            'Accurate on average but not precise',
            'Precise but not accurate',
            'Accurate and precise',
            'Neither accurate nor precise'
          ],
          'They average 2.5 g (accurate) but spread widely (not precise).'),
      ChoiceItem(
          'A ruler’s first 1 mm is worn off, so lengths read from the end come out wrong. The best fix is to:',
          [
            'Measure from the 1 cm mark and subtract 1 cm',
            'Measure several times and average',
            'Round to the nearest centimeter',
            'Ignore it'
          ],
          'Starting at a clear mark removes the systematic error; averaging would not.'),
      NumericItem(
          'Measured density 1.04 g/mL; accepted 1.00 g/mL. Find the percent error.',
          NumericKey(4.0),
          '|1.04 − 1.00| ÷ 1.00 × 100% = 4%.',
          unit: '%'),
    ],
    mastery: [
      ChoiceItem(
          'Accuracy describes:',
          [
            'Closeness to the true value',
            'Closeness of repeated readings',
            'The number of decimal places',
            'The size of the instrument'
          ],
          'Accuracy compares a measurement with the true value.'),
      ChoiceItem(
          'A thermometer always reads 2 °C too high. This is:',
          [
            'A systematic error',
            'A random error',
            'High precision',
            'A percent error'
          ],
          'The same shift every time is a systematic error.'),
      NumericItem(
          'Accepted 9.81 m/s²; measured 9.62 m/s². Find the percent error.',
          NumericKey(1.9, relativeTolerance: 0.03),
          '|9.62 − 9.81| ÷ 9.81 × 100% = 1.9%.',
          unit: '%'),
      ChoiceItem(
          'Which set of readings is the most precise?',
          [
            '4.50, 4.51, 4.50',
            '4.2, 4.8, 4.5',
            '3.9, 4.6, 5.1',
            '4.0, 5.0, 6.0'
          ],
          'These readings differ by only 0.01.'),
      NumericItem('Accepted 25.0 mL; measured 24.0 mL. Find the percent error.',
          NumericKey(4.0), '|24.0 − 25.0| ÷ 25.0 × 100% = 4.0%.',
          unit: '%'),
    ],
  );

  static const notation = ScienceLesson(
    id: 'chem1.measurement.scientific-notation',
    title: 'Scientific Notation',
    daily: [
      ChoiceItem(
          'A 6 × 10⁻⁴ m fibre is cut into three equal pieces. How long is each piece?',
          ['2 × 10⁻⁴ m', '2 × 10⁻¹ m', '18 × 10⁻⁴ m'],
          'Divide the coefficient by three. The power of ten stays the same.'),
      ChoiceItem(
          'How many times as large is 8 × 10⁵ as 4 × 10³?',
          ['200', '2', '20'],
          'Divide 8 by 4 and subtract the exponents: 2 × 10².'),
    ],
    speed: [
      ChoiceItem('0.005 equals…', ['5 × 10⁻³', '5 × 10³', '5 × 10⁻²'],
          'Five thousandths means 5 divided by 1000.'),
      ChoiceItem('10² × 10³ equals…', ['10⁵', '10⁶', '10¹'],
          'When multiplying powers of ten, add the exponents.'),
      ChoiceItem('Normalise 42 × 10³.', ['4.2 × 10⁴', '4.2 × 10²', '4.2 × 10³'],
          'Divide 42 by ten and increase the exponent by one.'),
    ],
    minutes: 12,
    hook:
        'One drop of water holds about 1 700 000 000 000 000 000 000 molecules. Count those zeros… 20 of them. Scientists would rather write 1.7 × 10²¹ and get on with their day.',
    guess: HookGuess(
      'Which number is bigger: 2 × 10⁻⁴ or 3 × 10⁻⁵?',
      ['2 × 10⁻⁴', '3 × 10⁻⁵'],
      '2 × 10⁻⁴ = 0.0002 beats 3 × 10⁻⁵ = 0.00003. With negative exponents, the one closer to zero (−4) is the bigger number. Sneaky, right?',
    ),
    goals: [
      'Write large and small numbers in scientific notation.',
      'Change scientific notation back to standard form.',
      'Multiply and divide numbers in scientific notation.',
    ],
    cards: [
      LearnCard('The form',
          'For positive numbers, scientific notation is a × 10ⁿ, where 1 ≤ a < 10 and n is an integer (negative, zero or positive). Example: 4 500 = 4.5 × 10³.',
          visual: 'decimal-hops'),
      LearnCard('Large numbers',
          'Move the decimal point left until one non-zero digit is in front. The number of moves is a positive exponent: 602 000 = 6.02 × 10⁵.',
          figure: _earthFigure,
          quickCheck: QuickCheck('Write 45 000 in scientific notation.',
              '4.5 × 10⁴ (the point hops 4 places left).')),
      LearnCard('Small numbers',
          'Move the decimal point right until one non-zero digit is in front. The exponent is negative: 0.00072 = 7.2 × 10⁻⁴.',
          figure: _bloodCellFigure,
          quickCheck: QuickCheck('Write 0.0081 in scientific notation.',
              '8.1 × 10⁻³ (the point hops 3 places right).')),
      LearnCard('Multiply and divide',
          'To multiply, multiply the a parts and add the exponents. To divide, divide the a parts and subtract the exponents. Then adjust so a is between 1 and 10.',
          quickCheck: QuickCheck('(2 × 10³) × (3 × 10⁴) = ?',
              '6 × 10⁷: 2 × 3 = 6, and 3 + 4 = 7.')),
    ],
    worked: WorkedExample(
      problem: 'Calculate (3.0 × 10⁴) × (5.0 × 10³).',
      steps: [
        'Multiply the a parts: 3.0 × 5.0 = 15',
        'Add the exponents: 10⁴ × 10³ = 10⁷',
        '15 × 10⁷ is not in form yet: 15 = 1.5 × 10¹, so the answer is 1.5 × 10⁸',
      ],
      answer: '1.5 × 10⁸',
    ),
    yourTurn: GuidedProblem(
      hints: [
        'Divide the a parts: 8.4 ÷ 2.0 = 4.2.',
        'Subtract the exponents: −3 − 2 = −5.',
      ],
      item: NumericItem(
        'Calculate (8.4 × 10⁻³) ÷ (2.0 × 10²). Use scientific notation, for example 3.1 x 10^-2.',
        NumericKey(4.2e-5, form: NumberForm.scientific),
        '8.4 ÷ 2.0 = 4.2 and 10⁻³ ÷ 10² = 10⁻⁵, so 4.2 × 10⁻⁵.',
      ),
    ),
    mistakes: [
      CommonMistake('Leaving 45 × 10² as the final answer.',
          'a must be between 1 and 10: 45 × 10² = 4.5 × 10³.'),
      CommonMistake('Writing 0.003 as 3 × 10³.',
          'Numbers smaller than 1 have negative exponents: 0.003 = 3 × 10⁻³.'),
      CommonMistake('Multiplying the exponents when multiplying numbers.',
          'Add exponents when you multiply; subtract when you divide.'),
    ],
    recap:
        'a × 10ⁿ with 1 ≤ a < 10. Big numbers: positive n. Small numbers: negative n. Multiply → add exponents. Divide → subtract exponents. Then tidy a.',
    cheatSheet: CheatSheet(
      formulas: [
        ('Form', 'a × 10ⁿ, with 1 ≤ a < 10'),
        ('Multiply', '(a × 10ᵐ)(b × 10ⁿ) = ab × 10ᵐ⁺ⁿ'),
        ('Divide', '(a × 10ᵐ) ÷ (b × 10ⁿ) = (a ÷ b) × 10ᵐ⁻ⁿ'),
      ],
      tips: [
        'Big number → positive exponent. Number smaller than 1 → negative exponent.',
        'Count the hops: each place the decimal point moves is 1 in the exponent.',
        'Tidy up last: 15 × 10⁷ becomes 1.5 × 10⁸. When a gets smaller, the exponent goes up.',
        'On a calculator, use the EXP or ×10ˣ key: 6.02 EXP 23 is one number, which keeps division safe.',
      ],
      funFact:
          'Since 2019, Avogadro’s number is defined as exactly 6.02214076 × 10²³. Written out, that’s 602 214 076 000 000 000 000 000.',
    ),
    practice: [
      NumericItem(
          'Write 93 000 000 in scientific notation.',
          NumericKey(9.3e7, form: NumberForm.scientific),
          'Move the point 7 places left: 9.3 × 10⁷.'),
      NumericItem(
          'Write 0.00056 in scientific notation.',
          NumericKey(5.6e-4, form: NumberForm.scientific),
          'Move the point 4 places right: 5.6 × 10⁻⁴.'),
      NumericItem(
          'Write 2.5 × 10³ in standard form.',
          NumericKey(2500, form: NumberForm.standard),
          'Move the point 3 places right: 2 500.'),
      NumericItem(
          'Write 6.1 × 10⁻² in standard form.',
          NumericKey(0.061, form: NumberForm.standard),
          'Move the point 2 places left: 0.061.'),
      NumericItem(
          'Calculate (2.0 × 10³) × (4.0 × 10⁵).',
          NumericKey(8.0e8, form: NumberForm.scientific),
          '2.0 × 4.0 = 8.0 and 10³ × 10⁵ = 10⁸: 8.0 × 10⁸.'),
      NumericItem(
          'Calculate (9.0 × 10⁶) ÷ (3.0 × 10²).',
          NumericKey(3.0e4, form: NumberForm.scientific),
          '9.0 ÷ 3.0 = 3.0 and 10⁶ ÷ 10² = 10⁴: 3.0 × 10⁴.'),
      ChoiceItem(
          'Which is written correctly in scientific notation?',
          ['3.4 × 10⁵', '34 × 10⁴', '0.34 × 10⁶', '3.4 × 10^0.5'],
          'Only 3.4 × 10⁵ has 1 ≤ a < 10 and a whole-number exponent.'),
      NumericItem(
          'Calculate (6.0 × 10⁻⁴) × (3.0 × 10²).',
          NumericKey(0.18, form: NumberForm.scientific),
          '6.0 × 3.0 = 18 and 10⁻⁴ × 10² = 10⁻²: 18 × 10⁻² = 1.8 × 10⁻¹.'),
    ],
    mastery: [
      NumericItem(
          'Write 0.0000071 in scientific notation.',
          NumericKey(7.1e-6, form: NumberForm.scientific),
          'Move the point 6 places right: 7.1 × 10⁻⁶.'),
      NumericItem(
          'Calculate (1.2 × 10⁵) × (3.0 × 10⁻²).',
          NumericKey(3.6e3, form: NumberForm.scientific),
          '1.2 × 3.0 = 3.6 and 10⁵ × 10⁻² = 10³: 3.6 × 10³.'),
      NumericItem(
          'Calculate (4.8 × 10⁻⁶) ÷ (1.6 × 10⁻²).',
          NumericKey(3.0e-4, form: NumberForm.scientific),
          '4.8 ÷ 1.6 = 3.0 and 10⁻⁶ ÷ 10⁻² = 10⁻⁴: 3.0 × 10⁻⁴.'),
      ChoiceItem(
          'Light travels about 300 000 000 m/s. In scientific notation:',
          ['3 × 10⁸ m/s', '3 × 10⁷ m/s', '30 × 10⁷ m/s', '3 × 10⁻⁸ m/s'],
          'Move the point 8 places left: 3 × 10⁸ m/s.'),
      NumericItem(
          'Write 4.06 × 10⁴ in standard form.',
          NumericKey(40600, form: NumberForm.standard),
          'Move the point 4 places right: 40 600.'),
    ],
  );

  static const sigFigs = ScienceLesson(
    id: 'chem1.measurement.significant-figures',
    title: 'Significant Figures',
    daily: [
      ChoiceItem(
          'One scale reads 6.2 g, another 6.20 g. What does the extra zero communicate?',
          [
            'A finer reported place',
            'A greater mass',
            'Proof of better accuracy'
          ],
          'Both values are equal. The second reports hundredths, which does not guarantee accuracy.'),
      ChoiceItem(
          'A length of 4.1 cm is added to 2.35 cm. Using round-half-up, what should you report?',
          ['6.5 cm', '6.45 cm', '6 cm'],
          'Round 6.45 to the tenths place of the less precise length.'),
    ],
    speed: [
      ChoiceItem('Significant figures in 0.0300?', ['3', '1', '5'],
          'The two trailing decimal zeros count, but leading zeros do not.'),
      ChoiceItem('Significant figures in 809?', ['3', '2', '1'],
          'The zero between nonzero digits counts.'),
      ChoiceItem('Round 3.742 to two significant figures.',
          ['3.7', '3.8', '3.74'], 'The next digit is 4, so retain 3.7.'),
    ],
    minutes: 15,
    hook:
        'Ask a friend how tall they are. “170 cm” and “170.4 cm” sound almost the same, but the second one says they measured to the millimeter. Every digit you write is a promise about how precisely you measured.',
    guess: HookGuess(
      'A kitchen scale reads 250 g. A lab balance reads 250.13 g. Which reading tells you more?',
      ['The lab balance', 'The kitchen scale', 'They say the same thing'],
      'The lab balance reports to hundredths of a gram. The zero in 250 g is ambiguous: 2.5 × 10² g reports tens, but 2.50 × 10² g reports ones.',
    ),
    goals: [
      'Count the significant figures in a measurement.',
      'Round answers to the right number of significant figures.',
      'Use the rules for × and ÷ and for + and −.',
    ],
    cards: [
      LearnCard('What they are',
          'Significant figures communicate the detail reported in a measurement. On an analog scale, include the digits you can read plus one estimated digit. Extra digits alone do not prove that repeated readings agree.',
          figure: _rulerFigure),
      LearnCard('The counting rules',
          'Non-zero digits count. Zeros between them count (205 → 3). Leading zeros never count (0.0042 → 2). Trailing decimal zeros count (2.50 → 3). In whole numbers like 2500 the final zeros are ambiguous; this lesson treats them as placeholders unless precision is specified.',
          visual: 'sigfig-highlight',
          quickCheck: QuickCheck('How many significant figures are in 0.0705?',
              '3: the 7, the middle 0 and the 5. Leading zeros don’t count.')),
      LearnCard('× and ÷',
          'Round the answer to the fewest significant figures of any measurement used: 4.56 × 1.4 = 6.384 → 6.4 (2 significant figures).',
          quickCheck: QuickCheck('2.0 × 3.456 = ?',
              '6.9. The calculator says 6.912, but 2.0 has only 2 significant figures.')),
      LearnCard('+ and −',
          'Round the answer to the fewest decimal places of any measurement used: 12.11 + 18.0 = 30.11 → 30.1 (one decimal place).',
          quickCheck: QuickCheck('1.2 + 3.41 = ?',
              '4.6. The sum is 4.61, but 1.2 has only one decimal place.')),
      LearnCard('Exact numbers',
          'Counted numbers and defined conversions, like 3 beakers or 100 cm = 1 m, are exact. They never limit significant figures.',
          figure: _beakersFigure),
    ],
    worked: WorkedExample(
      problem:
          'A sample has a mass of 12.47 g and a volume of 3.2 cm³. Find its density with the right significant figures.',
      steps: [
        'Calculator: 12.47 ÷ 3.2 = 3.896875',
        '12.47 has 4 significant figures; 3.2 has 2. Use the fewer: 2.',
        'Round to 2 significant figures: 3.9 g/cm³',
      ],
      answer: '3.9 g/cm³',
    ),
    yourTurn: GuidedProblem(
      hints: [
        'Add: 25.312 + 4.1 + 0.35 = 29.762.',
        '4.1 has only one decimal place, so round to one decimal place.',
      ],
      item: NumericItem(
        'Add the masses 25.312 g + 4.1 g + 0.35 g. Give the answer with the right number of digits.',
        NumericKey(29.8, relativeTolerance: 0.001, sigFigs: 3),
        '29.762 rounded to one decimal place (set by 4.1) is 29.8 g.',
        unit: 'g',
      ),
    ),
    mistakes: [
      CommonMistake('Counting leading zeros: “0.050 has 3”.',
          'Leading zeros don’t count. 0.050 has 2: the 5 and the trailing 0.'),
      CommonMistake('Copying every calculator digit.',
          'Round to the right number of significant figures.'),
      CommonMistake('Using the significant-figure rule for addition.',
          'For + and −, round to the fewest decimal places instead.'),
    ],
    recap:
        'Count non-zero digits, middle zeros and trailing decimal zeros. Skip leading zeros. Clarify whole-number trailing zeros with scientific notation. × ÷ → fewest significant figures. + − → fewest decimal places. Exact numbers don’t limit.',
    cheatSheet: CheatSheet(
      formulas: [
        ('× and ÷', 'round to the fewest significant figures'),
        ('+ and −', 'round to the fewest decimal places'),
        ('Exact numbers', 'never limit the answer'),
      ],
      tips: [
        'Write 2500 to the nearest ten as 2.50 × 10³. Count the three digits of 2.50, not the exponent.',
        'Leading zeros are only placeholders: 0.0042 has 2.',
        'Round once, at the very end. Keep the extra digits in your calculator until the final answer.',
        'Scientific notation shows it plainly: 3.50 × 10³ has 3 significant figures.',
      ],
      funFact:
          'In 2020, China and Nepal announced Mount Everest’s height as 8 848.86 m. Those two decimals mean it was reported to the nearest centimeter.',
    ),
    practice: [
      NumericItem(
          'How many significant figures are in 0.00340?',
          NumericKey(3, relativeTolerance: 0),
          'Leading zeros don’t count; 3, 4 and the trailing 0 do: 3.'),
      NumericItem(
          'How many significant figures are in 1005?',
          NumericKey(4, relativeTolerance: 0),
          'Zeros between non-zero digits count: 4.'),
      NumericItem(
          'How many significant figures are in 6.020?',
          NumericKey(4, relativeTolerance: 0),
          'The middle zero and the trailing zero (with a decimal point) count: 4.'),
      NumericItem(
          'How many significant figures are in 3500 measured to the nearest hundred?',
          NumericKey(2, relativeTolerance: 0),
          'The hundreds place is the last reported place: 3.5 × 10³ has 2 significant figures.'),
      NumericItem(
          'Calculate 3.14 × 2.1 with the right significant figures.',
          NumericKey(6.6, relativeTolerance: 0.001, sigFigs: 2),
          '6.594 rounded to 2 significant figures (set by 2.1) is 6.6.'),
      NumericItem(
          'Calculate 15.42 − 3.1 with the right digits.',
          NumericKey(12.3, relativeTolerance: 0.001, sigFigs: 3),
          '12.32 rounded to one decimal place (set by 3.1) is 12.3.'),
      NumericItem(
          'Calculate 9.62 ÷ 2.0 with the right significant figures.',
          NumericKey(4.8, relativeTolerance: 0.001, sigFigs: 2),
          '4.81 rounded to 2 significant figures (set by 2.0) is 4.8.'),
      ChoiceItem(
          'Which number has 4 significant figures if 4600 is reported to the nearest hundred?',
          ['0.004060', '4600', '0.46', '46.0'],
          '0.004060 has 4, 0, 6, 0 significant. 4600 has 2, 0.46 has 2 and 46.0 has 3.'),
    ],
    mastery: [
      NumericItem(
          'How many significant figures are in 0.10200?',
          NumericKey(5, relativeTolerance: 0),
          'Leading zero no; 1, 0, 2, 0, 0 yes: 5.'),
      NumericItem(
          'Calculate 2.40 × 3.000 with the right significant figures.',
          NumericKey(7.20, relativeTolerance: 0.001, sigFigs: 3),
          '7.2 shown to 3 significant figures (set by 2.40) is 7.20.'),
      NumericItem(
          'Calculate 100.0 + 2.27 with the right digits.',
          NumericKey(102.3, relativeTolerance: 0.0001, sigFigs: 4),
          '102.27 rounded to one decimal place (set by 100.0) is 102.3.'),
      ChoiceItem(
          'Exact numbers, like “3 beakers”, have:',
          [
            'Unlimited significant figures',
            'One significant figure',
            'No significant figures',
            'Two significant figures'
          ],
          'Exact numbers are not measured, so they never limit the answer.'),
      NumericItem(
          'A rectangle measures 4.25 cm × 2.1 cm. Find its area with the right significant figures.',
          NumericKey(8.9, relativeTolerance: 0.001, sigFigs: 2),
          '8.925 rounded to 2 significant figures (set by 2.1) is 8.9 cm².',
          unit: 'cm²'),
    ],
  );

  static const conversions = ScienceLesson(
    id: 'chem1.measurement.unit-conversions',
    title: 'Unit Conversions',
    daily: [
      ChoiceItem(
          'A rectangle covers 2 m². What area does it cover in cm²?',
          ['20 000 cm²', '200 cm²', '2 000 cm²'],
          'Both dimensions change units. Multiply by (100 cm/m)².'),
      ChoiceItem(
          'A tap supplies 3 L in 2 minutes. What is the average flow in mL/s?',
          ['25 mL/s', '1 500 mL/s', '50 mL/s'],
          'Convert to 3000 mL and 120 s, then divide.'),
    ],
    speed: [
      ChoiceItem('0.4 kg in grams?', ['400 g', '40 g', '4 g'],
          'Multiply kilograms by 1000.'),
      ChoiceItem('250 mL in litres?', ['0.25 L', '2.5 L', '25 L'],
          'Divide millilitres by 1000.'),
      ChoiceItem('How many seconds in 3 minutes?', ['180', '300', '90'],
          'Multiply by 60 seconds per minute.'),
    ],
    minutes: 12,
    hook:
        'Jeepney ride: 4.5 km. Paracetamol tablet: 500 mg. Your milk tea: 500 mL. Every number in real life comes with a unit, and switching between units is a skill you’ll use everywhere from the pharmacy to the lab.',
    guess: HookGuess(
      'Which is faster: 36 km/h or 10 m/s?',
      ['They are the same speed', '36 km/h', '10 m/s'],
      'Same speed! 36 km/h × 1000 m/km ÷ 3600 s/h = 10 m/s. By the end of this lesson, you’ll do that in seconds.',
    ),
    goals: [
      'Use the metric prefixes kilo, centi, milli and micro.',
      'Convert units with conversion factors.',
      'Convert squared, cubed and combined units.',
    ],
    cards: [
      LearnCard('Metric prefixes',
          'kilo (k) = 10³, centi (c) = 10⁻², milli (m) = 10⁻³, micro (μ) = 10⁻⁶. So 1 km = 1000 m, 1 cm = 0.01 m and 1 mg = 0.001 g.',
          visual: 'prefix-ladder',
          quickCheck: QuickCheck('How many milligrams are in 1 g?',
              '1000 mg, because milli means one-thousandth.')),
      LearnCard('Conversion factors',
          'A conversion factor is a ratio equal to 1, like 1000 g / 1 kg. Multiply by the factor that puts the unit you don’t want on the bottom, so it cancels.',
          quickCheck: QuickCheck('Which factor turns 3.0 kg into grams?',
              '1000 g / 1 kg. kg goes on the bottom so it cancels.')),
      LearnCard('Squared and cubed units',
          'Square or cube the factor too. 1 m = 100 cm, so 1 m³ = (100 cm)³ = 1 000 000 cm³.',
          figure: _litreCubeFigure,
          quickCheck: QuickCheck('How many cm³ are in 1 L?',
              '1000 cm³: 1 L = 1000 mL and 1 mL = 1 cm³.')),
      LearnCard('Combined units',
          'Convert each unit in turn: 72 km/h × 1000 m/1 km × 1 h/3600 s = 20 m/s.',
          figure: _speedometerFigure),
    ],
    worked: WorkedExample(
      problem: 'Convert 250 mg, measured to the nearest milligram, to grams.',
      steps: [
        'Choose the factor with mg on the bottom: 1 g / 1000 mg',
        '250 mg × (1 g / 1000 mg): mg cancels',
        '250 ÷ 1000 = 0.250 g',
      ],
      answer: '0.250 g',
    ),
    yourTurn: GuidedProblem(
      hints: [
        '1 L = 1000 mL, so use 1000 mL / 1 L.',
        '2.5 × 1000 = ?',
      ],
      item: NumericItem(
        'Convert 2.5 L to milliliters.',
        NumericKey(2500),
        '2.5 L × 1000 mL / 1 L = 2500 mL.',
        unit: 'mL',
      ),
    ),
    mistakes: [
      CommonMistake('Multiplying when you should divide: “250 mg = 250 000 g”.',
          'Check that the unit cancels: mg on top must meet mg on the bottom.'),
      CommonMistake('Forgetting to cube the factor: “1 m³ = 100 cm³”.',
          '1 m³ = 100³ cm³ = 1 000 000 cm³.'),
      CommonMistake(
          'Converting only the km in km/h.', 'Convert both distance and time.'),
    ],
    recap:
        'k = 10³, c = 10⁻², m = 10⁻³, μ = 10⁻⁶. Multiply by a factor equal to 1 that cancels the old unit. Square or cube factors for area and volume. Convert every unit in a combined unit.',
    cheatSheet: CheatSheet(
      formulas: [
        ('kilo (k)', '10³'),
        ('centi (c)', '10⁻²'),
        ('milli (m)', '10⁻³'),
        ('micro (μ)', '10⁻⁶'),
        ('Volume', '1 L = 1000 mL = 1000 cm³'),
        ('Speed', 'km/h ÷ 3.6 = m/s'),
      ],
      tips: [
        'King Henry Died By Drinking Chocolate Milk: kilo, hecto, deka, base unit, deci, centi, milli. Each step to the right multiplies the number by 10.',
        'The unit you don’t want goes on the bottom of the factor, so it cancels.',
        'Smaller unit → bigger number. 1 km becomes 1000 m.',
        'Sanity check: 250 mg can’t be 250 000 g. If the answer looks wild, flip the factor.',
        'Speed shortcut: km/h → m/s, divide by 3.6. m/s → km/h, multiply by 3.6.',
      ],
      funFact:
          'In 1999, NASA lost the Mars Climate Orbiter: one team’s software reported impulse in pound-force seconds while the navigation team expected newton seconds. The probe flew far too low at Mars.',
    ),
    practice: [
      NumericItem('Convert 4.5 km to meters.', NumericKey(4500),
          '4.5 km × 1000 m / 1 km = 4500 m.',
          unit: 'm'),
      NumericItem('Convert 35 cm to meters.', NumericKey(0.35),
          '35 cm × 1 m / 100 cm = 0.35 m.',
          unit: 'm'),
      NumericItem('Convert 1.2 kg to grams.', NumericKey(1200),
          '1.2 kg × 1000 g / 1 kg = 1200 g.',
          unit: 'g'),
      NumericItem('Convert 750 mL to liters.', NumericKey(0.75),
          '750 mL × 1 L / 1000 mL = 0.75 L.',
          unit: 'L'),
      NumericItem('Convert 3.0 m² to cm².', NumericKey(3.0e4),
          '1 m² = (100 cm)² = 10 000 cm², so 3.0 m² = 30 000 cm².',
          unit: 'cm²'),
      NumericItem('Convert 36 km/h to m/s.', NumericKey(10),
          '36 × 1000 m / 3600 s = 10 m/s.',
          unit: 'm/s'),
      ChoiceItem(
          'Which conversion factor changes grams to milligrams?',
          ['1000 mg / 1 g', '1 g / 1000 mg', '1 kg / 1000 g', '100 mg / 1 g'],
          'g must cancel, so g goes on the bottom: 1000 mg / 1 g.'),
      NumericItem('Convert 5.0 μg to grams.', NumericKey(5.0e-6),
          '1 μg = 10⁻⁶ g, so 5.0 μg = 5.0 × 10⁻⁶ g.',
          unit: 'g'),
    ],
    mastery: [
      NumericItem('Convert 0.045 kg to grams.', NumericKey(45),
          '0.045 kg × 1000 g / 1 kg = 45 g.',
          unit: 'g'),
      NumericItem('Convert 2.0 m³ to cm³.', NumericKey(2.0e6),
          '1 m³ = 1 000 000 cm³, so 2.0 m³ = 2.0 × 10⁶ cm³.',
          unit: 'cm³'),
      NumericItem('Convert 90 km/h to m/s.', NumericKey(25),
          '90 × 1000 m / 3600 s = 25 m/s.',
          unit: 'm/s'),
      NumericItem('Convert 1500 mm to meters.', NumericKey(1.5),
          '1500 mm × 1 m / 1000 mm = 1.5 m.',
          unit: 'm'),
      ChoiceItem('1 cm³ is equal to:', ['1 mL', '1 L', '10 mL', '0.1 mL'],
          'By definition, 1 cm³ = 1 mL.'),
    ],
  );
}

// Lesson photos and illustrations. Every file is bundled in
// assets/science/figures/ and listed with its license in ATTRIBUTION.md there.
const _commons = 'https://commons.wikimedia.org/wiki/File:';

const _balanceFigure = LessonFigure(
  asset: 'chem1-balance.jpg',
  caption:
      'An electronic balance measures mass. The beaker is on the pan, so this reading includes the beaker. Press TARE (zero) with the empty container on first, then add your sample to read its mass alone.',
  alt: 'A red plastic beaker sitting on a small silver digital balance.',
  author: 'Davidmimay',
  license: 'CC BY 4.0',
  source: '${_commons}Vaso_de_precipitados_y_balanza.jpg',
);

const _meniscusFigure = LessonFigure(
  asset: 'chem1-meniscus.jpg',
  caption:
      'Water curves at its surface: this curve is the meniscus. Keep your eye level with it and read the bottom of the curve. This graduated cylinder holds 18 mL of water.',
  alt:
      'Close-up of a glass graduated cylinder with orange markings; the curved water surface sits at the 18 mL line.',
  author: 'Leandro Maranghetti Lourenço',
  license: 'CC BY-SA 3.0',
  source: '${_commons}Menisco_18mL-2.jpg',
);

const _densityColumnFigure = LessonFigure(
  asset: 'chem1-density-column.jpg',
  caption:
      'Liquids stack by density, the least dense on top. From the top: baby oil, rubbing alcohol (dyed red), vegetable oil, a piece of wax, water (dyed blue) and a piece of aluminum at the bottom. The wax sinks through the oils but floats on water, so its density is between theirs.',
  alt:
      'A tall test tube with stacked liquid layers, a red layer near the top, a blue layer near the bottom, a white piece of wax floating on the blue layer and a metal piece at the very bottom.',
  author: 'PRHaney',
  license: 'CC BY-SA 3.0',
  source: '${_commons}Density_column.JPG',
);

const _draftShieldFigure = LessonFigure(
  asset: 'chem2-draft-shield.jpg',
  caption:
      'Very sensitive balances sit inside a glass case. Closing the doors keeps air drafts from pushing on the pan, which would make each reading come out a little different: a random error.',
  alt:
      'A person in a lab coat working at an analytical balance inside a wooden cabinet with glass doors.',
  author: 'Делфина (Delfina)',
  license: 'CC BY-SA 4.0',
  source:
      '${_commons}Analytical_balance_in_biochemical_laboratory,_%D0%90%D0%BD%D0%B0%D0%BB%D0%B8%D1%82%D0%B8%D1%87%D0%BA%D0%B0_%D0%B2%D0%B0%D0%B3%D0%B0.jpg',
);

const _zeroBalanceFigure = LessonFigure(
  asset: 'chem2-lab-balance.jpg',
  caption:
      'Before you weigh, the display must read zero with the pan empty (or with your empty container on it). If it starts at 0.50 g, every reading is 0.50 g too high. That steady offset is a systematic error, and the TARE or ZERO button removes it.',
  alt:
      'An electronic analytical balance with glass walls around a round metal pan and a digital display with buttons on the front.',
  author: 'Raziel',
  license: 'Public domain',
  source: '${_commons}Balance_electronique(1).JPG',
);

const _earthFigure = LessonFigure(
  asset: 'chem3-earth.jpg',
  caption:
      'Earth\'s mass is about 5 970 000 000 000 000 000 000 000 kg. Move the decimal point 24 places to the left and it becomes 5.97 × 10²⁴ kg, much easier to read and write.',
  alt:
      'Photo of the whole Earth from space, showing Africa, Antarctica and white swirls of cloud over blue oceans.',
  author: 'NASA / Apollo 17 crew',
  license: 'Public domain',
  source: 'https://images.nasa.gov/details/as17-148-22727',
);

const _bloodCellFigure = LessonFigure(
  asset: 'chem3-blood-cells.jpg',
  caption:
      'A red blood cell (left) is about 0.0000075 m across. Move the decimal point 6 places to the right: 7.5 × 10⁻⁶ m. The middle cell is a platelet and the right one is a white blood cell. This is a colored electron microscope image.',
  alt:
      'Electron microscope image of a red disc-shaped red blood cell, a small spiky yellow platelet and a round bumpy blue white blood cell.',
  author: 'Electron Microscopy Facility, NCI-Frederick',
  license: 'Public domain',
  source: '${_commons}Red_White_Blood_cells.jpg',
);

const _rulerFigure = LessonFigure(
  asset: 'chem4-ruler.jpg',
  caption:
      'This ruler is marked every millimeter (0.1 cm). If an object ends between the 4.3 cm and 4.4 cm marks, the 4 and the 3 are certain and you estimate one more digit, such as 4.36 cm. That reading has 3 significant figures, and only the last digit is estimated.',
  alt:
      'A clear plastic ruler with centimeter and millimeter marks on a wooden table.',
  author: 'Douglas Perkins',
  license: 'CC0',
  source: '${_commons}Ruler_on_table.jpg',
);

const _beakersFigure = LessonFigure(
  asset: 'chem4-beakers.jpg',
  caption:
      'There are exactly 3 beakers here. A counted number has no uncertainty, so it never limits significant figures. The volume marks printed on each beaker are different: any reading you take from them is a measurement.',
  alt:
      'Three glass beakers of different sizes; the small one on the left holds red liquid and the large one holds green liquid.',
  author: 'Jaeger5432',
  license: 'CC BY-SA 2.5',
  source: '${_commons}Beakers.jpg',
);

const _litreCubeFigure = LessonFigure(
  asset: 'chem5-litre-cube.png',
  caption:
      'A cube 1 dm (10 cm) on each edge holds exactly 1 L. Its volume is (10 cm)³ = 10 cm × 10 cm × 10 cm = 1000 cm³, so 1 L = 1000 cm³ = 1000 mL. Cubing the 10 is why the factor becomes 1000.',
  alt:
      'Drawing of a bottle labeled 1 liter above a cube filled with water, each edge labeled 1 dm.',
  author: 'MikeRun, from drawings by H McKenna, Marcelo Reis and mazeo',
  license: 'CC BY-SA 3.0',
  source: '${_commons}Litre-cube-dm.svg',
);

const _speedometerFigure = LessonFigure(
  asset: 'chem5-speedometer.jpg',
  caption:
      'A car speedometer shows km/h. Science formulas usually need m/s, so convert each unit in turn: 72 km/h × 1000 m/1 km × 1 h/3600 s = 20 m/s.',
  alt: 'A car speedometer with a scale from 0 to 220 kilometers per hour.',
  author: 'Bluescan',
  license: 'Public domain',
  source: '${_commons}Speedometer_(kmh).JPG',
);
