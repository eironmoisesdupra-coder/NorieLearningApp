import '../domain/numeric_answer.dart';
import '../domain/science_lesson.dart';

part 'earth_lesson.dart';
part 'earth_one.dart';
part 'earth_two.dart';
part 'earth_three.dart';
part 'earth_four.dart';

const motionLessons = [_journey, _position, _velocity, _prediction];

final List<ScienceCourse> earthCourses = [
  ScienceCourse('ESS 1', 'Earth materials, systems and resources', _essOne),
  ScienceCourse('ESS 2', 'Dynamic Earth and geological history', [
    ..._essTwoOpening,
    const ScienceUnit('Plate Tectonics & Earthquake Evidence',
        'Compare plate motions, trace a Philippine trench and interpret earthquake records.',
        period: 'Q3', lessons: [_plates, _slab, _waves, _shaking]),
    ..._essTwoRemaining,
  ]),
  ScienceCourse('ESS 3', 'Ocean, atmosphere, climate and risk', _essThree),
  ScienceCourse('ESS 4', 'The Solar System, stars and the universe', _essFour),
];

const _journey = ScienceLesson(
  id: 'physics1.motion.journey',
  title: 'Distance, Displacement & Average Velocity',
  minutes: 12,
  hook:
      'A runner leaves the school gate, turns around at a sari-sari store and finishes back at the gate. Her watch records a run, yet one measure of motion is zero.',
  guess: HookGuess(
      'What is zero for this round trip?',
      ['Displacement', 'Distance', 'Elapsed time'],
      'Her final position equals her starting position, even though she covered ground.'),
  goals: [
    'Use a signed coordinate to describe a trip along a line.',
    'Calculate distance, displacement, average speed and average velocity.'
  ],
  cards: [
    LearnCard('Set up a number line',
        'Choose a fixed origin and a positive direction. On this street the gate is zero and east is positive. The store is west of the gate. A negative position tells you where someone is, not which way they are walking.',
        diagram: [
          ('West • store', 'x = −30 m'),
          ('Gate', 'x = 0 m'),
          ('East • court', 'x = +50 m')
        ],
        quickCheck: QuickCheck('How far apart are the store and court?',
            '80 m: 30 m to the gate, then another 50 m.')),
    LearnCard('Follow the turns',
        'Displacement Δx means final position minus initial position. From gate to court to store, Δx = −30 − 0 = −30 m. Distance counts each stretch without its sign: 50 + 80 = 130 m.',
        quickCheck: QuickCheck(
            'What if the trip ended at the court instead of continuing west?',
            'From gate straight to court: distance 50 m, displacement +50 m.')),
    LearnCard('Two averages, one clock',
        'Divide distance by total elapsed time for average speed. Divide displacement by the same time for average velocity. Include pauses. For the 130 m trip in 100 s these are 1.3 m/s and −0.3 m/s respectively. A vector such as velocity carries direction; speed is a scalar.'),
  ],
  worked: WorkedExample(
      problem:
          'A walker starts at −10 m, reaches +20 m and returns to +5 m in 30 s total. Find both averages.',
      steps: [
        'First leg: 20 − (−10) = +30 m. Second: 5 − 20 = −15 m.',
        'Distance = 30 + 15 = 45 m. Displacement = 5 − (−10) = +15 m.',
        'Divide each by 30 s: 45/30 = 1.5 and 15/30 = 0.5.'
      ],
      answer: 'Average speed 1.5 m/s; average velocity +0.5 m/s.'),
  yourTurn: GuidedProblem(
      hints: [
        'Mark the endpoint relative to the start.',
        'Use signed displacement, then include the pause in the time.'
      ],
      item: NumericItem(
          'East is positive. Walk 15 m west in 5 s, pause 2 s, then walk 5 m east in 3 s. Average velocity?',
          NumericKey(-1),
          'Net motion = −15 + 5 = −10 m. Divide by 10 s.',
          unit: 'm/s')),
  mistakes: [
    CommonMistake('A negative coordinate means moving west.',
        'At −5 m you could be standing still or walking either way.'),
    CommonMistake('Average the speeds of the two legs.',
        'Use total distance over total time. Equal weighting only works for equal durations.'),
  ],
  recap:
      'Add leg lengths for distance. Subtract endpoint coordinates for displacement. Divide each by the full time for its average rate.',
  cheatSheet: CheatSheet(
      formulas: [
        ('Displacement', 'Δx = x final − x initial'),
        ('Average speed', 'distance / Δt'),
        ('Average velocity', 'Δx / Δt')
      ],
      tips: [
        'Mark positive first.',
        'Split the route at every turn.',
        'Count stops on the clock.'
      ],
      funFact:
          'Moving the origin changes both coordinates by the same amount, so the displacement stays the same.'),
  practice: [
    NumericItem(
        'From −7 m to −2 m, what is Δx?', NumericKey(5), '−2 − (−7) = +5 m.',
        unit: 'm'),
    NumericItem('Travel from 6 m to 2 m to 9 m. Total distance?',
        NumericKey(11), 'The legs are 4 m and 7 m.',
        unit: 'm'),
    NumericItem('Travel from 6 m to 2 m to 9 m. Net displacement?',
        NumericKey(3), '9 − 6 = +3 m.',
        unit: 'm'),
    ChoiceItem(
        'A cyclist passes x = 0. What is known?',
        ['At the origin', 'At rest', 'Turning back'],
        'The coordinate gives location only.'),
    NumericItem('A cart covers 72 m in 24 s. Average speed?', NumericKey(3),
        '72/24 = 3 m/s.',
        unit: 'm/s'),
    NumericItem('A train goes from +60 m to 0 m in 12 s. Average velocity?',
        NumericKey(-5), '(0 − 60)/12 = −5 m/s.',
        unit: 'm/s'),
    NumericItem('Walk 24 m in 12 s and wait 4 s. Average speed overall?',
        NumericKey(1.5), '24/(12 + 4) = 1.5 m/s.',
        unit: 'm/s'),
    ChoiceItem(
        'Which trip has distance equal to the magnitude of displacement?',
        ['West only, with a pause', 'West then east', 'A nonzero round trip'],
        'Only a reversal causes some distance to cancel in displacement.'),
  ],
  mastery: [
    NumericItem('From −12 m via +6 m to −4 m, find total distance.',
        NumericKey(28), '18 m outward plus 10 m back.',
        unit: 'm'),
    NumericItem('A cart goes from −12 m to −4 m in 16 s. Average velocity?',
        NumericKey(0.5), 'The net change is +8 m in 16 s.',
        unit: 'm/s'),
    NumericItem(
        'A student walks 30 m out and 30 m back in 25 s, then rests 5 s. Overall average speed?',
        NumericKey(2),
        '60 m divided by 30 s.',
        unit: 'm/s'),
    ChoiceItem(
        'If west replaces east as positive, which quantity changes sign for an eastward trip?',
        ['Average velocity', 'Distance', 'Average speed'],
        'Only velocity here includes direction.'),
    ChoiceItem(
        'Average velocity is zero over one minute. What must be true?',
        [
          'Start and finish coincide',
          'No movement occurred',
          'Distance was 60 m'
        ],
        'Net displacement must be zero; the path is unknown.'),
  ],
  daily: [
    ChoiceItem(
        'Two runners finish together after starting together at the same gate. One doubled back for a cap. What must match?',
        ['Average velocity', 'Distance', 'Average speed'],
        'Same endpoints and elapsed time give the same average velocity despite the detour.'),
    ChoiceItem(
        'A jeepney spends 1 min at 10 m/s and 3 min at 2 m/s. Why is its average speed below 6 m/s?',
        [
          'More time at the slower speed',
          'The faster part contributes no distance',
          'The times must be multiplied'
        ],
        'The weighted average is (10 × 1 + 2 × 3)/4 = 4 m/s.'),
  ],
  speed: [
    ChoiceItem(
        'Δx from +3 m to −1 m?', ['−4 m', '+4 m', '−2 m'], '−1 − 3 = −4.'),
    ChoiceItem('Speed for 18 m in 6 s?', ['3 m/s', '12 m/s', '108 m/s'],
        'Divide 18 by 6.'),
    ChoiceItem('Which includes direction?', ['Velocity', 'Distance', 'Time'],
        'Velocity is a vector.'),
  ],
);

