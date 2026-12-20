part of 'physics_path.dart';

final _measurement = _topic(
    '1.tools.measurement',
    'SI Measurement & Uncertainty',
    'Two groups time the same pendulum. One stopwatch consistently starts late.',
    _q('Can repeated trials remove that delay?', 'No', 'Always',
        'Only in minutes', 'A consistent offset biases even the mean.'),
    (
      'Convert readings to SI units.',
      'Distinguish uncertainty, precision and accuracy.'
    ),
    (
      'Scale the whole reading',
      'SI uses metres, kilograms and seconds. Centi means one hundredth; milli means one thousandth. Multiply both the reading and its uncertainty by the conversion factor.'
    ),
    ('How many seconds is 35 ms?', '35/1000 = 0.035 s.'),
    [
      ('Lower limit', '19 cm → 0.19 m'),
      ('Reading', '20 cm → 0.20 m'),
      ('Upper limit', '21 cm → 0.21 m')
    ],
    (
      'Read the spread',
      'Precision describes agreement between trials; accuracy describes closeness to a reference. For a small set, estimate spread by half the range. Compare that with the magnitude of the reading for percentage uncertainty.'
    ),
    (
      'Can tightly grouped readings be inaccurate?',
      'Yes, for example if the ruler has a shifted zero.'
    ),
    [
      ('Half-range', '(max − min)/2'),
      ('Percentage', '100 × uncertainty / |reading|')
    ],
    'Estimate the mean and half-range of 48, 50 and 52 cm in metres.',
    [
      'Mean = 150/3 = 50 cm.',
      'Half-range = (52 − 48)/2 = 2 cm.',
      'Divide both values by 100.'
    ],
    '(0.50 ± 0.02) m',
    [
      'Divide the uncertainty by the reading.',
      'Multiply that fraction by 100.'
    ],
    _n('Percentage uncertainty of (40 ± 2) s?', 5, '%', 'Compare the uncertainty with the reading.\n(2 s / 40 s) × 100% = 5%.'),
    (
      'More digits guarantee accuracy.',
      'Check calibration against a known reference before trusting the digits.'
    ),
    'Report a value with its unit and uncertainty. Repetition reveals scatter but may hide a systematic offset.',
    practice: [
      _n('Convert 720 g to kilograms.', 0.72, 'kg',
          'A kilogram contains 1000 g.'),
      _n('Times span 8–14 s. Half-range?', 3, 's', 'Half the 6 s span is 3 s.'),
      _q('A scale reads 2 g when empty. Error type?', 'Systematic', 'Random',
          'Rounding only', 'The zero point shifts every mass.')
    ],
    mastery: [
      _n('Convert 85 mm to metres.', 0.085, 'm', 'Divide by 1000.'),
      _n('Mean of 8, 9 and 13 s?', 10, 's', 'Each reading has equal weight.\n(8 + 9 + 13) s / 3 = 10 s.'),
      _n('Uncertainty in metres for ±4 cm?', 0.04, 'm',
          'Convert the width using 0.01 m per cm.'),
      _n('Percentage uncertainty of (25 ± 1) kg?', 4, '%', 'Divide the uncertainty by the measured mass, not the other way around.\n(1 kg / 25 kg) × 100% = 4%.'),
      _q(
          'Three identical readings far from a standard are…',
          'Precise but inaccurate',
          'Accurate but scattered',
          'Necessarily correct',
          'They agree with each other, not the standard.')
    ],
    daily: [
      _q(
          'A 1 m rod reads 98 cm every time. First check?',
          'Ruler calibration',
          'Number of trials',
          'Room clock',
          'Consistent bias suggests a scale error.'),
      _q('Which has smaller relative uncertainty?', '50 ± 1 cm', '20 ± 1 cm',
          'They tie', '2% is less than 5%.')
    ],
    speed: [
      _q('SI base unit of mass?', 'kg', 'g', 'N',
          'The kilogram is the base unit.'),
      _q('250 ms in seconds?', '0.25', '2.5', '25', 'Milli divides by 1000.'),
      _q('Upper limit of 5 ± 0.2 m?', '5.2 m', '4.8 m', '5.02 m',
          'Add the uncertainty.')
    ]);

