part of 'physics_path.dart';

final _charge = _topic(
    '3.electric.charge',
    'Charge, Coulomb Force & Electric Fields',
    'Two similarly charged balloons move apart.',
    _q('What if both charge signs reverse?', 'Still repel', 'Attract',
        'No force', 'The signs still match.'),
    (
      'Calculate point-charge interactions.',
      'Predict force from field direction.'
    ),
    (
      'Track charge',
      'Gaining electrons makes a body negative; losing them makes it positive. Total charge is conserved. Like signs repel and unlike signs attract along the joining line. In vacuum use k ≈ 9 × 10⁹ N m²/C². A microcoulomb is 10⁻⁶ C.'
    ),
    (
      'Double separation. Force factor?',
      'One quarter by the inverse-square law.'
    ),
    [
      ('Source +', 'Field points away'),
      ('Positive test charge', 'Force along field →'),
      ('Negative test charge', 'Force against field ←')
    ],
    (
      'Map force per charge',
      'The electric field E is the force per small positive test charge. A point source Q creates magnitude k|Q|/r². Add fields as vectors before multiplying by the signed test charge.'
    ),
    (
      'At the midpoint of equal positive charges?',
      'Equal opposite fields cancel.'
    ),
    [('Coulomb', 'F = k|q₁q₂|/r²'), ('Field force', 'F = qE')],
    'Find the force between +2 μC and −3 μC at 0.3 m in vacuum.',
    [
      'Charge product magnitude = 6 × 10⁻¹² C².',
      'Multiply by 9 × 10⁹ to get 0.054 N m².',
      'Divide by 0.3² = 0.09 m².'
    ],
    '0.6 N, attractive.',
    ['Take east as positive.', 'Multiply field by signed charge.'],
    _n('Field +200 N/C, charge −0.02 C. Signed force?', -4, 'N',
        'A negative charge feels a force opposite the field.\nF = qE = −0.02 C × 200 N/C = −4 N.'),
    (
      'A negative charge follows the field force direction of a positive one.',
      'Reverse the field direction for force on a negative charge.'
    ),
    'Signs set attraction or repulsion. Distance sets strength; the field describes what a test charge experiences.',
    practice: [
      _n('Force 6 N on +2 C. Field magnitude?', 3, 'N/C', 'Field strength measures force per unit positive charge.\n6 N / 2 C = 3 N/C.'),
      _q('An object gains electrons. Net charge change?', 'Negative',
          'Positive', 'None', 'Electrons carry negative charge.'),
      _n('Force 12 N. Double separation, same charges. New force?', 3, 'N',
          'Divide by four.')
    ],
    mastery: [
      _n('Field 50 N/C on +0.1 C. Force magnitude?', 5, 'N', 'Multiply field strength by the charge magnitude.\n50 N/C × 0.1 C = 5 N.'),
      _n('Triple separation from an initial 18 N attraction. New magnitude?', 2,
          'N', 'Electric force varies inversely with distance squared. Tripling the separation reduces it ninefold.\n18 N / 9 = 2 N, still attractive.'),
      _q('Electric field near a negative point charge points…', 'Inward',
          'Outward', 'Tangentially', 'A positive probe is attracted.'),
      _n('Fields +8 and −3 N/C overlap. Net field?', 5, 'N/C',
          'Add signed fields.'),
      _q('Double both charges at fixed distance. Force magnitude?',
          'Quadruples', 'Doubles', 'Same', 'The product grows fourfold.')
    ],
    daily: [
      _q('Two equal opposite charges. Fields at midpoint…', 'Reinforce',
          'Cancel', 'Are undefined', 'Both point from positive to negative.'),
      _q(
          'An isolated pair transfers electrons internally. Total charge?',
          'Unchanged',
          'More negative',
          'More positive',
          'One loses exactly what the other gains.')
    ],
    speed: [
      _q('Charge unit?', 'C', 'N', 'T', 'Charge is measured in coulombs.'),
      _q('Opposite charges…', 'Attract', 'Repel', 'Always cancel force',
          'Each pulls the other.'),
      _q('Field unit?', 'N/C', 'J', 'W', 'Field is force per charge.')
    ]);

