part of 'physics_path.dart';

final _gravity = _topic(
    '2.gravity.orbits',
    'Universal Gravitation & Kepler’s Laws',
    'A satellite keeps falling but misses Earth.',
    _q('What bends its path?', 'Gravity', 'Air resistance', 'No force',
        'Gravity supplies inward acceleration.'),
    ('Scale gravitational attraction.', 'Compare orbits about the same star.'),
    (
      'Measure from centres',
      'For spherical bodies outside each other, attraction grows with each mass and falls with the square of centre separation r. A small satellite in circular orbit needs v²/r = GM/r², so distant satellites orbit more slowly.'
    ),
    ('Double one mass at fixed separation?', 'The attraction doubles.'),
    [('Separation r', 'Force F'), ('2r', 'F/4'), ('3r', 'F/9')],
    (
      'Kepler’s three patterns',
      'Planets follow ellipses with the Sun at one focus. The Sun–planet line sweeps equal areas in equal times, so motion is faster near the Sun. Period squared scales as the cube of semi-major axis a, half the longest diameter.'
    ),
    ('For a circular orbit, what is a?', 'The radius.'),
    [('Gravity', 'F = GMm/r²'), ('Same star', 'T₂/T₁ = (a₂/a₁)³ᐟ²')],
    'A planet has four times Earth’s orbital semi-major axis around the Sun. Find its period.',
    [
      'Use years and Earth’s orbit as reference.',
      'Square of period ratio = 4³ = 64.',
      'Take the positive square root.'
    ],
    '8 years.',
    ['Find the separation factor.', 'Divide force by its square.'],
    _n('Two masses attract with 36 N. Triple their separation. New force?', 4,
        'N', 'Gravity follows an inverse square law. Tripling distance divides force by 3².\n36 N / 9 = 4 N.'),
    (
      'Use altitude as orbital radius.',
      'Add planet radius to altitude to measure from its centre.'
    ),
    'Gravity weakens with distance squared. Larger orbits take longer, and an orbiting body speeds up near its star.',
    practice: [
      _n('Force 20 N at r. Force at 2r?', 5, 'N', 'Divide by four.'),
      _q('Where is the Sun in an elliptical orbit?', 'At one focus',
          'At both ends', 'On the orbit', 'Kepler places it at a focus.'),
      _n('Radius 6000 km, altitude 400 km. Orbital radius?', 6400, 'km',
          'Add both distances.')
    ],
    mastery: [
      _n('Force 3 N at r. Force at r/2?', 12, 'N',
          'Half distance gives four times force.'),
      _n('Both masses double at fixed r. Original force 4 N. New force?', 16,
          'N', 'The product quadruples.'),
      _q(
          'Equal times in an elliptical orbit sweep equal…',
          'Areas',
          'Arc lengths',
          'Angles always',
          'A longer near-star arc compensates for smaller radius.'),
      _n('Solar orbit with a = 9 Earth orbit radii. Period in years?', 27,
          'years', '√729 = 27.'),
      _q('Larger circular orbit around the same planet means…',
          'Lower orbital speed', 'Higher speed', 'Zero gravity', 'v² = GM/r.')
    ],
    daily: [
      _q(
          'Why do orbiting astronauts float?',
          'Shared free fall',
          'Gravity ends',
          'Mass vanishes',
          'Craft and crew accelerate together.'),
      _q('An orbit has 8 times the original period around the same star. Axis factor?',
          '4', '8', '16', '4³ = 8².')
    ],
    speed: [
      _q('Gravity between ordinary masses?', 'Attractive', 'Repulsive', 'Zero',
          'Each pulls the other.'),
      _q('Double r. Gravity factor?', '¼', '½', '2', 'Use inverse square.'),
      _q('Planet moves fastest where?', 'Nearest star', 'Farthest away',
          'Always same', 'Equal areas require faster near motion.')
    ]);