const _position = ScienceLesson(
  id: 'physics1.motion.position',
  title: 'Reading Position–Time Graphs',
  minutes: 13,
  hook:
      'A motion sensor draws a line climbing across a screen while a cart rolls on a level floor. What is really climbing?',
  guess: HookGuess(
      'What does a rising position–time line mean?',
      ['Position increases', 'The floor slopes up', 'Speed must increase'],
      'The vertical axis measures position along the track, not floor height.'),
  goals: [
    'Sketch a position–time graph from measurements.',
    'Calculate slopes and distinguish interval velocity from instantaneous velocity.'
  ],
  cards: [
    LearnCard('Plot a cart journey',
        'Put time in seconds across and position in metres up. Plot these (time, position) pairs and join consecutive points with straight segments for this model. Trace up, across, then down: the cart moves forward, waits, then returns partway.',
        visual: 'position-time',
        diagram: [
          ('A • 0 s', '−2 m'),
          ('B • 2 s', '+4 m'),
          ('C • 5 s', '+4 m'),
          ('D • 7 s', '0 m')
        ],
        quickCheck: QuickCheck('When is the cart stationary?',
            'From 2 to 5 s: the line is horizontal at +4 m.')),
    LearnCard('Read rise over run',
        'Slope is change in position divided by change in time. AB rises 6 m in 2 s, so v = +3 m/s. CD falls 4 m in 2 s, so v = −2 m/s. Compare absolute slopes for speed, using the same axis scales.',
        quickCheck: QuickCheck('Which segment is fastest?',
            'AB: its slope magnitude is 3 m/s, greater than 0 or 2 m/s.')),
    LearnCard('Zoom in on a curve',
        'The line joining two points on a curve is a secant. Its slope gives average velocity between them. A tangent follows the curve’s local direction at one instant. Its slope gives instantaneous velocity. At a smooth peak, a horizontal tangent signals zero velocity just then.'),
  ],
  worked: WorkedExample(
      problem:
          'A straight segment runs from (3 s, 14 m) to (7 s, 2 m). Find velocity and position at 5 s.',
      steps: [
        'Rise = 2 − 14 = −12 m. Run = 7 − 3 = 4 s.',
        'Slope = −12/4 = −3 m/s throughout the straight segment.',
        'At 5 s, 2 s have passed since the first point. Add (−3)(2) to 14 m.'
      ],
      answer: 'Velocity −3 m/s; position +8 m.'),
  yourTurn: GuidedProblem(
      hints: [
        'Use the change in each coordinate.',
        'Divide vertical change by horizontal change.'
      ],
      item: NumericItem(
          'A position graph connects (4 s, −8 m) to (10 s, +4 m). Average velocity?',
          NumericKey(2),
          'Rise 12 m over run 6 s gives +2 m/s.',
          unit: 'm/s')),
  mistakes: [
    CommonMistake('The highest point is the fastest.',
        'Height gives position. Compare absolute slopes for speed.'),
    CommonMistake('Divide the final position by the final time.',
        'Subtract the starting values first, unless both are zero.'),
  ],
  recap:
      'On x versus t, height locates the object. Slope gives velocity. A secant covers an interval; a tangent captures an instant.',
  cheatSheet: CheatSheet(
      formulas: [
        ('Slope', '(x₂ − x₁)/(t₂ − t₁)'),
        ('Straight segment', 'x = x₁ + v(t − t₁)')
      ],
      tips: [
        'Read axis labels first.',
        'Use two well-separated points on a straight line.',
        'Compare steepness only on matching scales.'
      ],
      funFact:
          'Two position traces that cross at the same time and coordinate show a meeting, even if their slopes differ.'),
  practice: [
    ChoiceItem(
        'Which axis usually holds time on an x–t plot?',
        ['Horizontal', 'Vertical', 'Neither'],
        'Time is the independent variable here.'),
    NumericItem('Position rises from 4 to 16 m over 3 s. Slope?', NumericKey(4),
        '12 m divided by 3 s.',
        unit: 'm/s'),
    NumericItem('Position falls from 9 to −6 m over 5 s. Average velocity?',
        NumericKey(-3), '−15 m divided by 5 s.',
        unit: 'm/s'),
    ChoiceItem(
        'A horizontal x–t line at −6 m means what?',
        [
          'Rest west of zero if east is positive',
          'Moving at −6 m/s',
          'Returning to zero'
        ],
        'Position stays fixed at −6 m.'),
    ChoiceItem(
        'A rising x–t curve gradually flattens. What happens?',
        [
          'Positive velocity decreases toward zero',
          'Velocity becomes more negative',
          'Speed stays fixed'
        ],
        'The positive slope shrinks.'),
    NumericItem(
        'At 2 s, x = 5 m. A straight x–t line has slope +4 m/s. Find x at 5 s.',
        NumericKey(17),
        '5 + 4 × 3 = 17 m.',
        unit: 'm'),
    ChoiceItem(
        'How do you find velocity at one instant on a smooth x–t curve?',
        ['Tangent slope', 'Area under the curve', 'Height alone'],
        'A tangent captures local rate of change.'),
    NumericItem(
        'A tangent passes through (1 s, 12 m) and (5 s, 4 m). Instantaneous velocity at contact?',
        NumericKey(-2),
        'The tangent slope is (4 − 12)/(5 − 1).',
        unit: 'm/s'),
  ],
  mastery: [
    NumericItem(
        'A straight x–t segment links (2 s, +7 m) and (8 s, −5 m). Velocity?',
        NumericKey(-2),
        '−12 m over 6 s gives −2 m/s.',
        unit: 'm/s'),
    NumericItem(
        'A straight x–t line joins (1 s, −4 m) and (7 s, 14 m). Position at 3 s?',
        NumericKey(2),
        'Slope is 3 m/s. After 2 s, x = −4 + 6.',
        unit: 'm'),
    ChoiceItem(
        'Which straight x–t segment represents the greatest speed?',
        ['−15 m in 3 s', '+12 m in 4 s', '+8 m in 2 s'],
        'The absolute slopes are 5, 3 and 4 m/s.'),
    ChoiceItem(
        'An x–t curve has a smooth peak at 8 s and then descends. What occurs at 8 s?',
        [
          'Instantaneous velocity is zero',
          'Position is zero',
          'Speed is greatest'
        ],
        'The tangent is horizontal at the peak.'),
    NumericItem(
        'Positions at 0, 3 and 9 s are 5, 20 and 14 m. Average velocity over all 9 s?',
        NumericKey(1),
        'Use the endpoint secant: (14 − 5)/9.',
        unit: 'm/s'),
  ],
  daily: [
    ChoiceItem(
        'Two straight position traces are parallel, one 5 m above the other on the same axes. What stays equal?',
        ['Velocities', 'Positions', 'Distances from the origin'],
        'Parallel lines have equal signed slopes; the vertical gap stays 5 m.'),
    ChoiceItem(
        'A sensor records x = 3 m at both 1 s and 5 s, with no readings between. Which conclusion is justified?',
        [
          'Average velocity was zero',
          'The object rested throughout',
          'It reversed exactly once'
        ],
        'Equal endpoints fix the secant slope, not the path between samples.'),
  ],
  speed: [
    ChoiceItem('Units of x–t slope with metres and seconds?',
        ['m/s', 'm', 'm/s²'], 'Position change divided by time.'),
    ChoiceItem('Falling x–t line: velocity sign?',
        ['Negative', 'Positive', 'Zero'], 'Position falls as time advances.'),
    ChoiceItem('A flat x–t segment lasts from 3 to 8 s. Rest time?',
        ['5 s', '8 s', '11 s'], '8 − 3 = 5 s.'),
  ],
);