final _vectors = _topic(
    '1.tools.vectors',
    'Vector Components & Resultants',
    'A map shows a diagonal shortcut across a rectangular park.',
    _q('Is its length the sum of the two side lengths?', 'Shorter', 'Equal',
        'Longer', 'The straight diagonal cuts the corner.'),
    (
      'Resolve a vector along two axes.',
      'Add signed components and reconstruct direction.'
    ),
    (
      'Project onto axes',
      'A vector has magnitude and direction. With θ measured from +x toward +y, its horizontal projection is the adjacent side A cos θ; the vertical projection is A sin θ.'
    ),
    (
      'What happens at 90°?',
      'cos 90° = 0, so the vector points entirely along +y.'
    ),
    [
      ('East →', 'x = 3 m'),
      ('North ↑', 'y = 4 m'),
      ('Result ↗', '√(9 + 16) = 5 m')
    ],
    (
      'Combine before measuring',
      'Add all x values, then all y values. West and south count negative on east/north axes. For nonzero x, tan⁻¹(|y/x|) gives the acute reference angle; use signs to name the quadrant.'
    ),
    (
      'Which quadrant contains (−2, 5)?',
      'Northwest: westward x and northward y.'
    ),
    [('Components', '(A cos θ, A sin θ)'), ('Length', '√(x² + y²)')],
    'Travel 9 m east, 3 m west and 8 m north. Find the resultant.',
    [
      'Net x = 9 − 3 = 6 m; y = 8 m.',
      'Length = √(36 + 64) = 10 m.',
      'tan⁻¹(8/6) ≈ 53°. Both signs are positive.'
    ],
    '10 m, about 53° north of east.',
    [
      'Keep the perpendicular legs separate.',
      'Add their squares and take the square root.'
    ],
    _n('Length of a vector with components −5 and 12 m?', 13, 'm',
        '√(25 + 144) = 13.'),
    (
      'Always use cosine for east.',
      'Cosine gives the projection along the axis from which the angle is measured.'
    ),
    'Resolve, add on each axis, then use the right triangle and the signs to recover the resultant.',
    practice: [
      _n('East component of 10 N at 60° north of east?', 5, 'N',
          '10 cos 60° = 5.'),
      _n('North component of 8 m at 30° north of east?', 4, 'm',
          '8 sin 30° = 4.'),
      _q('Which carries direction?', 'Velocity', 'Time', 'Mass',
          'Velocity includes the direction of motion.')
    ],
    mastery: [
      _n('Add x components +7 and −11 m.', -4, 'm',
          'West exceeds east by 4 m.'),
      _n('Magnitude of (8, −15) N?', 17, 'N', '√(64 + 225) = 17.'),
      _q('Direction of (−1, −1)?', 'Southwest', 'Southeast', 'Northwest',
          'Both components are negative.'),
      _n('North component of 20 m at 60° east of north?', 10, 'm',
          'The angle starts at north: 20 cos 60°.'),
      _q('Equal positive x and y give what angle from east?', '45°', '30°',
          '90°', 'The legs of the triangle are equal.')
    ],
    daily: [
      _q('A 5 N force points west. Which cancels it?', '5 N east', '5 N north',
          '10 N west', 'The sum must vanish on both axes.'),
      _q('A boat travels 12 km south and 5 km east. Straight distance?',
          '13 km', '17 km', '7 km', 'The legs are perpendicular: √169.')
    ],
    speed: [
      _q('East positive: westward x sign?', 'Negative', 'Positive', 'Zero',
          'West opposes +x.'),
      _q('Vertical component of a horizontal pull?', 'Zero', 'Full pull',
          'Half', 'It has no vertical projection.'),
      _q('Scalar quantity?', 'Speed', 'Force', 'Displacement',
          'Speed has no direction.')
    ]);

final _fall = _topic(
    '1.motion.fall',
    'Free Fall & Vertical Tosses',
    'A tossed ball pauses at the highest point.',
    _q('What happens to its acceleration there?', 'Still downward', 'Zero',
        'Turns upward', 'Gravity continues through the turn.'),
    ('Choose a sign for gravity.', 'Predict height and velocity without drag.'),
    (
      'One constant acceleration',
      'Near Earth, free fall means only gravity acts. Use g ≈ 9.8 m/s², rounded here to 10. With up positive, each second subtracts 10 m/s from vertical velocity, even during ascent.'
    ),
    (
      'Does mass enter this change?',
      'No. In a vacuum all objects here have the same acceleration.'
    ),
    [
      ('Release', 'v = +10 m/s'),
      ('1 s • top', 'v = 0'),
      ('2 s • return', 'v = −10 m/s')
    ],
    (
      'Height is accumulated motion',
      'Displacement equals average velocity times time for constant acceleration. Substituting the final velocity gives Δy = ut − gt²/2. A drop starts with u = 0; a toss does not.'
    ),
    (
      'Why does a drop cover more each second?',
      'Downward speed keeps increasing.'
    ),
    [('Velocity', 'v = u − gt'), ('Height change', 'Δy = ut − gt²/2')],
    'A ball leaves a hand at +20 m/s. Find its rise with g = 10 m/s².',
    [
      'At the top v = 0.',
      'Solve 0 = 20 − 10t for t = 2 s.',
      'Δy = 20(2) − 5(2²).'
    ],
    '20 m above the hand.',
    [
      'The drop starts at rest.',
      'Use half of g times time squared for distance.'
    ],
    _n('Drop distance in 3 s at g = 10 m/s²?', 45, 'm', 'Starting from rest, the average speed is half the final speed.\nDistance = ½gt² = ½ × 10 m/s² × (3 s)² = 45 m.'),
    (
      'Zero velocity means zero force.',
      'At the apex the ball still has weight and downward acceleration.'
    ),
    'Gravity changes velocity steadily. Height depends on both the launch velocity and the square of time.',
    practice: [
      _n('Dropped from rest for 2 s, g = 10 m/s². Speed?', 20, 'm/s',
          'gt = 20.'),
      _n('Toss at +15 m/s; g = 10 m/s². Time to peak?', 1.5, 's',
          'At the peak the upward velocity reaches zero. Gravity removes 10 m/s each second.\nTime = 15 m/s / (10 m/s²) = 1.5 s.'),
      _q('Up positive: sign of gravity during descent?', 'Negative', 'Positive',
          'Zero', 'Gravity points down throughout.')
    ],
    mastery: [
      _n('Up positive, u = 12 m/s, g = 10 m/s². Velocity after 2 s?', -8, 'm/s',
          'Up is positive, so gravity subtracts from velocity.\n12 m/s − 10 m/s² × 2 s = −8 m/s. The object is descending.'),
      _n('Drop 80 m from rest at g = 10 m/s². Fall time?', 4, 's',
          '80 = 5t² gives t² = 16.'),
      _n('Rise in first second from +18 m/s at g = 10 m/s²?', 13, 'm',
          'Gravity reduces the rise below what constant velocity would give.\n18 m/s × 1 s − ½ × 10 m/s² × (1 s)² = 13 m.'),
      _q('At launch height again, ignoring drag, speed is…', 'Launch speed',
          'Zero', 'Double', 'Upward speed lost is regained downward.'),
      _q('Which falls faster from rest in vacuum?', 'Neither', 'Heavy rock',
          'Light leaf', 'Both accelerate equally.')
    ],
    daily: [
      _q('Triple free-fall time from rest. Distance factor?', '9', '3', '6',
          'Distance scales as t².'),
      _q(
          'A vertical toss takes 2 s to peak. Time back to launch height without drag?',
          '4 s total',
          '2 s total',
          '6 s total',
          'The descent mirrors the ascent.')
    ],
    speed: [
      _q('Velocity at a vertical toss apex?', 'Zero', 'g', 'Maximum',
          'Motion reverses there.'),
      _q('Initial speed when simply released?', '0 m/s', '1 m/s', '9.8 m/s',
          'A drop starts at rest.'),
      _q('Free-fall force without air?', 'Weight', 'Friction', 'Tension',
          'Only gravity acts.')
    ]);