final _buoyancy = _topic(
    '2.fluids.statics',
    'Fluid Statics & Buoyancy',
    'A steel bowl floats while a compact steel spoon sinks.',
    _q(
        'What sets the upward buoyant force?',
        'Weight of displaced water',
        'Steel colour',
        'Depth alone',
        'Fluid pressure differences support the displaced weight.'),
    ('Calculate gauge pressure.', 'Predict floating from displaced volume.'),
    (
      'Pressure grows downward',
      'Pressure is normal force per area. In a resting liquid of density ρ, a column of depth h adds ρgh above surface pressure. Add atmospheric pressure for absolute pressure. At equal depths in the same connected liquid pressure is equal.'
    ),
    (
      'Does container width enter ρgh?',
      'No. A wider column also has a larger base area.'
    ),
    [
      ('Water surface', 'Gauge 0'),
      ('1 m below', '10 kPa at g = 10 m/s²'),
      ('2 m below', '20 kPa')
    ],
    (
      'Compare upward and downward forces',
      'Bottom pressure exceeds top pressure. The net upward force equals ρfluid gVdisplaced. Floating equilibrium requires buoyancy equal to weight. A hollow shape can displace more water for the same mass.'
    ),
    (
      'Half submerged while floating freely?',
      'Average object density is half the fluid density.'
    ),
    [('Gauge', 'p = ρgh'), ('Buoyancy', 'B = ρgVdisplaced')],
    'A 2 kg bowl floats in water of density 1000 kg/m³. Take g = 10 m/s².',
    ['Weight = 20 N.', 'Set 1000 × 10 × V = 20.', 'Divide by 10 000.'],
    '0.002 m³ of water displaced.',
    ['Use depth below the surface.', 'Multiply density, g and depth.'],
    _n('Gauge pressure 3 m below water, ρ = 1000 kg/m³, g = 10 m/s²?', 30000,
        'Pa', 'Gauge pressure counts only the liquid column, excluding atmospheric pressure.\nρgh = 1000 kg/m³ × 10 m/s² × 3 m = 30,000 Pa.'),
    (
      'Use the entire floating object volume.',
      'Count only volume below the surface for displaced liquid.'
    ),
    'Depth determines pressure increase. Displaced fluid weight determines buoyancy.',
    practice: [
      _n('40 N normal force over 2 m². Pressure?', 20, 'Pa', 'Pressure is normal force per unit area.\n40 N / 2 m² = 20 Pa.'),
      _n('A floating toy weighs 7 N. Buoyancy?', 7, 'N',
          'Vertical forces balance.'),
      _q(
          'Same liquid and depth in connected vessels. Pressure?',
          'Equal',
          'Higher in wider side',
          'Lower in wider side',
          'Depth, not shape, matters.')
    ],
    mastery: [
      _n('Oil density 800 kg/m³, g = 10 m/s², depth 2 m. Gauge pressure?',
          16000, 'Pa', 'Use the oil density and vertical depth for the extra pressure below the surface.\nρgh = 800 kg/m³ × 10 m/s² × 2 m = 16,000 Pa.'),
      _n('Surface 100 kPa plus gauge 15 kPa. Absolute pressure?', 115, 'kPa',
          'Add surface pressure.'),
      _n('Displaced mass 3 kg, g = 10 m/s². Buoyancy?', 30, 'N',
          'Displaced weight is 30 N.'),
      _q('Fully submerged rigid object moved deeper in constant-density water. Buoyancy?',
          'Same', 'Higher', 'Lower', 'Displaced volume stays fixed.'),
      _q('A freely floating block enters denser water. Submerged volume?',
          'Less', 'More', 'Same', 'Less volume displaces the same weight.')
    ],
    daily: [
      _q('Object density 600 kg/m³ floats in water at 1000 kg/m³. Submerged fraction?',
          '60%', '40%', '100%', 'Balance gives 600/1000.'),
      _q('Weight 9 N and buoyancy 6 N alone. Net?', '3 N down', '3 N up',
          '15 N down', 'Subtract opposing forces.')
    ],
    speed: [
      _q('Pressure unit?', 'Pa', 'N', 'J', 'One pascal is N/m².'),
      _q('Buoyancy direction in still water?', 'Up', 'Down', 'Sideways',
          'Greater pressure acts below.'),
      _q('Double depth in uniform liquid. Gauge pressure?', 'Doubles', 'Halves',
          'Unchanged', 'Gauge pressure scales with depth.')
    ]);

