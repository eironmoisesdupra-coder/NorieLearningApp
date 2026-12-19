import '../domain/science_extension.dart';

const chemistryExtensions = <String, ScienceExtension>{
  'chem1.measurement.density': ScienceExtension(
    'Use physical properties to screen materials',
    'Which plastic reached the sorting bin?',
    'A recycling chemist checks a solid chip with no air pockets. A fully submerged chip raises the water level from 31.0 to 39.0 mL. Its 7.2 g spread over 8.0 mL gives 0.90 g/mL, consistent with polypropylene. Density is a physical property: the polymer has not changed chemically. Another plastic with the same density could pass this screen.',
    [('Polypropylene sample', '0.90 g/mL'), ('PET sample', '1.38 g/mL')],
    [
      ExamProblem(
          'A solid chip has a mass of 16.8 g and displaces 12.0 mL when fully immersed. Which reference density fits better?',
          '1.38 g/mL',
          '0.90 g/mL',
          'Both fit equally well',
          '16.8 ÷ 12.0 = 1.40 g/mL, just 0.02 above 1.38.',
          'Volume divided by mass gives mL/g, not density.',
          feedback: (
            'At 0.90 g/mL, a 12.0 mL chip would weigh only 10.8 g. Compare that with the measured 16.8 g.',
            'The two references would tie at their midpoint, 1.14 g/mL. The measured ratio lies above both.'
          )),
      ExamProblem(
          'An air bubble sticks to a fully submerged bead during displacement. Its mass was recorded dry. How is the calculated density biased?',
          'Too low',
          'Too high',
          'Unchanged',
          'The bubble displaces extra water, increasing the denominator without adding recorded mass.',
          'The rise now measures the bead and the bubble together.',
          feedback: (
            'Volume is the divisor. For example, 6 g divided by 3 mL is less than 6 g divided by 2 mL.',
            'The bead itself is unchanged, but the water level rises farther. Distinguish the true density from its measured estimate.'
          )),
    ],
  ),
  'chem1.measurement.accuracy-precision': ScienceExtension(
    'Diagnose measurement bias with reference standards',
    'A scale that passes the zero check',
    'A quality inspector finds that a balance reads zero when empty but 51.0 g for a 50.0 g standard. A second standard of 100.0 g reads 102.0 g. Both readings are 1.02 times the reference, suggesting a scale-factor error. Subtracting 1 g would fix the first point but leave the second high. Recalibrate and recheck both standards.',
    [('First error', '+1.0 g or 2%'), ('Second error', '+2.0 g or 2%')],
    [
      ExamProblem(
          'A balance reads 1.02 times the true mass throughout its range. What will a 25.0 g standard display?',
          '25.5 g',
          '26.0 g',
          '24.5 g',
          'A 2% excess on 25.0 g is 0.50 g. Add it to the standard mass.',
          'A fixed percentage does not mean the same extra grams every time.'),
      ExamProblem(
          'A thermometer reads 2 °C in a 0 °C reference and 42 °C in a 40 °C reference. Which simple correction fits both?',
          'Subtract 2 °C',
          'Divide by 1.05',
          'Average more readings',
          'Both readings exceed the reference by exactly 2 °C, consistent with an offset.',
          'A multiplier cannot turn a true zero into a nonzero reading.'),
    ],
    prerequisite: 'chem1.measurement.density',
  ),
  'chem1.measurement.scientific-notation': ScienceExtension(
    'Compare measurements across powers of ten',
    'A filter viewed under magnification',
    'A microscope image shows a circular opening 8.0 × 10⁻⁶ m across and a rigid sphere 2.0 × 10⁻⁷ m across. Divide the coefficients: 8.0 ÷ 2.0 = 4.0. Subtract the exponents: −6 − (−7) = 1. The opening spans 4.0 × 10¹ sphere diameters. The sphere is small enough to pass, though it might still stick to the filter.',
    [('Opening', '0.0000080 m'), ('Sphere', '0.00000020 m')],
    [
      ExamProblem(
          'How many diameters of 3 × 10⁻⁷ m fit along a straight distance of 9 × 10⁻⁶ m?',
          '30',
          '3',
          '0.3',
          'Divide distances: 9 ÷ 3 = 3 and −6 − (−7) = 1, so the ratio is 3 × 10¹.',
          'Subtracting a negative exponent adds its magnitude.'),
      ExamProblem(
          'One sheet is 4.0 × 10⁻⁵ m thick. How thick are 500 sheets with no gaps or compression?',
          '2.0 × 10⁻² m',
          '2.0 × 10⁻³ m',
          '2.0 × 10⁻⁷ m',
          'Multiply by 5 × 10² to get 20 × 10⁻³ m. Normalize to 2.0 × 10⁻² m.',
          'Moving the decimal left in 20 requires raising the exponent by one.'),
    ],
  ),
  'chem1.measurement.significant-figures': ScienceExtension(
    'Keep justified digits in multistep measurements',
    'A better estimate for one paper clip',
    'A balance reports a cup as 18.2 g and the cup with exactly 12 clips as 30.8 g. Subtraction gives 12.6 g to the tenths place. Dividing by the exact count gives a mean of 1.05 g per clip. The extra decimal place comes from measuring a group; it does not mean every clip is identical.',
    [
      ('Measured difference', '30.8 − 18.2 = 12.6 g'),
      ('Exact count', '12 clips')
    ],
    [
      ExamProblem(
          'An empty tray reads 5.2 g and the tray with exactly 8 beads reads 15.6 g. Which mean mass has the appropriate significant figures?',
          '1.30 g',
          '1.3 g',
          '1.300 g',
          'The difference is 10.4 g. All three significant figures carry through division by exactly eight.',
          'An exact count of 8 does not cap the answer at one significant figure.'),
      ExamProblem(
          'A cylinder reads 24.6 mL before immersion and 29.8 mL after. A stone has mass 13.52 g. Report its density with justified digits.',
          '2.6 g/mL',
          '2.60 g/mL',
          '2.600 g/mL',
          'The volume difference is 5.2 mL. Divide 13.52 by 5.2 and retain two significant figures.',
          'The two three-digit volume readings give a difference with only two significant figures.'),
    ],
    prerequisite: 'chem1.measurement.scientific-notation',
  ),
  'chem1.measurement.unit-conversions': ScienceExtension(
    'Convert compound units in environmental measurements',
    'Rainfall on a school roof',
    'A rain gauge records 6.0 mm on a roof with a horizontal footprint of 45 m². Convert depth to 0.0060 m before multiplying: 45 × 0.0060 = 0.27 m³. At 1000 L per cubic meter, that is 270 L before runoff losses. Each millimeter over one square meter supplies one liter.',
    [('Depth', '1 mm = 0.001 m'), ('Catchment', '1 m² × 0.001 m = 1 L')],
    [
      ExamProblem(
          'A 32 m² roof receives 5 mm of rain. If 75% reaches the tank, how many liters arrive? Use 1 mm over 1 m² = 1 L.',
          '120 L',
          '160 L',
          '40 L',
          'Rain supplies 32 × 5 = 160 L. Multiply by 0.75 to find the collected volume.',
          'The missing 25% describes losses, not the amount collected.'),
      ExamProblem(
          'A meter reports 0.018 m³ per minute. With 1000 L per m³ and 60 s per minute, what is the flow in L/s?',
          '0.30 L/s',
          '18 L/s',
          '1080 L/s',
          'Convert to 18 L per minute, then spread those liters over 60 seconds.',
          'A time unit in the denominator reverses the conversion factor.'),
    ],
    prerequisite: 'chem1.measurement.scientific-notation',
  ),
  'chem1.atomic.notation': ScienceExtension(
    'Read isotope labels in environmental records',
    'Two labels in a rainfall archive',
    'An environmental chemist compares oxygen in rain and lake water. Both ¹⁶₈O and ¹⁸₈O have eight protons. Subtract eight from the upper number to find eight and ten neutrons. The heavier label still represents oxygen, so a change in the ratio can trace water movement without implying that a new element appeared.',
    [
      ('¹⁶₈O nucleus', '8 protons + 8 neutrons'),
      ('¹⁸₈O nucleus', '8 protons + 10 neutrons')
    ],
    [
      ExamProblem(
          'A water record labels an oxygen atom ¹⁷₈O. What is its nuclear inventory?',
          '8 protons, 9 neutrons',
          '9 protons, 8 neutrons',
          '8 protons, 17 neutrons',
          'The lower number fixes eight protons. The remaining 17 − 8 = 9 nucleons are neutrons.',
          'The upper index is the combined count, not a neutron label.'),
      ExamProblem(
          'Two archive entries read ¹⁸₈O and ¹⁸₁₀Ne. Which nuclear quantity matches?',
          'Total nucleons',
          'Neutron count',
          'Proton count',
          'Both upper numbers are 18, but the neutron counts are 18 − 8 = 10 and 18 − 10 = 8.',
          'A shared mass number does not identify a shared element.'),
    ],
  ),
  'chem1.atomic.isotopes': ScienceExtension(
    'Relate radioisotope lifetimes to their uses',
    'Two clocks for very different jobs',
    'Natural carbon-14 emits beta particles and has a half-life near 5730 years, useful for dating once-living material. Medical imaging instead uses human-produced technetium-99m, a gamma emitter with a half-life near six hours. After 12 hours an isolated sample has passed two half-lives: half of a half, or 25% of the original activity. Short lifetimes reduce persistence, not the need for radiation protection.',
    [
      ('Carbon-14', 'Beta · about 5730 years'),
      ('Technetium-99m', 'Gamma · about 6 hours')
    ],
    [
      ExamProblem(
          'An isolated tracer has a six-hour half-life. Its initial activity is 640 units. What activity is expected after 18 hours?',
          '80 units',
          '160 units',
          '0 units',
          'Three half-lives give 640 → 320 → 160 → 80 units.',
          'Each interval halves what remains, not the original amount.'),
      ExamProblem(
          'A preserved plant has 1/8 of its original carbon-14 fraction. Assume no exchange after death and a half-life of 5730 years. Estimate its age.',
          '17,190 years',
          '45,840 years',
          '11,460 years',
          'One eighth is (1/2)³. Three intervals of 5730 years total 17,190 years.',
          'The denominator eight counts the reduction factor, not elapsed half-lives.'),
    ],
    prerequisite: 'chem1.atomic.notation',
  ),
  'chem1.atomic.ions': ScienceExtension(
    'Trace electron transfer and ionic charge',
    'The missing charge in mineral water',
    'A simplified mineral-water report lists calcium ions with 20 protons and 18 electrons. Each calcium ion has charge +2. Bicarbonate, HCO₃⁻, contributes one negative charge per group. If those are the only ions, every 3 mmol of calcium ions must be matched by 6 mmol of bicarbonate ions. The water is neutral overall, even though the ions move separately.',
    [
      ('Calcium charge', '20 − 18 = +2'),
      ('Charge balance', '3(+2) + 6(−1) = 0')
    ],
    [
      ExamProblem(
          'A magnesium ion has 12 protons and 10 electrons. How many singly negative ions balance four such ions?',
          '8',
          '4',
          '2',
          'Each magnesium ion contributes +2. Four contribute +8, requiring eight charges of −1.',
          'Neutrality balances total charges, not equal numbers of ions.'),
      ExamProblem(
          'An ion has 18 electrons and charge −1. Which neutral atom supplied its nucleus?',
          'Chlorine, 17 protons',
          'Argon, 18 protons',
          'Potassium, 19 protons',
          'Protons minus 18 equals −1, so the nucleus has 17 protons.',
          'Matching an electron count to a neutral atom ignores the extra electron.'),
    ],
    prerequisite: 'chem1.atomic.notation',
  ),
  'chem1.atomic.mass': ScienceExtension(
    'Infer isotope abundance from a weighted mass',
    'Reading a two-peak mass spectrum',
    'A model instrument counts equal fractions of each isotope present, so peak counts represent atom numbers. Two isotopes have masses 24 u and 26 u. A mean of 24.6 u is 0.6 u above the lighter mass. Each heavy atom adds 2 u relative to a light one, so the heavy fraction is 0.6 ÷ 2 = 0.30. Check: 0.70(24) + 0.30(26) = 24.6 u.',
    [('Light peak', '70 atoms per 100'), ('Heavy peak', '30 atoms per 100')],
    [
      ExamProblem(
          'A model element has only 40 u and 44 u isotopes and a mean mass of 41 u. What fraction of its atoms are heavier?',
          '25%',
          '75%',
          '50%',
          'The mean is one unit into a four-unit interval, giving a heavy fraction of 1/4.',
          'The distance from the heavy end instead gives the light fraction.'),
      ExamProblem(
          'Two samples contain the same two isotopes. One averages 31 u over 300 atoms, the other 33 u over 100 atoms. Find the pooled mean.',
          '31.5 u',
          '32.0 u',
          '32.5 u',
          'The first group supplies three quarters of the atoms. Compute (300 × 31 + 100 × 33) ÷ 400.',
          'A simple average of the two means assumes equal atom counts.'),
      ExamProblem(
          'A model element has only 20 u and 22 u isotopes. Its mean atomic mass is 20.8 u. What percentage of atoms are the heavier isotope?',
          '40%',
          '60%',
          '80%',
          'Start at 20 u. Each heavy atom adds 2 u relative to a light atom. The observed excess is 0.8 u per atom. Divide 0.8 by 2 to obtain 0.40, or 40%. Check: 0.6 × 20 + 0.4 × 22 = 20.8 u.',
          'The mean lies closer to the more abundant isotope.',
          feedback: (
            '60% is the fraction of light atoms.',
            'The 0.8 u increase is not a fraction until divided by the 2 u gap.'
          )),
    ],
    prerequisite: 'chem1.atomic.isotopes',
  ),
  'chem1.electronic.orbitals': ScienceExtension(
    'Connect discrete spectra with quantum models',
    'Why a spectrum has gaps',
    'Planck proposed discrete energy exchanges. Bohr used fixed energy levels to explain hydrogen lines; Schrödinger’s wave model later described orbitals rather than circular paths. In a model atom with energies −9, −5 and −2 eV, an electron dropping from −2 to −9 emits a photon of 7 eV. A two-step descent emits 3 and 4 eV separately, conserving the same total energy.',
    [
      ('Direct drop', 'One 7 eV photon'),
      ('Via −5 eV', 'One 3 eV and one 4 eV photon')
    ],
    [
      ExamProblem(
          'An electron falls from −3 eV to −11 eV in one transition. What is the emitted photon energy?',
          '8 eV',
          '14 eV',
          '−8 eV',
          'The atom loses 8 eV: −3 − (−11) = 8. The photon carries this positive energy.',
          'A negative change for the atom means energy leaves, not a negative photon energy.'),
      ExamProblem(
          'An archive lists a 2d orbital as the destination of an excited electron. Given ℓ = 0 through n − 1 and d means ℓ = 2, which correction works?',
          'Change 2d to 3d',
          'Change 2d to 1d',
          'Keep 2d and reverse spin',
          'The first shell permitting ℓ = 2 is n = 3. For n = 2 only s and p are allowed.',
          'Changing spin cannot create a subshell that the shell number excludes.'),
    ],
    prerequisite: 'chem1.atomic.notation',
  ),
  'chem1.electronic.configuration': ScienceExtension(
    'Test periodic predictions against electron data',
    'A gap in the periodic table',
    'Mendeleev arranged elements largely by atomic mass, grouping recurring chemical properties and leaving gaps for missing members. Today atomic number orders the table. Fluorine ends in 2p⁵ and chlorine in 3p⁵; each can complete a p subshell by gaining one electron. Fluorine attracts shared electrons more strongly, yet adding an electron to a free chlorine atom releases more energy because its larger orbital reduces crowding.',
    [
      ('F: energy released on electron gain', '328 kJ/mol'),
      ('Cl: energy released on electron gain', '349 kJ/mol')
    ],
    [
      ExamProblem(
          'A neutral atom ends in 3s² 3p⁵. Which outer configuration suggests similar main-group chemistry?',
          '4s² 4p⁵',
          '3s² 3p⁴',
          '4s² 4p⁶',
          'Both ns² np⁵ patterns have seven valence electrons, one short of a full outer p subshell.',
          'Sharing the same shell number places atoms in a period, not necessarily the same family.'),
      ExamProblem(
          'Atom X releases 310 kJ/mol on gaining a free electron; Y releases 330 kJ/mol. X attracts shared electrons more strongly. Which comparison follows?',
          'Y releases more on electron gain; X is more electronegative',
          'Y must be more electronegative',
          'X releases more on electron gain',
          'The 20 kJ/mol advantage belongs to Y for isolated atoms. The bond comparison favors X.',
          'Electron affinity concerns an isolated gaseous atom; electronegativity concerns a bond.'),
    ],
    prerequisite: 'chem1.electronic.orbitals',
  ),
  'chem1.formulas.names': ScienceExtension(
    'Read ionic names with repeated polyatomic ions',
    'Decoding a mineral supplement label',
    'A label lists calcium phosphate, not three separate elements in equal amounts. Calcium is Ca²⁺ and phosphate is PO₄³⁻. The smallest shared charge magnitude is six: three calcium ions give +6 and two phosphate groups give −6. Write Ca₃(PO₄)₂. The outer 2 applies to both phosphorus and oxygen, so there are eight oxygen atoms per formula unit.',
    [('Positive side', '3 Ca²⁺ → +6'), ('Negative side', '2 PO₄³⁻ → −6')],
    [
      ExamProblem(
          'Which formula balances Mg²⁺ and HCO₃⁻ as magnesium bicarbonate?',
          'Mg(HCO₃)₂',
          'Mg₂HCO₃',
          'MgHCO₆',
          'Two intact bicarbonate ions supply −2, balancing one magnesium ion.',
          'Doubling oxygen alone changes the bicarbonate group instead of repeating it.'),
      ExamProblem(
          'A mineral entry reads Fe₂(SO₄)₃. Each sulfate is 2−. Which iron name belongs on the entry?',
          'Iron(III) sulfate',
          'Iron(II) sulfate',
          'Iron(VI) sulfate',
          'Three sulfate ions total −6. The two iron ions must each supply +3.',
          'The Roman numeral describes one metal ion, not the combined positive charge.'),
    ],
    prerequisite: 'chem1.atomic.ions',
  ),
  'chem1.formulas.composition': ScienceExtension(
    'Distinguish empirical ratios from molecular formulas',
    'Two sugars, one mass pattern',
    'An analysis gives the simplest ratio CH₂O. Using C = 12, H = 1 and O = 16, one ratio unit accounts for 30 g/mol. A molecule of molar mass 180 g/mol needs six of those units: C₆H₁₂O₆. Glucose and fructose both fit. Even a molecular formula cannot show how the atoms are connected.',
    [
      ('Ratio mass', '12 + 2 + 16 = 30 g/mol'),
      ('Carbon fraction', '12/30 = 40%')
    ],
    [
      ExamProblem(
          'A compound has empirical formula CH₂O (30 g/mol per ratio unit) and molar mass 90 g/mol. What is its molecular formula?',
          'C₃H₆O₃',
          'C₃H₂O',
          'C₆H₁₂O₆',
          '90 ÷ 30 = 3. Multiply all three subscripts, including the implied ones, by three.',
          'Scaling only the first element changes the measured composition.'),
      ExamProblem(
          'Two compounds have formulas C₂H₄ and C₄H₈. Use C = 12 and H = 1. How do their carbon mass percentages compare?',
          'Both about 85.7%',
          'The second is twice the first',
          'Both about 33.3%',
          '24/28 and 48/56 both reduce to 6/7. The carbon mass and total mass scale together.',
          'Carbon accounts for one third of the atoms, not one third of the mass.'),
    ],
    prerequisite: 'chem1.formulas.names',
  ),
  'chem1.bonding.properties': ScienceExtension(
    'Link Lewis symbols to conductivity evidence',
    'Which dissolved solid carries current?',
    'A Lewis sketch starts with one outer electron on Na and seven on Cl. After transfer, show [Na]⁺ and [Cl]⁻ with four electron pairs around chloride. In a salt crystal those ions occupy fixed sites; in water they can carry charge. Sugar also dissolves, but as neutral molecules. Compare samples at the same temperature with the same probe and a water blank.',
    [
      ('Water blank / sugar solution', '5 / 6 µS per cm'),
      ('Salt solution', '1100 µS per cm')
    ],
    [
      ExamProblem(
          'Equal concentrations of X and Y dissolve in water. The blank reads 4 µS/cm, X reads 5 and Y reads 850. Which sample clearly adds mobile charge carriers?',
          'Y',
          'X',
          'Both equally',
          'Y increases conductivity by 846 µS/cm, whereas X changes it by just 1.',
          'Dissolving is not the same as forming a large concentration of ions.'),
      ExamProblem(
          'A Lewis model gives Mg two outer electrons and each F seven. If Mg transfers both electrons and each F completes an octet, what ions result?',
          'One Mg²⁺ and two F⁻',
          'One Mg⁺ and one F⁻',
          'One Mg²⁻ and two F⁺',
          'Each fluorine takes one electron. Losing both leaves magnesium with a +2 charge.',
          'The electron donor becomes positive, even though the transferred particles are negative.'),
    ],
    prerequisite: 'chem1.electronic.configuration',
  ),
  'chem1.bonding.polarity': ScienceExtension(
    'Use molecular shape to predict interfacial behavior',
    'Why a cleaner needs two different ends',
    'In H–O–H, two bonds and two lone pairs give four electron regions but a bent molecule. The two pulls toward oxygen reinforce along the angle bisector. Hydrogen bonds between waters make expanding their surface costly. Soap lowers surface tension, helping water spread. Around grease droplets, the hydrocarbon tails point into grease while charged heads face polar water, keeping droplets dispersed.',
    [
      ('Within water', 'H–O–H · two covalent bonds'),
      ('Between waters', 'O–H···O · hydrogen bond across the dots')
    ],
    [
      ExamProblem(
          'A molecule has two identical polar bonds and two lone pairs on its central atom. Its bond angle is 105°. What happens to the bond dipoles?',
          'They give a nonzero net dipole',
          'They cancel completely',
          'They disappear because the bonds match',
          'The pulls are equal but not opposite. Their sideways components cancel while components along the bisector add.',
          'Identical outer atoms guarantee cancellation only with suitable symmetry.'),
      ExamProblem(
          'A coating has nonpolar tails and charged heads. Which arrangement puts the most favorable contacts around an oil droplet suspended in water?',
          'Heads in water, tails in oil',
          'Heads in oil, tails in water',
          'Both ends buried in oil',
          'Polar water stabilizes charged heads. Hydrocarbon tails make favorable dispersion contacts with oil.',
          'The water-facing end must interact with water, not merely be the longer end.'),
    ],
    prerequisite: 'chem1.bonding.properties',
  ),
  'chem2.gases.laws': ScienceExtension(
    'Separate temperature and amount effects in gas data',
    'A moving roof on a gas model',
    'A simulation keeps pressure constant with a freely moving piston. At 300 K, 0.20 mol occupies 5.0 L. Raising the temperature to 360 K multiplies volume by 360/300, giving 6.0 L. With temperature now fixed, adding another 0.10 mol raises the amount by half, so volume reaches 9.0 L. A moving boundary lets the gas expand rather than sustain a higher pressure.',
    [
      ('At constant pressure and amount', 'V/T stays fixed'),
      ('At constant pressure and temperature', 'V/n stays fixed')
    ],
    [
      ExamProblem(
          'A flexible gas sample occupies 3.0 L at 270 K. With pressure and amount fixed, what volume does the ideal model predict at 315 K?',
          '3.5 L',
          '2.6 L',
          '4.5 L',
          'Multiply 3.0 L by 315/270. Higher mean kinetic energy requires expansion to maintain pressure.',
          'An inverse proportionality applies to volume versus pressure at fixed temperature, not volume versus kelvin.'),
      ExamProblem(
          'In a rigid sealed model tank the gas warms from 250 to 300 K. Initial absolute pressure is 90 kPa. Predict the new ideal pressure.',
          '108 kPa',
          '75 kPa',
          '90 kPa',
          'The fixed volume prevents expansion. P/T is constant, so 90 × 300/250 = 108 kPa.',
          'A fixed amount does not fix pressure when temperature changes.'),
      ExamProblem(
          'An ideal gas calculation predicts 2.00 L at a given temperature, pressure and amount. A real sample occupies 2.10 L. What is its compressibility factor Z?',
          '1.05',
          '0.95',
          '0.10',
          'At the same temperature, pressure and amount, Z is measured volume divided by ideal volume. Calculate 2.10 / 2.00 = 1.05. The real sample occupies 5% more volume.',
          'The difference in litres is not the dimensionless ratio.'),
    ],
    investigation: (
      question: 'When does the ideal gas model miss the data?',
      steps: [
        'Hold pressure, temperature and amount fixed. Calculate the ideal volume from nRT/P. Suppose this gives 5.00 L while the observed volume is 4.60 L.',
        'Compare using the compressibility factor Z = PV/(nRT) = observed volume / ideal volume. Here 4.60 / 5.00 = 0.920.',
        'The volume is 8% below the prediction. Attractions can pull molecules closer together. At very high pressure, molecular size and repulsion can instead push Z above 1.'
      ],
      caution:
          'Compare at matching conditions. A single measurement does not establish the cause of the deviation.'
    ),
    prerequisite: 'chem1.measurement.unit-conversions',
  ),
  'chem2.gases.mixtures': ScienceExtension(
    'Use partial pressure to interpret humid air',
    'The missing pressure at a coastal station',
    'A weather station measures 100 kPa total pressure, including 3 kPa of water vapor. Dry gases therefore contribute 97 kPa. If oxygen makes up 21% of dry gas molecules, its partial pressure is 0.21 × 97 = 20.37 kPa. Its fraction in the whole humid sample is 20.37/100, slightly less than 21%. The dry-air percentage and the wet-air percentage use different totals.',
    [('Dry gases', '100 − 3 = 97 kPa'), ('Oxygen share', 'About 20.4 kPa')],
    [
      ExamProblem(
          'Humid air totals 95 kPa, with water vapor at 5 kPa. A gas makes up 20% of the dry mixture. What is its partial pressure?',
          '18 kPa',
          '19 kPa',
          '20 kPa',
          'Remove water vapor first: 95 − 5 = 90 kPa. One fifth of 90 is 18.',
          'The dry fraction cannot multiply a pressure that still includes vapor.'),
      ExamProblem(
          'A sealed rigid vessel at constant temperature holds ideal gases. A sensor reads 12 kPa for gas A. Gas B is added without reaction, raising total pressure from 60 to 80 kPa. What is the new mole fraction of A?',
          '0.15',
          '0.20',
          '0.25',
          'A retains its amount, temperature and volume, so its partial pressure stays 12 kPa. Divide by 80.',
          'A higher total pressure need not increase every partial pressure.'),
      ExamProblem(
          'A dry ideal gas mixture contains 2 mol helium and 3 mol neon at a total pressure of 150 kPa. What is the partial pressure of neon?',
          '90 kPa',
          '60 kPa',
          '100 kPa',
          'Add the amounts to get 5 mol. Neon accounts for 3/5 of the total. Multiply 150 kPa by 3/5 to obtain 90 kPa. The remaining 60 kPa belongs to helium.',
          'The denominator is the total amount of gas.',
          feedback: (
            '2/5 is the helium mole fraction.',
            'The ratio 2/3 compares two gases, not one gas to the total.'
          )),
    ],
    prerequisite: 'chem2.gases.laws',
  ),
  'chem2.liquids.forces': ScienceExtension(
    'Relate intermolecular attractions to flow and solubility',
    'A syrup line slows down',
    'Under the same pressure difference, equal volumes of two syrups pass through the same narrow tube in 12 s and 36 s at 20 °C. The slower syrup resists flow more: it has higher viscosity. Sugar’s many O–H groups can hydrogen-bond to water, and crowded molecules impede movement. Warming often speeds flow. Solubility asks a different question: how much can remain dissolved at equilibrium?',
    [
      ('Thin syrup', '60 mL ÷ 12 s = 5 mL/s'),
      ('Thick syrup', '60 mL ÷ 36 s ≈ 1.7 mL/s')
    ],
    [
      ExamProblem(
          'Under matching tube, pressure and temperature conditions, liquid P delivers 80 mL in 20 s and Q delivers 80 mL in 40 s. Which liquid resists flow more?',
          'Q',
          'P',
          'They resist equally',
          'Q delivers 2 mL/s compared with 4 mL/s for P under the same driving pressure.',
          'Equal final volumes do not imply equal flow rates.'),
      ExamProblem(
          'At one temperature dissolved gas concentration is proportional to its partial pressure. At 2.0 atm a drink holds 0.060 mol/L at equilibrium. What is the equilibrium concentration at 0.50 atm?',
          '0.015 mol/L',
          '0.24 mol/L',
          '0.060 mol/L',
          'Pressure falls to one quarter, so the equilibrium dissolved concentration also falls to one quarter.',
          'A pressure drop can release dissolved gas even without warming the drink.'),
    ],
    prerequisite: 'chem1.bonding.polarity',
  ),
  'chem2.liquids.solutions': ScienceExtension(
    'Connect mass percent and molality to freezing',
    'Why a frozen dessert stays soft',
    'A model dessert contains 18 g of glucose (180 g/mol) in 200 g of water. Its glucose content is 100 × 18/218 = 8.26% by mass. For freezing, use kilograms of water instead: 0.100 mol ÷ 0.200 kg = 0.500 mol/kg. In the ideal dilute model, glucose stays molecular and lowers the freezing point by about 1.86 × 0.500 = 0.93 °C. Real desserts contain other solutes too.',
    [
      ('Mass percent denominator', '218 g of solution'),
      ('Molality denominator', '0.200 kg of solvent')
    ],
    [
      ExamProblem(
          'A fruit syrup contains 24 g sugar and 176 g water. What is the mass percent of sugar?',
          '12%',
          '13.6%',
          '88%',
          'The solution has a total mass of 200 g. Sugar contributes 24/200 = 0.12 of that mass.',
          'Dividing by water mass compares solute with solvent rather than with the whole syrup.'),
      ExamProblem(
          'Two ideal dilute solutions each contain 9 g of a molecular solute in 0.50 kg water. A has molar mass 90 g/mol and B has 180 g/mol. Neither dissociates. Which has the larger freezing-point drop?',
          'A, twice as large',
          'B, twice as large',
          'Equal drops',
          'A contributes 0.10 mol and B contributes 0.05 mol. Equal solvent masses make the particle molality twice as high for A.',
          'Equal grams need not mean equal numbers of dissolved particles.'),
    ],
    prerequisite: 'chem1.formulas.composition',
  ),
  'chem2.reactions.ratios': ScienceExtension(
    'Balance a decomposition and track gas particles',
    'Where did the mass of a baked cracker go?',
    'A food scientist models one source of gas in baking: 2NaHCO₃ → Na₂CO₃ + CO₂ + H₂O. A single reactant forming several products is decomposition. The equation has two C atoms on each side, but only one leaves as CO₂. For 16.8 g of sodium bicarbonate at 84 g/mol, 0.200 mol gives 0.100 mol CO₂, about 6.02 × 10²² molecules. Escaping gases explain mass loss from an open sample.',
    [
      ('Reactant basis', '2 mol NaHCO₃'),
      ('Carbon destinations', '1 mol carbonate + 1 mol CO₂')
    ],
    [
      ExamProblem(
          'For 2NaHCO₃ → Na₂CO₃ + CO₂ + H₂O, what mass of CO₂ forms from complete decomposition of 0.60 mol NaHCO₃? CO₂ is 44 g/mol.',
          '13.2 g',
          '26.4 g',
          '52.8 g',
          'The equation gives one mole of carbon dioxide per two moles of reactant. Multiply 0.30 mol by 44 g/mol.',
          'Not all the carbon becomes gas; some remains in the carbonate.'),
      ExamProblem(
          'In the net respiration model C₆H₁₂O₆ + 6O₂ → 6CO₂ + 6H₂O, how many CO₂ molecules result from 0.50 mol glucose with excess oxygen? Use 6.02 × 10²³ particles/mol.',
          '1.81 × 10²⁴',
          '3.01 × 10²³',
          '3.61 × 10²⁴',
          'Half a mole of glucose yields 3 mol CO₂. Multiply 3 by 6.02 × 10²³ and normalize.',
          'Convert to moles of the requested product before counting its molecules.'),
    ],
    prerequisite: 'chem1.formulas.composition',
  ),
  'chem2.reactions.yield': ScienceExtension(
    'Compare yield and waste per unit of product',
    'Which chalk process wastes less?',
    'A chalk factory models Ca²⁺ + CO₃²⁻ → CaCO₃. With 12 mol calcium ions and 10 mol carbonate ions, the 1:1 ratio caps output at 10 mol or 1000 g at 100 g/mol. Recovering 900 g means 90% yield. If 180 g goes to disposal, waste intensity is 180/900 = 0.20 g per gram sold. A high yield alone does not account for washing waste or energy use.',
    [
      ('Capacity', 'min(12, 10) = 10 mol'),
      ('Waste intensity', '180 g ÷ 900 g = 0.20 g/g')
    ],
    [
      ExamProblem(
          'A 1:1 process A + B → C starts with 7 mol A and 9 mol B. It recovers 5.6 mol C. Find percent yield.',
          '80%',
          '62%',
          '35%',
          'Seven moles of A can make at most seven moles of C. The recovered fraction is 5.6/7 = 0.80.',
          'Excess B cannot raise the theoretical yield once A runs out.'),
      ExamProblem(
          'Line P discards 60 kg for 200 kg of product. Line Q discards 80 kg for 400 kg of identical product. Which has lower waste per kilogram sold?',
          'Q, at 0.20 kg/kg',
          'P, at 0.30 kg/kg',
          'Both at 0.25 kg/kg',
          'P discards 60/200 = 0.30 kg/kg. Q discards 80/400 = 0.20 kg/kg.',
          'Comparing total waste alone favors a smaller run even if it is less efficient.'),
    ],
    prerequisite: 'chem2.reactions.ratios',
  ),
  'chem2.kinetics.collisions': ScienceExtension(
    'Control variables when comparing reaction rates',
    'The tablet timer',
    'A simulation compares equal masses of effervescent tablet in identical water volumes at 22 °C. A whole tablet releases 30 mL of gas in 60 s; fragments reach that mark in 24 s. Their average gas production rates are 0.50 and 1.25 mL/s. More exposed surface permits more encounters with water. A third run with warm water and fragments would change two variables relative to the whole tablet.',
    [
      ('Controlled comparison', 'Same mass, water volume and temperature'),
      ('Rate factor', '1.25/0.50 = 2.5')
    ],
    [
      ExamProblem(
          'Two simulated tablets reach the same 20 mL gas mark in 50 s and 10 s. How does the second average production rate compare to the first?',
          'Five times as fast',
          'One fifth as fast',
          'Forty times as fast',
          'Rates are 20/50 and 20/10 mL/s. Dividing 2.0 by 0.4 gives five.',
          'The shorter time goes in the denominator of the faster rate.'),
      ExamProblem(
          'A model compares a whole tablet at 20 °C with fragments at 35 °C. Which additional run isolates temperature when compared with the original fragments? All other conditions match.',
          'Fragments at 20 °C',
          'A whole tablet at 35 °C',
          'Powder at 20 °C',
          'Keeping the same fragments at both temperatures holds exposed area approximately fixed.',
          'Whole tablets and powder change the contact area as well as the comparison conditions.'),
    ],
  ),
  'chem2.kinetics.laws': ScienceExtension(
    'Extract reaction orders from coupled changes',
    'A dye fades in three model runs',
    'In a simulation the initial fading rate follows k[D]ᵐ[B]ⁿ. Doubling dye D alone raises the rate from 2 to 4 units, so m = 1. Starting again from the baseline, doubling both D and B raises it from 2 to 16. Of this eightfold increase, a factor of two comes from D. The remaining factor of four comes from doubling B, giving n = 2.',
    [('Double D only', 'Rate ×2'), ('Double D and B', 'Rate ×8 = 2 × 4')],
    [
      ExamProblem(
          'For rate = k[X]ᵐ[Y]ⁿ, doubling X alone quadruples rate. Doubling both X and Y gives eight times baseline. Find n at fixed temperature.',
          '1',
          '2',
          '3',
          'Divide the combined factor 8 by the X factor 4. Doubling Y alone gives a factor of 2, so n = 1.',
          'The eightfold change describes both reactants, not Y alone.'),
      ExamProblem(
          'A measured law is rate = k[A]²[B]. At fixed k, a process halves [A]. What change to [B] restores the original rate?',
          'Multiply by 4',
          'Multiply by 2',
          'Divide by 4',
          'Halving A multiplies its squared contribution by 1/4. A fourfold increase in B cancels that loss.',
          'Equal and opposite concentration factors work only when the orders match.'),
    ],
    prerequisite: 'chem2.kinetics.collisions',
  ),
  'chem2.thermo.enthalpy': ScienceExtension(
    'Account for heat stored by a calorimeter',
    'Heat hiding in the cup',
    'A constant-pressure simulation shows 100 g of water and its cup warming by 3.0 °C. Water gains 100 × 4.18 × 3.0 = 1254 J. The cup has heat capacity 32 J/°C, so it gains another 96 J. With no other heat exchange, the reaction releases 1350 J. Breaking bonds costs energy; an exothermic change releases more when product bonds form than it spends breaking reactant bonds.',
    [('Surroundings', '+1254 J + 96 J'), ('Reaction', '−1.35 kJ')],
    [
      ExamProblem(
          'A reaction warms water by 2.0 °C. The water absorbs 800 J and the cup has heat capacity 50 J/°C. No other heat is exchanged. Find reaction heat.',
          '−900 J',
          '−800 J',
          '+900 J',
          'The cup gains 50 × 2 = 100 J. Total heat gained outside the reaction is 900 J, so the reaction loses 900 J.',
          'Heat gained by the cup must be included before reversing the sign.'),
      ExamProblem(
          'A bond-energy estimate requires 720 kJ to break bonds and releases 610 kJ on forming new bonds. What net change does the estimate predict?',
          '+110 kJ, endothermic',
          '−110 kJ, exothermic',
          '+1330 kJ, endothermic',
          'Energy input minus energy released is 720 − 610 = +110 kJ. The system must absorb the difference.',
          'Bond formation releases energy; its release magnitude is subtracted, not added.'),
    ],
    prerequisite: 'chem2.reactions.ratios',
  ),
  'chem2.thermo.gibbs': ScienceExtension(
    'Use Gibbs energy to evaluate heat storage',
    'A phase-change panel for a classroom',
    'A wall panel stores heat as a material melts. Model melting with ΔH = +30 kJ/mol and ΔS = +0.100 kJ/(mol·K), nearly constant near room temperature. At 300 K the terms cancel. At 305 K, ΔG = 30 − 30.5 = −0.5 kJ/mol: melting is favored and absorbs heat. Below 300 K solidification is favored and can return that heat. The panel shifts heat in time; it does not destroy energy.',
    [
      ('295 K: melting', 'ΔG = +0.5 kJ/mol'),
      ('305 K: melting', 'ΔG = −0.5 kJ/mol')
    ],
    [
      ExamProblem(
          'Melting has ΔH = 24 kJ/mol and ΔS = 80 J/(mol·K). Estimate ΔG at 310 K.',
          '−0.8 kJ/mol',
          '+0.8 kJ/mol',
          '−24,776 kJ/mol',
          'Convert 80 J to 0.080 kJ. Then 24 − 310(0.080) = −0.8 kJ/mol.',
          'A joule value cannot be subtracted directly from a kilojoule value.'),
      ExamProblem(
          'A storage material has negative ΔG for freezing overnight, yet stays liquid until morning. Which explanation is compatible with the data?',
          'Crystal formation faces a kinetic barrier',
          'Negative ΔG guarantees immediate freezing',
          'Freezing must have positive ΔG if delayed',
          'A tiny first crystal can be difficult to form even when growth of the solid is thermodynamically favorable.',
          'Gibbs energy predicts direction, not how quickly a transition starts.'),
    ],
    prerequisite: 'chem2.thermo.enthalpy',
  ),
  'chem3.equilibrium.direction': ScienceExtension(
    'Predict equilibrium changes in a closed beverage model',
    'Where do the bubbles go?',
    'In a sealed drink, CO₂(g) ⇌ CO₂(aq) is dynamic: molecules enter and leave the liquid at equal rates at equilibrium. In a dilute model at fixed temperature Kc = [CO₂(aq)]/[CO₂(g)] = 0.80. At a gas concentration of 0.050 M the equilibrium dissolved level is 0.040 M. If gas concentration suddenly halves before the liquid responds, Qc becomes 1.60. Gas escapes from the liquid until the ratio falls back to 0.80.',
    [
      ('Before disturbance', '0.040/0.050 = 0.80'),
      ('Immediately after', '0.040/0.025 = 1.60')
    ],
    [
      ExamProblem(
          'For G(g) ⇌ G(aq), Kc = [G(aq)]/[G(g)] = 1.5. At equilibrium the gas concentration is 0.020 M. Find the dissolved concentration.',
          '0.030 M',
          '0.013 M',
          '0.020 M',
          'Multiply both sides by the gas concentration: 1.5 × 0.020 M = 0.030 M.',
          'Equal rates at equilibrium do not require identical concentrations.'),
      ExamProblem(
          'In a closed model A ⇌ B, each direction initially transfers 12 mmol/min at equilibrium. A catalyst triples both rates without changing temperature. What is the immediate net rate of B formation?',
          '0 mmol/min',
          '24 mmol/min',
          '36 mmol/min',
          'Formation and consumption both reach 36 mmol/min. Their difference is zero.',
          'A faster forward reaction alone would matter, but the catalyst also speeds the reverse process.'),
    ],
    prerequisite: 'chem2.kinetics.laws',
  ),
  'chem3.acidbase.buffers': ScienceExtension(
    'Use acid–base models to explain a stream buffer',
    'Bicarbonate plays both roles',
    'A stream contains bicarbonate, HCO₃⁻. It can accept H⁺ to form H₂CO₃ or donate H⁺ to form CO₃²⁻, so it is amphiprotic. In the first reaction it is a Brønsted base (proton acceptor) and a Lewis base (electron-pair donor to H⁺). The Arrhenius view tracks changes in aqueous H₃O⁺ or OH⁻. In a short closed model with 8 mmol bicarbonate, neutralizing 2 mmol H⁺ leaves 6 mmol bicarbonate. This reserve limits pH change but can run out.',
    [
      ('Proton accepted', 'HCO₃⁻ + H⁺ → H₂CO₃'),
      ('Proton donated', 'HCO₃⁻ + OH⁻ → CO₃²⁻ + H₂O')
    ],
    [
      ExamProblem(
          'A model buffer contains 9 mmol HCO₃⁻ and 3 mmol H₂CO₃. If 2 mmol H⁺ converts bicarbonate to H₂CO₃ completely with no gas loss, what is the new base-to-acid ratio?',
          '7:5',
          '9:5',
          '11:1',
          'Each mmol of H⁺ consumes one mmol of base and produces one mmol of acid. The amounts become 7 and 5.',
          'The two buffer partners change together, not just the acid amount.'),
      ExamProblem(
          'At the same temperature, monoprotic acid P is 0.010 M and fully ionized; Q is 0.50 M and 1% ionized. Ignoring water autoionization, which solution has more H₃O⁺ per liter?',
          'P, twice as much',
          'Q, fifty times as much',
          'Both the same',
          'P gives 0.010 M H₃O⁺ and Q gives 0.50 × 0.01 = 0.0050 M. The more dilute acid gives twice as much.',
          'Concentration measures solute per volume; acid strength concerns ionization.'),
    ],
    prerequisite: 'chem3.equilibrium.direction',
  ),
  'chem3.solubility.thresholds': ScienceExtension(
    'Check a separation with a colorimeter calibration',
    'A clear filtrate is not necessarily pure',
    'Recrystallization exploits changing solubility to purify a solid. Filtration then retains crystals but lets dissolved ions through. To recover the solvent instead, distillation uses differences in volatility. A colorimeter checks the filtrate by comparing incident and transmitted light at one wavelength. At fixed path length a blank-corrected calibration is linear: 2 mg/L gives absorbance 0.12 and 6 mg/L gives 0.36. Halfway between, 0.24 indicates 4 mg/L. Suspended particles can scatter light and inflate the reading.',
    [
      ('Calibration slope', '0.12 ÷ 2 = 0.060 L/mg'),
      ('Dissolved amount', '4 mg/L × 0.50 L = 2 mg')
    ],
    [
      ExamProblem(
          'A clear filtrate has absorbance 0.30. Standards follow A = 0.050c for c in mg/L from 0 to 10. How much colored solute remains in 0.25 L?',
          '1.5 mg',
          '6 mg',
          '24 mg',
          'The concentration is 0.30/0.050 = 6 mg/L. Multiply by 0.25 L to get 1.5 mg.',
          'A calibration gives concentration, not the total mass in the bottle.'),
      ExamProblem(
          'Two dissolved food colors absorb the same wavelength. On paper one travels 2 cm and the other 5 cm with the same moving solvent. Which technique uses this difference to separate them?',
          'Paper chromatography',
          'Ordinary particle filtration',
          'A single absorbance reading',
          'The colors spend different fractions of time moving with the solvent versus staying on the paper, producing distinct spots.',
          'A filter retains suspended particles; it generally lets both dissolved dyes pass.'),
    ],
    prerequisite: 'chem3.equilibrium.direction',
  ),
  'chem3.electrochemistry.cells': ScienceExtension(
    'Use redox half-reactions to explain corrosion protection',
    'A metal patch that wears away first',
    'A harbor engineer compares standard reduction potentials for zinc (−0.76 V) and iron (−0.44 V). The more negative value makes zinc the more favorable electron donor of this pair. In a wet, electrically connected assembly zinc can supply electrons to the steel: Zn → Zn²⁺ + 2e⁻. A possible cathode process is O₂ + 2H₂O + 4e⁻ → 4OH⁻. Two zinc atoms supply those four electrons. The sacrificial metal is consumed while iron oxidation is suppressed.',
    [
      ('Anode', 'Zinc loses electrons'),
      ('Cathodic surface', 'Oxygen gains electrons on steel')
    ],
    [
      ExamProblem(
          'For X → X³⁺ + 3e⁻ and Y²⁺ + 2e⁻ → Y, what smallest whole-number ratio of X atoms to Y²⁺ ions cancels electrons?',
          '2:3',
          '3:2',
          '1:1',
          'Two X atoms release six electrons. Three Y²⁺ ions consume exactly six.',
          'The electron counts must match after multiplying, not simply become the coefficients in the same order.'),
      ExamProblem(
          'A steel support has a sacrificial anode. An insulating break stops all electronic contact while both metals remain wet. Why does protection fail?',
          'Electrons can no longer reach the steel from the anode',
          'Water replaces the missing metallic electron path',
          'The anode becomes a stronger donor automatically',
          'The anode and protected surface need a conducting connection for electrons as well as an ionic path through the water.',
          'Ion motion through water cannot replace the external electronic connection.'),
    ],
    prerequisite: 'chem1.atomic.ions',
  ),
  'chem4.carbon.geometry': ScienceExtension(
    'Use hybridization and dipole directions to compare isomers',
    'One formula, two dipole readings',
    'In CHCl=CHCl each carbon has three bonded neighbors, so the local arrangement is planar and sp². Sideways overlap makes a π bond that prevents free rotation. In the cis form the two chlorine atoms lie on the same side; their bond pulls reinforce across the double bond. In the trans form opposite, equivalent pulls cancel. The same atom counts can therefore give different molecular polarities.',
    [
      ('cis-1,2-dichloroethene', 'Same side · polar'),
      ('trans-1,2-dichloroethene', 'Opposite sides · no net dipole')
    ],
    [
      ExamProblem(
          'In CH₃–CH=CH–CH₃, what is the local geometry of each carbon in the double bond?',
          'Trigonal planar, near 120°',
          'Tetrahedral, near 109.5°',
          'Linear, near 180°',
          'Each inner carbon has three neighbors: H, a terminal carbon and the other inner carbon. Three directions give trigonal planar geometry.',
          'A double bond contains two shared pairs but only one bond direction.'),
      ExamProblem(
          'A modeler tries to draw distinct cis and trans forms of CH₂=CHCl. Why do the drawings represent the same structure?',
          'The first carbon carries two identical H atoms',
          'The double bond rotates freely',
          'Both carbons are sp³',
          'Swapping the two H positions has no observable effect. Both ends need distinguishable substituents for this type of isomerism.',
          'Restricted rotation alone does not guarantee distinct geometric isomers.'),
    ],
    prerequisite: 'chem1.bonding.polarity',
  ),
  'chem4.hydrocarbons.families': ScienceExtension(
    'Explain fuel volatility using alkane branching',
    'Two fuel components with the same formula',
    'Fuel tables list pentane and 2,2-dimethylpropane as C₅H₁₂. The compact branched molecule has less extended contact with neighbors, weakening dispersion attractions relative to the straight chain. Its lower normal boiling point means greater volatility near room temperature. Vapor control matters for fuel safety. Complete oxidation of either isomer still gives five CO₂ molecules per fuel molecule: branching does not remove carbon emissions.',
    [
      ('Pentane at 1 atm', 'Boils near 36 °C'),
      ('2,2-Dimethylpropane at 1 atm', 'Boils near 9.5 °C')
    ],
    [
      ExamProblem(
          'Two C₅H₁₂ isomers have normal boiling points of 36 °C and 9.5 °C. At 20 °C and 1 atm, which pure isomer is expected to be a gas at equilibrium?',
          'The 9.5 °C isomer',
          'The 36 °C isomer',
          'Both because the formulas match',
          'At the stated pressure 20 °C is above 9.5 °C but below 36 °C.',
          'Molar mass alone does not determine boiling point for differently shaped isomers.'),
      ExamProblem(
          'A fuel comparison assumes complete oxidation. Which amount gives less CO₂: 2 mol of C₄H₁₀ or 1.5 mol of C₅H₁₂?',
          '1.5 mol of C₅H₁₂',
          '2 mol of C₄H₁₀',
          'Both give equal CO₂',
          'Each carbon produces one CO₂. The totals are 2 × 4 = 8 mol and 1.5 × 5 = 7.5 mol respectively.',
          'Counting carbon per molecule alone ignores how much fuel is compared.'),
    ],
    prerequisite: 'chem4.carbon.geometry',
  ),
  'chem4.functional.neighbors': ScienceExtension(
    'Name carbonyl compounds and predict molecular interactions',
    'Two entries in a flavor database',
    'CH₃CH₂CH₂CHO has four carbons including the terminal carbonyl carbon, so the aldehyde is butanal. CH₃COCH₂CH₃ has the same formula but its carbonyl lies between carbons; numbering from the nearer end gives butan-2-one. Both have a polar C=O and can accept hydrogen bonds from water. Neither has an O–H donor. A matching molecular formula is not enough to pick the right database entry.',
    [
      ('Butanal', 'End carbonyl bonded to H'),
      ('Butan-2-one', 'Internal carbonyl at C2')
    ],
    [
      ExamProblem(
          'A record shows CH₃CH₂CH₂COCH₃. Which name identifies the carbonyl position correctly?',
          'Pentan-2-one',
          'Pentan-4-one',
          'Pentanal',
          'Count five carbons. Number from the right to give the internal carbonyl the lower position, 2.',
          'The left side of a drawing need not be carbon 1.'),
      ExamProblem(
          'Which C₃H₆O structure can donate a hydrogen bond to water through O–H?',
          'CH₂=CHCH₂OH',
          'CH₃CH₂CHO',
          'CH₃COCH₃',
          'Only the first structure attaches hydrogen directly to oxygen. The other two have carbonyl oxygens that can accept hydrogen bonds.',
          'The H in –CHO attaches to the carbonyl carbon, not the oxygen.'),
    ],
    prerequisite: 'chem4.hydrocarbons.families',
  ),
  'chem4.biomolecules.links': ScienceExtension(
    'Compare polymer linkages and end-of-life evidence',
    'Two wrappers and a disposal claim',
    'A starch film contains glucose units joined by glycosidic bonds. Polyethene forms by addition: the double bonds of ethene open to build a chain of –CH₂–CH₂– units with no small molecule lost. A starch-splitting enzyme recognizes particular glycosidic links, not that carbon backbone. If a 5.0 g film leaves 3.5 g of dry fragments, 30% of its mass is missing from the recovered solid. That alone cannot distinguish dissolved fragments from conversion into CO₂ and water.',
    [
      ('Starch', 'Glucose units · glycosidic links'),
      ('Polyethene', 'Ethene units · carbon backbone')
    ],
    [
      ExamProblem(
          'A model polyethene chain has 1500 repeat units of –CH₂–CH₂– at 28 g/mol each. Ignoring end groups, estimate the chain molar mass.',
          '42,000 g/mol',
          '15,000 g/mol',
          '84,000 g/mol',
          'Each ethene adds one complete repeat unit. Multiply 1500 by 28 g/mol.',
          'Subtracting water from every unit would model a different process, not ethene addition.'),
      ExamProblem(
          'A packaging study finds 40% less recoverable solid after weathering. Which extra evidence best distinguishes conversion of film carbon to CO₂ from fragmentation alone?',
          'Film-derived carbon measured in CO₂ above a control',
          'A photograph of smaller pieces',
          'A decrease in tensile strength',
          'Tracking the source of carbon in the gas directly tests whether film carbon left the polymer as CO₂.',
          'Loss of strength or visible mass may simply indicate smaller persistent plastic particles.'),
    ],
    prerequisite: 'chem4.functional.neighbors',
  ),
};