final _flux = _topic(
    '3.electric.flux',
    'Electric Flux & Gauss’s Law',
    'A uniform electric field crosses a closed empty box.',
    _q(
        'What is the net outward flux?',
        'Zero',
        'Always positive',
        'Always negative',
        'Entry through one side balances exit through another.'),
    ('Use an area normal for flux.', 'Relate closed flux to enclosed charge.'),
    (
      'Count crossings with signs',
      'On a flat patch in a uniform field, flux is field strength times projected area. Measure θ from the chosen perpendicular normal, not the plane. A field parallel to the patch makes no crossing.'
    ),
    ('Reverse the normal. What changes?', 'The sign of the flux reverses.'),
    [
      ('Along normal', 'θ = 0°, +EA'),
      ('Along surface', 'θ = 90°, zero'),
      ('Against normal', 'θ = 180°, −EA')
    ],
    (
      'Close the surface',
      'Use outward normals and sum flux over all patches. Gauss’s law gives net flux as enclosed net charge divided by vacuum permittivity ε₀. Outside charges can change local fields but contribute zero net flux. For a centred point charge, spherical symmetry gives E × 4πr².'
    ),
    (
      'Must zero net flux mean zero field everywhere?',
      'No. Fields can enter and leave in equal amounts.'
    ),
    [('Flat patch', 'Φ = EA cos θ'), ('Closed surface', 'Φnet = Qinside/ε₀')],
    'A 20 N/C uniform field makes 60° with the normal of a 3 m² patch. Find flux.',
    ['Area times field = 60 N m²/C.', 'cos 60° = 0.5.', 'Multiply 60 by 0.5.'],
    '+30 N m²/C.',
    ['Field opposes the normal.', 'Use cos 180° = −1.'],
    _n('Field 5 N/C opposite the normal of 4 m². Flux?', -20, 'N m²/C',
        'The field points opposite the area normal, so its normal component is negative.\nFlux = −5 N/C × 4 m² = −20 N m²/C.'),
    (
      'Include charges just outside a closed surface.',
      'Sum only the signed charges enclosed for net flux.'
    ),
    'Patch flux depends on orientation. Net outward flux depends only on the net charge inside.',
    practice: [
      _n('10 N/C along normal to 2 m². Flux?', 20, 'N m²/C', 'The field is aligned with the normal, so the full field contributes positively.\nFlux = 10 N/C × 2 m² = 20 N m²/C.'),
      _q('Field tangent to a patch. Flux?', 'Zero', 'Maximum positive',
          'Maximum negative', 'No normal component.'),
      _n('Enclosed charges +5 and −2 μC. Net charge?', 3, 'μC', 'Add enclosed charges with their signs. Opposite charges partly cancel.\n5 μC + (−2 μC) = +3 μC.')
    ],
    mastery: [
      _n('8 N/C at 60° to normal of 5 m². Flux?', 20, 'N m²/C', 'Only the normal component contributes. Multiply by cos 60° = 0.5.\nFlux = 8 N/C × 5 m² × 0.5 = 20 N m²/C.'),
      _q('Negative enclosed net charge gives…', 'Negative flux',
          'Positive flux', 'Zero flux', 'ε₀ is positive.'),
      _q('Double sphere radius around the same lone charge. Net flux?', 'Same',
          'Four times', 'One quarter', 'Charge enclosed is unchanged.'),
      _q(
          'A nearby external charge contributes what net closed flux?',
          'Zero',
          'Always positive',
          'Always negative',
          'Its entering and exiting contributions balance.'),
      _n('Signed face fluxes +7, −3 and four zeros in N m²/C. Net?', 4,
          'N m²/C', 'Add signed contributions over all faces. The four zero terms add nothing.\n7 − 3 = 4 N m²/C net outward.')
    ],
    daily: [
      _q('Double enclosed positive charge. Net outward flux?', 'Doubles',
          'Halves', 'Unchanged', 'Flux is proportional to charge.'),
      _q(
          'On a sphere around a centred point charge, why factor out E?',
          'Constant magnitude and radial field',
          'No field',
          'Surface is flat',
          'Symmetry makes the normal component uniform.')
    ],
    speed: [
      _q('Closed-surface normals point…', 'Outward', 'Inward', 'Along surface',
          'Outward is the convention.'),
      _q('Flux angle measured from…', 'Normal', 'Plane', 'Horizon always',
          'Use the area vector.'),
      _q('Equal opposite enclosed charges. Net flux?', 'Zero', 'Positive',
          'Negative', 'Net enclosed charge vanishes.')
    ]);