final _ball = _topic(
    '1.motion.ball',
    'Two-Dimensional Ball Motion',
    'A ball rolls horizontally off a table just as another drops from the edge.',
    _q(
        'Without air, which lands first on a level floor?',
        'They tie',
        'Rolling ball',
        'Dropped ball',
        'Both start with zero vertical velocity at the same height.'),
    (
      'Separate horizontal and vertical motion.',
      'Use a shared time to find range.'
    ),
    (
      'Two directions, one clock',
      'Ignore air and take up positive. Gravity changes only vertical velocity. Horizontal speed stays constant, so equal times give equal horizontal steps while the vertical drops grow.'
    ),
    (
      'What shape does the path trace?',
      'A parabola: x grows with time and the drop with time squared.'
    ),
    [
      ('0 s', 'x = 0, drop = 0'),
      ('1 s', 'x = 4 m, drop = 5 m'),
      ('2 s', 'x = 8 m, drop = 20 m')
    ],
    (
      'A ball kicked upward',
      'For launch angle θ above horizontal, use u cos θ across and u sin θ up. At the peak only the vertical component vanishes. For a return to launch height, flight lasts twice the time to peak.'
    ),
    (
      'Time to peak for 10 m/s upward at g = 10 m/s²?',
      '1 s, regardless of horizontal speed.'
    ),
    [('Across', 'Δx = uₓt'), ('Up', 'Δy = uᵧt − gt²/2')],
    'A ball rolls at 3 m/s off a 1.25 m table. Use g = 10 m/s² and ignore drag.',
    [
      'Vertical start is zero.',
      '1.25 = 5t² gives t = 0.5 s.',
      'Across: 3 × 0.5 = 1.5.'
    ],
    'It lands 1.5 m from the edge horizontally.',
    [
      'Compute flight time from the drop first.',
      'Multiply that time by horizontal speed.'
    ],
    _n('Horizontal launch at 6 m/s from 20 m, g = 10 m/s², no drag. Range?', 12,
        'm', '20 = 5t² gives 2 s, then 6 × 2.'),
    (
      'Set total speed to zero at the peak.',
      'Keep horizontal velocity unchanged in the absence of drag.'
    ),
    'Solve each axis with its own acceleration and connect the answers through elapsed time.',
    practice: [
      _n('Horizontal velocity 7 m/s for 3 s. Range?', 21, 'm', 'Horizontal speed stays constant, so multiply by flight time.\n7 m/s × 3 s = 21 m horizontally.'),
      _q('Acceleration at a ball’s peak without drag?', 'Down', 'Forward',
          'None', 'Gravity acts vertically.'),
      _n('Launch at 20 m/s, 30° above level. Upward component?', 10, 'm/s',
          '20 sin 30° = 10.')
    ],
    mastery: [
      _n('Launch upward component 15 m/s, g = 10 m/s², no drag. Time back to same height?',
          3, 's', 'Twice 15/10.'),
      _n('Across 24 m in 4 s at constant horizontal speed. Find it.', 6, 'm/s',
          'Divide the horizontal distance by elapsed time.\n24 m / 4 s = 6 m/s.'),
      _n('Horizontal launch: drop after 2 s at g = 9.8 m/s²?', 19.6, 'm',
          'The initial vertical speed is zero. Horizontal motion does not slow the fall.\nDrop = ½ × 9.8 m/s² × (2 s)² = 19.6 m.'),
      _q('Double horizontal launch speed from same height without air. Range?',
          'Doubles', 'Same', 'Quadruples', 'Time is unchanged.'),
      _q('Which component changes sign over the peak?', 'Vertical velocity',
          'Horizontal velocity', 'Gravity', 'The ball begins descending.')
    ],
    daily: [
      _q('A ball has velocity (4, 3) m/s. Speed?', '5 m/s', '7 m/s', '1 m/s',
          'Use √(16 + 9).'),
      _q('A kick gets a larger upward component but same forward speed. Same-level range without drag?',
          'Longer', 'Shorter', 'Same', 'The ball spends longer moving forward.')
    ],
    speed: [
      _q('Horizontal acceleration in ideal ball flight?', 'Zero', 'g', '2g',
          'No horizontal force acts.'),
      _q('Ball flight with gravity only traces a…', 'Parabola', 'Circle',
          'Square', 'Height varies quadratically with time.'),
      _q('Across at 5 m/s for 2 s?', '10 m', '2.5 m', '7 m',
          'Distance = speed × time.')
    ]);