final _flow = _topic(
    '2.fluids.flow',
    'Continuity & Bernoulli’s Equation',
    'Water speeds up in a narrow section of a level pipe.',
    _q('In ideal steady flow, what happens to static pressure there?', 'Falls',
        'Rises', 'Stays fixed', 'More energy per volume is carried as motion.'),
    ('Conserve flow rate.', 'Balance pressure, motion and elevation.'),
    (
      'Count volume each second',
      'For steady incompressible flow with no branches or leaks, a slice of length vΔt has volume AvΔt. Each section passes the same volume per second. Halve area and speed doubles.'
    ),
    (
      'Halve a circular pipe radius. New speed factor?',
      'Four: area scales with radius squared.'
    ),
    [
      ('Wide', '4 m² × 2 m/s'),
      ('Flow →', '8 m³/s'),
      ('Narrow', '2 m² × 4 m/s')
    ],
    (
      'Follow a streamline',
      'Bernoulli balances static pressure, kinetic energy per volume and gravitational energy per volume along steady, incompressible, frictionless flow without pumps. At fixed height faster flow leaves less static pressure.'
    ),
    (
      'At constant speed, what happens uphill?',
      'Static pressure falls as gravitational energy increases.'
    ),
    [('Flow rate', 'Q = Av'), ('Ideal flow', 'p + ρv²/2 + ρgh = constant')],
    'Water (ρ = 1000 kg/m³) speeds from 2 to 4 m/s in a level ideal pipe. Pressure drop?',
    [
      'Height terms cancel.',
      'Gain in v² = 16 − 4 = 12 m²/s².',
      'Multiply by ρ/2 = 500 kg/m³.'
    ],
    '6000 Pa drop.',
    ['Find flow rate at entry.', 'Divide by exit area.'],
    _n('Steady water enters at 3 m/s through 6 cm² and exits through 2 cm². Exit speed?',
        9, 'm/s', 'Steady water flow carries the same volume each second through both sections.\nThe outlet has one third the area, so speed = 3 m/s × (6 cm² / 2 cm²) = 9 m/s.'),
    (
      'Use diameter ratios as area ratios.',
      'Square the diameter ratio before applying continuity.'
    ),
    'Conserve volume per second first, then compare energy per volume along the streamline.',
    practice: [
      _n('Area 0.5 m² and speed 4 m/s. Flow rate?', 2, 'm³/s', 'In one second the flow sweeps out a volume equal to area times distance travelled.\nFlow rate = 0.5 m² × 4 m/s = 2 m³/s.'),
      _n('Flow 6 m³/s through 3 m². Speed?', 2, 'm/s', 'Flow rate equals area times speed. Divide by the area to find speed.\n6 m³/s / 3 m² = 2 m/s.'),
      _q('Which term reflects height?', 'ρgh', 'ρv²/2', 'Av',
          'Height enters potential energy.')
    ],
    mastery: [
      _n('Area triples from an inlet at 12 m/s. Steady water outlet speed?', 4,
          'm/s', 'The same volume passes each second. Three times the area requires one third the speed.\n12 m/s / 3 = 4 m/s.'),
      _n('Flow 2 m³/s for 7 s. Volume?', 14, 'm³', 'Each second adds the same volume.\n2 m³/s × 7 s = 14 m³.'),
      _n('ρ = 1000 kg/m³, v = 3 m/s. Kinetic energy per volume?', 4500, 'Pa',
          'Divide kinetic energy by volume, replacing mass per volume with density.\n½ρv² = ½ × 1000 kg/m³ × (3 m/s)² = 4500 J/m³, equivalent to 4500 Pa.'),
      _q('A level ideal pipe widens. Static pressure?', 'Increases',
          'Decreases', 'Vanishes', 'Slower flow frees pressure energy.'),
      _q(
          'What breaks simple lossless Bernoulli balance?',
          'Strong friction',
          'Changing area',
          'Changing elevation',
          'Friction dissipates mechanical energy.')
    ],
    daily: [
      _q('Double pipe radius in steady water flow. Speed factor?', '¼', '½',
          '4', 'Area quadruples.'),
      _q('At equal height kinetic energy density rises 2 kPa in ideal flow. Pressure change?',
          '−2 kPa', '+2 kPa', '0', 'Total energy density stays fixed.')
    ],
    speed: [
      _q('Volume flow unit?', 'm³/s', 'm/s', 'Pa', 'Volume per time.'),
      _q('Continuity product for steady water?', 'Av', 'A/v', 'A + v',
          'Area times speed gives flow.'),
      _q('Double v at fixed density. Kinetic density factor?', '4', '2', '½',
          'Speed is squared.')
    ]);

final _waves = _topic(
    '2.waves.standing',
    'Travelling & Standing Waves',
    'A vibrating string can have still points between moving loops.',
    _q(
        'What makes those points still?',
        'Cancellation',
        'No string there',
        'Zero wave speed',
        'Opposite waves cancel their displacements at nodes.'),
    (
      'Connect wavelength to speed and frequency.',
      'Identify string harmonics.'
    ),
    (
      'Follow a crest',
      'A wave transfers energy without carrying the whole medium along. In transverse waves displacement is perpendicular to travel; in longitudinal waves it is parallel. One cycle advances one wavelength λ in time T, so v = fλ.'
    ),
    ('How far apart are adjacent crests?', 'One wavelength.'),
    [('Crest', 'x = 0'), ('Trough', 'x = λ/2'), ('Next crest', 'x = λ')],
    (
      'Fit loops between fixed ends',
      'Two identical waves travelling in opposite directions can form a standing wave. Nodes stay still; antinodes have maximum amplitude. Each loop between nodes spans half a wavelength.\n\nBoth ends of a fixed string are nodes. The fundamental, or lowest frequency, fits one loop: L = λ/2. The second harmonic fits two loops: L = λ. At the same speed, halving wavelength doubles frequency. Harmonic n fits n loops.'
    ),
    (
      'How many interior nodes at harmonic 3?',
      'Two interior nodes separate three loops.'
    ),
    [('Wave', 'v = fλ'), ('Both ends fixed', 'L = nλ/2; fₙ = nv/(2L)')],
    'A 2 m string fixed at both ends carries waves at 40 m/s. Find the second harmonic.',
    [
      'The second harmonic has two loops between the fixed ends.',
      'Each loop is half a wavelength. Two loops fill one wavelength, so λ = 2 m.',
      'Divide speed by wavelength: f = 40 m/s / 2 m = 20 cycles per second.'
    ],
    '20 Hz.',
    [
      'One loop spans half a wavelength.',
      'Divide speed by the full wavelength.'
    ],
    _n('Fundamental of a 3 m fixed-end string with v = 60 m/s?', 10, 'Hz',
        'The fundamental has one loop. The 3 m string spans half a wavelength, so λ = 6 m.\nDivide speed by wavelength: 60 m/s / 6 m = 10 Hz.'),
    (
      'Node spacing equals a wavelength.',
      'Two consecutive loops together span one wavelength.'
    ),
    'Wave speed is cycles per second times spacing. Fixed ends select whole numbers of half waves.',
    practice: [
      _n('Frequency 4 Hz, wavelength 3 m. Speed?', 12, 'm/s', 'Each cycle advances one wavelength, and four cycles pass each second.\nSpeed = 4 Hz × 3 m = 12 m/s.'),
      _n('Speed 20 m/s, frequency 5 Hz. Wavelength?', 4, 'm', 'Five wavelengths pass in the time the wave travels 20 m.\nWavelength = 20 m/s / 5 Hz = 4 m.'),
      _q('String motion across the travel direction?', 'Transverse',
          'Longitudinal', 'Static', 'Displacement is perpendicular.')
    ],
    mastery: [
      _n('Wave covers 30 m each second with λ = 6 m. Frequency?', 5, 'Hz',
          'Count how many complete wavelengths travel past in a second.\n30 m/s / 6 m = 5 Hz.'),
      _n('Wavelength 8 m. Adjacent node spacing?', 4, 'm', 'Half of 8 m.'),
      _n('Fixed string fundamental 12 Hz. Third harmonic?', 36, 'Hz',
          'The third harmonic fits three loops instead of one. At fixed speed the frequency triples.\n3 × 12 Hz = 36 Hz.'),
      _n('Four loops on a 6 m fixed string. Wavelength?', 3, 'm',
          'Each loop is half a wavelength. Four loops make two full wavelengths.\n6 m / 2 = 3 m per wavelength.'),
      _q('Largest standing-wave amplitude occurs at…', 'Antinodes', 'Nodes',
          'Fixed ends', 'There the waves reinforce most.')
    ],
    daily: [
      _q('Frequency doubles in a medium of unchanged speed. Wavelength?',
          'Halves', 'Doubles', 'Same', 'λ = v/f.'),
      _q('Two equal opposite displacements overlap. Net displacement?', 'Zero',
          'Double', 'Half', 'Superposition adds signed displacements.')
    ],
    speed: [
      _q('Cycles per second measure…', 'Frequency', 'Amplitude', 'Length',
          'That is hertz.'),
      _q('Fixed end of a vibrating string?', 'Node', 'Antinode', 'Crest always',
          'The end cannot move.'),
      _q('Period 0.25 s means…', '4 Hz', '2 Hz', '0.25 Hz', '1/0.25 = 4.')
    ]);