const _velocity = ScienceLesson(
  id: 'physics1.motion.velocity',
  title: 'Velocity–Time Graphs: Slope & Area',
  minutes: 14,
  hook:
      'An elevator descends but slows as it approaches the lobby. If up is positive, the velocity graph rises while the elevator goes down.',
  guess: HookGuess(
      'Its velocity changes from −3 to −1 m/s. What is the acceleration sign?',
      ['Positive', 'Negative', 'Zero'],
      'The change is −1 − (−3) = +2 m/s.'),
  goals: [
    'Calculate acceleration from a velocity–time slope.',
    'Use signed area for displacement and absolute areas for distance.'
  ],
  cards: [
    LearnCard('Change the vertical axis',
        'Now plot velocity upward against time across. Join the rows with straight lines. From A to B the slope is (4 − 0)/2 = +2 m/s². Each second adds 2 m/s. From B to C, velocity is constant, so acceleration is zero.',
        visual: 'velocity-time',
        diagram: [
          ('A • 0 s', '0 m/s'),
          ('B • 2 s', '+4 m/s'),
          ('C • 5 s', '+4 m/s'),
          ('D • 7 s', '0 m/s'),
          ('E • 8 s', '−2 m/s')
        ],
        quickCheck: QuickCheck('When does direction change?',
            'At D, 7 s. Velocity crosses zero from positive to negative.')),
    LearnCard('Compare both signs',
        'From C through E the slope is −2 m/s². Before D, positive velocity shrinks toward zero. After D, negative velocity grows in magnitude. Matching signs of velocity and acceleration mean increasing speed; opposite signs mean decreasing speed.',
        quickCheck: QuickCheck('What is the speed at E?',
            '2 m/s. Speed is the magnitude of velocity.')),
    LearnCard('Count the area to the time axis',
        'Height × width has units (m/s) × s = m. The AB triangle gives ½ × 2 × 4 = 4 m; BC rectangle gives 3 × 4 = 12 m; CD triangle gives 4 m. DE lies below zero, contributing −1 m. Displacement is 19 m; distance is 21 m.'),
  ],
  worked: WorkedExample(
      problem:
          'Velocity falls linearly from +6 to −2 m/s in 4 s. Find acceleration, displacement and distance.',
      steps: [
        'Slope = (−2 − 6)/4 = −2 m/s².',
        'Losing 2 m/s each second takes 3 s to reach zero. The final second is below the axis.',
        'Positive triangle = ½ × 3 × 6 = 9 m. Negative triangle contributes −½ × 1 × 2 = −1 m.',
        'Add signed areas for displacement and magnitudes for distance.'
      ],
      answer: 'Acceleration −2 m/s²; displacement +8 m; distance 10 m.'),
  yourTurn: GuidedProblem(
      hints: [
        'Split the graph where velocity reaches zero.',
        'Subtract the below-axis triangle from the above-axis triangle.'
      ],
      item: NumericItem(
          'Velocity falls linearly from +4 m/s at 0 s to zero at 2 s, then to −2 m/s at 3 s. Displacement?',
          NumericKey(3),
          '½ × 2 × 4 − ½ × 1 × 2 = 3 m.',
          unit: 'm')),
  mistakes: [
    CommonMistake('Flat always means stopped.',
        'On a v–t graph a flat line means constant velocity; only zero height means stopped.'),
    CommonMistake('Negative acceleration always slows an object.',
        'It increases speed when velocity is also negative.'),
  ],
  recap:
      'Velocity–time height gives velocity, slope gives acceleration, and signed area gives displacement. Split at zero for distance.',
  cheatSheet: CheatSheet(
      formulas: [
        ('Average acceleration', 'a = Δv / Δt'),
        ('Rectangle', 'Δx = v × Δt'),
        ('Triangle from zero', 'Δx = ½ × Δt × signed height')
      ],
      tips: [
        'Check what the vertical axis measures.',
        'Mark zero crossings.',
        'Keep areas below zero negative for displacement.'
      ],
      funFact:
          'A straight sloping velocity line can correspond to a curved position graph.'),
  practice: [
    NumericItem('Velocity rises from 2 to 14 m/s in 4 s. Average acceleration?',
        NumericKey(3), '(14 − 2)/4 = 3 m/s².',
        unit: 'm/s²'),
    NumericItem(
        'Velocity changes from −3 to −9 m/s in 3 s. Average acceleration?',
        NumericKey(-2),
        '(−9 + 3)/3 = −2 m/s².',
        unit: 'm/s²'),
    ChoiceItem(
        'Velocity −7 m/s and acceleration +1 m/s²: how is speed changing now?',
        ['Decreasing', 'Increasing', 'Constant'],
        'Velocity is moving toward zero.'),
    NumericItem('A flat v–t line at −4 m/s lasts 6 s. Displacement?',
        NumericKey(-24), 'Signed rectangle: −4 × 6.',
        unit: 'm'),
    NumericItem(
        'A straight v–t line rises from zero to 10 m/s over 3 s. Distance?',
        NumericKey(15),
        'Triangle area = ½ × 3 × 10.',
        unit: 'm'),
    ChoiceItem(
        'A v–t line crosses from below to above zero. What changed?',
        [
          'Direction of motion',
          'Sign of position necessarily',
          'Time direction'
        ],
        'Velocity changes sign, but the initial position is unknown.'),
    NumericItem('Signed v–t areas are +12 m and −7 m. Displacement?',
        NumericKey(5), '12 − 7 = 5 m.',
        unit: 'm'),
    NumericItem(
        'A v–t plot has 12 m of area above zero and 7 m below. Distance?',
        NumericKey(19),
        'Count both area magnitudes: 12 + 7.',
        unit: 'm'),
  ],
  mastery: [
    NumericItem(
        'A v–t line joins (2 s, −5 m/s) and (7 s, +10 m/s). Acceleration?',
        NumericKey(3),
        '15 m/s gained in 5 s.',
        unit: 'm/s²'),
    NumericItem(
        'Velocity rises uniformly from 2 to 8 m/s over 4 s. Displacement?',
        NumericKey(20),
        'Rectangle 2 × 4 plus triangle ½ × 4 × 6 gives 20 m.',
        unit: 'm'),
    NumericItem(
        'Velocity decreases linearly from +4 to −4 m/s in 4 s. Distance traveled?',
        NumericKey(8),
        'Two triangles each have area magnitude ½ × 2 × 4 = 4 m.',
        unit: 'm'),
    ChoiceItem(
        'A v–t graph slopes down entirely below zero. What is happening?',
        [
          'Speed increases in the negative direction',
          'Speed decreases in the negative direction',
          'The object has stopped'
        ],
        'Increasingly negative velocity has greater magnitude.'),
    NumericItem(
        'A cart starts at x = 6 m. Its v–t areas are +10 m then −18 m. Final position?',
        NumericKey(-2),
        'Add displacement to the start: 6 + 10 − 18.',
        unit: 'm'),
  ],
  daily: [
    ChoiceItem(
        'Two carts start side by side. One moves at 3 m/s for 4 s; the other rises uniformly from 0 to 6 m/s over the same time. Who ends farther forward?',
        [
          'They finish together',
          'The constant-speed cart',
          'The accelerating cart'
        ],
        'The rectangle and triangle each cover 12 m of signed area.'),
    ChoiceItem(
        'A cart moves west and speeds up steadily. With east positive, which v–t trace fits?',
        [
          'Below zero and sloping down',
          'Below zero and sloping up',
          'Above zero and sloping down'
        ],
        'West means negative velocity. Growing speed makes it more negative.'),
  ],
  speed: [
    ChoiceItem(
        'Slope of velocity versus time?',
        ['Acceleration', 'Displacement', 'Speed'],
        'Slope measures change in velocity per second.'),
    ChoiceItem(
        'Signed area under v versus t?',
        ['Displacement', 'Acceleration', 'Elapsed time'],
        'Velocity multiplied by time gives signed length.'),
    ChoiceItem('Constant −8 m/s: acceleration?',
        ['0 m/s²', '−8 m/s²', '+8 m/s²'], 'Velocity does not change.'),
  ],
);