final _circle = _topic(
    '1.motion.circle',
    'Uniform Circular Motion',
    'A carousel keeps a steady pace, yet riders feel the seat pushing them sideways.',
    _q('Is velocity constant?', 'No', 'Yes', 'Only on large circles',
        'Direction changes even at steady speed.'),
    (
      'Identify tangent velocity and inward acceleration.',
      'Calculate period, speed and centripetal acceleration.'
    ),
    (
      'Turning the velocity',
      'Velocity points along the tangent. Comparing nearby velocity arrows reveals a change toward the centre. The required inward acceleration is v²/r, supplied by real interactions such as friction.'
    ),
    (
      'What if the inward interaction disappears?',
      'The rider would continue along the tangent if no other net force acts.'
    ),
    [
      ('Top of circle', 'Velocity →, acceleration ↓'),
      ('Right edge', 'Velocity ↓, acceleration ←'),
      ('Bottom', 'Velocity ←, acceleration ↑')
    ],
    (
      'Time a lap',
      'Period T is seconds per revolution. Divide circumference 2πr by T for speed. Angular speed ω measures radians per second; every lap sweeps 2π radians.'
    ),
    (
      'How does speed vary with radius on one rigid disk?',
      'The outer edge travels farther in the same time, so v grows with r.'
    ),
    [('Speed', 'v = 2πr/T = ωr'), ('Inward acceleration', 'a = v²/r')],
    'A toy train covers a 2 m radius circle in π s. Find inward acceleration.',
    [
      'Circumference = 4π m.',
      'Speed = 4π/π = 4 m/s.',
      'Square speed and divide by 2 m.'
    ],
    '8 m/s² inward.',
    ['Square the speed, not the radius.', 'Divide by the bend radius.'],
    _n('At 6 m/s around a 3 m radius bend, inward acceleration?', 12, 'm/s²',
        'Turning requires inward acceleration v²/r.\n(6 m/s)² / 3 m = 12 m/s² toward the centre.'),
    (
      'Add a separate centripetal force to friction.',
      'Centripetal describes the inward net force, which friction itself can supply.'
    ),
    'Velocity follows the tangent. Inward acceleration changes direction without changing speed.',
    practice: [
      _n('4 laps in 20 s. Period?', 5, 's', 'The period is time per lap.\n20 s / 4 = 5 s per lap.'),
      _n('Angular speed 3 rad/s at radius 2 m. Speed?', 6, 'm/s', 'ωr = 6.'),
      _q('At the leftmost point acceleration points…', 'Right', 'Left', 'Up',
          'Right points to the centre.')
    ],
    mastery: [
      _n('Speed 10 m/s, radius 25 m. Inward acceleration?', 4, 'm/s²',
          'Use the square of speed because the direction changes faster on a faster lap.\nInward acceleration = (10 m/s)² / 25 m = 4 m/s².'),
      _n('Speed 8 m/s and inward acceleration 2 m/s². Radius?', 32, 'm',
          'Rearrange a = v²/r to isolate the radius.\nr = (8 m/s)² / (2 m/s²) = 32 m.'),
      _q('Double speed at fixed radius. Acceleration factor?', '4', '2', '1',
          'Speed is squared.'),
      _q('Double radius at fixed speed. Acceleration?', 'Halves', 'Doubles',
          'Same', 'Radius is in the denominator.'),
      _n('A point 0.5 m from the axis moves at 4 m/s. Angular speed?', 8,
          'rad/s', 'Arc length equals radius times angle, so divide tangential speed by radius.\n4 m/s / 0.5 m = 8 rad/s.')
    ],
    daily: [
      _q('A disk turns once each second. Angular speed?', '2π rad/s', 'π rad/s',
          '1 rad/s', 'One turn is 2π radians.'),
      _q(
          'Two seats on one carousel share what?',
          'Period',
          'Linear speed at unequal radii',
          'Travel distance per lap',
          'Both finish each rotation together.')
    ],
    speed: [
      _q('Direction of centripetal acceleration?', 'Inward', 'Tangent',
          'Outward', 'It bends the path inward.'),
      _q('One lap takes 3 s. Period?', '3 s', '⅓ s', '6 s',
          'Period measures one cycle.'),
      _q('Uniform circular speed is…', 'Constant', 'Zero', 'Increasing',
          'Uniform means equal distances in equal times.')
    ]);

final _relative = _topic(
    '1.motion.relative',
    'Relative Velocity & Reference Frames',
    'A passenger walks toward the back of a moving bus but still passes shops going forward.',
    _q('Can both directions be correct?', 'Yes', 'Never', 'Only at rest',
        'The bus and road are different reference frames.'),
    (
      'Label the observer of a velocity.',
      'Combine motion in one or two dimensions.'
    ),
    (
      'Name the frame',
      'At ordinary speeds, add velocity relative to a carrier to the carrier velocity relative to ground. To switch from ground to a moving observer, subtract the observer velocity. Choose one positive direction.'
    ),
    (
      'Two buses move together at 8 m/s east. Relative velocity?',
      '8 − 8 = 0 m/s.'
    ),
    [
      ('Bus → road', '+10 m/s'),
      ('Walker → bus', '−2 m/s'),
      ('Walker → road', '+8 m/s')
    ],
    (
      'Cross a stream',
      'A swimmer aiming north relative to the water also drifts east with the current. Only the north component carries the swimmer across. Multiply crossing time by current speed to find drift.'
    ),
    (
      'When can a swimmer cross due north despite an eastward current?',
      'Swimming speed through water must exceed current speed. Match the current with the westward component and keep a northward component.'
    ),
    [
      ('Moving observer', 'v(A/B) = v(A/G) − v(B/G)'),
      ('Drift', 'd = v(current)t')
    ],
    'Swim north at 3 m/s through water flowing east at 4 m/s. The river is 30 m wide.',
    [
      'Crossing time = 30/3 = 10 s.',
      'Drift = 4 × 10 = 40 m.',
      'Ground speed = √(3² + 4²).'
    ],
    '5 m/s relative to land; finish 40 m downstream.',
    [
      'Use east as positive for both velocities.',
      'Subtract the bicycle velocity from the bus velocity.'
    ],
    _n('Bus east at 12 m/s, bicycle east at 5 m/s. Bus speed relative to bicycle?',
        7, 'm/s', 'Subtract the speed of the observer travelling in the same direction.\n12 m/s − 5 m/s = 7 m/s east relative to the bicycle.'),
    (
      'Use total ground speed for crossing time.',
      'Divide width by the velocity component perpendicular to the banks.'
    ),
    'State the frame, combine signed velocities along each axis and use the component that spans the distance.',
    practice: [
      _n('Walk forward at 1 m/s on a walkway moving forward at 2 m/s. Ground speed?',
          3, 'm/s', 'The motions add.'),
      _n('A 2 m/s current acts for 6 s. Drift?', 12, 'm', 'The current carries the object downstream throughout the crossing.\n2 m/s × 6 s = 12 m downstream.'),
      _q(
          'A seated rider is stationary relative to…',
          'The seat',
          'The road while moving',
          'A passing tree',
          'Rider and seat share a velocity.')
    ],
    mastery: [
      _n('East positive: A at +3 m/s, B at +9 m/s. A relative to B?', -6, 'm/s',
          'Use B as the moving reference, so subtract its velocity from that of A.\n3 m/s − 9 m/s = −6 m/s. A moves west relative to B.'),
      _n('Cyclists approach at 4 and 7 m/s. Closing speed?', 11, 'm/s',
          'Subtract opposite signed velocities.'),
      _n('A boat moves 6 m/s north through water flowing 8 m/s east. Ground speed?',
          10, 'm/s', '√(36 + 64) = 10.'),
      _n('Stream width 60 m, across component 4 m/s. Time?', 15, 's',
          'Only the component across the stream covers its width.\n60 m / (4 m/s) = 15 s.'),
      _q('To land opposite in a westward current, aim partly…', 'East', 'West',
          'Straight across', 'An east component cancels the current.')
    ],
    daily: [
      _q('A train moves east at 15 m/s. Walk west aboard at 2 m/s. Ground velocity?',
          '13 m/s east', '17 m/s east', '2 m/s west', '15 + (−2) = 13.'),
      _q('Current doubles with fixed across velocity and width. Drift?',
          'Doubles', 'Halves', 'Unchanged', 'Crossing time is unchanged.')
    ],
    speed: [
      _q('Same velocity means relative speed…', 'Zero', 'Doubled', 'Infinite',
          'Subtract equal vectors.'),
      _q('Swap observer and object. Relative velocity…', 'Reverses', 'Doubles',
          'Vanishes', 'B − A is the negative of A − B.'),
      _q('Drift in 3 s at 1 m/s?', '3 m', '⅓ m', '4 m',
          'Multiply current by time.')
    ]);