final _sound = _topic(
    '2.waves.sound',
    'Sound, Decibels & Doppler Shift',
    'The note of a passing bicycle bell seems to drop.',
    _q(
        'Which side hears the higher frequency?',
        'Ahead as it approaches',
        'Behind as it recedes',
        'Both equally',
        'Successive crests bunch ahead of the moving bell.'),
    (
      'Convert intensity ratios to decibel changes.',
      'Predict observed pitch for a moving source.'
    ),
    (
      'Compression carries sound',
      'Sound in air is a longitudinal pressure wave and needs matter. Frequency affects pitch. Intensity I is power per area. Sound level compares intensity with a reference using a base-ten logarithm: every tenfold intensity adds 10 dB.'
    ),
    (
      'What does 1000 times the intensity add?',
      'Three factors of ten add 30 dB.'
    ),
    [('Reference I', '0 dB change'), ('10I', '+10 dB'), ('100I', '+20 dB')],
    (
      'Count arriving crests',
      'For a stationary listener in still air and source speed u below sound speed v, use v − u in the denominator for approach and v + u for recession. Motion changes the spacing, not the sound speed in air.'
    ),
    ('At rest relative to still air?', 'u = 0 gives the emitted frequency.'),
    [
      ('Level change', 'Δβ = 10 log₁₀(I₂/I₁)'),
      ('Moving source', 'fobs = fv/(v ∓ u)')
    ],
    'A 300 Hz source approaches a stationary listener at 10 m/s in still air with v = 310 m/s.',
    [
      'Approach compresses spacing: subtract 10.',
      'Denominator = 300 m/s.',
      '300 × 310/300 = 310.'
    ],
    '310 Hz, higher than emitted.',
    ['Count factors of ten.', 'Each adds ten decibels.'],
    _n('Level rise for a 10 000-fold intensity increase?', 40, 'dB',
        '10 log₁₀(10⁴) = 40.'),
    (
      'Add decibels like intensities.',
      'Compare intensity ratios before taking the logarithm.'
    ),
    'Decibels describe intensity ratios. Doppler pitch changes because relative motion changes crest arrival rate.',
    practice: [
      _n('Sound speed 340 m/s at 170 Hz. Wavelength?', 2, 'm', 'Divide the distance sound travels each second by the number of cycles.\n340 m/s / 170 Hz = 2 m per cycle.'),
      _q('A receding source sounds…', 'Lower', 'Higher', 'Silent necessarily',
          'Crests reach you less often.'),
      _n('Intensity drops to one tenth. Signed level change?', -10, 'dB',
          'log₁₀(0.1) = −1.')
    ],
    mastery: [
      _n('Intensity ratio for a +20 dB change?', 100, '', '10² = 100.'),
      _n('A 50 dB sound gains a factor 10 in intensity. New level?', 60, 'dB',
          'Add 10 dB.'),
      _n('A 350 Hz source recedes at 10 m/s, sound speed 340 m/s. Stationary observer frequency?',
          340, 'Hz', 'A receding source spreads wavefronts apart. Add its speed in the denominator for a stationary observer.\n350 Hz × 340 m/s / (340 + 10) m/s = 340 Hz, lower than the source frequency.'),
      _q('Sound in vacuum?', 'Cannot propagate', 'Faster', 'Slower but present',
          'There are no particles to compress.'),
      _q(
          'An approaching source changes which property in still air?',
          'Wavelength ahead',
          'Air sound speed',
          'Air density everywhere',
          'Crests are spaced closer ahead.')
    ],
    daily: [
      _q('Two tones differ by 30 dB. Intensity ratio, louder to softer?',
          '1000', '30', '3', 'Three decades separate them.'),
      _q('A stationary bell doubles frequency in unchanged air. Wavelength?',
          'Halves', 'Doubles', 'Same', 'Wave speed stays fixed.')
    ],
    speed: [
      _q('Sound in air is…', 'Longitudinal', 'Transverse', 'Electromagnetic',
          'Air vibrates along propagation.'),
      _q('Pitch mainly tracks…', 'Frequency', 'Area', 'Power',
          'More cycles sound higher.'),
      _q('Intensity unit?', 'W/m²', 'W m', 'Hz', 'Divide power by area.')
    ]);