final _potential = _topic(
    '3.electric.potential',
    'Electric Potential & Equipotentials',
    'Two points can share a voltage even in a strong electric field.',
    _q(
        'Work by the field moving charge between them?',
        'Zero',
        'Always positive',
        'Depends on path length',
        'Only the endpoint voltage difference matters in electrostatics.'),
    ('Convert voltage differences to energy.', 'Read equipotential spacing.'),
    (
      'Energy per coulomb',
      'Potential difference ΔV is change in potential energy per unit charge. Multiply by signed q to find ΔU. Work by the electrostatic field is the negative of that change. Point source potential is kQ/r relative to infinity.'
    ),
    ('Is potential a vector?', 'No. Add source potentials as signed numbers.'),
    [
      ('Start', 'V = 6 V'),
      ('Move +2 C to 2 V', 'ΔV = −4 V'),
      ('Energy change', 'ΔU = −8 J')
    ],
    (
      'Read a field map',
      'Equipotential curves join equal voltages. Electric field points perpendicular to them toward decreasing potential. Equal voltage steps packed closer indicate a stronger field. Between uniform parallel plates, field magnitude equals the voltage drop divided by perpendicular distance.'
    ),
    (
      'Why perpendicular?',
      'A field component along an equipotential would do work along it.'
    ),
    [('Energy', 'ΔU = qΔV'), ('Uniform field', 'E = |ΔV|/d')],
    'Move −3 C from 2 V to 7 V. Find the field’s work.',
    [
      'ΔV = 7 − 2 = 5 V.',
      'ΔU = −3 × 5 = −15 J.',
      'Reverse the energy-change sign.'
    ],
    'Field does +15 J.',
    [
      'Subtract starting voltage from final voltage.',
      'Multiply by positive charge.'
    ],
    _n('Move +4 C from 8 V to 3 V. Change in potential energy?', -20, 'J',
        'Final minus initial potential is 3 V − 8 V = −5 V.\nΔU = qΔV = 4 C × (−5 V) = −20 J. The positive charge loses energy.'),
    (
      'Assume lower voltage means lower energy for every charge.',
      'Multiply by the signed charge; negative charges reverse the trend.'
    ),
    'Voltage describes energy per charge. Electric field crosses equal-voltage contours toward lower potential.',
    practice: [
      _n('Gain 12 J with +3 C. Voltage rise?', 4, 'V', 'Voltage rise is potential energy gained per unit charge.\n12 J / 3 C = 4 V.'),
      _n('Uniform field across 2 m with 10 V drop. Magnitude?', 5, 'V/m',
          'For a uniform field along the displacement, divide the voltage drop by distance.\n10 V / 2 m = 5 V/m.'),
      _q('Along an equipotential, ΔV is…', 'Zero', 'Positive', 'Negative',
          'Every point has equal voltage.')
    ],
    mastery: [
      _n('Charge −2 C crosses +6 V change. ΔU?', -12, 'J', 'Potential energy changes by charge times potential change.\n−2 C × 6 V = −12 J. The negative charge loses energy as potential rises.'),
      _n('Potential energy rises 9 J. Work by electrostatic field?', -9, 'J',
          'Field work = −ΔU.'),
      _q('Closer contours for equal voltage steps indicate…', 'Stronger field',
          'Weaker field', 'Zero field', 'More change per metre.'),
      _n('Potentials +8 V and −11 V at a point. Total?', -3, 'V',
          'Add signed values.'),
      _q('Electric field relative to equipotential surfaces?', 'Perpendicular',
          'Parallel', 'Always vertical', 'No tangential component is possible.')
    ],
    daily: [
      _q('Move twice as far from a lone positive charge. Potential relative to infinity?',
          'Halves', 'Quarters', 'Doubles', 'V varies as 1/r.'),
      _q('A positive charge moves along an electrostatic field. Potential energy?',
          'Decreases', 'Increases', 'Fixed', 'The field does positive work.')
    ],
    speed: [
      _q('One volt equals…', 'J/C', 'C/J', 'N',
          'Voltage is energy per charge.'),
      _q('Electric potential is a…', 'Scalar', 'Vector', 'Force',
          'It has no spatial direction.'),
      _q('2 C across a +3 V change gives ΔU…', '6 J', '1.5 J', '5 J',
          'Multiply q by ΔV.')
    ]);