const _prediction = ScienceLesson(
  id: 'physics1.motion.prediction',
  title: 'Predicting Motion at Constant Acceleration',
  minutes: 15,
  hook:
      'A lab cart already moves when a timer starts. How far will it roll while its speed steadily increases?',
  guess: HookGuess(
      'Velocity rises uniformly from 2 to 6 m/s in 2 s. Which speed gives the same distance if held constant?',
      ['4 m/s', '6 m/s', '2 m/s'],
      'A straight velocity line has average height halfway between its endpoints.'),
  goals: [
    'Check when a constant-acceleration model is justified.',
    'Choose and solve an equation for velocity, displacement or stopping distance.'
  ],
  cards: [
    LearnCard('Test the model',
        'This cart gains 2 m/s every second, consistent with a constant acceleration of +2 m/s². Call initial velocity u, final velocity v and elapsed time t. Rearranging a = (v − u)/t gives v = u + at.',
        diagram: [
          ('0 s', 'u = +3 m/s'),
          ('1 s', '+5 m/s'),
          ('2 s', '+7 m/s'),
          ('3 s', 'v = +9 m/s')
        ],
        quickCheck: QuickCheck('If this pattern continues, what is v at 4 s?',
            '3 + 2 × 4 = 11 m/s.')),
    LearnCard('Turn the graph into a formula',
        'Under a straight velocity line, a rectangle contributes ut and the change contributes a signed triangle ½(at)t. Thus Δx = ut + ½at². Equivalently, Δx = ½(u + v)t. For the first 3 s above, average velocity is 6 m/s, giving 18 m.',
        quickCheck: QuickCheck(
            'If initial x is −5 m, where does the cart finish at 3 s?',
            '−5 + 18 = +13 m.')),
    LearnCard('When time is missing',
        'Multiply 2Δx = (u + v)t by a. Replace at with v − u to get 2aΔx = (u + v)(v − u) = v² − u². This relates displacement to velocities without time. A square loses direction; use the situation to choose a velocity sign.'),
  ],
  worked: WorkedExample(
      problem:
          'A model train moving at +8 m/s slows at a constant −2 m/s² until stopped. How far does it go?',
      steps: [
        'Take the original direction as positive. At the stop v = 0, and time is unknown.',
        'Use v² − u² = 2aΔx. Substitute 0 − 64 = 2(−2)Δx.',
        'Divide −64 by −4. Check: stopping time = (0 − 8)/(−2) = 4 s, average velocity = 4 m/s.'
      ],
      answer: 'The train advances 16 m before stopping.'),
  yourTurn: GuidedProblem(
      hints: [
        'Use Δx = ut + ½at².',
        'Square 4 s before multiplying the acceleration term.'
      ],
      item: NumericItem(
          'A cart starts at +2 m/s with constant acceleration +3 m/s² for 4 s. Displacement?',
          NumericKey(32),
          '2 × 4 + ½ × 3 × 16 = 8 + 24 = 32 m.',
          unit: 'm')),
  mistakes: [
    CommonMistake('Multiply final velocity by the whole time.',
        'Use the average of the endpoints only for a linear velocity change.'),
    CommonMistake('Keep the same acceleration after a train parks.',
        'End the slowing interval at rest. Model the parked interval separately with zero acceleration.'),
  ],
  recap:
      'For constant acceleration, velocity changes linearly. Choose a formula that leaves just one unknown, keep signs and check the answer against a velocity graph.',
  cheatSheet: CheatSheet(
      formulas: [
        ('Velocity', 'v = u + at'),
        ('Displacement', 'Δx = ut + ½at²'),
        ('No time given', 'v² = u² + 2aΔx')
      ],
      tips: [
        'Write known values with signs.',
        'Use seconds, metres and m/s consistently.',
        'Split intervals when acceleration changes.'
      ],
      funFact:
          'From rest with constant acceleration, doubling elapsed time quadruples the distance.'),
  practice: [
    NumericItem('From rest at constant +4 m/s² for 3 s, find v.',
        NumericKey(12), '0 + 4 × 3 = 12 m/s.',
        unit: 'm/s'),
    NumericItem('With u = −6 m/s and constant a = +2 m/s², when is v zero?',
        NumericKey(3), '0 = −6 + 2t gives t = 3 s.',
        unit: 's'),
    NumericItem('From rest at constant +2 m/s² for 5 s, find Δx.',
        NumericKey(25), '½ × 2 × 25 = 25 m.',
        unit: 'm'),
    NumericItem(
        'Velocity changes uniformly from +4 to +12 m/s over 6 s. Find Δx.',
        NumericKey(48),
        'Mean velocity 8 m/s times 6 s.',
        unit: 'm'),
    NumericItem(
        'A glider starts at +10 m/s and slows uniformly to rest over 25 m. Acceleration?',
        NumericKey(-2),
        '(0 − 100)/(2 × 25) = −2 m/s².',
        unit: 'm/s²'),
    ChoiceItem(
        'Which velocity readings at equal time intervals fit constant acceleration?',
        ['−4, −1, +2 m/s', '0, 1, 4 m/s', '6, 3, 1 m/s'],
        'Only the first sequence has equal changes of +3 m/s.'),
    ChoiceItem(
        'Given initial velocity, acceleration and displacement, which equation omits time?',
        ['v² = u² + 2aΔx', 'v = u + at', 'Δx = ut + ½at²'],
        'The squared-velocity equation eliminates t.'),
    NumericItem(
        'A cart starts at x = −3 m with u = 1 m/s and constant a = 2 m/s². Position after 2 s?',
        NumericKey(3),
        '−3 + 1 × 2 + ½ × 2 × 4 = 3 m.',
        unit: 'm'),
  ],
  mastery: [
    NumericItem(
        'A lift starts at −5 m/s with constant a = +1.5 m/s². Velocity after 2 s?',
        NumericKey(-2),
        '−5 + 1.5 × 2 = −2 m/s.',
        unit: 'm/s'),
    NumericItem(
        'A tram moving at +12 m/s slows at −3 m/s² until rest. Stopping distance?',
        NumericKey(24),
        '(0 − 144)/(−6) = 24 m.',
        unit: 'm'),
    NumericItem(
        'A cart starts at +3 m/s and accelerates uniformly at +2 m/s² over +10 m. Final speed?',
        NumericKey(7),
        'v² = 9 + 40 = 49. Speed is the positive square root.',
        unit: 'm/s'),
    NumericItem(
        'From rest a cart accelerates at +2 m/s² for 2 s, then coasts at that velocity for 3 s. Total displacement?',
        NumericKey(16),
        'First 4 m, then 4 m/s × 3 s = 12 m more.',
        unit: 'm'),
    ChoiceItem(
        'Only initial and final velocities are known for a curved v–t trace. Why might their mean fail?',
        [
          'The curve need not enclose the straight-line area',
          'Velocity cannot be averaged',
          'Time must be negative'
        ],
        'Average velocity depends on the entire signed area divided by duration.'),
  ],
  daily: [
    ChoiceItem(
        'Two carts stop under equal constant deceleration magnitudes. One starts twice as fast. How does its stopping distance compare?',
        ['Four times as far', 'Twice as far', 'The same'],
        'For a stop, distance = initial speed squared divided by twice the deceleration magnitude.'),
    ChoiceItem(
        'A cart accelerates uniformly from rest for 2 s, then coasts for 2 s. Compared with the first interval, how far does it coast?',
        ['Twice as far', 'Equally far', 'Half as far'],
        'On a v–t graph the rectangle has twice the area of the triangle with equal base and height.'),
  ],
  speed: [
    ChoiceItem('At rest initially: value of u?', ['0 m/s', '1 m/s', '9.8 m/s'],
        'Rest means zero initial velocity.'),
    ChoiceItem('Constant +3 m/s² for 2 s: Δv?',
        ['+6 m/s', '+5 m/s', '+1.5 m/s'], 'Δv = at = 3 × 2.'),
    ChoiceItem('Uniform change from 4 to 10 m/s: mean velocity?',
        ['7 m/s', '6 m/s', '14 m/s'], 'Half the sum is 7 m/s.'),
  ],
);