final _heat = _topic(
    '2.thermal.transfer',
    'Heat Transfer & Thermal Expansion',
    'A bridge has small gaps between sections.',
    _q('What usually happens to the gaps on hot days?', 'Narrow', 'Widen',
        'Vanish permanently', 'Expanding sections occupy more space.'),
    ('Identify three paths for heat.', 'Calculate free linear expansion.'),
    (
      'Energy crosses a boundary',
      'Net heat flows spontaneously from hotter to cooler. Conduction transfers energy through particle interactions without bulk flow. Convection moves fluid. Radiation carries energy by electromagnetic waves, even across vacuum.'
    ),
    (
      'Why can sunlight warm a roof?',
      'Radiation crosses space without moving matter.'
    ),
    [
      ('Hot tea → spoon', 'Conduction through metal'),
      ('Circulating tea', 'Convection'),
      ('Cup → surroundings', 'Infrared radiation')
    ],
    (
      'Leave space to expand',
      'Heating most solids increases average particle spacing. For small changes, extra length equals original length times expansion coefficient α times temperature change. A kelvin interval equals a Celsius degree interval.'
    ),
    (
      'What sign does ΔL have on cooling for α positive?',
      'Negative: the object contracts.'
    ),
    [('Expansion', 'ΔL = αL₀ΔT'), ('Final length', 'L = L₀ + ΔL')],
    'A 20 m beam with α = 0.000012/K warms by 25 K. Find its growth.',
    [
      'Fractional growth = 0.000012 × 25 = 0.0003.',
      'Multiply by 20 m: 0.006 m.',
      'Convert metres to millimetres.'
    ],
    '6 mm.',
    [
      'Subtract initial from final temperature.',
      'Multiply α by initial length and this difference.'
    ],
    _n('A 5 m rail with α = 0.00002/K warms from 20 to 40°C. Growth in metres?',
        0.002, 'm', 'The temperature rise is 40 − 20 = 20 K. The coefficient gives fractional growth per kelvin.\nGrowth = αLΔT = 0.00002/K × 5 m × 20 K = 0.002 m, or 2 mm.'),
    (
      'Expansion gives the final length directly.',
      'Add the signed length change to the original length.'
    ),
    'Heat moves through contact, fluid flow or radiation. Free expansion scales with temperature change and length.',
    practice: [
      _q('Warm air rising carries heat by…', 'Convection', 'Conduction alone',
          'Reflection', 'Moving fluid transports energy.'),
      _n('Temperature change from 12 to 32°C in kelvins?', 20, 'K',
          'Intervals match.'),
      const NumericItem('A 2.000 m rod grows 0.003 m. Final length in metres?',
          NumericKey(2.003, relativeTolerance: 0), '2.000 + 0.003 = 2.003 m.',
          unit: 'm')
    ],
    mastery: [
      _n('A 10 m bar, α = 0.00001/K, warms 30 K. Growth?', 0.003, 'm',
          'Multiply the original length by the fractional expansion αΔT.\n10 m × 0.00001/K × 30 K = 0.003 m, or 3 mm.'),
      _q('Transfer across empty space?', 'Radiation', 'Convection',
          'Conduction', 'No matter is required.'),
      _q('Metal handle warms along its length mainly by…', 'Conduction',
          'Convection', 'Evaporation', 'Energy spreads through the solid.'),
      _q('Double original length, same α and warming. Growth?', 'Doubles',
          'Same', 'Halves', 'ΔL scales with L₀.'),
      _n('Cooling from 50°C to 15°C. Signed ΔT?', -35, 'K', 'Subtract the starting temperature from the final one. A degree Celsius and a kelvin have equal step sizes.\n15 − 50 = −35 K. The negative sign means cooling.')
    ],
    daily: [
      _q(
          'Why insulate with trapped air?',
          'Limits fluid circulation',
          'Stops all radiation',
          'Creates heat',
          'Small pockets suppress convection.'),
      _q(
          'Two identical contacting blocks have equal temperatures. Net heat flow?',
          'Zero',
          'Toward left',
          'Toward right',
          'They are in thermal equilibrium.')
    ],
    speed: [
      _q('Sun warms skin by…', 'Radiation', 'Conduction through space',
          'Convection through space', 'Light carries energy.'),
      _q('Unit of linear expansion coefficient?', '1/K', 'm', 'J',
          'Fractional change per kelvin.'),
      _q('Most free solids on heating…', 'Expand', 'Lose mass', 'Freeze',
          'Average spacing increases.')
    ]);