final _capacitors = _topic(
    '3.electric.capacitance',
    'Capacitance & Dielectrics',
    'An insulating sheet fills the gap between capacitor plates.',
    _q(
        'What happens to capacitance?',
        'Increases',
        'Drops to zero',
        'Stays fixed',
        'Polarization reduces voltage for the same free charge.'),
    (
      'Calculate stored charge and energy.',
      'Distinguish constant charge from constant voltage.'
    ),
    (
      'Separate charge',
      'Opposite plates hold equal and opposite free charges. Capacitance is the magnitude on one plate per volt. Larger area A and smaller separation d raise parallel-plate capacitance. Charging gradually stores energy because voltage rises from zero to V.'
    ),
    (
      'What is the average charging voltage for a linear capacitor?',
      'V/2, half the final voltage.'
    ),
    [('1 µF at 0 V', '0 µC'), ('At 2 V', '2 µC'), ('At 4 V', '4 µC')],
    (
      'What stays fixed?',
      'A dielectric polarizes, multiplying ideal vacuum capacitance by κ. Isolated plates retain charge so voltage falls. With a voltage source attached, voltage stays fixed and extra charge enters. Parallel capacitors share voltage and their capacitances add.'
    ),
    ('Double κ while isolated. Voltage?', 'It halves because V = Q/C.'),
    [('Capacitance', 'C = Q/V = κε₀A/d'), ('Energy', 'U = CV²/2')],
    'A 3 µF capacitor is charged to 4 V. Find charge and energy.',
    ['Q = 3 × 4 = 12 µC.', 'Average voltage = 2 V.', 'U = 12 µC × 2 V.'],
    '12 µC and 24 µJ.',
    [
      'Isolated means charge cannot escape.',
      'Divide the original voltage by the capacitance factor.'
    ],
    _n('An isolated capacitor at 12 V triples capacitance. New voltage?', 4,
        'V', 'Q stays fixed, so 12/3.'),
    (
      'Treat both voltage and charge as fixed when capacitance changes.',
      'Check whether the capacitor remains connected to a voltage source.'
    ),
    'Capacitance measures stored charge per volt. Geometry and dielectric determine it; connection determines what stays constant.',
    practice: [
      _n('5 µF at 2 V. Plate charge magnitude?', 10, 'µC', 'Capacitance is stored charge per volt, so multiply by voltage.\n5 µF × 2 V = 10 µC on each plate in magnitude.'),
      _n('20 µC at 4 V. Capacitance?', 5, 'µF', 'Divide plate charge magnitude by voltage to find charge per volt.\n20 µC / 4 V = 5 µF.'),
      _q('Double plate area, fixed gap. Capacitance?', 'Doubles', 'Halves',
          'Same', 'C scales with area.')
    ],
    mastery: [
      _n('Energy of 2 µF at 6 V?', 36, 'µJ', '½ × 2 × 36.'),
      _n('Parallel 4 µF and 7 µF. Total?', 11, 'µF',
          'Shared voltage means charges add.'),
      _q('Double gap at fixed area. Capacitance?', 'Halves', 'Doubles', 'Same',
          'C varies inversely with d.'),
      _q('Insert dielectric with battery attached. Plate charge magnitude?',
          'Increases', 'Decreases', 'Fixed', 'Voltage stays fixed as C rises.'),
      _n('Vacuum capacitance 4 µF, gap filled with κ = 3. New C?', 12, 'µF',
          'Filling the gap multiplies capacitance by the dielectric factor without changing geometry.\n3 × 4 µF = 12 µF.')
    ],
    daily: [
      _q('Double voltage at constant C. Energy factor?', '4', '2', '½',
          'Energy scales with V².'),
      _q('Double C at fixed Q. Stored energy?', 'Halves', 'Doubles', 'Fixed',
          'U = Q²/(2C).')
    ],
    speed: [
      _q('Unit of capacitance?', 'Farad', 'Tesla', 'Watt', 'One farad is C/V.'),
      _q('Dielectric is an…', 'Insulator', 'Ideal wire', 'Energy source',
          'It polarizes without conducting freely.'),
      _q('Parallel capacitors share…', 'Voltage', 'Always charge',
          'Always area', 'They connect across the same nodes.')
    ]);

final _current = _topic(
    '3.electric.current',
    'DC Current, Resistance & Power',
    'Two wires of the same metal differ in thickness.',
    _q('At equal length and temperature, which resists more?', 'Thinner wire',
        'Thicker wire', 'They tie', 'Smaller cross-section raises resistance.'),
    (
      'Connect charge flow to voltage and resistance.',
      'Calculate electrical power and energy.'
    ),
    (
      'Count charge passing',
      'Current measures charge passing a cross-section each second. Direct current keeps one direction. Conventional current follows positive charge flow, opposite electron drift in metals. For an ohmic conductor at constant temperature V = IR.'
    ),
    (
      'What flows through a section in 2 s at 3 A?',
      '6 C, from charge = current × time.'
    ),
    [
      ('Across 4 Ω', 'V = 8 V'),
      ('Current →', 'I = 8/4 = 2 A'),
      ('Each second', '2 C passes')
    ],
    (
      'Trace energy transfer',
      'Resistance R = ρL/A depends on material resistivity ρ, length and area. Each coulomb transfers V joules across a voltage drop V. Multiply by coulombs per second to get power. A steady load transfers energy Pt in time t.'
    ),
    ('At fixed R, double V. Power factor?', 'Four because P = V²/R.'),
    [
      ('Flow', 'I = Q/t = V/R for steady ohmic current'),
      ('Resistance', 'R = ρL/A'),
      ('Power', 'P = VI = I²R for a resistor')
    ],
    'A 6 Ω resistor has 12 V across it for 5 s. Find energy transferred.',
    ['Current = 12/6 = 2 A.', 'Power = 12 × 2 = 24 W.', 'Energy = 24 × 5.'],
    '120 J.',
    ['Divide voltage by resistance.', 'Multiply current by voltage.'],
    _n('Power of a 3 Ω resistor across 9 V?', 27, 'W', 'I = 3 A, so 9 × 3.'),
    (
      'Current is used up in a resistor.',
      'Charge continues through the resistor while energy transfers to heat.'
    ),
    'Current counts charge per time. Resistance limits current, while voltage and current together set power.',
    practice: [
      _n('15 C in 5 s. Current?', 3, 'A', 'Current is charge passing per second.\n15 C / 5 s = 3 A.'),
      _n('2 A through 4 Ω. Voltage?', 8, 'V', 'Use Ohm’s law: the voltage drop is current times resistance.\n2 A × 4 Ω = 8 V.'),
      _q('Metal electron drift compared to conventional current?', 'Opposite',
          'Same', 'Perpendicular', 'Electrons carry negative charge.')
    ],
    mastery: [
      _n('20 V across 5 Ω. Current?', 4, 'A', 'Rearrange V = IR to divide voltage by resistance.\n20 V / 5 Ω = 4 A.'),
      _n('3 A in 2 Ω. Power?', 18, 'W', '3² × 2.'),
      _n('A 7 W lamp operates 10 s. Energy?', 70, 'J', 'One watt transfers one joule per second. Multiply by operating time.\n7 W × 10 s = 70 J.'),
      _q('Same material and area, double length. Resistance?', 'Doubles',
          'Halves', 'Same', 'R scales with L.'),
      _n('Charge passing at 0.5 A in one minute?', 30, 'C', 'Convert one minute to 60 seconds because amperes count coulombs per second.\nCharge = 0.5 A × 60 s = 30 C.')
    ],
    daily: [
      _q('Wire radius doubles, same length and material. Resistance factor?',
          '¼', '½', '4', 'Area quadruples.'),
      _q('Fixed voltage across double resistance. Power?', 'Halves', 'Doubles',
          'Same', 'P = V²/R.')
    ],
    speed: [
      _q('Ampere equals…', 'C/s', 'J/C', 'V/s',
          'Current counts charge per second.'),
      _q('Resistance unit?', 'Ohm', 'Watt', 'Farad',
          'Ohms measure volts per ampere.'),
      _q('Power at 2 V and 3 A?', '6 W', '5 W', '1 W', 'Multiply V and I.')
    ]);

