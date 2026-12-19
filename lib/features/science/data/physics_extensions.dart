import '../domain/science_extension.dart';

const physicsExtensions = <String, ScienceExtension>{
  'physics1.tools.measurement': ScienceExtension(
    'Check the accuracy of SI measurements against a reference',
    'A clock for the school weather station',
    'A technician compares the logger with a calibrated clock. Over a true 600 s the logger counts 594 s. It loses 6/600 = 1% of the interval. If this rate holds, a logged 297 s represents 297/0.99 = 300 s. A second comparison over a longer interval can distinguish a rate error from a fixed delay.',
    [('Reference', '600 s'), ('Logger', '594 s')],
    [
      ExamProblem(
          'A timer records 98 s per 100 true seconds. With this steady rate, what true interval gives a reading of 490 s?',
          '500 s',
          '480.2 s',
          '492 s',
          'Divide the displayed interval by 98/100 to recover true time.',
          'Adding two seconds once treats a repeating loss as a fixed offset.',
          feedback: (
            'Multiplying 490 by 0.98 predicts a reading for 490 true seconds. A slow clock means more than 490 seconds elapsed.',
            'The timer loses 2 seconds per 100 seconds. Five blocks of 98 displayed seconds each need a correction.'
          )),
      ExamProblem(
          'A scanner reports 48 mm for a 50 mm strip and 148 mm for a 150 mm strip. Which single error fits both?',
          'A fixed −2 mm offset',
          'A 4% scale loss',
          'A fixed +2 mm offset',
          'Subtract each reference from its reading. Both differences are −2 mm.',
          'A 4% loss would remove 6 mm from the longer strip.',
          feedback: (
            'A scale error triples when the reference length triples. Here the gap stays at 2 mm.',
            'A positive offset would make 50 mm read as 52 mm. The scanner reads below the reference.'
          )),
      ExamProblem(
          'A class times three runs at 4.2, 4.4 and 4.6 s. Using half the range as a simple spread estimate, what should they report?',
          '4.4 ± 0.2 s',
          '4.4 ± 0.4 s',
          '4.2 ± 0.2 s',
          'The mean is 13.2 / 3 = 4.4 s. The range is 4.6 − 4.2 = 0.4 s. Half that range is 0.2 s.',
          'This describes repeatability, not a confidence interval or calibration accuracy.'),
    ],
    investigation: (
      question: 'Do closely grouped readings guarantee accuracy?',
      steps: [
        'Three readings for a calibrated 10.0 s interval are 9.6, 9.7 and 9.8 s. Their mean is 29.1 / 3 = 9.7 s.',
        'Estimate repeatability with half the range: (9.8 − 9.6) / 2 = 0.1 s. Report the mean and this spread as 9.7 ± 0.1 s.',
        'Compare the mean with the reference. The difference is −0.3 s. Repeat the comparison at another interval to investigate possible systematic error.'
      ],
      caution:
          'A narrow spread does not remove a calibration bias. Half-range is a classroom spread estimate, not a guaranteed bound.'
    ),
  ),
  'physics1.tools.vectors': ScienceExtension(
    'Resolve and combine forces in two dimensions',
    'Two cords guide a display',
    'On a top view, mark east and north positive. One cord pulls a model display 8 N east and 3 N north; another pulls 2 N west and 5 N north. Add signed components to get (6, 8) N. The resultant is √(36 + 64) = 10 N toward the northeast. A balancing force must reverse both components.',
    [('East sum', '8 − 2 = 6 N'), ('North sum', '3 + 5 = 8 N')],
    [
      ExamProblem(
          'Two pulls have (east, north) components (7, −4) N and (−2, 6) N. Which third pull balances them?',
          '(−5, −2) N',
          '(5, 2) N',
          '(−9, 10) N',
          'The first two sum to (5, 2) N. Its negative leaves zero on both axes.',
          'Adding the resultant again doubles it instead of cancelling it.'),
      ExamProblem(
          'A floor robot ends 12 m west and 5 m south of its dock. What straight return displacement is needed?',
          '13 m northeastward',
          '17 m northeastward',
          '13 m southwestward',
          'The return points east and north. Its length is √(144 + 25) = 13 m.',
          '17 m is the route along the two edges, not the diagonal.'),
    ],
    prerequisite: 'physics1.tools.measurement',
  ),
  'physics1.motion.journey': ScienceExtension(
    'Compare motion over successive timed intervals',
    'A library trolley changes pace',
    'Mark two equal 12 m sections of an aisle. A trolley covers the first in 6 s and the second in 12 s, both forward. Its speeds are 2 and 1 m/s, but the slower section takes twice as long. The whole-trip average is 24/18 ≈ 1.33 m/s, closer to the slower speed.',
    [('First section', '12 m in 6 s'), ('Second section', '12 m in 12 s')],
    [
      ExamProblem(
          'A walker covers 18 m in 9 s, waits 6 s and walks another 18 m in 15 s. Overall average speed?',
          '1.2 m/s',
          '1.5 m/s',
          '1.6 m/s',
          'The path is 36 m and the full time is 30 s. Divide 36 by 30.',
          'The 24 s moving time omits the wait.'),
      ExamProblem(
          'A robot goes 24 m north in 12 s then 12 m south in 12 s. North is positive. What is its average velocity?',
          '+0.5 m/s',
          '+1.5 m/s',
          '−0.5 m/s',
          'The signed change is 24 − 12 = 12 m in 24 s.',
          'The final leg points south, but the endpoint is still north of the start.'),
    ],
    prerequisite: 'physics1.tools.vectors',
  ),
  'physics1.motion.position': ScienceExtension(
    'Use intersecting position traces to predict a meeting',
    'Two tags on a moving display',
    'Plot time horizontally and position vertically along one rail. Tag A starts at 2 m and moves at +3 m/s. Tag B starts at 14 m and moves at +1 m/s. Each second the gap shrinks by 2 m. The lines cross after 12/2 = 6 s, when both read 20 m. They share a position, not a slope.',
    [('A at 6 s', '2 + 3 × 6 = 20 m'), ('B at 6 s', '14 + 1 × 6 = 20 m')],
    [
      ExamProblem(
          'Two straight position traces start at 4 m and 25 m with respective slopes +5 and +2 m/s. When do they meet?',
          '7 s',
          '3 s',
          '4.2 s',
          'The initial gap is 21 m. It closes at 5 − 2 = 3 m/s.',
          'Adding speeds applies when the objects head toward each other, not here.'),
      ExamProblem(
          'A position trace falls steadily from 18 m at 2 s to 6 m at 8 s. When does it cross a stationary trace at 10 m?',
          '6 s',
          '4 s',
          '5 s',
          'The slope is −12/6 = −2 m/s. Losing 8 m takes 4 s after the 2 s mark.',
          'Elapsed time from the first reading is not the clock reading.'),
    ],
    prerequisite: 'physics1.motion.journey',
  ),
  'physics1.motion.velocity': ScienceExtension(
    'Reconstruct a journey from signed graph areas',
    'Where does the stage curtain stop?',
    'The curtain edge starts at x = 1 m. A controller ramps its velocity linearly from zero to +2 m/s in 3 s, then back to zero in 1 s. The two triangles contribute 3 m and 1 m. Both are above the time axis, so the edge ends at 1 + 4 = 5 m despite the negative final slope.',
    [('Opening ramp', '½ × 3 × 2 = 3 m'), ('Slowing ramp', '½ × 1 × 2 = 1 m')],
    [
      ExamProblem(
          'A panel starts at x = 8 m. Its velocity rises linearly from −3 m/s to zero over 4 s. Final position?',
          '2 m',
          '14 m',
          '−4 m',
          'The triangle below zero contributes −6 m. Add that to 8 m.',
          'A rising velocity line can still describe motion in the negative direction.'),
      ExamProblem(
          'A sensor records +2 m/s for 3 s, then a linear fall from +2 to −2 m/s over 4 s. What total distance is covered?',
          '10 m',
          '6 m',
          '14 m',
          'The rectangle gives 6 m. The ramp has two triangles each 2 s wide and 2 m/s high, adding 4 m of path.',
          'Opposite areas cancel for displacement but not distance.'),
    ],
    prerequisite: 'physics1.motion.position',
  ),
  'physics1.motion.prediction': ScienceExtension(
    'Test a constant-acceleration model using position samples',
    'Check a model train video',
    'Read position every second: 0, 1, 4, 9 m. Successive advances are 1, 3, 5 m. In x = x₀ + ut + ½at², subtracting consecutive advances cancels the constant and linear terms, leaving a(Δt)². The repeated 2 m difference fits a = 2 m/s². More frames can test whether the model holds between samples.',
    [('Advances', '1, 3, 5 m'), ('Second differences', '2, 2 m')],
    [
      ExamProblem(
          'Positions at 0, 2 and 4 s are 3, 9 and 23 m. Assuming uniform acceleration, find it.',
          '2 m/s²',
          '4 m/s²',
          '8 m/s²',
          'Advances are 6 and 14 m. Their difference divided by the squared interval is 8/4 = 2 m/s².',
          'Dividing by time only once leaves units of speed.'),
      ExamProblem(
          'A lift at constant acceleration advances 4 m, then 3 m, then 2 m in successive seconds. Predict its signed advance in the next second.',
          '+1 m',
          '0 m',
          '−1 m',
          'Successive advances decrease by 1 m. Extending that pattern gives 2 − 1 = 1 m.',
          'Negative acceleration does not imply a negative advance immediately.'),
    ],
    prerequisite: 'physics1.motion.velocity',
  ),
  'physics1.motion.fall': ScienceExtension(
    'Apply vertical motion equations over part of a fall',
    'A slow-motion splash',
    'In a video a drop leaves a ledge from rest. With negligible drag and g = 10 m/s², distance below release is 5t² metres for t in seconds. At 0.2 s it has fallen 0.20 m; at 0.4 s it has fallen 0.80 m. Subtract to get 0.60 m during the second interval. It already had speed when that interval began.',
    [('First 0.2 s', '0.20 m'), ('Next 0.2 s', '0.60 m')],
    [
      ExamProblem(
          'A bead falls freely from rest for 0.6 s. With g = 10 m/s², how far does it move between 0.4 and 0.6 s?',
          '1.0 m',
          '0.2 m',
          '1.8 m',
          'Subtract 5(0.4)² from 5(0.6)²: 1.8 − 0.8 = 1.0 m.',
          'The bead does not restart from rest at 0.4 s.'),
      ExamProblem(
          'A fountain drop rises at 6 m/s past a marker. Without drag, how long before it passes that marker downward? Use g = 10 m/s².',
          '1.2 s',
          '0.6 s',
          '1.8 s',
          'At the same height velocity is −6 m/s. A change of −12 m/s at −10 m/s² takes 1.2 s.',
          'Reaching zero velocity marks only the top of the arc.'),
    ],
    prerequisite: 'physics1.motion.prediction',
  ),
  'physics1.motion.ball': ScienceExtension(
    'Check independent horizontal and vertical motion using video',
    'Map a fountain arc',
    'Overlay a square grid on side-view footage. Water leaves a spout horizontally at 2 m/s. Ignoring drag, every 0.1 s it moves 0.20 m across. At g = 10 m/s² the drops below the spout at 0.1 and 0.2 s are 0.05 and 0.20 m. Doubling horizontal travel quadruples the drop because time is squared.',
    [
      ('At 0.1 s', '0.20 m across, 0.05 m down'),
      ('At 0.2 s', '0.40 m across, 0.20 m down')
    ],
    [
      ExamProblem(
          'Water leaves horizontally at 3 m/s. How far below the outlet is it 1.2 m across? Ignore drag and use g = 10 m/s².',
          '0.80 m',
          '0.40 m',
          '1.60 m',
          'Travel takes 1.2/3 = 0.4 s. Drop = ½ × 10 × 0.4² = 0.80 m.',
          'The horizontal speed determines time, not the initial downward speed.'),
      ExamProblem(
          'Two horizontal streams cross the same vertical plane beyond their outlets. One starts twice as fast from the same point. Without drag, its drop is what fraction of the slower stream’s drop?',
          'One quarter',
          'One half',
          'The same',
          'The faster stream reaches the plane in half the time, so its drop scales by (½)².',
          'Equal gravitational acceleration gives equal drops only over equal times for these streams.'),
    ],
    prerequisite: 'physics1.motion.fall',
  ),
  'physics1.motion.circle': ScienceExtension(
    'Compare circular paths at a shared angular speed',
    'Stickers on a spinning record',
    'Two stickers on the same record sweep the same angle each second. At 4 rad/s a sticker 0.10 m from the centre travels at ωr = 0.40 m/s. Its inward acceleration is v²/r = ω²r = 1.6 m/s². Move twice as far out and both speed and inward acceleration double.',
    [('Radius 0.10 m', '0.40 m/s'), ('Radius 0.20 m', '0.80 m/s')],
    [
      ExamProblem(
          'A mark on a wheel rotating steadily at 5 rad/s is 0.12 m from its axis. Find inward acceleration.',
          '3 m/s²',
          '0.6 m/s²',
          '25 m/s²',
          'Use ω²r = 25 × 0.12 = 3 m/s².',
          'Multiplying angular speed by radius once gives linear speed.'),
      ExamProblem(
          'Two trains follow circular tracks at the same constant linear speed. The outer radius is triple the inner. Compare outer to inner acceleration magnitudes.',
          'One third',
          'Three times',
          'Equal',
          'With v fixed, v²/r falls to one third when radius triples.',
          'These trains share linear speed, unlike marks fixed to one disk.'),
    ],
    prerequisite: 'physics1.tools.vectors',
  ),
  'physics1.motion.relative': ScienceExtension(
    'Determine whether a moving frame can cancel drift',
    'A model ferry in a water channel',
    'A model travels at 5 cm/s through water moving east at 3 cm/s. To cross due north relative to the bank it must supply 3 cm/s west. That leaves √(5² − 3²) = 4 cm/s north, enough to cross 40 cm in 10 s. If the current equals the full motor speed, cancelling drift leaves no crossing speed.',
    [('West component', '3 cm/s'), ('North component', '4 cm/s')],
    [
      ExamProblem(
          'A toy boat moves at 13 cm/s relative to water flowing east at 5 cm/s. Aiming for no drift, how long to cross 60 cm north?',
          '5 s',
          '7.5 s',
          '12 s',
          'The north component is √(169 − 25) = 12 cm/s, so time is 60/12 = 5 s.',
          'Subtracting speed magnitudes assumes motions along one line.'),
      ExamProblem(
          'A floor robot moves at most 2 m/s relative to a belt moving east at 2 m/s. Can it progress due north relative to the room without drifting east?',
          'No, cancelling drift uses all its speed',
          'Yes, at 2 m/s north',
          'Yes, by pointing northwest at 45°',
          'A 2 m/s west component is required, leaving zero for northward motion.',
          'At 45° the west component is smaller than the full speed.'),
    ],
    prerequisite: 'physics1.motion.journey',
  ),
  'physics1.forces.newton': ScienceExtension(
    'Distinguish static equilibrium from sliding motion',
    'A force gauge and a fabric sample',
    'A horizontal gauge pulls a 0.5 kg sample across a level bench. Just before slipping the gauge reads 3 N. At steady sliding speed it reads 2 N. With g = 10 m/s² the normal force is 5 N, so the limiting static coefficient is 3/5 = 0.6 and the kinetic coefficient is 2/5 = 0.4. Repeat with the same load to compare fabrics.',
    [('Threshold', '3 N'), ('Steady sliding', '2 N')],
    [
      ExamProblem(
          'A sample rests on a level surface with normal force 8 N and static coefficient 0.5. A horizontal 3 N pull acts. Friction magnitude?',
          '3 N',
          '4 N',
          '0 N',
          'The limit is 0.5 × 8 = 4 N. Below it the surface balances the 3 N pull.',
          'The maximum static force need not act at every instant.'),
      ExamProblem(
          'A 2 kg cart slides east under a 7 N eastward pull. A previous steady slide required 5 N. Assuming unchanged resistance, what is its acceleration?',
          '1 m/s² east',
          '3.5 m/s² east',
          '6 m/s² east',
          'Steady motion identifies resistance as 5 N west. The net 2 N acts on 2 kg.',
          'The gauge shows applied force, not the resultant.'),
    ],
    prerequisite: 'physics1.motion.prediction',
  ),
  'physics1.forces.energy': ScienceExtension(
    'Account for useful work and thermal losses',
    'A small solar-powered lift',
    'A model lift takes in 80 J of electrical energy to raise a 2 kg pot by 3 m, starting and ending at rest. With g = 10 m/s² the useful gain is 60 J. The other 20 J warms the motor and surroundings or leaves as sound. Useful efficiency is 60/80 = 75%, even though total energy is conserved.',
    [('Electrical input', '80 J'), ('Gravitational gain', '60 J')],
    [
      ExamProblem(
          'A lift uses 150 J to raise 4 kg by 3 m at constant speed. With g = 10 m/s², what fraction becomes gravitational energy?',
          '80%',
          '20%',
          '125%',
          'The gain is 4 × 10 × 3 = 120 J. Divide by 150 J.',
          'The 30 J difference measures losses, not useful output.'),
      ExamProblem(
          'A pump delivers 24 W of useful lifting power at 60% efficiency. How much input energy does it use in 5 s?',
          '200 J',
          '120 J',
          '72 J',
          'Useful energy is 24 × 5 = 120 J. Input is 120/0.60 = 200 J.',
          'Multiplying the output by efficiency makes input smaller than output.'),
    ],
    prerequisite: 'physics1.forces.newton',
  ),
  'physics1.forces.momentum': ScienceExtension(
    'Compare stopping and rebounding impulses',
    'Why a soft catch helps',
    'A 0.20 kg ball arrives at +4 m/s. Stopping changes momentum by 0 − 0.80 = −0.80 N s. Rebounding at −2 m/s changes it by −0.40 − 0.80 = −1.20 N s. For a 0.10 s contact these give average net forces of −8 and −12 N. Both contact time and exit velocity matter.',
    [('Stop', '−0.80 N s'), ('Rebound', '−1.20 N s')],
    [
      ExamProblem(
          'A 0.30 kg ball moving at +3 m/s returns at −1 m/s after 0.20 s of contact. Average net force?',
          '−6 N',
          '−3 N',
          '+6 N',
          'Compute 0.30(−1 − 3)/0.20 = −6 N.',
          'Subtract signed velocities, not speed magnitudes.'),
      ExamProblem(
          'A padded stop doubles contact time and reduces impulse magnitude to three quarters of its former value. What is the new average force magnitude relative to the old?',
          '3/8',
          '3/2',
          '2/3',
          'Average force scales as impulse divided by time: (3/4)/2 = 3/8.',
          'Longer contact reduces average force for a given impulse; it does not multiply it.'),
    ],
    prerequisite: 'physics1.forces.newton',
  ),
  'physics1.forces.rotation': ScienceExtension(
    'Design a balanced rotating prototype using torque',
    'A tabletop mobile',
    'Sketch a light horizontal bar pivoted at its centre. A 2 N ornament hangs 12 cm left of the pivot. To balance with a 3 N ornament on the right, match opposing torques: 2 × 12 = 3 × r in N cm. Mark r = 8 cm. The support still supplies 5 N upward even though the torques cancel.',
    [('Left torque', '24 N cm'), ('Right torque', '24 N cm')],
    [
      ExamProblem(
          'A weightless horizontal bar supports 4 N at 15 cm left of a pivot. Where must 6 N hang to balance it?',
          '10 cm right',
          '22.5 cm right',
          '10 cm left',
          'Match 60 N cm with a clockwise torque: 60/6 = 10 cm.',
          'The heavier ornament needs a shorter arm on the opposite side.'),
      ExamProblem(
          'Both point masses on a balanced mobile move twice as far from its axis. Neglect the bar. What changes?',
          'Still balanced; inertia quadruples',
          'Still balanced; inertia doubles',
          'Unbalanced; inertia quadruples',
          'Both opposing torques double together. Each term mr² becomes four times larger.',
          'Torque uses distance to the line of action; rotational inertia uses squared radius.'),
    ],
    prerequisite: 'physics1.forces.newton',
  ),
  'physics1.forces.oscillation': ScienceExtension(
    'Relate phase to displacement and direction in harmonic motion',
    'Two spring markers out of step',
    'A marker oscillates between ±3 cm with a 4 s period. Starting at +3 cm, it crosses zero moving left after 1 s and reaches −3 cm after 2 s. A second marker one quarter-cycle ahead reaches each event 1 s earlier. The phase lead is 360° × 1/4 = 90°.',
    [('Quarter cycle', '1 s or 90°'), ('Half cycle', '2 s or 180°')],
    [
      ExamProblem(
          'A spring oscillates with period 6 s. A matching spring reaches each rightmost point 1 s later. Smallest phase lag?',
          '60°',
          '90°',
          '120°',
          'The delay is one sixth of a cycle, or 360°/6.',
          'A one-second delay represents 90° only for a four-second period.'),
      ExamProblem(
          'An ideal oscillator starts at its leftmost point. At three quarters of a period, where is it and which way is it moving?',
          'At equilibrium, moving left',
          'At equilibrium, moving right',
          'At the rightmost point, momentarily still',
          'It crosses rightward at one quarter, turns at one half and crosses leftward at three quarters.',
          'A position alone does not identify the phase; check direction too.'),
    ],
    prerequisite: 'physics1.forces.energy',
  ),
  'physics2.gravity.orbits': ScienceExtension(
    'Calculate gravitational potential energy beyond the surface',
    'Moving a satellite to a higher orbit',
    'Set gravitational potential energy to zero infinitely far away. At centre distance r, U = −GMm/r for a satellite of mass m outside a spherical planet of mass M. If GMm = 60 GJ m, going from 3 to 6 million metres changes U from −20 to −10 kJ. The increase is 10 kJ, not the full energy change of an orbiting satellite: speed also changes.',
    [('At 3 million m', '−20 kJ'), ('At 6 million m', '−10 kJ')],
    [
      ExamProblem(
          'At a centre distance of 8 million m, a satellite has U = −90 MJ relative to infinity. What is U at 12 million m for the same pair?',
          '−60 MJ',
          '−40 MJ',
          '−135 MJ',
          'Scale by the inverse distance ratio: −90 × 8/12 = −60 MJ.',
          'The inverse square applies to force, not potential energy.'),
      ExamProblem(
          'A probe moves from U = −7 MJ to U = −19 MJ. What work does gravity do?',
          '+12 MJ',
          '−12 MJ',
          '+26 MJ',
          'Potential energy changes by −12 MJ. Work by gravity is the negative of that change.',
          'A negative final energy does not imply negative work by gravity.'),
    ],
    prerequisite: 'physics1.forces.energy',
  ),
  'physics2.fluids.statics': ScienceExtension(
    'Predict force and travel in a hydraulic system',
    'A model hydraulic chair',
    'In a closed liquid a pressure increase is transmitted throughout the fluid. For ideal pistons at equal height, pushing with 6 N over 2 cm² adds 3 N/cm². At a 10 cm² piston that produces 30 N. Nearly incompressible liquid transfers equal volumes, so a 5 cm input stroke gives only 1 cm of output travel. Trapped air can compress and delay the response.',
    [('Input volume', '2 × 5 = 10 cm³'), ('Output volume', '10 × 1 = 10 cm³')],
    [
      ExamProblem(
          'An ideal hydraulic model has piston areas 3 and 18 cm² at equal height. What extra output force follows an extra 4 N on the small piston?',
          '24 N',
          '4 N',
          '72 N',
          'Pressure increase is 4/3 N/cm². Multiply by 18 cm² to get 24 N.',
          'The pressure increase is shared equally, not the force.'),
      ExamProblem(
          'A 4 cm² piston moves in 6 cm. In an ideal closed liquid system how far does a 16 cm² piston move out?',
          '1.5 cm',
          '24 cm',
          '6 cm',
          'The 24 cm³ displaced must fill 16 cm² times the output distance. Divide 24 by 16.',
          'Force multiplication trades away travel; it does not multiply both.'),
    ],
    prerequisite: 'physics1.forces.newton',
  ),
  'physics2.fluids.flow': ScienceExtension(
    'Separate elevation effects from energy lost in real flow',
    'Pressure readings along a garden line',
    'Water rises 2 m in a uniform pipe at steady speed. With density 1000 kg/m³ and g = 10 m/s², ideal pressure falls by ρgh = 20 kPa because kinetic energy per volume is unchanged. Gauges show a 26 kPa drop. With no pump between them, the extra 6 kPa represents mechanical energy dissipated per cubic metre through flow resistance. Viscosity describes resistance to shearing between layers.',
    [('Ideal drop', '20 kPa'), ('Observed drop', '26 kPa')],
    [
      ExamProblem(
          'Water rises 3 m at unchanged speed in a pipe without a pump. The pressure falls 38 kPa. At ρ = 1000 kg/m³ and g = 10 m/s², what drop is due to dissipation?',
          '8 kPa',
          '30 kPa',
          '68 kPa',
          'Elevation accounts for 30 000 Pa or 30 kPa. The remainder is 38 − 30 = 8 kPa.',
          'The measured drop already includes the elevation term.'),
      ExamProblem(
          'Water flows steadily down 1 m at unchanged speed. Resistance dissipates 4 kJ per m³. Use ρ = 1000 kg/m³ and g = 10 m/s². How does pressure change without a pump?',
          'Rises 6 kPa',
          'Rises 14 kPa',
          'Falls 4 kPa',
          'Descending frees 10 kJ/m³. After 4 kJ/m³ is dissipated, 6 kJ/m³ becomes a pressure gain of 6 kPa.',
          'Resistance reduces the pressure gain; it cannot add energy.'),
    ],
    prerequisite: 'physics2.fluids.statics',
  ),
  'physics2.waves.standing': ScienceExtension(
    'Identify mechanical wave features and resonance in air',
    'The low note of a closed pipe',
    'A sound wave alternates crowded regions called compressions with spread-out rarefactions. Air vibrates along the pipe. At a closed end the air cannot move longitudinally, giving a displacement node. At an open end it moves freely, giving approximately an antinode. The shortest fitting pattern spans a quarter wavelength. For length 0.50 m and speed 340 m/s, λ = 2 m and f = 170 Hz, ignoring end corrections.',
    [
      ('Closed end', 'Displacement node'),
      ('Open end', 'Displacement antinode')
    ],
    [
      ExamProblem(
          'A pipe closed at one end and open at the other is 0.25 m long. Ignoring end effects at 340 m/s, find its fundamental frequency.',
          '340 Hz',
          '680 Hz',
          '85 Hz',
          'The shortest resonant pattern has λ = 4L = 1 m, so f = 340/1 Hz.',
          'The half-wave rule fits two equivalent ends, not this mixed pair.'),
      ExamProblem(
          'A pipe is now open at both ends. Its fundamental has a single displacement node midway between two antinodes. If length is 0.60 m, what wavelength fits, neglecting end effects?',
          '1.20 m',
          '2.40 m',
          '0.60 m',
          'Each antinode-to-node segment spans λ/4. Two such segments make the pipe half a wavelength long.',
          'A full wavelength needs two adjacent half-wave intervals.'),
    ],
    prerequisite: 'physics1.forces.oscillation',
  ),
  'physics2.waves.sound': ScienceExtension(
    'Use reflection and interference to improve room acoustics',
    'A delayed clap in the hall',
    'A microphone next to a clapper detects a reflection 0.12 s later. At 340 m/s the sound travels 40.8 m to a wall and back, so the wall is 20.4 m away. Absorbing panels reduce the returning amplitude. Active cancellation instead adds a matching sound of opposite pressure variation at the listener; the same timing may fail at another seat.',
    [('Round trip', '40.8 m'), ('Wall distance', '20.4 m')],
    [
      ExamProblem(
          'A microphone beside a source records a wall echo after 0.18 s at 330 m/s. How distant is the wall?',
          '29.7 m',
          '59.4 m',
          '14.85 m',
          'The pulse travels 330 × 0.18 = 59.4 m on the round trip. Divide by two.',
          'The echo timer includes both legs, not just travel to the wall.'),
      ExamProblem(
          'At one seat a tone causes a pressure change of +0.6 Pa at an instant. A second tone contributes −0.4 Pa there. Net pressure change?',
          '+0.2 Pa',
          '+1.0 Pa',
          '0 Pa',
          'Pressure variations add algebraically: 0.6 − 0.4 = 0.2 Pa.',
          'Opposite signs give complete cancellation only with equal magnitudes.'),
    ],
    prerequisite: 'physics2.waves.standing',
  ),
  'physics2.thermal.transfer': ScienceExtension(
    'Calibrate a thermometer and distinguish temperature from heat',
    'A liquid-column scale',
    'A linear thermometer reads 12 mm in melting ice at 0°C and 92 mm in boiling water at 100°C at standard atmospheric pressure. Each degree spans (92 − 12)/100 = 0.8 mm. At 36 mm the temperature is (36 − 12)/0.8 = 30°C. Wait for thermal equilibrium: if two samples separately equilibrate with the same unchanged thermometer temperature, they share a temperature. This is the zeroth law.',
    [('Zero mark', '12 mm'), ('Scale spacing', '0.8 mm per °C')],
    [
      ExamProblem(
          'A linear thermometer reads 10 mm at 0°C and 70 mm at 100°C. What temperature gives 25 mm?',
          '25°C',
          '15°C',
          '41.7°C',
          'The rise is 15 mm out of a 60 mm span, or one quarter of 100°C.',
          'Subtract the zero mark before taking a fraction of the span.'),
      ExamProblem(
          'A cup and a large tank of water separately equilibrate with a probe at 28°C. If brought into thermal contact in isolation, what follows?',
          'No net heat exchange',
          'Heat flows from tank to cup',
          'Heat flows from cup to tank',
          'Both temperatures equal the probe temperature, so no temperature difference drives net transfer.',
          'Greater water mass can mean greater heat capacity, not a higher temperature.'),
    ],
    prerequisite: 'physics1.tools.measurement',
  ),
  'physics2.thermal.calorimetry': ScienceExtension(
    'Infer a phase change from energy measurements',
    'A reusable lunchbox pack',
    'A 0.30 kg pack starts melting at a fixed temperature. A steady 12 W enters for 50 minutes while the material melts completely. With negligible heating of the case, the absorbed energy is 12 × 3000 = 36 000 J. Its specific latent heat is 36/0.30 = 120 kJ/kg. Before melting finishes, the pack can keep taking in energy without warming.',
    [('Melting time', '3000 s'), ('Energy absorbed', '36 kJ')],
    [
      ExamProblem(
          'A 0.20 kg sample melts completely at constant temperature in 600 s with net input 30 W. Specific latent heat?',
          '90 kJ/kg',
          '18 kJ/kg',
          '3.6 kJ/kg',
          'Input is 18 000 J. Divide by 0.20 kg to get 90 000 J/kg.',
          'The total 18 kJ is for one fifth of a kilogram.'),
      ExamProblem(
          'Two identical frozen packs start at their melting point. One receives 8 W, the other 12 W net. If the first takes 45 min to melt, how long does the second take?',
          '30 min',
          '67.5 min',
          '45 min',
          'Equal masses need the same energy. Equate power times time: 8 × 45/12 = 30 min.',
          'Higher power shortens the plateau rather than increasing the required latent heat.'),
    ],
    prerequisite: 'physics2.thermal.transfer',
  ),
  'physics2.thermal.gases': ScienceExtension(
    'Compare compression processes in a refrigeration cycle',
    'Two readings from a compressor model',
    'A simulation traps a fixed amount of ideal gas at 100 kPa absolute and 300 K. Compressing to half the volume at constant temperature doubles pressure to 200 kPa. In a faster run the gas reaches 360 K because work adds energy before much heat escapes. Pressure becomes 200 × 360/300 = 240 kPa. A refrigerator releases heat from warm compressed refrigerant through outside coils.',
    [('Isothermal finish', '200 kPa'), ('Warmer finish', '240 kPa')],
    [
      ExamProblem(
          'A fixed ideal gas at 90 kPa absolute and 300 K is compressed to half its volume and reaches 400 K. Final absolute pressure?',
          '240 kPa',
          '180 kPa',
          '60 kPa',
          'Multiply 90 by the volume ratio 2 and the temperature ratio 400/300.',
          'Doubling pressure alone assumes the temperature stays fixed.'),
      ExamProblem(
          'A sealed rigid gas sensor cools from 27°C to 7°C. Using 273 for the Celsius offset and ideal behavior, what happens to 150 kPa absolute?',
          'Falls to 140 kPa',
          'Falls to about 39 kPa',
          'Rises to about 161 kPa',
          'At constant volume pressure tracks absolute temperature: 150 × 280/300 = 140 kPa.',
          'The ratio 7/27 uses Celsius readings rather than absolute temperatures.'),
    ],
    prerequisite: 'physics2.thermal.transfer',
  ),
  'physics2.thermal.laws': ScienceExtension(
    'Balance energy and evaluate a heat pump',
    'Cooling a produce stall',
    'During one cycle a refrigerator moves 450 J out of a cold cabinet using 150 J of electrical work. Its coils release 450 + 150 = 600 J into the stall. The cooling coefficient of performance is heat removed divided by work, or 3. This exceeds one because the device transfers heat rather than producing all of it from electricity. A smaller temperature gap generally makes the transfer easier.',
    [('Cabinet heat removed', '450 J'), ('Stall heat received', '600 J')],
    [
      ExamProblem(
          'A cyclic cooler releases 840 J outside and consumes 210 J of work. What is its cooling coefficient of performance?',
          '3',
          '4',
          '5',
          'Heat removed is 840 − 210 = 630 J. Divide 630 by 210.',
          'Using rejected heat in the numerator measures heating performance instead.'),
      ExamProblem(
          'A heat pump delivers 5 kWh of heat indoors using 2 kWh of electrical work. Over complete cycles, how much heat came from outside?',
          '3 kWh',
          '7 kWh',
          '2.5 kWh',
          'Delivered heat equals incoming environmental heat plus work. Subtract 2 from 5.',
          'The ratio 5/2 is a performance coefficient, not an energy amount.'),
    ],
    prerequisite: 'physics2.thermal.gases',
  ),
  'physics3.electric.charge': ScienceExtension(
    'Distinguish polarization from charging by induction',
    'Two metal spheres on insulating stands',
    'In a simulation two neutral conducting spheres touch. A negative rod brought near the left sphere repels electrons toward the right sphere. Separate the spheres before removing the rod and the imbalance remains. If 500 electrons moved right, the left sphere has +500e and the right −500e, where e is the magnitude of one electron charge. No charge crossed from the rod.',
    [
      ('Left sphere', '500 electrons short'),
      ('Right sphere', '500 extra electrons')
    ],
    [
      ExamProblem(
          'A positive rod approaches the left of two touching neutral metal spheres. They separate before the rod leaves, without contact with it. What signs remain?',
          'Left negative, right positive',
          'Left positive, right negative',
          'Both positive',
          'Electrons move toward the positive rod, leaving a shortage on the right.',
          'Induction redistributes existing charge; it does not copy the rod’s sign onto both spheres.'),
      ExamProblem(
          'A charged comb attracts a neutral isolated metal bead without touching it. After the comb leaves, what is the bead’s net charge if none crossed the gap?',
          'Zero',
          'Opposite the comb',
          'Same as the comb',
          'The bead polarized while the comb was near. Its total charge never changed.',
          'Attraction alone does not establish that the bead had a net charge.'),
    ],
  ),
  'physics3.electric.flux': ScienceExtension(
    'Link electric field superposition to net flux and force',
    'A charged speck in a virtual box',
    'External sources produce uniform fields of 30 N/C east and 40 N/C north. Their resultant is 50 N/C northeastward. On a −2 µC speck the force is 100 µN southwestward. For a closed box around the speck, the uniform external field enters and exits in equal amounts. Only the enclosed negative charge contributes to net flux.',
    [
      ('External field', '√(30² + 40²) = 50 N/C'),
      ('Force magnitude', '2 × 50 = 100 µN')
    ],
    [
      ExamProblem(
          'External fields of 6 N/C west and 8 N/C south act on +3 µC. Find the electric force.',
          '30 µN southwestward',
          '42 µN southwestward',
          '30 µN northeastward',
          'The perpendicular fields combine to 10 N/C. Positive charge gives 3 × 10 µN along the field.',
          'Add perpendicular field components as vectors, not as scalar magnitudes.'),
      ExamProblem(
          'A closed empty box surrounds no charges. An external point charge moves closer but stays outside. What happens to net outward electric flux?',
          'It stays zero',
          'It becomes positive',
          'It becomes negative',
          'Gauss’s law counts enclosed charge only. Stronger local fields can still give zero net flux.',
          'Flux through one face is not the sum over all faces.'),
    ],
    prerequisite: 'physics3.electric.charge',
  ),
  'physics3.electric.potential': ScienceExtension(
    'Compare scalar potential and vector field from multiple sources',
    'The midpoint puzzle',
    'At the midpoint between equal positive point charges, the two electric fields point in opposite directions. They cancel. Each charge contributes +12 V relative to infinity, so the potential is +24 V. Bringing a +2 µC test charge from infinity raises its potential energy by 48 µJ, even though the net electric force at its destination is zero.',
    [('Midpoint field', '0 N/C'), ('Midpoint potential', '+24 V')],
    [
      ExamProblem(
          'Two identical negative point charges each contribute −9 V at their midpoint. What are the total potential and field there?',
          '−18 V and zero field',
          '0 V and zero field',
          '−18 V and nonzero field',
          'Voltages add as signed numbers. The equal pulls on a positive test charge point opposite ways.',
          'Opposite directions cancel the fields, not two potentials with the same sign.'),
      ExamProblem(
          'A positive point charge lies left of an equally strong negative one. At the midpoint, relative to infinity, what is true?',
          'Zero potential, field right',
          'Zero potential, zero field',
          'Positive potential, field left',
          'The signed potentials cancel. A positive test charge is pushed right by the left source and pulled right by the right source.',
          'Zero potential at a point does not mean the voltage has zero slope there.'),
    ],
    prerequisite: 'physics3.electric.charge',
  ),
  'physics3.electric.capacitance': ScienceExtension(
    'Compare series and parallel charge storage',
    'Two capacitors in a sensor model',
    'Place initially uncharged 3 µF and 6 µF capacitors in series across 9 V. The isolated middle connection stays neutral, so both store the same charge magnitude. Add voltage drops: 9 = Q/3 + Q/6 with Q in µC. Thus Q = 18 µC, giving drops of 6 V and 3 V. In parallel each receives 9 V, storing 27 µC and 54 µC instead.',
    [
      ('Series equivalent', '18 µC / 9 V = 2 µF'),
      ('Parallel equivalent', '3 + 6 = 9 µF')
    ],
    [
      ExamProblem(
          'Initially uncharged 2 µF and 8 µF capacitors are connected in series across 10 V. What voltage is across the 2 µF capacitor after charging?',
          '8 V',
          '2 V',
          '5 V',
          'Equal charge makes voltage inversely proportional to capacitance. Divide 10 V in the ratio 4:1.',
          'Series capacitors do not generally split voltage equally.'),
      ExamProblem(
          'A sensor needs 12 µC of total charge from a 3 V supply. Which pair of identical capacitors in parallel provides it?',
          'Two 2 µF capacitors',
          'Two 4 µF capacitors',
          'Two 8 µF capacitors',
          'Required equivalent capacitance is 12/3 = 4 µF. The two parallel values add.',
          'A 4 µF capacitor alone already meets the target.'),
    ],
    prerequisite: 'physics3.electric.potential',
  ),
  'physics3.electric.current': ScienceExtension(
    'Use a voltage–current graph to test an ohmic model',
    'What does a straight trace tell us?',
    'In a circuit simulator hold temperature steady. Vary the voltage and record current. Plot voltage vertically against current horizontally: (0, 0), (0.02 A, 1 V), (0.06 A, 3 V). The slope is (3 − 1)/(0.06 − 0.02) = 50 Ω. A straight trace through the origin supports constant resistance over the measured range. Reversing the axes gives conductance instead.',
    [('Voltage rise', '2 V'), ('Current change', '0.04 A')],
    [
      ExamProblem(
          'A straight V versus I graph passes through the origin and (40 mA, 2.4 V). What resistance does it show?',
          '60 Ω',
          '0.06 Ω',
          '96 Ω',
          'Convert 40 mA to 0.040 A. Then 2.4/0.040 = 60 Ω.',
          'Using milliamperes as amperes makes resistance a thousand times too small.'),
      ExamProblem(
          'A lamp draws 0.10 A at 1 V and 0.15 A at 3 V. Which conclusion follows from these two readings?',
          'Resistance rises from 10 to 20 Ω',
          'Resistance remains 10 Ω',
          'Resistance halves as current rises',
          'Compute V/I at each point: 1/0.10 = 10 Ω and 3/0.15 = 20 Ω.',
          'Increasing current does not prove resistance fell when voltage also changed.'),
    ],
    prerequisite: 'physics3.electric.potential',
  ),
  'physics3.electric.circuits': ScienceExtension(
    'Predict how switching a parallel branch affects a series load',
    'A model room with two indicator branches',
    'A 6 V ideal source feeds a 100 Ω series resistor and two parallel 200 Ω loads. Together the loads act as 100 Ω. Total current is 6/200 = 0.030 A and each branch gets 3 V. Open one branch: total resistance rises to 300 Ω, so current falls to 0.020 A, but the remaining load now gets 4 V. The series resistor drops less voltage.',
    [
      ('Both connected', '15 mA per load'),
      ('One connected', '20 mA in remaining load')
    ],
    [
      ExamProblem(
          'An ideal 9 V source feeds a 150 Ω resistor in series with two parallel 300 Ω resistors. Voltage across each parallel resistor?',
          '4.5 V',
          '3 V',
          '9 V',
          'The pair acts as 150 Ω. Two equal series sections divide the source voltage equally.',
          'The three physical resistors do not form three series sections.'),
      ExamProblem(
          'Two identical resistors connect directly in parallel across an ideal fixed-voltage source. One branch opens. What happens to the current in the other and to total current?',
          'Other unchanged; total halves',
          'Other doubles; total unchanged',
          'Both halve',
          'Each branch originally drew V/R. One still draws V/R instead of the original combined 2V/R.',
          'Without a shared series resistance, opening one branch does not raise the voltage on the survivor.'),
    ],
    prerequisite: 'physics3.electric.current',
  ),
  'physics3.magnetic.force': ScienceExtension(
    'Explain how magnetic forces turn a motor coil',
    'Inside a model fan motor',
    'A straight current-carrying side of a motor coil feels F = BIL when perpendicular to the field. With B = 0.2 T, I = 0.5 A and L = 0.10 m, each active side feels 0.01 N. Opposite currents give opposite forces. If their lines of action are 0.06 m apart, the turning effect is 0.01 × 0.06 = 0.0006 N m. A split ring reverses current each half-turn to maintain the turning direction.',
    [('Net force of pair', '0 N'), ('Torque of pair', '0.0006 N m')],
    [
      ExamProblem(
          'A 0.08 m coil side carries 0.25 A perpendicular to a 0.5 T field. Magnetic force magnitude on that side?',
          '0.010 N',
          '0.125 N',
          '0.040 N',
          'Multiply field, current and active length: 0.5 × 0.25 × 0.08 N.',
          'The product BI is force per metre, not force on the whole side.'),
      ExamProblem(
          'At a fixed rotor position with nonzero torque, both motor current and magnetic field reverse. What happens to the torque?',
          'Same direction and magnitude',
          'Reverses direction',
          'Becomes zero',
          'Reversing either current or field flips each force; reversing both restores the original forces.',
          'Count both reversals before deciding which way the motor turns.'),
    ],
    prerequisite: 'physics3.electric.current',
  ),
  'physics3.magnetic.sources': ScienceExtension(
    'Relate solenoid fields, magnetic domains and compass readings',
    'Why a compass turns beside a coil',
    'A compass aligns with the horizontal resultant field. In a simulation Earth contributes 30 µT north and a long coil adds 30 µT east. Equal perpendicular components turn the needle 45° east of north. Inside a long air-core coil, field scales with turns per metre times current. A soft iron core can strengthen it as magnetic domains align; an unmagnetized sample has domains pointing in many directions.',
    [('Earth component', '30 µT north'), ('Coil component', '30 µT east')],
    [
      ExamProblem(
          'Earth supplies 20 µT north at a compass. A coil adds 20 µT west. Which direction does the north-seeking tip settle toward?',
          '45° west of north',
          'Due west',
          '45° east of north',
          'Equal perpendicular horizontal components give a diagonal toward the northwest.',
          'The coil field adds to Earth’s field; it does not replace it.'),
      ExamProblem(
          'A long air-core solenoid keeps the same turns and current but doubles its wound length. Approximately what happens to the central field?',
          'It halves',
          'It doubles',
          'It stays fixed',
          'Turns per metre halve, and the field is proportional to that density at fixed current.',
          'Counting turns without the length misses how closely the loops are spaced.'),
    ],
    prerequisite: 'physics3.magnetic.force',
  ),
  'physics3.magnetic.induction': ScienceExtension(
    'Apply induction and energy conservation to a generator',
    'The drag of a bicycle light',
    'In a generator a rotating magnet changes the flux through a fixed coil. A 200-turn coil loses 0.0003 Wb per turn in 0.020 s, giving an average emf magnitude of 200 × 0.0003/0.020 = 3 V. Connecting a lamp lets current flow. Its magnetic effect opposes the change, so maintaining speed requires extra mechanical work. A traffic sensor similarly detects the response of currents induced in nearby metal.',
    [('Flux change per turn', '0.30 mWb'), ('Average emf magnitude', '3 V')],
    [
      ExamProblem(
          'A generator coil has 120 turns. Flux per turn goes from +0.20 to −0.20 mWb in 0.012 s. Average emf magnitude?',
          '4 V',
          '2 V',
          '0 V',
          'The change has magnitude 0.40 mWb. Compute 120 × 0.00040/0.012 = 4 V.',
          'Opposite flux signs mean a larger change, not a zero change.'),
      ExamProblem(
          'An ideal generator supplies 2 W to a lamp for 30 s while its speed is held steady. How much extra mechanical work is needed compared with an open circuit?',
          '60 J',
          '0 J',
          '15 J',
          'The lamp receives 2 × 30 = 60 J. With no losses and no change in rotational energy, mechanical input supplies it.',
          'Constant speed means constant kinetic energy, not zero input work.'),
    ],
    prerequisite: 'physics3.magnetic.sources',
  ),
  'physics4.waves.ac': ScienceExtension(
    'Compare AC and DC signals using heating power',
    'A square-wave display',
    'An ideal square wave alternates between +4 V and −4 V for equal times across an 8 Ω resistor. Its mean voltage is zero, but each squared value is 16 V². RMS voltage is √16 = 4 V and mean power is 16/8 = 2 W. The familiar division by √2 applies to a centred sine, not to every alternating signal.',
    [('Mean voltage', '0 V'), ('RMS voltage', '4 V')],
    [
      ExamProblem(
          'An ideal square wave alternates equally between +3 A and −3 A in a 2 Ω resistor. Mean power?',
          '18 W',
          '9 W',
          '0 W',
          'The squared current stays at 9 A². Multiply by 2 Ω to obtain 18 W.',
          'Mean current can vanish while heating continues in both directions.'),
      ExamProblem(
          'A pulsed signal across a resistor is 6 V for one quarter of each cycle and zero otherwise. What steady DC voltage gives equal heating?',
          '3 V',
          '1.5 V',
          '6 V',
          'Mean square is 36 × ¼ = 9 V². Take its square root to get 3 V.',
          'The arithmetic mean voltage of 1.5 V is not the heating equivalent.'),
    ],
    prerequisite: 'physics3.magnetic.induction',
  ),
  'physics4.waves.spectrum': ScienceExtension(
    'Track wavelength and frequency across a transparent boundary',
    'A light pulse enters glass',
    'A 600 nm wave in vacuum has frequency (3 × 10⁸)/(600 × 10⁻⁹) = 5 × 10¹⁴ Hz. In stationary glass of index 1.5 its speed falls to 2 × 10⁸ m/s. The boundary is driven at the same frequency, so the wavelength inside becomes 400 nm. This does not turn the light into a different colour: the frequency has not changed.',
    [('Vacuum wavelength', '600 nm'), ('Glass wavelength', '400 nm')],
    [
      ExamProblem(
          'A 540 nm vacuum wave enters stationary transparent material of index 1.5. What is its wavelength inside?',
          '360 nm',
          '540 nm',
          '810 nm',
          'Speed falls by a factor of 1.5 at unchanged frequency. Divide 540 nm by 1.5.',
          'It is the frequency, not the wavelength, that stays fixed at this boundary.'),
      ExamProblem(
          'A radio signal travels at 2.4 × 10⁸ m/s in a cable and has wavelength 1.2 m there. What frequency does a stationary receiver detect?',
          '200 MHz',
          '250 MHz',
          '288 MHz',
          'Divide speed in the cable by wavelength there: 2 × 10⁸ Hz = 200 MHz.',
          'Using vacuum speed with a cable wavelength mixes two different media.'),
    ],
    prerequisite: 'physics2.waves.standing',
  ),
  'physics4.optics.rays': ScienceExtension(
    'Locate and classify images in spherical mirrors',
    'A curved inspection mirror',
    'Draw a concave mirror with its focus 12 cm in front. A ray parallel to the axis reflects through the focus; a ray through the centre of curvature retraces its line. For an object 36 cm in front, 1/dᵢ = 1/12 − 1/36 gives dᵢ = 18 cm in front. Magnification −18/36 = −0.5 means a real, inverted image half as tall. A convex mirror instead has negative focal length.',
    [('Image distance', '+18 cm'), ('Magnification', '−0.5')],
    [
      ExamProblem(
          'A concave mirror has f = 10 cm and an object 15 cm in front. Using 1/f = 1/dₒ + 1/dᵢ, which image forms?',
          'Real, inverted, twice as tall',
          'Virtual, upright, twice as tall',
          'Real, inverted, half as tall',
          'The difference 1/10 − 1/15 is 1/30, so dᵢ = 30 cm and magnification is −30/15 = −2.',
          'Compare image distance to object distance, not the reverse.'),
      ExamProblem(
          'A convex mirror has f = −12 cm. An object stands 12 cm in front. Where is its image?',
          '6 cm behind the mirror',
          '6 cm in front of the mirror',
          'At infinity',
          'Subtract 1/12 from −1/12 to get 1/dᵢ = −1/6. The negative distance locates a virtual image behind the mirror.',
          'A convex mirror has a negative focal length even when the object is real.'),
    ],
    prerequisite: 'physics4.waves.spectrum',
  ),
  'physics4.optics.waves': ScienceExtension(
    'Interpret interference in light reflected by thin films',
    'Why a soap film looks dark in places',
    'At normal incidence on a soap film in air, light reflected at the first surface undergoes a half-cycle phase reversal. Light reflected at the second surface does not, but travels an extra round trip through the film. For wavelength 400 nm inside the film, thickness 100 nm adds 200 nm of travel. This second half-cycle shift brings the reflected waves into step and strengthens that colour.',
    [
      ('Reflection shift', 'Half a cycle at front'),
      ('Extra path', '2 × 100 = 200 nm')
    ],
    [
      ExamProblem(
          'A film in air has one reflection phase reversal. At normal incidence the wavelength inside is 480 nm. What smallest positive thickness makes reflected waves reinforce?',
          '120 nm',
          '240 nm',
          '480 nm',
          'A half-wavelength of extra travel compensates the reversal. Set 2t = 240 nm.',
          'The extra path crosses the film twice, so thickness is half the path.'),
      ExamProblem(
          'With one reflection reversal, two reflected waves of equal amplitude have an extra travel path of one full wavelength at normal incidence. What happens on overlap?',
          'They cancel',
          'They reinforce maximally',
          'Their frequency doubles',
          'A full cycle of travel leaves the half-cycle reflection difference intact. Equal opposite fields cancel.',
          'An integer wavelength gives reinforcement only if there is no additional relative phase shift.'),
    ],
    prerequisite: 'physics4.optics.rays',
  ),
  'physics4.modern.relativity': ScienceExtension(
    'Distinguish Doppler shifts from time dilation',
    'A star’s shifting colour pattern',
    'An observatory matches several stellar lines to a laboratory spectrum. One line shifts from 500.0 to 500.5 nm. For slow radial motion compared with light speed, v/c ≈ (λobserved − λrest)/λrest = 0.001. Taking c = 300 000 km/s gives recession at about 300 km/s. The longer wavelength means lower received frequency, not slower light. This estimate assumes motion causes the shift.',
    [('Wavelength increase', '0.5 nm'), ('Fractional shift', '0.001')],
    [
      ExamProblem(
          'A stellar line shifts from 600.0 to 599.4 nm due only to slow radial motion. Use v/c ≈ Δλ/λrest and c = 300 000 km/s. What motion fits?',
          'Approaching at about 300 km/s',
          'Receding at about 300 km/s',
          'Approaching at about 30 km/s',
          'The fractional shift is −0.6/600 = −0.001. The negative sign means approach.',
          'A shorter wavelength is a blueshift, not evidence that light slowed down.'),
      ExamProblem(
          'Two lines from the same slowly receding star have rest wavelengths 400 and 640 nm. If motion alone shifts the first by +0.20 nm, what shift should the second show?',
          '+0.32 nm',
          '+0.20 nm',
          '−0.32 nm',
          'Both share the fractional change 0.20/400. Multiply by 640 nm to obtain 0.32 nm.',
          'The Doppler fraction is shared, not the absolute change in nanometres.'),
      ExamProblem(
          'A spacecraft passes a lab at 0.60c. Two flashes occur 8 s apart at one point aboard the craft. Using lab time = onboard time / √(1 − v²/c²), what interval does the lab assign?',
          '10 s',
          '6.4 s',
          '12.5 s',
          'The flashes share a location in the craft frame, so 8 s is proper time. Compute 1 − 0.36 = 0.64, then √0.64 = 0.8. Divide 8 s by 0.8 to obtain 10 s.',
          'Identify the frame where both events share a position before applying the factor.',
          feedback: (
            'Multiplying by 0.8 shortens the interval. The lab interval must be longer than proper time.',
            'Take the square root of 0.64 before dividing.'
          )),
      ExamProblem(
          'A lab measures 15 s between two ticks of a clock moving at 0.80c. The lab interval equals the clock interval divided by √(1 − v²/c²). How much time passes on the moving clock?',
          '9 s',
          '25 s',
          '5.4 s',
          'Both ticks occur at the same place on the moving clock. Rearrange first: clock interval = lab interval × √(1 − v²/c²). The factor is √(1 − 0.64) = 0.60. Multiply 15 s by 0.60 to get 9 s.',
          'The lab already measured the longer interval.',
          feedback: (
            'Dividing again converts in the wrong direction.',
            '0.36 is the squared factor. Take its square root.'
          )),
    ],
    prerequisite: 'physics4.waves.spectrum',
  ),
  'physics4.modern.quantum': ScienceExtension(
    'Relate ionization and absorbed dose to energy deposition',
    'Reading an imaging simulation',
    'One photon can ionize an atom only if it delivers enough energy to remove an electron. Visible photons usually cannot ionize ordinary tissue molecules individually; X-ray photons can. For ionizing radiation, absorbed dose in gray is deposited joules per kilogram. A simulated 0.002 J deposited evenly in 0.50 kg gives 0.004 Gy = 4 mGy. Equivalent dose in sievert also weights radiation type. Activity in becquerel counts decays per second, not dose.',
    [('Energy per mass', '0.002 J / 0.50 kg'), ('Absorbed dose', '4 mGy')],
    [
      ExamProblem(
          'A simulation deposits 0.003 J uniformly in a 1.5 kg sample. What is the absorbed dose in milligray?',
          '2 mGy',
          '0.002 mGy',
          '4.5 mGy',
          'Divide 0.003 J by 1.5 kg to get 0.002 Gy, then multiply by 1000.',
          'A gray is already one joule per kilogram; convert to milligray only after dividing.'),
      ExamProblem(
          'A model atom needs 11 eV to ionize. Assuming single-photon absorption, which light can supply enough energy per event?',
          '12 eV photons',
          'Twice as many 6 eV photons',
          'Ten times as many 2 eV photons',
          'One 12 eV photon exceeds 11 eV. Each photon in the other beams falls short.',
          'Higher photon count does not raise individual photon energy.'),
      ExamProblem(
          'Light of wavelength 310 nm strikes a surface with a work function of 2.5 eV. Use photon energy = 1240 eV·nm / wavelength. What is the maximum electron kinetic energy?',
          '1.5 eV',
          '4.0 eV',
          '6.5 eV',
          'Divide 1240 by 310 to get 4.0 eV per photon. Releasing the electron costs 2.5 eV. At most 4.0 − 2.5 = 1.5 eV remains.',
          'The work function is an energy cost.',
          feedback: (
            '4.0 eV is the incoming energy, before the electron escapes.',
            'Subtract the binding cost instead of adding it.'
          )),
      ExamProblem(
          'A metal needs 3.1 eV to release an electron. In the single-photon model, what is the longest wavelength that just permits emission? Use E = 1240 eV·nm / wavelength.',
          '400 nm',
          '500 nm',
          '310 nm',
          'At threshold the escaping electron has no spare kinetic energy. Set 3.1 = 1240 / wavelength. Divide 1240 eV·nm by 3.1 eV to obtain 400 nm. Longer wavelengths carry less energy.',
          'Find the boundary, not just a wavelength that works.',
          feedback: (
            'At 500 nm each photon has only 2.48 eV.',
            '310 nm works but supplies 4 eV, more than the threshold.'
          )),
    ],
    prerequisite: 'physics4.waves.spectrum',
  ),
  'physics4.modern.atom': ScienceExtension(
    'Connect quark charge, isotopes and nuclear binding',
    'Two entries on the carbon chart',
    'A proton has valence quarks uud: two up charges of +⅔e and one down charge of −⅓e sum to +e. A neutron is udd, giving zero. Carbon-13 has six protons and seven neutrons, one more neutron than carbon-12. The strong interaction between nearby nucleons binds the nucleus despite proton repulsion. Separating it requires binding energy equal to the mass shortfall relative to free nucleons times c².',
    [
      ('Carbon-12', '6 protons, 6 neutrons'),
      ('Carbon-13', '6 protons, 7 neutrons')
    ],
    [
      ExamProblem(
          'A neutral oxygen-18 atom has eight protons. How many neutrons and electrons does it have?',
          '10 neutrons, 8 electrons',
          '8 neutrons, 10 electrons',
          '10 neutrons, 18 electrons',
          'Mass number counts nucleons, so 18 − 8 = 10 neutrons. Eight electrons balance the eight protons.',
          'A neutral atom balances electric charge, not its neutron count.'),
      ExamProblem(
          'A model nucleus has two uud protons and one udd neutron. How many valence up and down quarks are represented?',
          '5 up and 4 down',
          '4 up and 5 down',
          '6 up and 3 down',
          'Two protons supply four up and two down; the neutron adds one up and two down.',
          'The neutron is neutral because charges balance, not because it lacks charged constituents.'),
    ],
    prerequisite: 'physics4.modern.quantum',
  ),
  'physics4.modern.decay': ScienceExtension(
    'Track nuclear changes and compare energy-releasing reactions',
    'Follow a tracer on a nuclide chart',
    'In beta-minus decay a neutron becomes a proton, emitting an electron and an antineutrino. Carbon-14 therefore becomes nitrogen-14: Z rises from 6 to 7 but A stays 14. Gamma emission removes excitation without changing either count; alpha emission removes two protons and two neutrons. Fission splits a heavy nucleus, while fusion joins light nuclei. Both can release energy when the products are more tightly bound. Fission products can require long-term waste management; fusion neutrons can also activate materials.',
    [
      ('Before beta-minus', '6 protons, 8 neutrons'),
      ('After beta-minus', '7 protons, 7 neutrons')
    ],
    [
      ExamProblem(
          'A nucleus with A = 24 and Z = 11 undergoes beta-minus decay followed by gamma emission. What are its final counts?',
          'A = 24, Z = 12',
          'A = 23, Z = 12',
          'A = 24, Z = 10',
          'The neutron-to-proton change raises Z by one. Neither step removes a nucleon.',
          'The emitted electron is not a proton leaving the nucleus.'),
      ExamProblem(
          'A chart shows a parent with A = 210, Z = 84 and a daughter with A = 206, Z = 82 after one decay. Which emission accounts for both changes?',
          'An alpha particle',
          'A beta-minus particle and antineutrino',
          'A gamma photon',
          'The missing four nucleons include two protons. That combination is a helium nucleus, or alpha particle.',
          'Gamma emission carries energy but cannot remove four nucleons.'),
    ],
    prerequisite: 'physics4.modern.atom',
  ),
};