final _newton = _topic(
    '1.forces.newton',
    'Newton’s Laws, Friction & Inclines',
    'A book stays on a tilted desk even though gravity pulls it downhill.',
    _q('What balances the downhill pull?', 'Static friction', 'Normal force',
        'More weight', 'Static friction opposes impending slip.'),
    ('Draw forces on one body.', 'Find acceleration along an incline.'),
    (
      'Isolate the book',
      'No net force means constant velocity, including rest. Otherwise acceleration points along the net force. Each interaction gives equal opposite forces on different bodies: the book pushes the desk as the desk pushes the book.'
    ),
    (
      'Do those two forces cancel on the book?',
      'No. Only the desk’s push acts on the book.'
    ),
    [
      ('Weight ↓', 'mg'),
      ('Into slope', 'mg cos θ'),
      ('Down slope', 'mg sin θ')
    ],
    (
      'Rotate the axes',
      'For a slope at θ above level, with no other perpendicular push or acceleration, N = mg cos θ. Static friction adjusts up to μₛN. Sliding friction has magnitude μₖN and opposes relative sliding.'
    ),
    ('What happens at θ = 0?', 'N = mg and the downhill component vanishes.'),
    [('Net force', 'ΣF = ma'), ('Sliding friction', 'f = μₖN')],
    'A 2 kg block slides down a 30° ramp against 4 N friction. Use g = 10 m/s².',
    [
      'Downhill weight = 20 sin 30° = 10 N.',
      'Net downhill = 10 − 4 = 6 N.',
      'Divide by 2 kg.'
    ],
    '3 m/s² downhill.',
    ['Subtract the opposing force.', 'Divide the net force by mass.'],
    _n('Pull a 4 kg cart with 18 N against 6 N. Acceleration?', 3, 'm/s²',
        'Subtract the opposing force first: 18 N − 6 N = 12 N forward.\nDivide net force by mass: 12 N / 4 kg = 3 m/s² forward.'),
    (
      'Static friction always equals μₛN.',
      'Use only the balancing amount up to the static limit.'
    ),
    'Choose one body, project its forces and divide their signed sum by its mass.',
    practice: [
      _n('Net force on 3 kg accelerating at 5 m/s²?', 15, 'N', 'Net force produces acceleration, so use F = ma.\n3 kg × 5 m/s² = 15 N in the direction of acceleration.'),
      _n('Sliding friction for μₖ = 0.2 and N = 30 N?', 6, 'N',
          'Sliding friction has magnitude μₖ times the normal force.\n0.2 × 30 N = 6 N opposing sliding.'),
      _q('Constant velocity implies…', 'Zero net force', 'Zero mass',
          'No forces at all', 'Acceleration vanishes.')
    ],
    mastery: [
      _n('Weight 50 N on 30° slope. Downhill component?', 25, 'N',
          '50 sin 30° = 25.'),
      _n('Net 24 N acts on 8 kg. Acceleration?', 3, 'm/s²', 'The force is already the net force. Divide by mass.\n24 N / 8 kg = 3 m/s².'),
      _n('A stationary crate resists a 7 N horizontal push. Static limit 12 N. Friction magnitude?',
          7, 'N', 'Only 7 N is needed.'),
      _q('Direction of normal contact force?', 'Perpendicular to surface',
          'Always up', 'Along slope', 'Normal means perpendicular.'),
      _q(
          'Partner of Earth pulling a book?',
          'Book pulling Earth',
          'Desk pushing book',
          'Book pushing desk',
          'Reverse the same interaction.')
    ],
    daily: [
      _q('Double mass with fixed net force. Acceleration?', 'Halves', 'Doubles',
          'Same', 'a = F/m.'),
      _q('Increase slope angle from 10° to 40°. Downhill weight component?',
          'Grows', 'Shrinks', 'Unchanged', 'Sine increases in this interval.')
    ],
    speed: [
      _q('Unit of force?', 'N', 'J', 'W', 'A newton is kg m/s².'),
      _q('Friction during sliding?', 'Kinetic', 'Static', 'Buoyant',
          'Surfaces move relatively.'),
      _q('Net 8 N on 2 kg gives…', '4 m/s²', '16 m/s²', '6 m/s²',
          'Divide force by mass.')
    ]);