final _circuits = _topic(
    '3.electric.circuits',
    'Kirchhoff’s Laws, DC Networks & RC Circuits',
    'A capacitor in a series DC circuit draws current at first but not forever.',
    _q(
        'Why does charging slow?',
        'Capacitor voltage rises',
        'Resistance vanishes',
        'Charge is destroyed',
        'Less source voltage remains across the resistor.'),
    (
      'Balance junction currents and loop voltages.',
      'Interpret a charging time constant.'
    ),
    (
      'Follow the connections',
      'At a junction total current entering equals current leaving. Around a closed loop signed voltage changes sum to zero. Series resistors carry one current and add. Parallel branches share voltage, so their reciprocal resistances add.'
    ),
    (
      'Why can a parallel equivalent be smaller than either resistor?',
      'More paths draw more total current at the same voltage.'
    ),
    [
      ('In → junction', '5 A'),
      ('Branch A →', '2 A'),
      ('Branch B →', '5 − 2 = 3 A')
    ],
    (
      'Watch a series RC circuit',
      'With an initially uncharged capacitor, initial current is source voltage divided by R. After one time constant τ = RC, voltage reaches about 63% of its final value. Current falls to about 37% and tends toward zero. On discharge, capacitor voltage falls to about 37% in one τ.'
    ),
    ('Double C with R fixed. Charging time scale?', 'It doubles.'),
    [
      ('Series', 'R = R₁ + R₂'),
      ('Parallel', '1/R = 1/R₁ + 1/R₂'),
      ('Time constant', 'τ = RC')
    ],
    'A 10 V source charges an initially uncharged 200 µF capacitor through 5000 Ω. Find initial current and time constant.',
    [
      'Initially the capacitor voltage is zero, so all 10 V is across the resistor.',
      'Apply Ohm’s law: I = 10 V / 5000 Ω = 0.002 A, or 2 mA.',
      'One microfarad is a millionth of a farad, so 200 µF = 0.0002 F.',
      'τ = RC = 5000 Ω × 0.0002 F = 1 s. After that time the capacitor reaches about 63% of its final voltage, not full charge.'
    ],
    '2 mA initially; τ = 1 s.',
    ['Convert microfarads to farads.', 'Multiply resistance by capacitance.'],
    _n('Time constant with 2000 Ω and 500 µF?', 1, 's', 'Convert 500 µF to 0.0005 F before using the RC time constant.\nτ = 2000 Ω × 0.0005 F = 1 s.'),
    (
      'Give parallel branches equal current automatically.',
      'Parallel voltage is shared; each branch current depends on its resistance.'
    ),
    'Junctions conserve charge and loops balance energy. An RC time constant measures the pace of exponential change.',
    practice: [
      _n('Series 3 Ω and 7 Ω. Equivalent?', 10, 'Ω', 'Add resistances.'),
      _n('9 A enters, 4 A leaves one branch. Other outgoing current?', 5, 'A',
          'Charge does not build up at the junction. Outgoing currents must total 9 A.\n9 A − 4 A = 5 A in the other branch.'),
      _q('Ideal capacitor long after DC charging. Current?', 'Zero', 'Maximum',
          'Source voltage', 'The resistor voltage tends to zero.')
    ],
    mastery: [
      _n('Parallel 6 Ω and 3 Ω. Equivalent?', 2, 'Ω', 'Parallel branches share voltage and their currents add, so add reciprocal resistances.\n1/R = 1/(6 Ω) + 1/(3 Ω) = 1/(2 Ω). Invert to get 2 Ω, below either branch resistance.'),
      _n('12 V source, series drops of 5 V and one unknown. Missing drop?', 7,
          'V', 'Around the loop, voltage drops must balance the source rise.\n12 V − 5 V = 7 V across the other component.'),
      _n('Initial charging current from 6 V through 3 Ω into an uncharged capacitor?',
          2, 'A', 'At the instant charging starts, the uncharged capacitor has zero voltage. All 6 V is across the resistor.\nOhm’s law gives 6 V / 3 Ω = 2 A initially. Current falls as capacitor voltage rises.'),
      _n('Time constant for 100 Ω and 0.02 F?', 2, 's', 'The charging time constant is resistance times capacitance in farads.\nτ = 100 Ω × 0.02 F = 2 s.'),
      _q('After one τ charging from zero, voltage is roughly…', '63% of final',
          '100% of final', '37% of final', 'About 37% of the rise remains.')
    ],
    daily: [
      _q('Two identical 8 Ω resistors in parallel give…', '4 Ω', '16 Ω', '8 Ω',
          'Two equal current paths halve resistance.'),
      _q('At one τ into discharge, about what fraction of voltage remains?',
          '37%', '63%', '0%', 'Exponential decay leaves 1/e.')
    ],
    speed: [
      _q('Series components share…', 'Current', 'Always voltage',
          'Always resistance', 'One path carries all flow.'),
      _q('Signed voltage sum around a loop?', 'Zero', 'One volt', 'Current',
          'Energy balances on returning.'),
      _q('RC has units of…', 'Seconds', 'Watts', 'Amperes',
          'It is a time constant.')
    ]);