final _calorimetry = _topic(
    '2.thermal.calorimetry',
    'Calorimetry & Phase Changes',
    'Ice in a drink melts while the mixture stays close to 0°C.',
    _q(
        'Is the melting ice taking in energy?',
        'Yes',
        'No',
        'Only after melting',
        'Melting needs latent heat even at constant temperature.'),
    (
      'Separate warming from phase change.',
      'Balance heat in an insulated mixture.'
    ),
    (
      'Read a heating curve',
      'Within one phase, specific heat c tells how many joules raise 1 kg by 1 K. At the melting or boiling point of a pure substance under fixed pressure, added energy changes particle arrangement rather than temperature. Latent heat L is energy per kilogram transformed.'
    ),
    (
      'What does a flat heating segment mean during boiling?',
      'Energy changes liquid to gas.'
    ),
    [
      ('Ice warming', 'Q = mcice ΔT'),
      ('Melting at 0°C', 'Q = mLf at 1 atm'),
      ('Water warming', 'Q = mcwater ΔT')
    ],
    (
      'Close the energy account',
      'In an insulated calorimeter the heat lost by warmer parts equals heat gained by cooler parts. Include the container if its heat capacity matters. For equal masses of the same liquid without phase changes or container losses, final temperature is the average.'
    ),
    (
      'Why not average unequal masses directly?',
      'The larger mass exchanges more heat per degree.'
    ),
    [
      ('Warming', 'Q = mcΔT'),
      ('Phase change magnitude', 'Q = mL'),
      ('Isolated exchange', 'ΣQ = 0')
    ],
    'Melt 0.1 kg ice at 0°C then warm to 10°C. Use L = 334 kJ/kg and c = 4.2 kJ/(kg K).',
    [
      'Melting takes 0.1 × 334 = 33.4 kJ.',
      'Warming takes 0.1 × 4.2 × 10 = 4.2 kJ.',
      'Add both stages.'
    ],
    '37.6 kJ.',
    [
      'No phase change means use specific heat.',
      'Multiply mass by c and temperature rise.'
    ],
    _n('Heat 2 kg water by 5 K, c = 4.2 kJ/(kg K). Energy?', 42, 'kJ',
        'There is warming without a phase change, so use heat = mcΔT.\n2 kg × 4.2 kJ/(kg K) × 5 K = 42 kJ.'),
    (
      'Use mcΔT for melting alone.',
      'At a phase plateau use mass times latent heat instead.'
    ),
    'Split heating curves into slopes and plateaus. Count heat gained and lost only once per stage.',
    practice: [
      _n('Melt 2 kg at L = 100 kJ/kg. Energy?', 200, 'kJ', 'Melting uses latent heat per kilogram, not a temperature rise.\n2 kg × 100 kJ/kg = 200 kJ.'),
      _q('Freezing water…', 'Releases heat', 'Absorbs latent heat',
          'Cannot transfer heat', 'The reverse of melting releases energy.'),
      _n('A 1 kg sample with c = 500 J/(kg K) warms by 3 K. Heat?', 1500, 'J',
          'Specific heat gives the energy per kilogram per kelvin.\n1 kg × 500 J/(kg K) × 3 K = 1500 J.')
    ],
    mastery: [
      _n('Mix equal masses of water at 20°C and 60°C without losses. Final temperature?',
          40, '°C', 'Equal heat capacities give the mean.'),
      _n('Heat 3 kg by 2 K using 600 J. Specific heat?', 100, 'J/(kg K)',
          'Divide the heat by both the mass heated and the temperature rise.\n600 J / (3 kg × 2 K) = 100 J/(kg K).'),
      _n('L = 300 kJ/kg. Mass melted by 150 kJ at melting point?', 0.5, 'kg',
          'At the melting point the energy changes phase. Divide the available heat by the energy needed per kilogram.\n150 kJ / (300 kJ/kg) = 0.5 kg melted.'),
      _q(
          'Pure liquid boiling steadily at fixed pressure. Temperature?',
          'Constant',
          'Rises steadily',
          'Falls steadily',
          'Heat goes to vaporization.'),
      _n('One body loses 70 J in an isolated pair. Other body’s gain?', 70, 'J',
          'Energy balances.')
    ],
    daily: [
      _q('Same mass and heat input, no phase change. Larger c gives…',
          'Smaller warming', 'Larger warming', 'Same warming', 'ΔT = Q/(mc).'),
      _q('Condensing steam transfers latent heat to…', 'Surroundings',
          'Nowhere', 'Its own vaporization', 'Condensation releases energy.')
    ],
    speed: [
      _q('Liquid to gas?', 'Vaporization', 'Fusion', 'Freezing',
          'Particles leave the liquid.'),
      _q('Latent heat unit per mass?', 'J/kg', 'J/K', 'W',
          'Energy divided by mass.'),
      _q('Melting 3 kg at 10 J/kg needs…', '30 J', '3 J', '13 J',
          'Multiply mass by L.')
    ]);