final _energy = _topic(
    '1.forces.energy',
    'Work, Energy & Power',
    'Two students lift identical bags to the same shelf at different rates.',
    _q(
        'Who delivers more average lifting power?',
        'Faster student',
        'Slower student',
        'They tie',
        'The same energy is transferred in less time.'),
    (
      'Relate net work to kinetic energy.',
      'Track gravitational energy and power.'
    ),
    (
      'Project the force',
      'A constant force does work through its component along displacement. A perpendicular force does none. Opposing friction does negative work. Net work changes kinetic energy K = mv²/2.'
    ),
    (
      'Work by a vertical support during level motion?',
      'Zero because the angle is 90°.'
    ),
    [('Start', 'K = 5 J'), ('Net work', '+12 J'), ('Finish', 'K = 17 J')],
    (
      'Account for energy',
      'Raising a mass by h near Earth adds mgh to gravitational potential energy. Without losses, K + U stays constant. Friction transfers mechanical energy to thermal energy. Average power measures work per second.'
    ),
    ('Unit of one joule per second?', 'One watt.'),
    [
      ('Work', 'W = Fd cos θ = ΔK for net work'),
      ('Gravity', 'ΔU = mgΔh'),
      ('Power', 'P = W/t')
    ],
    'Lift 3 kg through 2 m at steady speed in 4 s. Take g = 10 m/s².',
    [
      'Lift force balances weight: 30 N.',
      'Work = 30 × 2 = 60 J.',
      'Power = 60/4.'
    ],
    '15 W average.',
    ['Find work along the displacement.', 'Divide by elapsed seconds.'],
    _n('Push with 20 N along 6 m in 3 s. Average push power?', 40, 'W',
        '120 J in 3 s.'),
    (
      'Double speed doubles kinetic energy.',
      'Square speed: doubling it quadruples kinetic energy.'
    ),
    'Net work changes motion energy. Height stores energy; power measures transfer rate.',
    practice: [
      _n('Kinetic energy of 2 kg at 3 m/s?', 9, 'J', '½ × 2 × 9 = 9.'),
      _n('Work of 5 N friction opposing 4 m motion?', -20, 'J',
          'Force opposes displacement.'),
      _n('Power for 100 J in 5 s?', 20, 'W', 'Power measures energy transferred per second.\n100 J / 5 s = 20 W.')
    ],
    mastery: [
      _n('10 N at 60° to 4 m displacement. Work?', 20, 'J', '40 cos 60° = 20.'),
      _n('Initial K = 30 J; net work = −8 J. Final K?', 22, 'J',
          'Net work equals the change in kinetic energy. Negative work removes energy.\n30 J + (−8 J) = 22 J left.'),
      _n('Gain in U for 5 kg raised 3 m at g = 10 m/s²?', 150, 'J',
          'The increase in gravitational energy equals weight times vertical rise.\n5 kg × 10 m/s² × 3 m = 150 J gained.'),
      _q('Lossless descent converts gravitational energy to…', 'Kinetic energy',
          'Mass only', 'Nothing', 'Mechanical energy is conserved.'),
      _n('Energy delivered at 12 W for 4 s?', 48, 'J', '12 joules each second.')
    ],
    daily: [
      _q('A force triples at fixed displacement and angle 0°. Work?', 'Triples',
          'Unchanged', 'Ninefold', 'Work scales with force.'),
      _q('Same work in twice the time. Power?', 'Halves', 'Doubles', 'Same',
          'Time divides work.')
    ],
    speed: [
      _q('Unit of work?', 'J', 'N', 'Pa', 'One joule is one newton metre.'),
      _q('Work at zero displacement?', 'Zero', 'Maximum', 'Negative',
          'Distance factor is zero.'),
      _q('Power unit?', 'W', 'J', 'kg', 'Watts count joules per second.')
    ]);