final _magnetic = _topic(
    '3.magnetic.force',
    'Magnetism & the Lorentz Force',
    'A moving charge can turn in a magnetic field without speeding up.',
    _q(
        'Why does its speed stay fixed in a magnetic field alone?',
        'Force is perpendicular to motion',
        'No force ever acts',
        'Mass increases',
        'The perpendicular force does no work.'),
    (
      'Find magnetic force magnitude and direction.',
      'Relate circular motion to field strength.'
    ),
    (
      'Cross two vectors',
      'The Lorentz force combines electric qE and magnetic q(v × B) forces. For positive charge point right-hand fingers along velocity and curl toward the field. Thumb gives magnetic force; reverse for negative charge. Only the perpendicular velocity component counts.'
    ),
    ('A charge at rest in a magnetic field alone?', 'No force: v = 0.'),
    [
      ('Positive charge', 'Velocity right →'),
      ('Field', 'Up the page ↑'),
      ('Force', 'Out of page ⊙')
    ],
    (
      'Bend the path',
      'For perpendicular entry into a uniform magnetic field, set |q|vB equal to mv²/r. Stronger fields make tighter circles. With a parallel velocity component too, the charge traces a helix because that component stays unchanged.'
    ),
    (
      'What if velocity is exactly parallel to B?',
      'It continues straight; sin 0° = 0.'
    ),
    [
      ('Magnitude', 'Fmag = |q|vB sin θ'),
      ('Perpendicular orbit', 'r = mv/(|q|B)')
    ],
    'A +2 µC charge moves at 300 m/s perpendicular to 0.5 T. Find magnetic force.',
    [
      'Convert 2 µC to 0.000002 C.',
      'Perpendicular means sin θ = 1.',
      'Multiply 0.000002 × 300 × 0.5.'
    ],
    '0.0003 N.',
    [
      'Use the magnitude of charge.',
      'Multiply by speed and field for perpendicular motion.'
    ],
    _n('A −0.01 C charge moves at 20 m/s across 2 T at 90°. Force magnitude?',
        0.4, 'N', 'At 90° the full speed contributes. Use the absolute charge for magnitude; its sign affects direction.\n0.01 C × 20 m/s × 2 T = 0.4 N.'),
    (
      'Treat magnetic force like force along the field.',
      'Use the cross product: magnetic force is perpendicular to both vectors.'
    ),
    'Magnetic force bends motion without changing kinetic energy. The electric part of the Lorentz force can change speed.',
    practice: [
      _q('Reverse charge sign, keeping v and B. Magnetic force…', 'Reverses',
          'Doubles', 'Same', 'Force includes signed q.'),
      _n('Magnetic force on a stationary charge?', 0, 'N', 'Velocity is zero.'),
      _q('Magnetic field unit?', 'Tesla', 'Volt', 'Ohm',
          'B is measured in teslas.')
    ],
    mastery: [
      _n('Charge 0.1 C, speed 4 m/s, field 5 T at 30°. Magnetic force?', 1, 'N',
          'Only the perpendicular speed contributes: 4 m/s × sin 30° = 2 m/s.\nForce magnitude = 0.1 C × 2 m/s × 5 T = 1 N.'),
      _q('Perpendicular entry, double B at fixed speed. Radius?', 'Halves',
          'Doubles', 'Same', 'r varies inversely with B.'),
      _q('Velocity right, B up page. Negative charge force?', 'Into page',
          'Out of page', 'Right', 'Reverse the positive right-hand direction.'),
      _q(
          'Both parallel and perpendicular speed components in uniform B alone give…',
          'Helix',
          'Straight line',
          'Stationary point',
          'Circular motion combines with steady axial motion.'),
      _n('Work by magnetic force alone over a complete turn?', 0, 'J',
          'Force is always perpendicular to motion.')
    ],
    daily: [
      _q('Double perpendicular speed in fixed B. Orbit radius?', 'Doubles',
          'Halves', 'Same', 'r scales with momentum.'),
      _q('Stationary charge in both E and B. Which part can act immediately?',
          'Electric', 'Magnetic', 'Neither', 'qE needs no motion.')
    ],
    speed: [
      _q('Magnetic force is largest at what angle to B for velocity?', '90°',
          '0°', '180°', 'Sine peaks at 90°.'),
      _q('Magnetic force alone changes…', 'Direction if nonzero', 'Speed',
          'Charge', 'It does no work.'),
      _q('Motion against B at 180°. Magnetic force?', 'Zero', 'Maximum',
          'Half maximum', 'sin 180° = 0.')
    ]);