const _plates = ScienceLesson(
  id: 'earth1.tectonics.plates',
  title: 'Plate Motion from GPS Evidence',
  minutes: 13,
  hook:
      'Two survey markers both move east. Can the ground between them still be shortening? Use synthetic GPS measurements to test the idea.',
  guess: HookGuess(
      'A western marker moves east faster than an eastern marker. What happens to their east–west gap?',
      ['It shrinks', 'It grows', 'It stays fixed'],
      'The marker behind catches up. Relative motion matters.'),
  goals: [
    'Distinguish convergence, divergence and sideways slip.',
    'Use signed velocities in one reference frame to test for shortening.'
  ],
  cards: [
    LearnCard('What moves?',
        'A tectonic plate is a slab of lithosphere: crust plus rigid uppermost mantle. Beneath it, hotter solid rock can deform slowly. Satellite positioning, including GPS, tracks tiny movements of anchored receivers over years. Comparing receivers requires the same reference frame.',
        quickCheck: QuickCheck('Why observe for years?',
            'Millimetres of yearly change become easier to distinguish from measurement noise over longer intervals.')),
    LearnCard('Subtract the arrows',
        'Synthetic example: west and east markers straddle a north–south boundary. East is positive. Subtract west velocity from east velocity to get the rate of change of their east–west gap. A negative result means shortening, even though both arrows point east.',
        diagram: [
          ('West marker →', '+28 mm/yr'),
          ('East marker →', '+10 mm/yr'),
          ('Gap rate', '10 − 28 = −18 mm/yr')
        ],
        quickCheck: QuickCheck('How much shortening in 5 years at this rate?',
            '18 × 5 = 90 mm, or 9 cm.')),
    LearnCard('Resolve the motion',
        'Across a boundary, closing means convergence and opening means divergence. Relative motion parallel to it produces sideways shear. Oblique motion combines components. In the Philippines, convergence occurs at trenches while the Philippine Fault accommodates left-lateral slip. Facing across that fault, the far side moves to your left.'),
  ],
  worked: WorkedExample(
      problem:
          'Synthetic GPS: across a north–south boundary, west station W goes 12 mm/yr west and east station E goes 8 mm/yr east. Estimate the gap change over 6 years.',
      steps: [
        'Take east as positive: W = −12, E = +8 mm/yr.',
        'Gap rate = E − W = 8 − (−12) = +20 mm/yr. Positive means widening.',
        'Multiply by 6 years: +120 mm. Divide by 10 to get centimetres.'
      ],
      answer: 'The gap widens by 12 cm if the rates persist.'),
  yourTurn: GuidedProblem(
      hints: [
        'Write both velocities with east positive.',
        'Subtract the western value from the eastern value.'
      ],
      item: NumericItem(
          'Synthetic markers: W moves east 15 mm/yr; E moves west 5 mm/yr. Signed east–west gap rate?',
          NumericKey(-20),
          '−5 − 15 = −20 mm/yr, indicating shortening.',
          unit: 'mm/yr')),
  mistakes: [
    CommonMistake('Both markers point east, so no strain is possible.',
        'Compare their rates. The trailing marker may gain ground.'),
    CommonMistake('Any shortening proves subduction.',
        'Shortening can also result from folding or faulting. Look for depth and trench evidence.'),
  ],
  recap:
      'Compare velocities relative to each other. Separate motion across the boundary from motion along it. All numerical surveys here are synthetic.',
  cheatSheet: CheatSheet(
      formulas: [
        ('East–west gap rate', 'v east marker − v west marker'),
        ('Gap change', 'rate × years'),
        ('Length', '10 mm = 1 cm')
      ],
      tips: [
        'Use one reference frame.',
        'Label east positive before subtracting.',
        'Compare independent geological evidence.'
      ],
      funFact:
          'A receiver can move with a plate even when it appears perfectly fixed to its local bedrock.'),
  practice: [
    ChoiceItem(
        'What forms the lithosphere?',
        [
          'Crust and rigid uppermost mantle',
          'Only ocean water',
          'Only continental crust'
        ],
        'Rigid upper mantle travels with the crust.'),
    ChoiceItem(
        'Why express GPS velocities in the same frame?',
        [
          'To compare like directions and rates',
          'To make all sites stationary',
          'To remove all measurement error'
        ],
        'Different moving origins can distort a direct comparison.'),
    NumericItem(
        'Synthetic east velocities W = +8, E = +11 mm/yr. Signed gap rate?',
        NumericKey(3),
        '11 − 8 = +3 mm/yr.',
        unit: 'mm/yr'),
    NumericItem(
        'Synthetic east velocities W = −4, E = −10 mm/yr. Signed gap rate?',
        NumericKey(-6),
        '−10 − (−4) = −6 mm/yr.',
        unit: 'mm/yr'),
    NumericItem(
        'Synthetic widening of 9 mm/yr lasts 10 years. How many centimetres?',
        NumericKey(9),
        '90 mm is 9 cm.',
        unit: 'cm'),
    ChoiceItem(
        'Blocks slide past parallel to a vertical fault. Dominant motion?',
        ['Strike-slip', 'Opening across the fault', 'Direct convergence'],
        'Strike-slip is sideways motion along a fault.'),
    ChoiceItem(
        'Facing across a left-lateral fault, which way does the opposite block shift?',
        ['Left', 'Right', 'Straight toward you'],
        'The name describes the apparent horizontal motion of the far side.'),
    ChoiceItem(
        'What would identify oblique convergence?',
        ['Closing plus sideways motion', 'Pure opening', 'No relative motion'],
        'The vector has both perpendicular closing and parallel components.'),
  ],
  mastery: [
    NumericItem(
        'Synthetic east velocities W = +24 and E = +9 mm/yr. Signed gap rate?',
        NumericKey(-15),
        '9 − 24 = −15 mm/yr.',
        unit: 'mm/yr'),
    NumericItem(
        'Synthetic gap rate −14 mm/yr for 5 years. How many centimetres of shortening?',
        NumericKey(7),
        'The magnitude is 70 mm, or 7 cm.',
        unit: 'cm'),
    ChoiceItem(
        'Synthetic markers west and east of a boundary move west at 11 and 3 mm/yr respectively. What happens?',
        ['Gap widens', 'Gap closes', 'Gap stays fixed'],
        '−3 − (−11) = +8 mm/yr. The western marker pulls away.'),
    ChoiceItem(
        'Which observation fits dominant motion on the Philippine Fault?',
        [
          'Left-lateral offset of stream channels',
          'Symmetric spreading at a ridge',
          'A growing ocean gap with no lateral slip'
        ],
        'Sideways displacement can separate matching channel sections.'),
    ChoiceItem(
        'Two markers have equal east velocities. What remains unresolved?',
        [
          'Relative north–south motion',
          'Whether their east–west gap rate is zero',
          'Whether their east velocities match'
        ],
        'One vector component cannot describe the full relative motion.'),
  ],
  daily: [
    ChoiceItem(
        'A new reference frame adds the same eastward velocity to both stations. What happens to their gap rate?',
        ['Unchanged', 'Doubles', 'Becomes zero'],
        'The common addition cancels when subtracting the two velocities.'),
    ChoiceItem(
        'A north–south fault shows parallel slip and a narrowing east–west gap. Why is pure strike-slip inadequate?',
        [
          'There is also motion across the fault',
          'Strike-slip requires widening',
          'GPS cannot show shortening'
        ],
        'The narrowing adds a convergent component perpendicular to the fault.'),
  ],
  speed: [
    ChoiceItem(
        'Plates moving apart?',
        ['Divergence', 'Convergence', 'Pure shear'],
        'Divergence increases separation.'),
    ChoiceItem('Convert 45 mm to centimetres.', ['4.5 cm', '45 cm', '0.45 cm'],
        'Divide millimetres by ten.'),
    ChoiceItem(
        'Dominant Philippine Fault slip?',
        ['Left-lateral', 'Right-lateral', 'Purely vertical'],
        'The opposite side shifts to the left.'),
  ],
);