final _momentum = _topic(
    '1.forces.momentum',
    'Center of Mass, Impulse & Collisions',
    'Two toy carts stick together on a level track.',
    _q(
        'Without external impulse, what survives the impact?',
        'Total momentum',
        'Each speed',
        'Kinetic energy necessarily',
        'Internal impulses cancel for the pair.'),
    (
      'Find a mass-weighted centre.',
      'Apply impulse and momentum conservation.'
    ),
    (
      'Balance the system',
      'Multiply each position by its mass, sum and divide by total mass. The center of mass lies nearer the heavier cart. Its velocity is total momentum divided by total mass.'
    ),
    ('Two equal carts at 0 and 6 m: center?', '3 m, the midpoint.'),
    [('1 kg', 'x = 0 m'), ('Center', 'x = 4 m'), ('2 kg', 'x = 6 m')],
    (
      'Follow the impulse',
      'Momentum p = mv includes direction. Average net force times duration gives impulse, the change in momentum. With negligible external impulse total momentum stays fixed. Elastic collisions also conserve kinetic energy; sticking collisions generally do not.'
    ),
    (
      'Why extend the time when catching a ball?',
      'The same momentum change needs less average force.'
    ),
    [
      ('Center', 'x = Σ(mx)/Σm'),
      ('Impulse', 'Favg Δt = Δp'),
      ('Momentum', 'p = mv')
    ],
    'A 2 kg cart at +3 m/s sticks to a stationary 1 kg cart. Ignore external impulse.',
    [
      'Initial momentum = 2(3) + 1(0) = 6 kg m/s.',
      'Final mass = 3 kg.',
      'Set 3v = 6.'
    ],
    'Shared velocity +2 m/s.',
    ['Keep the negative momentum.', 'Divide total momentum by combined mass.'],
    _n('Two 1 kg carts at +6 and −2 m/s stick on an isolated track. Velocity?',
        2, 'm/s', 'With no external impulse, add signed momenta: 6 − 2 = 4 kg m/s.\nThe carts stick, so divide by their combined mass: 4 kg m/s / 2 kg = +2 m/s.'),
    (
      'Conserve each cart’s momentum.',
      'Use the pair as the system so internal impulses cancel.'
    ),
    'Weight positions by mass. Sum signed momenta and account for any external impulse.',
    practice: [
      _n('Momentum of 3 kg at −4 m/s?', -12, 'kg m/s', 'Momentum points along velocity. Keep the negative sign.\n3 kg × (−4 m/s) = −12 kg m/s.'),
      _n('Impulse from 6 N for 0.5 s?', 3, 'N s', 'Impulse is the force multiplied by the time it acts.\n6 N × 0.5 s = 3 N s.'),
      _q('Sticking collision type?', 'Perfectly inelastic', 'Elastic',
          'No interaction', 'Objects leave with one velocity.')
    ],
    mastery: [
      _n('1 kg at 0 m and 3 kg at 8 m. Center position?', 6, 'm', 'Weight each position by its mass, then divide by total mass.\n(1 kg × 0 m + 3 kg × 8 m) / 4 kg = 6 m, closer to the heavier mass.'),
      _n('Momentum changes from −3 to +5 kg m/s. Impulse?', 8, 'N s',
          'Impulse is final momentum minus initial momentum. Reversing direction adds to the change.\n5 − (−3) = 8 kg m/s, equivalent to 8 N s.'),
      _n('Impulse 12 N s over 3 s. Average force?', 4, 'N', 'Average force delivers the same impulse over the same time.\n12 N s / 3 s = 4 N.'),
      _n('A 1 kg cart at 8 m/s sticks to 3 kg at rest without external impulse. Speed?',
          2, 'm/s', 'The stationary cart adds mass but no initial momentum. Total momentum stays 8 kg m/s.\nAfter sticking, speed = 8 kg m/s / (1 + 3) kg = 2 m/s.'),
      _q(
          'What else is conserved in an isolated elastic collision besides momentum?',
          'Kinetic energy',
          'Each velocity',
          'Each momentum',
          'Elastic means no net loss of kinetic energy.')
    ],
    daily: [
      _q('Equal opposite momenta stick together. Final speed if isolated?',
          'Zero', 'Double', 'Original speed', 'Total momentum is zero.'),
      _q('Same impulse in half the time. Average force magnitude?', 'Doubles',
          'Halves', 'Same', 'Force is impulse divided by time.')
    ],
    speed: [
      _q('Momentum unit?', 'kg m/s', 'kg m', 'W', 'Multiply mass by velocity.'),
      _q('Impulse measures change in…', 'Momentum', 'Mass', 'Position',
          'Impulse integrates net force.'),
      _q('Center of equal masses at 2 and 8 m?', '5 m', '6 m', '10 m',
          'Take their midpoint.')
    ]);

final _rotation = _topic(
    '1.forces.rotation',
    'Rotation, Torque & Angular Momentum',
    'A door turns more easily when pushed near the handle.',
    _q('Where does an equal sideways push give least torque?', 'At the hinge',
        'At the handle', 'Halfway out', 'The lever arm vanishes at the axis.'),
    ('Calculate turning effects.', 'Predict spin when mass moves inward.'),
    (
      'Turn about an axis',
      'Torque equals force times perpendicular distance from the axis to its line of action. Choose counterclockwise positive and subtract clockwise torques. For a rigid body about a fixed axis, net torque equals rotational inertia I times angular acceleration α.'
    ),
    (
      'Which push maximizes torque at fixed radius?',
      'A perpendicular push, since sin 90° = 1.'
    ),
    [
      ('Hinge', 'r = 0: τ = 0'),
      ('Midpoint', '5 N × 0.4 m = 2 N m'),
      ('Handle', '5 N × 0.8 m = 4 N m')
    ],
    (
      'Conserve spin',
      'For point masses I = Σmr², with r measured from the axis. Along a fixed spin axis angular momentum is Iω. Without external torque it stays constant, so pulling mass inward increases angular speed.'
    ),
    (
      'Double one point mass’s radius. Its inertia factor?',
      'Four, because radius is squared.'
    ),
    [('Torque', 'τ = rF sin θ'), ('Dynamics', 'Στ = Iα'), ('Spin', 'L = Iω')],
    'A skater spins at 2 rad/s with I = 6 kg m² and reduces I to 3 kg m² without external torque.',
    [
      'Initial L = 6 × 2 = 12 kg m²/s.',
      'Final L must also be 12.',
      'Solve 3ω = 12.'
    ],
    '4 rad/s.',
    ['Use the perpendicular lever arm.', 'Multiply force by arm length.'],
    _n('Torque magnitude of 12 N perpendicular to a 0.5 m arm?', 6, 'N m',
        'The force is perpendicular, so the entire arm contributes to turning.\n12 N × 0.5 m = 6 N m.'),
    (
      'Any force causes rotation.',
      'Check whether its line passes through the pivot; then torque is zero.'
    ),
    'Torque changes angular momentum. With no external torque, changing inertia changes spin rate inversely.',
    practice: [
      _n('Point mass 2 kg at 3 m. Inertia?', 18, 'kg m²', '2 × 3² = 18.'),
      _n('I = 4 kg m², ω = 5 rad/s. Angular momentum?', 20, 'kg m²/s',
          'For rotation about the fixed axis, multiply moment of inertia by angular speed.\n4 kg m² × 5 rad/s = 20 kg m²/s.'),
      _q('Force along a door toward the hinge. Torque?', 'Zero', 'Maximum',
          'Always negative', 'The force line crosses the hinge.')
    ],
    mastery: [
      _n('10 N at 30° to a 2 m arm. Torque magnitude?', 10, 'N m',
          '20 sin 30° = 10.'),
      _n('Counterclockwise +8 N m and clockwise 3 N m. Net torque?', 5, 'N m',
          'Opposite turns have opposite signs. Count counterclockwise as positive.\n8 N m − 3 N m = 5 N m counterclockwise.'),
      _n('Net torque 9 N m, I = 3 kg m². Angular acceleration?', 3, 'rad/s²',
          'Divide net torque by moment of inertia, the resistance to angular acceleration.\n9 N m / (3 kg m²) = 3 rad/s².'),
      _q('Double I at constant L. Spin rate?', 'Halves', 'Doubles', 'Same',
          'ω = L/I.'),
      _q('Move mass closer to the axis. Inertia?', 'Decreases', 'Increases',
          'Unchanged', 'Its radius squared shrinks.')
    ],
    daily: [
      _q('Balance 6 N at 2 m with a perpendicular force 3 m opposite. Force?',
          '4 N', '9 N', '12 N', 'Equal torques require 12/3 N.'),
      _q(
          'A spinning stool has negligible external torque. Conserved quantity?',
          'Angular momentum',
          'Angular speed in all poses',
          'Radius',
          'Only external torque changes total spin momentum.')
    ],
    speed: [
      _q('Torque unit?', 'N m', 'N/s', 'kg', 'Force times lever arm.'),
      _q('Fixed I and zero net torque give α = …', '0', '1', 'I',
          'Iα vanishes.'),
      _q('One rotation in radians?', '2π', 'π', 'π/2', 'A circle spans 360°.')
    ]);