final _sources = _topic(
    '3.magnetic.sources',
    'Field Sources: Ampère & Biot–Savart',
    'A compass turns beside a current-carrying wire.',
    _q(
        'What happens to the wire’s field if current reverses?',
        'Reverses',
        'Vanishes',
        'Doubles',
        'The circulation follows the current direction.'),
    (
      'Map the field of a long straight wire.',
      'Choose between symmetry and source summation.'
    ),
    (
      'Use Ampère’s law',
      'For steady currents in vacuum, the sum of tangential field times path length around a closed loop equals μ₀ times enclosed signed current. A circle around a long straight wire has constant tangential B. Point the right thumb along current; fingers curl along B.'
    ),
    (
      'Current out of the page gives which circulation?',
      'Counterclockwise by the right hand.'
    ),
    [
      ('Wire ⊙', 'Current toward you'),
      ('Right side', 'Field ↑'),
      ('Left side', 'Field ↓')
    ],
    (
      'Add contributions',
      'Biot–Savart sums vector contributions from small current elements. Each magnitude scales with I Δℓ sin θ/r², where θ is between current and the line to the observation point. For one circular loop all contributions at the centre align along its axis.'
    ),
    (
      'Which element orientation contributes zero?',
      'Along the line to the point, since sin θ = 0.'
    ),
    [
      ('Long wire', 'B = μ₀I/(2πr)'),
      ('Loop centre', 'B = μ₀I/(2R)'),
      ('Small element', 'ΔB ≈ μ₀I Δℓ sin θ/(4πr²)')
    ],
    'Estimate B at 0.1 m from a long wire carrying 5 A. Use μ₀/(2π) ≈ 2 × 10⁻⁷ T m/A.',
    [
      'Use the circular symmetry around the wire.',
      'I/r = 5/0.1 = 50 A/m.',
      'Multiply by 2 × 10⁻⁷.'
    ],
    '0.00001 T, or 10 µT.',
    [
      'Current is fixed.',
      'Compare old and new distance using inverse distance.'
    ],
    _n('A long wire produces 12 µT at 2 cm. Field at 6 cm?', 4, 'µT',
        'Distance triples, so divide by three.'),
    (
      'Apply inverse square directly to the entire long wire.',
      'A short element gives inverse square, but summing the long wire gives inverse distance.'
    ),
    'Currents create circulating magnetic fields. Use Ampère with symmetry or add Biot–Savart vectors.',
    practice: [
      _q('Long wire field lines are…', 'Circles', 'Radial lines',
          'Parallel to wire', 'They encircle the wire.'),
      _n('Long wire gives 6 µT at 2 A. Same point at 4 A?', 12, 'µT',
          'Field scales with current.'),
      _q('Field at a circular loop centre points…', 'Along axis', 'Around rim',
          'Radially outward', 'All element contributions align axially.')
    ],
    mastery: [
      _n('A long wire gives 8 µT at 4 cm. At 2 cm?', 16, 'µT',
          'Half radius doubles B.'),
      _q('Double distance to a single short element at fixed angle. Contribution factor?',
          '¼', '½', '2', 'The element law contains r².'),
      _q(
          'Steady current into the page produces…',
          'Clockwise field',
          'Counterclockwise field',
          'Radial field',
          'Curl right fingers around inward thumb.'),
      _n('An Ampère loop encloses +5 A and −3 A. Net current?', 2, 'A',
          'Add signed currents.'),
      _q('Double circular loop radius at fixed current. Centre field?',
          'Halves', 'Same', 'Doubles', 'B scales as 1/R.')
    ],
    daily: [
      _q('Long wire current and distance both double. Field magnitude?', 'Same',
          'Twice', 'Half', 'I/r remains fixed.'),
      _q(
          'An irregular curved wire lacks symmetry. Direct method?',
          'Sum Biot–Savart vectors',
          'Assume constant B everywhere',
          'Use electrostatic potential',
          'Each element contributes with its own direction.')
    ],
    speed: [
      _q('Wire right-hand thumb points along…', 'Conventional current',
          'Field circles', 'Radius', 'Fingers show circulation.'),
      _q('Ampère path must be…', 'Closed', 'Straight only', 'Open',
          'Circulation returns to its start.'),
      _q('Current unit in the wire law?', 'A', 'T', 'C',
          'Current is measured in amperes.')
    ]);