final _gas = _topic(
    '2.thermal.gases',
    'Ideal Gases & Kinetic Theory',
    'A sealed rigid container warms and its pressure rises.',
    _q(
        'Which microscopic change explains this?',
        'Faster molecules',
        'More molecules',
        'Larger molecules',
        'Faster impacts transfer more momentum to the walls.'),
    (
      'Use absolute temperature in gas laws.',
      'Explain pressure with particle collisions.'
    ),
    (
      'Think in particles',
      'An ideal gas has tiny particles with negligible attractions and elastic collisions. Wall impacts cause pressure. Mean translational kinetic energy per particle is 3kBT/2, where kB is Boltzmann’s constant. Equal temperatures mean equal average translational energy, not equal speeds.'
    ),
    (
      'Which moves faster on average at equal T: light or heavy molecules?',
      'Lighter ones, since kinetic energy depends on mass times speed squared.'
    ),
    [
      ('Rigid vessel', 'Fixed amount and volume'),
      ('300 K', '100 kPa'),
      ('600 K', '200 kPa')
    ],
    (
      'Keep variables straight',
      'PV = nRT links absolute pressure P, volume V, amount n in moles and temperature T in kelvins. Use Pa and m³ with R ≈ 8.31 J/(mol K). Add 273.15 to Celsius.\n\nFor a fixed amount, PV/T stays constant. In a rigid tank, volume stays fixed, so P/T is constant. An isothermal change keeps temperature fixed instead, so PV is constant. Double the volume isothermally and absolute pressure halves.'
    ),
    (
      'At fixed temperature, halve volume. Pressure?',
      'Doubles so PV stays fixed.'
    ),
    [('Gas law', 'PV = nRT'), ('Mean translation', 'Kavg = 3kBT/2')],
    'A sealed gas at 100 kPa and 300 K warms to 450 K at constant volume.',
    [
      'P/T stays fixed.',
      'Temperature factor = 450/300 = 1.5.',
      'Multiply 100 kPa by 1.5.'
    ],
    '150 kPa absolute.',
    ['Temperature and amount stay fixed.', 'Set initial PV equal to final PV.'],
    _n('A gas at 120 kPa expands isothermally from 2 to 6 L without leaking. Final pressure?',
        40, 'kPa', 'Isothermal means constant temperature. With no gas lost, pressure times volume stays constant.\nVolume triples, so absolute pressure falls to one third: 120 kPa × (2 L / 6 L) = 40 kPa.'),
    (
      'Use Celsius in pressure ratios.',
      'Convert each temperature to kelvins before dividing.'
    ),
    'Pressure comes from collisions. Kelvin temperature sets mean molecular motion energy and links pressure to volume.',
    practice: [
      const NumericItem('Convert 0°C to kelvins to two decimal places.',
          NumericKey(273.15, relativeTolerance: 0), 'Add 273.15.',
          unit: 'K'),
      _q('Ideal gas collisions are…', 'Elastic', 'Sticking', 'Absent',
          'They conserve kinetic energy.'),
      _n('PV for 1 mol at 300 K with R = 8.31 J/(mol K)?', 2493, 'J',
          'The ideal gas law gives PV directly as nRT.\n1 mol × 8.31 J/(mol K) × 300 K = 2493 J. Pressure times volume has units of energy.')
    ],
    mastery: [
      _n('Volume 3 L at 200 K. Fixed pressure and amount, final 400 K. Final volume?',
          6, 'L', 'Volume doubles with T.'),
      _n('A fixed gas at 90 kPa and 300 K cools to 200 K at fixed volume. Final pressure?',
          60, 'kPa', 'With volume and gas amount fixed, absolute pressure scales with kelvin temperature.\n90 kPa × (200 K / 300 K) = 60 kPa. Cooling lowers the pressure.'),
      _q('Double kelvin temperature. Mean translational energy?', 'Doubles',
          'Quadruples', 'Same', 'It scales directly with T.'),
      _q(
          'Equal T in two ideal gases implies equal…',
          'Mean translational energy',
          'Molecular masses',
          'Speeds always',
          'Only T enters 3kBT/2.'),
      _n('PV = 5000 J, RT = 2500 J/mol. Amount?', 2, 'mol', 'n = PV/(RT).')
    ],
    daily: [
      _q('A fixed gas doubles both T in kelvins and volume. Pressure?',
          'Unchanged', 'Doubles', 'Halves', 'T/V stays constant.'),
      _q(
          'Which best approximates ideal gas behaviour?',
          'Dilute warm gas',
          'Dense cold gas',
          'Liquid water',
          'Particles far apart interact less.')
    ],
    speed: [
      _q('Gas-law temperature scale?', 'Kelvin', 'Celsius', 'Fahrenheit',
          'Ratios need absolute temperature.'),
      _q('Gas pressure comes from…', 'Wall impacts', 'Colour',
          'Molecular growth', 'Collisions deliver momentum.'),
      _q('SI volume unit?', 'm³', 'm²', 'kg', 'A volume has three lengths.')
    ]);