const _slab = ScienceLesson(
  id: 'earth1.tectonics.slab',
  title: 'Tracing a Slab Beneath the Philippines',
  minutes: 14,
  hook:
      'An earthquake map shows dots near a trench. Turn that map sideways and add depth: the dots may trace a plate descending into the mantle.',
  guess: HookGuess(
      'Which plot best shows whether earthquakes deepen inland?',
      [
        'Depth versus inland distance',
        'Count versus day',
        'Magnitude versus year'
      ],
      'A cross-section links each earthquake’s depth to its horizontal position.'),
  goals: [
    'Infer slab dip direction from earthquake foci.',
    'Compare Philippine trench settings and estimate an apparent dip from a synthetic section.'
  ],
  cards: [
    LearnCard('Separate surface and depth',
        'A focus, or hypocenter, is where rupture begins underground. Its epicenter is the surface point directly above it. To make a cross-section, select events in a narrow strip across a trench. Plot distance from the trench horizontally and depth increasing downward.',
        quickCheck: QuickCheck(
            'Can events share an epicenter but differ in depth?',
            'Yes. Different foci can lie beneath the same surface point.')),
    LearnCard('Follow a dipping band',
        'Synthetic section inspired by the Philippine Trench east of Mindanao. Move west from the trench in equal steps. Each row adds 30 km of depth. This west-deepening band is consistent with the Philippine Sea Plate descending westward. The numbers are illustrative, not recorded events.',
        diagram: [
          ('0 km west', '10 km deep'),
          ('50 km west', '40 km deep'),
          ('100 km west', '70 km deep'),
          ('150 km west', '100 km deep')
        ],
        quickCheck: QuickCheck(
            'How much deeper is the last focus than the first?',
            '100 − 10 = 90 km. Distance from the trench is not depth.')),
    LearnCard('Compare opposite margins',
        'At the Manila Trench west of Luzon, South China Sea oceanic lithosphere descends eastward. A dipping zone of earthquakes within and near a descending slab is called a Wadati–Benioff zone. A trench plus this pattern supports subduction more strongly than a single deep focus.'),
    LearnCard('Estimate the angle',
        'For a section perpendicular to the trench, estimate dip from horizontal using tan θ = depth change / horizontal run. In the synthetic section, 90/150 = 0.6, so θ ≈ 31° using inverse tangent in degree mode. Unequal plotting scales can make the band look steeper.'),
  ],
  worked: WorkedExample(
      problem:
          'Synthetic eastward section: two foci are 20 km and 100 km east of a trench, at depths 15 km and 95 km. Estimate the apparent dip.',
      steps: [
        'The deeper focus lies farther east, so the trend dips east.',
        'Depth change = 95 − 15 = 80 km. Horizontal run = 100 − 20 = 80 km.',
        'Ratio = 80/80 = 1. Inverse tangent of 1 is 45°.'
      ],
      answer:
          'About 45° eastward. More events are needed to establish a continuous band.'),
  yourTurn: GuidedProblem(
      hints: [
        'Subtract the first depth from the last.',
        'Divide that change by the horizontal separation.'
      ],
      item: NumericItem(
          'Synthetic foci deepen from 25 to 85 km over 120 km horizontally. What is tan θ?',
          NumericKey(0.5),
          '(85 − 25)/120 = 0.5. The kilometre units cancel.')),
  mistakes: [
    CommonMistake('Use the deepest value as the depth change.',
        'Subtract the initial depth unless it is zero.'),
    CommonMistake('All Philippine trenches dip the same way.',
        'Use each section’s compass labels. The Manila and Philippine trench systems have opposite dip directions.'),
  ],
  recap:
      'Plot foci with depth increasing down. The side with progressively deeper events suggests dip direction. Check the trend against trench location and other evidence.',
  cheatSheet: CheatSheet(
      formulas: [
        ('Depth change', 'deep depth − shallow depth'),
        ('Apparent dip', 'θ = tan⁻¹(depth change / run)')
      ],
      tips: [
        'Mark east and west.',
        'Use matching length units.',
        'Look for a band, not a single outlier.'
      ],
      funFact:
          'Some earthquakes occur hundreds of kilometres deep in descending slabs, far below the thickness of ordinary oceanic crust.'),
  practice: [
    ChoiceItem(
        'What point marks the start of rupture?',
        ['Hypocenter', 'Epicenter', 'Trench axis'],
        'The hypocenter lies at the rupture origin.'),
    ChoiceItem(
        'What lies directly above the focus at the surface?',
        ['Epicenter', 'Mantle wedge', 'Plate base'],
        'The epicenter is the surface projection.'),
    ChoiceItem(
        'Which section best samples dip at a straight north–south trench?',
        ['East–west', 'North–south', 'Along the trench axis'],
        'A perpendicular cut follows the across-trench direction.'),
    NumericItem('Synthetic depths range from 18 to 78 km. Depth change?',
        NumericKey(60), '78 − 18 = 60 km.',
        unit: 'km'),
    NumericItem(
        'Synthetic depth increase 45 km over 90 km of horizontal run. Find tan θ.',
        NumericKey(0.5),
        'For the angle from horizontal, tangent is depth increase divided by horizontal run.\n45 km / 90 km = 0.5. The length units cancel.'),
    ChoiceItem(
        'Synthetic depths increase toward the west. Which way does the band dip?',
        ['West', 'East', 'Neither'],
        'The dip points toward deeper foci.'),
    ChoiceItem(
        'Which oceanic plate descends at the Philippine Trench?',
        ['Philippine Sea Plate', 'African Plate', 'Antarctic Plate'],
        'The Philippine Sea Plate subducts westward there.'),
    ChoiceItem(
        'Why not infer a slab from one deep event?',
        [
          'It cannot establish a spatial trend',
          'Deep events never occur',
          'Its epicenter must be offshore'
        ],
        'Dip requires changes in depth across locations.'),
  ],
  mastery: [
    ChoiceItem(
        'A synthetic section west of Luzon shows foci deepening eastward from a trench. Which setting fits?',
        [
          'Manila Trench subduction',
          'Westward Philippine Trench subduction',
          'Pure horizontal spreading'
        ],
        'South China Sea lithosphere dips east at the Manila Trench.'),
    NumericItem(
        'Synthetic foci at 30 and 130 km inland are 20 and 95 km deep. Calculate tan θ.',
        NumericKey(0.75),
        'Use changes between the two points: depth increases by 95 − 20 = 75 km over 130 − 30 = 100 km horizontally.\nThe angle is measured from horizontal, so tan θ = 75 km / 100 km = 0.75, a unitless ratio.'),
    NumericItem(
        'Synthetic depth increases 60 km over 60 km horizontally. Apparent dip in degrees?',
        NumericKey(45),
        'tan θ = 1, so θ = 45°.',
        unit: '°'),
    ChoiceItem(
        'Which observation most strongly supports subduction?',
        [
          'Trench beside a landward-deepening earthquake band',
          'Single shallow quake',
          'Scattered epicenters with no depths'
        ],
        'The band traces a downward path beginning near the trench.'),
    ChoiceItem(
        'A plot stretches its depth axis without changing the data. What changes?',
        [
          'Visual steepness only',
          'Calculated physical dip',
          'Actual focus depths'
        ],
        'Compute ratios from labels, not the drawn angle.'),
  ],
  daily: [
    ChoiceItem(
        'Two groups plot the same synthetic events. One puts west on the left, the other west on the right. How can they infer the same dip?',
        [
          'Follow depths using compass labels',
          'Always choose the right side',
          'Ignore horizontal locations'
        ],
        'Reversing the drawing does not change which compass direction leads to deeper events.'),
    ChoiceItem(
        'A map shows a narrow line of epicenters. What extra evidence helps distinguish a descending slab from shallow sideways faulting?',
        [
          'Systematic increase of focal depth across the belt',
          'A larger map title',
          'More precise event dates alone'
        ],
        'A depth trend reveals three-dimensional geometry missing from the surface map.'),
  ],
  speed: [
    ChoiceItem('Manila Trench slab dip direction?', ['East', 'West', 'North'],
        'Oceanic lithosphere descends toward Luzon.'),
    ChoiceItem('Depth on a standard geological section increases which way?',
        ['Down', 'Up', 'East'], 'Depth is measured below the surface.'),
    ChoiceItem(
        'A dipping seismic zone along a slab?',
        ['Wadati–Benioff zone', 'Epicenter', 'Spreading ridge'],
        'The zone traces earthquakes associated with the descending slab.'),
  ],
);

