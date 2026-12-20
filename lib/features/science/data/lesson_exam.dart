import '../domain/science_lesson.dart';

const lessonExamReplacements = <String, ChoiceItem>{
  'chem3.solubility.thresholds:exam:0': ChoiceItem(
    'Equal volumes of 0.020 M M²⁺ and 0.010 M X⁻ solutions mix. Volumes add and other ions do not react. For MX₂, Ksp = 1 × 10⁻⁷. What does the initial Qsp predict?',
    ['Precipitation is favored', 'The mixture is unsaturated', 'The mixture is exactly saturated'],
    'Each ion now occupies twice the volume. Before precipitation, [M²⁺] = 0.010 M and [X⁻] = 0.005 M.\nQsp = 0.010 × (0.005)² = 2.5 × 10⁻⁷. This exceeds Ksp, so precipitation is favored, even if crystals take time to form.'),
  'chem3.solubility.thresholds:exam:1': ChoiceItem(
    'As X⁻ is added, AX reaches saturation at [X⁻] = 2 × 10⁻⁶ M and BX at 8 × 10⁻⁶ M. Which maintained free [X⁻] favors precipitation of AX alone?',
    ['5 × 10⁻⁶ M', '1 × 10⁻⁶ M', '9 × 10⁻⁶ M'],
    'Go above the AX threshold but stay below the BX threshold.\nIn millionths of a mole per liter, 2 < 5 < 8. At 1 neither threshold is crossed; at 9 both are crossed.'),
  'physics2.waves.standing:exam:0': ChoiceItem(
    'A 1.5 m string fixed at both ends vibrates in one loop. Wave speed is 90 m/s. What is the fundamental frequency?',
    ['30 Hz', '60 Hz', '15 Hz'],
    'One loop is half a wavelength, so λ = 2 × 1.5 m = 3 m.\nDivide speed by wavelength: 90 m/s / 3 m = 30 Hz.'),
  'physics2.waves.standing:exam:1': ChoiceItem(
    'A fixed string changes from one loop to two at the same length and wave speed. What changes?',
    ['Wavelength halves and frequency doubles', 'Wavelength doubles and frequency halves', 'Both double'],
    'Each loop spans half a wavelength. Two loops now fit where one did, so the wavelength halves.\nSpeed equals frequency times wavelength. At unchanged speed the frequency must double.'),
  'earth4.cosmos.galaxies:exam:0': ChoiceItem(
    'A nearby galaxy follows the expansion flow at 60 Mpc. Ignore local motion. With H₀ = 70 km/s per Mpc, what recession speed do you estimate?',
    ['4200 km/s', '130 km/s', '42 km/s'],
    'The nearby relation gives about 70 km/s for each megaparsec.\nMultiply by distance: 70 (km/s)/Mpc × 60 Mpc = 4200 km/s. Local motion can shift an observed value.'),
  'earth4.cosmos.galaxies:exam:1': ChoiceItem(
    'Which observations support extra gravitating mass in galaxies and accelerated cosmic expansion, respectively?',
    ['Nearly flat outer rotation speeds; distant supernova observations', 'Distant supernova observations; nearly flat outer rotation speeds', 'Spiral shapes; the number of stars in one galaxy'],
    'Fast outer orbits suggest more enclosed mass than visible matter accounts for. Distant supernova observations instead trace how cosmic expansion has changed. These are different lines of evidence.'),
  'chem1.atomic.isotopes:exam:0': ChoiceItem('Two atoms have 8 protons each, but one has 8 neutrons and the other has 10. How do their mass numbers compare?', ['16 and 18', '8 and 10', '16 and 16'], 'Add protons and neutrons separately for each atom: 8 + 8 = 16 and 8 + 10 = 18.'),
  'chem1.atomic.isotopes:exam:1': ChoiceItem('Which atom is an isotope of an atom with 11 protons and 12 neutrons?', ['11 protons, 13 neutrons', '12 protons, 11 neutrons', '10 protons, 12 neutrons'], 'Keep the proton count at 11 to keep the element. Change the neutron count to get a different isotope.'),
  'chem1.electronic.orbitals:exam:0': ChoiceItem('A subshell has three orbitals. How many electrons fit when all three are full?', ['6', '3', '9'], 'Each orbital holds two electrons of opposite spin. Three pairs give six electrons.'),
  'bio1.movement.bones:exam:0': ChoiceItem('A model elbow has a spool on the upper arm bone. Which forearm bone has the matching deep notch?', ['Ulna', 'Radius', 'Humerus'], 'The notch in the ulna fits the spool on the humerus. This fit guides elbow bending.'),
  'bio1.movement.joints:exam:0': ChoiceItem('With the elbow angle held at 90 degrees, the palm turns from up to down. Which movement occurred?', ['Pronation', 'Flexion', 'Extension'], 'The elbow angle stays fixed. The radius turns around the ulna, turning the palm down.'),
  'bio1.movement.muscles:exam:0': ChoiceItem('An active elbow flexor holds a cup still, then shortens to lift it. Which action comes first?', ['Isometric', 'Concentric', 'Eccentric'], 'While the cup stays still the active muscle keeps its length. That is isometric. Shortening comes next.'),
  'bio1.movement.muscles:exam:1': ChoiceItem('An elbow flexor stays active while the elbow slowly straightens under a load. What is the flexor doing?', ['Lengthening to brake the motion', 'Shortening to lift the load', 'Resting without tension'], 'Straightening lengthens the flexor. Its active tension slows the descent, an eccentric action.'),
  'bio3.inheritance.dna:exam:0': ChoiceItem('One DNA strand reads A C C T. Which bases face it in the same left-to-right view?', ['T G G A', 'A C C T', 'G T T C'], 'Match each position across the strands. A pairs with T and each C pairs with G. The last T pairs with A.'),
  'physics2.fluids.statics:exam:0': ChoiceItem('A sensor moves from 2 m to 6 m below the surface of the same lake. What happens to gauge pressure?', ['It triples', 'It doubles', 'It stays fixed'], 'Gauge pressure is proportional to depth at fixed density and gravity. The depth ratio is 6/2 = 3.'),
  'physics2.fluids.statics:exam:1': ChoiceItem('A floating block weighs 18 N. How much does the displaced water weigh while the block is at rest?', ['18 N', '9 N', '36 N'], 'At rest, buoyancy balances the 18 N weight. Buoyancy equals the weight of the displaced water.'),
  'physics2.thermal.laws:exam:0': ChoiceItem('A gas absorbs 95 J of heat and does 35 J of work. How does its internal energy change?', ['It rises by 60 J', 'It rises by 130 J', 'It falls by 60 J'], 'Heat enters and work leaves. Subtract the work: 95 J − 35 J = 60 J.'),
  'physics2.thermal.laws:exam:1': ChoiceItem('An engine takes in 800 J and releases 600 J each cycle. What fraction becomes work?', ['25%', '75%', '33%'], 'Over a cycle the internal energy returns to its starting value. Work is 800 − 600 = 200 J. Divide 200 by 800 to get 25%.'),
  'physics4.modern.relativity:exam:0': ChoiceItem('A moving clock records 8 s between two ticks. The Lorentz factor is 1.5. What interval does the lab measure?', ['12 s', '8 s', '5.3 s'], 'The ticks occur at the same place on the clock, so 8 s is proper time. Multiply by 1.5 to obtain 12 s.'),
  'physics4.modern.relativity:exam:1': ChoiceItem('A rod is 9 m long at rest. It moves parallel to its length with Lorentz factor 1.5. What length does the lab measure simultaneously?', ['6 m', '9 m', '13.5 m'], 'Divide the rest length by the Lorentz factor: 9 m / 1.5 = 6 m.'),
  'physics4.modern.atom:exam:0': ChoiceItem('An electron moves from −3 eV to −8 eV. What happens to the 5 eV difference?', ['A photon is emitted', 'A photon is absorbed', 'The electron gains 5 eV'], 'The final energy is lower. The atom releases the gap of 5 eV as a photon in this radiative transition.'),
  'physics4.modern.atom:exam:1': ChoiceItem('A model atom has levels at 0, 3 and 7 eV. Starting at 3 eV, which photon can take it to the highest level?', ['4 eV', '3 eV', '7 eV'], 'Subtract the starting energy from the target: 7 − 3 = 4 eV. The atom must absorb this energy.'),
  'earth2.time.dating:exam:0': ChoiceItem('A fossil lies between undisturbed ash layers dated 11 million years below and 7 million years above. Which age fits?', ['9 million years', '5 million years', '13 million years'], 'The fossil is younger than the lower ash but older than the upper ash. Only 9 lies between 7 and 11.'),
  'earth2.time.dating:exam:1': ChoiceItem('A closed sample retains one quarter of its original parent isotope. Each half-life lasts 4 million years. How long has elapsed?', ['8 million years', '4 million years', '16 million years'], 'One half-life leaves half. Two leave a quarter. Two intervals of 4 million years total 8 million years.'),
  'earth3.air.winds:exam:0': ChoiceItem('Two maps have the same scale. Equal pressure steps are spaced 1 cm apart on A and 3 cm apart on B. Where is the gradient steeper?', ['A', 'B', 'Equal on both'], 'On A the same pressure change occurs over one third the distance. Its gradient is three times as steep.'),
  'earth3.air.winds:exam:1': ChoiceItem('Air moves north in the Northern Hemisphere. Which way does rotation deflect it relative to its path?', ['East', 'West', 'Straight up'], 'The Coriolis deflection is to the right of motion in the Northern Hemisphere. Facing north, right is east.'),
  'earth3.climate.evidence:exam:0': ChoiceItem('Which record best shows whether a province has a regular dry season?', ['Monthly rainfall over 30 years', 'Rainfall on one afternoon', 'One annual rainfall total'], 'Compare the same months over many years. An annual sum hides when rain fell, and one day describes weather.'),
  'earth3.climate.evidence:exam:1': ChoiceItem('A station reports a cool week during a 30-year warming trend. What can both records show?', ['Short-term variation within a longer trend', 'The end of the warming trend', 'An error in the long record'], 'A week describes weather. A climate trend compares many years, which can include cooler weeks.'),
  'earth4.solar.geometry:exam:0': ChoiceItem('June brings longer days north of the equator and shorter days south of it. What explains the contrast?', ['The northern hemisphere tilts toward the Sun', 'Earth is closer to the Sun in the north', 'The Moon blocks southern sunlight'], 'The tilt changes how long each hemisphere faces sunlight each day. A change in orbital distance would affect both hemispheres together.'),
  'earth4.solar.geometry:exam:1': ChoiceItem('A full Moon passes above the shadow of Earth. Why is the disk still bright?', ['Its tilted orbit carried it outside the shadow', 'It produces its own light', 'Its sunlit half faces away from Earth'], 'At full Moon the sunlit side faces us. The tilted orbit usually carries the Moon above or below the shadow, so no eclipse occurs.'),
  'earth4.tools.spectra:exam:0': ChoiceItem('One telescope has a 30 cm aperture and another has a 10 cm aperture. With equal exposure and efficiency, how much more light does the larger one collect?', ['9 times as much', '3 times as much', '30 times as much'], 'Light collection depends on area. The diameter ratio is 30/10 = 3, so the area ratio is 3 × 3 = 9.'),
};

String lessonExamId(String lessonId, int index) {
  final original = '$lessonId:exam:$index';
  return lessonExamReplacements.containsKey(original) ? '$lessonId:exam:scope-$index' : original;
}