final _oscillation = _topic(
    '1.forces.oscillation',
    'Simple Harmonic Oscillations',
    'A spring cart races through the middle and pauses at both ends.',
    _q(
        'Where is restoring force greatest in magnitude?',
        'At the ends',
        'At the centre',
        'Everywhere equally',
        'Displacement is largest there.'),
    (
      'Connect spring force to displacement.',
      'Compare periods of springs and pendulums.'
    ),
    (
      'Always toward equilibrium',
      'Simple harmonic motion has acceleration proportional and opposite to displacement. An ideal spring obeys F = −kx. Stretch stores energy kx²/2, exchanged with kinetic energy as the cart passes equilibrium.'
    ),
    (
      'At equilibrium, is the cart at rest?',
      'No, speed is greatest in an undamped cycle.'
    ),
    [
      ('Left end', 'x = −A, force →'),
      ('Centre', 'x = 0, force zero'),
      ('Right end', 'x = +A, force ←')
    ],
    (
      'Time one cycle',
      'Period T is time to repeat both position and direction. Frequency is cycles per second. A heavier cart takes longer on the same spring. A small-angle pendulum depends on length and gravity, not bob mass.'
    ),
    (
      'Quadruple pendulum length with g fixed. Period?',
      'It doubles by the square-root law.'
    ),
    [
      ('Spring', 'T = 2π√(m/k)'),
      ('Small swing', 'T = 2π√(ℓ/g)'),
      ('Frequency', 'f = 1/T')
    ],
    'A 1 kg cart is attached to a 4 N/m spring. Find its period.',
    ['Form m/k = 1/4 s².', 'Take the square root: 0.5 s.', 'Multiply by 2π.'],
    'π s, about 3.14 s.',
    [
      'Find the displacement from equilibrium.',
      'Include the restoring minus sign.'
    ],
    _n('k = 50 N/m and x = +0.2 m. Spring force?', -10, 'N',
        'The spring pulls back toward equilibrium, opposite the displacement.\nF = −kx = −50 N/m × 0.2 m = −10 N.'),
    (
      'Count a trip from left end to right as one cycle.',
      'Return to the starting end for a complete period.'
    ),
    'A restoring force points toward equilibrium. In simple harmonic motion its magnitude is proportional to distance from equilibrium. Frequency is the reciprocal of period.',
    practice: [
      _n('12 cycles in 3 s. Frequency?', 4, 'Hz', 'Frequency counts cycles per second.\n12 cycles / 3 s = 4 Hz.'),
      _n('Frequency 5 Hz. Period?', 0.2, 's', 'Five cycles share one second, so take the reciprocal of frequency.\n1 / (5 Hz) = 0.2 s per cycle.'),
      _q(
          'Energy at maximum ideal spring stretch from equilibrium?',
          'Elastic potential',
          'Kinetic only',
          'Zero total',
          'Speed vanishes there.')
    ],
    mastery: [
      _n('k = 30 N/m, x = −0.1 m. Force?', 3, 'N', 'The restoring force points opposite the negative displacement.\nF = −kx = −30 N/m × (−0.1 m) = +3 N.'),
      _n('20 cycles in 10 s. Period?', 0.5, 's', 'Period is time per cycle, not cycles per second.\n10 s / 20 = 0.5 s.'),
      _q('Quadruple spring stiffness at fixed mass. Period?', 'Halves',
          'Doubles', 'Same', 'T scales as 1/√k.'),
      _q('Double a small pendulum bob’s mass. Period?', 'Same', 'Doubles',
          'Halves', 'Mass cancels.'),
      _n('Energy in a 100 N/m spring stretched 0.2 m?', 2, 'J',
          'Spring force rises from zero, so the average force is half the final force.\nStored energy = ½kx² = ½ × 100 N/m × (0.2 m)² = 2 J.')
    ],
    daily: [
      _q('Ideal oscillator at a turning point. Speed?', 'Zero', 'Maximum',
          'Negative', 'Direction reverses there.'),
      _q('A spring cart mass quadruples. Period factor?', '2', '4', '½',
          'Period scales as √m.')
    ],
    speed: [
      _q('Unit of frequency?', 'Hz', 's', 'm',
          'Hertz counts cycles per second.'),
      _q('Period of 2 s gives…', '0.5 Hz', '2 Hz', '4 Hz',
          'Take the reciprocal.'),
      _q('Restoring force points toward…', 'Equilibrium', 'Nearest end',
          'Motion always', 'It opposes displacement.')
    ]);