const _waves = ScienceLesson(
  id: 'earth1.tectonics.waves',
  title: 'Locating Earthquakes with P and S Waves',
  minutes: 16,
  hook:
      'A classroom network on a fictional island records two distinct arrivals from one earthquake. Their time gap can reveal distance even if the earthquake’s start time is unknown.',
  guess: HookGuess(
      'In a uniform rock model, which station has the larger S–P gap?',
      ['The farther station', 'The nearer station', 'Both gaps must match'],
      'Over a longer path the faster P wave builds a larger lead.'),
  goals: [
    'Derive a distance estimate from P and S arrival times.',
    'Use multiple distance constraints to locate a shallow source and explain uncertainty.'
  ],
  cards: [
    LearnCard('Read two arrivals',
        'A seismogram records ground motion over time. P waves compress and stretch material along the travel direction. S waves shear solid rock perpendicular to travel. In this synthetic record, pick the first P and S onsets, not the tallest peak. The faster P wave arrives first.',
        diagram: [
          ('09:14:06', 'P onset'),
          ('09:14:10', 'S onset'),
          ('09:14:13', 'Largest peak'),
          ('S minus P', '10 − 6 = 4 s')
        ],
        quickCheck: QuickCheck(
            'Why not measure from the P onset to the largest peak?',
            'Peak amplitude can occur after the S onset. We need arrival times.')),
    LearnCard('Cancel the unknown start time',
        'Use synthetic constant speeds: P = 6 km/s and S = 3 km/s along the same straight path of length d. Travel times are d/6 and d/3 seconds. Subtract arrival times: the common start cancels, leaving gap = d/3 − d/6 = d/6. Thus a 4 s gap gives 24 km.',
        quickCheck: QuickCheck('Does the factor 6 apply to every Earth model?',
            'No. Different speeds or curved paths change the travel-time relationship.')),
    LearnCard('From radius to location',
        'Path distance d reaches the focus, not the epicenter. In a flat, straight-path model the depth h and horizontal distance r form a right triangle: r = √(d² − h²). Use r as the map circle radius. For negligible depth, r ≈ d. One circle gives no bearing. Two can cross twice; a third well-placed station can resolve the ambiguity. Scientists fit real travel times using Earth models.'),
    LearnCard('Test a candidate point',
        'Synthetic map coordinates are kilometres east and north. Candidate (18, 24) is 30 km from A because 18² + 24² = 30². It lies directly north of B and east of C. All three distances match the circles. Real timing errors can leave a small region instead of a single intersection.',
        diagram: [
          ('A (0, 0)', '5 s gap → 30 km'),
          ('B (18, 0)', '4 s gap → 24 km'),
          ('C (0, 24)', '3 s gap → 18 km')
        ]),
  ],
  worked: WorkedExample(
      problem:
          'Synthetic station: P at 10:02:57, S at 10:03:05. Use straight paths, P = 6 and S = 3 km/s. Estimate path distance, origin time and map radius for a known depth of 14 km.',
      steps: [
        'Cross the minute: 3 s to 10:03:00, then 5 s more. Gap = 8 s.',
        'Distance = 6 × 8 = 48 km. P travel time = 48/6 = 8 s.',
        'Subtract 8 s from the P arrival to get 10:02:49. Check S: 48/3 = 16 s after that origin, at 10:03:05.',
        'The 48 km path is the hypotenuse. On the map, r = √(48² − 14²) = √2,108 ≈ 45.9 km. This must be shorter than the path.'
      ],
      answer:
          'Path 48 km; origin 10:02:49; map radius about 45.9 km. One station still cannot give a direction.'),
  yourTurn: GuidedProblem(
      hints: [
        'Count seconds across the minute boundary from P to S.',
        'For these speeds, d = 6 × delay. That gives the sloping path to the focus, not the map radius.',
        'Use the right triangle: square the path, subtract the squared depth and take the square root.'
      ],
      item: NumericItem(
          'Synthetic arrivals: P at 12:00:57 and S at 12:01:02. With straight paths, P = 6 km/s, S = 3 km/s and depth 18 km, how far is the epicenter from the station on a flat map?',
          NumericKey(24),
          'The gap is 3 + 2 = 5 s, so the path to the focus is 6 × 5 = 30 km. The horizontal distance is √(30² − 18²) = √576 = 24 km.',
          unit: 'km')),
  mistakes: [
    CommonMistake('Multiply the gap by the difference of the speeds.',
        'Subtract travel times: gap = d(1/vS − 1/vP).'),
    CommonMistake('One station gives the epicenter.',
        'A radius alone gives no bearing. Compare several stations.'),
  ],
  recap:
      'Pick wave onsets. The S–P delay removes the common origin time. Use a suitable speed model and several stations. All records and speeds here are synthetic.',
  cheatSheet: CheatSheet(
      formulas: [
        ('Delay', 'Δt = S arrival − P arrival'),
        ('Straight path', 'd = Δt / (1/vS − 1/vP)'),
        ('Map distance', 'r² = d² − h² = Δeast² + Δnorth²')
      ],
      tips: [
        'Convert clock differences to seconds.',
        'Use the speed model given.',
        'Check a candidate against every station.'
      ],
      funFact:
          'S waves cannot travel through liquids as shear waves. Their absence along certain paths helped reveal Earth’s liquid outer core.'),
  practice: [
    ChoiceItem(
        'Which motion characterizes a P wave?',
        [
          'Compression along travel',
          'Shear across travel',
          'No particle motion'
        ],
        'Particles move back and forth along the propagation direction.'),
    NumericItem('Synthetic onsets at 08:12:58 and 08:13:04. Delay?',
        NumericKey(6), '2 s to the minute plus 4 s.',
        unit: 's'),
    NumericItem('Synthetic P speed 6 km/s, path 54 km. P travel time?',
        NumericKey(9), '54/6 = 9 s.',
        unit: 's'),
    NumericItem('Synthetic S speed 3 km/s, path 54 km. S travel time?',
        NumericKey(18), '54/3 = 18 s.',
        unit: 's'),
    NumericItem(
        'Synthetic gap 11 s; model distance = 6 km per second of delay. Distance?',
        NumericKey(66),
        '6 × 11 = 66 km.',
        unit: 'km'),
    ChoiceItem(
        'Two map circles cross at two points. What would help most?',
        [
          'A third station off their center line',
          'A larger drawing of one circle',
          'Ignoring one radius'
        ],
        'A third independent distance can exclude one candidate.'),
    NumericItem(
        'On a synthetic map a site is 6 km east and 8 km north of a station. Horizontal distance?',
        NumericKey(10),
        '√(6² + 8²) = 10 km.',
        unit: 'km'),
    ChoiceItem(
        'Why might distance circles miss a single intersection?',
        [
          'Uncertain arrival picks or speeds',
          'The P wave always follows S',
          'A circle must have two centers'
        ],
        'Timing and model errors change estimated radii.'),
  ],
  mastery: [
    NumericItem(
        'Synthetic P at 07:45:55, S at 07:46:07. Model factor 6 km per second of delay. Distance?',
        NumericKey(72),
        '5 + 7 = 12 s, giving 12 × 6 km.',
        unit: 'km'),
    NumericItem(
        'New synthetic rock model: P = 8, S = 4 km/s. Gap 5 s. Path distance?',
        NumericKey(40),
        '5 = d/4 − d/8 = d/8, so d = 40 km.',
        unit: 'km'),
    ChoiceItem(
        'Synthetic map: A (0, 0), B (6, 0), C (3, 8) in km. Required radii are 5, 5 and 4 km. Which candidate fits?',
        ['(3, 4)', '(3, −4)', '(0, 5)'],
        'The first point lies 5 km from A and B and 4 km below C. Its mirror point is 12 km from C.'),
    ChoiceItem(
        'Why can arrival differences work without knowing the origin time?',
        [
          'Both waves share the same start time',
          'Both travel at the same speed',
          'The start is always at midnight'
        ],
        'Subtracting removes the common time offset.'),
    NumericItem(
        'Synthetic straight path to a focus is 13 km and depth is 5 km. Horizontal distance to epicenter?',
        NumericKey(12),
        'The path is the hypotenuse: √(13² − 5²) = 12 km.',
        unit: 'km'),
  ],
  daily: [
    ChoiceItem(
        'A station clock runs exactly 10 s ahead for both arrivals. What happens to its S–P distance estimate?',
        ['Unchanged', 'Always too large', 'Always too small'],
        'A constant offset cancels in the difference, although the inferred origin time shifts.'),
    ChoiceItem(
        'A student marks a later large peak as the S onset while keeping the correct P onset. What bias results?',
        [
          'Distance overestimated',
          'Distance underestimated',
          'No effect on distance'
        ],
        'A late S pick lengthens the gap, increasing the inferred path length.'),
  ],
  speed: [
    ChoiceItem('First direct wave in uniform rock?',
        ['P', 'S', 'Both together'], 'P waves travel faster.'),
    ChoiceItem('Synthetic P at 2 s, S at 9 s. Gap?', ['7 s', '11 s', '−7 s'],
        'Subtract 2 from 9.'),
    ChoiceItem(
        'One estimated map radius defines what shape?',
        ['Circle', 'Triangle', 'Straight line'],
        'Points at fixed distance from a station form a circle.'),
  ],
);