final _thermo = _topic(
    '2.thermal.laws',
    'Thermodynamics & Heat Engines',
    'A gas expands while being heated, yet its internal energy may not rise.',
    _q('Where can the supplied energy go?', 'Work on surroundings', 'Disappear',
        'Become temperature only', 'Expansion transfers energy out as work.'),
    (
      'Apply a consistent first-law sign convention.',
      'Relate engine efficiency to the second law.'
    ),
    (
      'Choose the gas as system',
      'Count heat entering the gas as positive Q and work done by the gas as positive W. The change in internal energy is Q − W.\n\nAdiabatic means no heat crosses the boundary (Q = 0). If the gas does 20 J of work, its internal energy drops by 20 J.\n\nAt constant external pressure, expansion work is PΔV. No change in volume means no boundary work.'
    ),
    (
      'What sign is work by a compressed gas?',
      'Negative: surroundings do work on it.'
    ),
    [('Heat in', '+100 J'), ('Work out', '40 J'), ('Stored increase', '60 J')],
    (
      'Complete a cycle',
      'A cyclic engine returns to its initial internal energy. It converts part of heat input to work and rejects the rest. The second law forbids converting heat from a single reservoir entirely to cyclic work. Total entropy of an isolated system cannot decrease.'
    ),
    (
      'Can a refrigerator move heat from cool to warm?',
      'Yes, by using external work.'
    ),
    [
      ('First law', 'ΔU = Q − W'),
      ('Engine', 'η = Wnet/Qin'),
      ('Constant pressure', 'W = PΔV')
    ],
    'An engine absorbs 500 J and rejects 350 J each cycle. Find efficiency.',
    [
      'Internal energy change over a cycle is zero.',
      'Net work = 500 − 350 = 150 J.',
      '150/500 × 100 = 30.'
    ],
    '30% efficiency.',
    ['Heat entering counts positive.', 'Subtract work done by the gas.'],
    _n('Gas absorbs 90 J and does 25 J work. Change in internal energy?', 65,
        'J', 'Heat entering adds energy; work done by the gas removes it.\nΔU = Q − W = 90 J − 25 J = 65 J gained.'),
    (
      'Add work done by the gas to its stored energy.',
      'Work leaving the gas reduces what remains inside.'
    ),
    'Balance heat, work and stored energy. A cyclic heat engine must reject some energy.',
    practice: [
      _n('At fixed volume with no other work, 20 J heat enters. ΔU?', 20, 'J',
          'Boundary work vanishes.'),
      _n('Pressure 200 Pa, expansion 0.3 m³. Work by gas?', 60, 'J',
          'At constant pressure, work done by expanding gas equals pressure times volume increase.\n200 Pa × 0.3 m³ = 60 J transferred out as work.'),
      _q('Adiabatic means no…', 'Heat exchange', 'Work', 'Volume change',
          'Q = 0 by definition.')
    ],
    mastery: [
      _n('No heat enters or leaves; 40 J compression work done on gas. ΔU?', 40,
          'J', 'W by gas = −40 J.'),
      _n('Gas loses 10 J heat and does 5 J work. ΔU?', -15, 'J',
          'Heat leaves, so Q = −10 J. Work by the gas is positive, W = 5 J.\nΔU = Q − W = −10 J − 5 J = −15 J. Both transfers lower internal energy.'),
      _n('Engine delivers 80 J from 400 J input. Efficiency as percent?', 20,
          '%', 'Efficiency is the fraction of energy input converted into useful work.\n(80 J / 400 J) × 100% = 20%.'),
      _n('Engine takes 300 J and outputs 100 J work per cycle. Heat rejected?',
          200, 'J', 'After a cycle internal energy returns to its starting value. Input heat becomes work or rejected heat.\n300 J − 100 J = 200 J rejected.'),
      _q('Entropy of an isolated system can…', 'Stay constant or rise',
          'Only decrease', 'Always vanish', 'The second law forbids decrease.')
    ],
    daily: [
      _q('Adiabatic expansion doing positive work makes internal energy…',
          'Decrease', 'Increase', 'Stay fixed', 'ΔU = −W.'),
      _q('After a complete engine cycle, ΔU is…', 'Zero', 'Heat input',
          'Work output', 'The state is restored.')
    ],
    speed: [
      _q('Work by gas at fixed volume with only boundary work?', 'Zero',
          'Positive', 'Negative', 'ΔV = 0.'),
      _q('Efficiency 0.25 in percent?', '25%', '2.5%', '250%',
          'Multiply by 100.'),
      _q('Heat entering the gas has sign…', 'Positive', 'Negative',
          'Always zero', 'Q counts energy supplied.')
    ]);