final _induction = _topic(
    '3.magnetic.induction',
    'Electromagnetic Induction & Transformers',
    'A magnet held still beside a stationary coil gives no sustained induced voltage.',
    _q(
        'What is needed?',
        'Changing magnetic flux',
        'A strong constant field only',
        'More insulation',
        'Faraday’s law responds to flux change.'),
    (
      'Calculate induced emf and apply Lenz’s law.',
      'Compare ideal transformer voltages and currents.'
    ),
    (
      'Change the crossings',
      'Magnetic flux through a flat loop in uniform B is BA cos θ using the area normal. Changing field, area or orientation can induce voltage. For N turns the average emf is minus N times flux change per turn per second. Lenz’s minus sign opposes the change.'
    ),
    (
      'An outward flux decreases. Induced field?',
      'Outward, to oppose the decrease.'
    ),
    [
      ('Outward flux ↑', 'Increasing outward crossings'),
      ('Induced field', 'Into page ⊗'),
      ('Closed loop', 'Clockwise induced current')
    ],
    (
      'Share varying flux',
      'An alternating primary current creates changing core flux linking two coils. Ideal secondary-to-primary voltage ratio equals turns ratio. Equal input and output power means current scales inversely. A steady DC flux cannot sustain secondary emf.'
    ),
    (
      'Double secondary turns at fixed primary voltage and turns?',
      'The secondary voltage doubles.'
    ),
    [
      ('Flux', 'Φ = BA cos θ'),
      ('Average emf', 'ε = −NΔΦ/Δt'),
      ('Ideal transformer', 'Vₛ/Vₚ = Nₛ/Nₚ; VₚIₚ = VₛIₛ')
    ],
    'A 50-turn coil’s flux per turn rises from 0.01 to 0.03 Wb in 0.5 s. Emf magnitude?',
    [
      'Change = 0.02 Wb per turn.',
      'Rate = 0.02/0.5 = 0.04 Wb/s.',
      'Multiply by 50 turns.'
    ],
    '2 V.',
    [
      'Divide secondary turns by primary turns.',
      'Multiply the input voltage by that ratio.'
    ],
    _n('Ideal transformer: 100 primary turns, 25 secondary turns, 12 V AC input. Output?',
        3, 'V', 'Voltage scales with turns in an ideal transformer. The secondary has one quarter as many turns.\n12 V × (25 / 100) = 3 V.'),
    (
      'Induced field always opposes the original field.',
      'Oppose the change, reinforcing a field that is weakening.'
    ),
    'Changing flux drives induction. Shared changing flux lets transformers trade voltage for current.',
    practice: [
      _n('Normal field 2 T through 0.5 m². Flux?', 1, 'Wb', 'BA = 1.'),
      _q('Constant flux through a fixed coil. Induced emf?', 'Zero', 'Maximum',
          'Alternating', 'Flux rate is zero.'),
      _n('Ideal turns ratio secondary/primary = 3. Input 4 V AC. Output?', 12,
          'V', 'The secondary has three times as many turns, so it has three times the voltage.\n4 V × 3 = 12 V.')
    ],
    mastery: [
      _n('20 turns, flux per turn changes 0.3 Wb in 2 s. Emf magnitude?', 3,
          'V', 'Each turn contributes the flux change per second. Use magnitude because only size is asked.\n20 × 0.3 Wb / 2 s = 3 V average emf magnitude.'),
      _q('Inward flux increases. Induced field?', 'Outward', 'Inward',
          'Along wire', 'The increase is opposed.'),
      _q('Double turns for same flux rate per turn. Emf magnitude?', 'Doubles',
          'Same', 'Halves', 'Each turn contributes.'),
      _n('Ideal transformer input power 24 W, output 6 V to resistive load. Output current?',
          4, 'A', 'An ideal transformer delivers all 24 W to the load. For a resistive load power equals voltage times current.\n24 W / 6 V = 4 A.'),
      _q(
          'Why no sustained transformer output with constant core flux?',
          'No flux change',
          'No secondary turns needed',
          'Flux too strong',
          'Induction needs a changing flux.')
    ],
    daily: [
      _q('Same flux change in half the time. Average emf magnitude?', 'Doubles',
          'Halves', 'Fixed', 'Rate doubles.'),
      _q('Ideal voltage stepped up fourfold. Load current relative to input?',
          'One quarter', 'Four times', 'Equal', 'Power is conserved.')
    ],
    speed: [
      _q('Magnetic flux unit?', 'Weber', 'Tesla', 'Volt',
          'One weber is a tesla square metre.'),
      _q('Which law sets induction direction?', 'Lenz', 'Ohm', 'Kepler',
          'It opposes flux change.'),
      _q(
          'More secondary than primary turns gives…',
          'Step-up voltage',
          'Step-down voltage',
          'Zero voltage always',
          'Voltage follows turns ratio for AC.')
    ]);