const _shaking = ScienceLesson(
  id: 'earth1.tectonics.shaking',
  title: 'Magnitude, Intensity & Site Evidence',
  minutes: 14,
  hook:
      'Two barangays report different shaking during one earthquake. Can both accounts be accurate? Compare synthetic site reports using the Philippine intensity scale.',
  guess: HookGuess(
      'Which can vary from site to site for the same earthquake?',
      [
        'Intensity',
        'The rupture’s origin time',
        'The event’s true seismic moment'
      ],
      'Intensity describes local effects. The rupture has a common source.'),
  goals: [
    'Distinguish source magnitude from local shaking intensity.',
    'Compare synthetic site observations while controlling distance.',
    'Estimate energy ratios from magnitude differences.'
  ],
  cards: [
    LearnCard('One source, many observations',
        'Moment magnitude (Mw) measures earthquake size from seismic moment, related to rock rigidity, rupture area and slip. Intensity describes shaking effects at a place. The PHIVOLCS Earthquake Intensity Scale (PEIS) uses ordered levels I to X. These selected labels rank effects; they are not equally spaced measurements.',
        diagram: [
          ('PEIS IV', 'Moderately Strong'),
          ('PEIS V', 'Strong'),
          ('PEIS VI', 'Very Strong'),
          ('PEIS VII', 'Destructive')
        ],
        quickCheck: QuickCheck('Is VI twice as much shaking as III?',
            'No. Ordered categories do not define ratios.')),
    LearnCard('Compare similar sites first',
        'Synthetic reports for one shallow event in a fictional Philippine municipality. A and B are equally far from the epicenter, yet B reports stronger effects. Soft sediment can amplify some frequencies relative to rock. Building differences and reporting can matter too. A single pair suggests a hypothesis, not proof.',
        diagram: [
          ('A • 15 km • rock', 'PEIS IV'),
          ('B • 15 km • sediment', 'PEIS VI'),
          ('C • 45 km • rock', 'PEIS III')
        ],
        quickCheck: QuickCheck('Which pair better isolates distance?',
            'A and C both sit on rock, reducing one source of difference.')),
    LearnCard('Compare earthquake sizes',
        'Magnitude is logarithmic. For a rough energy comparison, use energy ratio ≈ 10^(1.5 × magnitude difference). A one-unit increase corresponds to about 32 times the energy; two units to about 1,000 times. This is not a prediction of intensity or damage at a particular site.'),
    LearnCard('Check the inference',
        'Waves generally spread out and lose energy with distance. To test sediment amplification, compare many paired rock and sediment sites at similar distances across several events. Use calibrated ground-motion records alongside reports. For actual Philippine events, consult PHIVOLCS earthquake bulletins rather than treating these examples as observations.'),
  ],
  worked: WorkedExample(
      problem:
          'Synthetic events have magnitudes 5.2 and 6.2. The smaller event produced higher intensity in one town. Is that contradictory?',
      steps: [
        'Subtract magnitudes: 6.2 − 5.2 = 1.0.',
        'Estimate energy ratio: 10^1.5 ≈ 31.6. The larger event released roughly 32 times the energy.',
        'Local intensity also depends on distance, depth and site response. The smaller event may have been much closer.'
      ],
      answer:
          'No contradiction. Compare source size and local effects separately.'),
  yourTurn: GuidedProblem(
      hints: [
        'Subtract the smaller magnitude from the larger.',
        'Multiply the difference by 1.5, then raise 10 to that power.'
      ],
      item: NumericItem(
          'Synthetic events Mw 6.5 and 4.5. About how many times as much energy did the larger release?',
          NumericKey(1000),
          '10^(1.5 × 2) = 10³ = 1,000.')),
  mistakes: [
    CommonMistake('A town reports magnitude VI.',
        'Roman numerals on PEIS refer to local intensity, not magnitude.'),
    CommonMistake('One stronger sediment report proves soil was the cause.',
        'Control distance and compare multiple sites and events before drawing a causal conclusion.'),
  ],
  recap:
      'Magnitude describes source size; PEIS ranks local effects. Compare matched sites and use logarithmic ratios only for the appropriate physical quantity.',
  cheatSheet: CheatSheet(
      formulas: [
        ('Magnitude difference', 'ΔM = larger M − smaller M'),
        ('Approximate energy ratio', '10^(1.5 × ΔM)')
      ],
      tips: [
        'Label the site for each intensity.',
        'Never divide Roman-numeral categories as physical ratios.',
        'Compare similar distances and ground types.'
      ],
      funFact:
          'One Philippine earthquake bulletin can list a single magnitude alongside many different reported intensities.'),
  practice: [
    ChoiceItem(
        'What does Mw describe?',
        [
          'Earthquake source size',
          'A town’s reported effects',
          'Travel time to a station'
        ],
        'Moment magnitude is based on seismic moment.'),
    ChoiceItem(
        'Which agency publishes the Philippine Earthquake Intensity Scale?',
        ['PHIVOLCS', 'PAGASA', 'DepEd'],
        'PEIS is the PHIVOLCS Earthquake Intensity Scale.'),
    ChoiceItem(
        'Which PEIS label matches V?',
        ['Strong', 'Very Strong', 'Destructive'],
        'V is Strong; VI is Very Strong.'),
    ChoiceItem(
        'Synthetic reports: rock at 20 km gives IV and sediment at 20 km gives V. What is held constant?',
        ['Epicentral distance', 'Ground type', 'Reported intensity'],
        'Both sites are 20 km from the epicenter.'),
    ChoiceItem(
        'Which evidence best supports testing sediment amplification?',
        [
          'Paired ground-motion records',
          'A single unlocated report',
          'Magnitude alone'
        ],
        'Matched recordings help compare site response.'),
    NumericItem(
        'Synthetic magnitudes 5.8 and 4.3. Find the positive difference.',
        NumericKey(1.5),
        'For a positive difference subtract the smaller magnitude from the larger.\n5.8 − 4.3 = 1.5 magnitude units. This difference is not an amplitude ratio.'),
    ChoiceItem(
        'A magnitude increase of one corresponds to roughly what energy factor?',
        ['32', '2', '10'],
        '10^1.5 is about 31.6.'),
    ChoiceItem(
        'Why can shaking weaken with distance?',
        [
          'Wave energy spreads and is attenuated',
          'The event’s magnitude decreases by town',
          'PEIS always falls one level per kilometre'
        ],
        'Spreading and energy loss tend to reduce shaking, though sites differ.'),
  ],
  mastery: [
    ChoiceItem(
        'Synthetic bulletin: Mw 5.7, town A at VI and town B at IV. What follows?',
        [
          'Stronger reported effects at A',
          'Different source magnitudes at A and B',
          'A released more earthquake energy'
        ],
        'VI ranks above IV for local effects of the same event.'),
    ChoiceItem(
        'Which comparison best tests distance while limiting site-type differences?',
        [
          'Rock at 10 and 40 km',
          'Rock and sediment both at 10 km',
          'Rock at 10 km and sediment at 40 km'
        ],
        'Keep ground type similar while changing distance.'),
    NumericItem(
        'Synthetic magnitude difference 0.4. Using 10^(1.5 × ΔM), give the energy ratio to the nearest whole number.',
        NumericKey(4),
        '10^0.6 ≈ 3.98, rounding to 4.'),
    ChoiceItem(
        'A student says PEIS VI means 1.5 times the shaking of IV. What is wrong?',
        [
          'The levels rank effects without fixed ratios',
          'VI ranks below IV',
          'PEIS measures source energy'
        ],
        'Category numbers cannot be divided to give a physical shaking ratio.'),
    ChoiceItem(
        'Which finding would most strengthen a site-amplification hypothesis?',
        [
          'Repeated larger recorded motions on sediment at matched distances',
          'One stronger report in a nearer sediment town',
          'Only a list of earthquake magnitudes'
        ],
        'Repetition and matched distances reduce alternative explanations.'),
  ],
  daily: [
    ChoiceItem(
        'A synthetic report lists higher intensity at a farther site. Should it be rejected solely because of distance?',
        [
          'No, local conditions can modify shaking',
          'Yes, intensity must always decrease',
          'Yes, magnitude changes with location'
        ],
        'Distance is only one factor; ground response and building characteristics also matter.'),
    ChoiceItem(
        'Two towns report the same intensity for different events. Can we conclude the events released equal energy?',
        [
          'No, site and distance effects may differ',
          'Yes, intensity fixes magnitude',
          'Yes, matching categories imply equal energy'
        ],
        'Different source sizes can produce similar effects under different local conditions.'),
  ],
  speed: [
    ChoiceItem(
        'Which ranks local earthquake effects?',
        ['Intensity', 'Magnitude', 'Focal depth'],
        'Intensity is site-specific.'),
    ChoiceItem('PEIS VI label?', ['Very Strong', 'Strong', 'Destructive'],
        'VI falls between Strong and Destructive.'),
    ChoiceItem('Magnitude difference of two: approximate energy factor?',
        ['1,000', '20', '100'], '10^(1.5 × 2) = 1,000.'),
  ],
);
