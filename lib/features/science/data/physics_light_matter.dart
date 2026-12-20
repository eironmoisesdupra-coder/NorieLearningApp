part of 'physics_path.dart';

final _ac = _topic(
    '4.waves.ac',
    'Alternating Current & RMS Values',
    'A sine-wave current averages to zero over a cycle, yet a resistor warms.',
    _q(
        'Why does heating persist?',
        'Power depends on current squared',
        'Current never reverses',
        'Voltage is always positive',
        'Both signs give positive I²R.'),
    (
      'Read a sinusoidal waveform.',
      'Calculate effective voltage and resistive power.'
    ),
    (
      'Follow the sign',
      'AC periodically reverses direction. For v = Vpeak sin(2πft), one full cycle lasts 1/f seconds. A sine starting at zero rises to a positive peak, crosses zero halfway and reaches a negative peak before returning.'
    ),
    (
      'What does peak-to-peak voltage measure?',
      'The full span from minimum to maximum, twice the peak for a centred sine.'
    ),
    [('T/4', '+Vpeak'), ('T/2', '0'), ('3T/4', '−Vpeak')],
    (
      'Compare heating',
      'Root mean square means square the signal, average over a cycle, then take the square root. For a sine the mean of sin² is one half. RMS current produces the same heating as equal DC current. For a pure resistor, voltage and current peak together.'
    ),
    (
      'Can you always divide peak by √2?',
      'No. That conversion assumes a sine wave.'
    ),
    [
      ('Sinusoid', 'Vrms = Vpeak/√2; Irms = Ipeak/√2'),
      ('Resistive load', 'Pavg = Vrms Irms = Irms²R')
    ],
    'A sine voltage has peak 6√2 V across a 3 Ω resistor. Find average power.',
    [
      'Divide peak by √2 to get 6 V RMS.',
      'RMS current = 6/3 = 2 A.',
      'Average power = 6 × 2.'
    ],
    '12 W.',
    [
      'Use the effective current directly.',
      'Square it before multiplying by resistance.'
    ],
    _n('RMS current 3 A through 4 Ω. Average power?', 36, 'W', '3² × 4 = 36.'),
    (
      'Use the signed mean for heating.',
      'Square first so opposite current directions do not cancel in the power calculation.'
    ),
    'Frequency sets the cycle length. RMS compares AC heating with DC heating in a resistor.',
    practice: [
      _n('Period of 50 Hz AC?', 0.02, 's', 'Period is the duration of one cycle, the reciprocal of frequency.\n1 / (50 Hz) = 0.02 s.'),
      _n('Centred sine peak 5 V. Peak-to-peak span?', 10, 'V', 'A centred signal reaches both +5 V and −5 V. Subtract the minimum from the maximum.\n5 V − (−5 V) = 10 V peak to peak.'),
      _q(
          'Voltage and current in a pure resistor are…',
          'In phase',
          'Half a cycle apart',
          'A quarter cycle apart',
          'v = iR at each instant.')
    ],
    mastery: [
      _n('A sine peaks at 8√2 A. RMS current?', 8, 'A', 'Divide by √2.'),
      _n('RMS voltage 10 V across 5 Ω. Average power?', 20, 'W', 'RMS voltage gives the equivalent heating effect in a resistor. Use its square, not the peak voltage.\nAverage power = (10 V)² / 5 Ω = 20 W.'),
      _n('A cycle takes 0.025 s. Frequency?', 40, 'Hz', 'Divide one cycle by its duration to count cycles per second.\n1 / (0.025 s) = 40 Hz.'),
      _q('Sine voltage starting at zero and rising. Value after ¾ cycle?',
          'Negative peak', 'Zero', 'Positive peak', 'sin(3π/2) = −1.'),
      _q('Double RMS current in fixed R. Heating power factor?', '4', '2', '1',
          'Power depends on squared current.')
    ],
    daily: [
      _q('A centred sine ranges from −12 to +12 V. RMS approximately?',
          '8.49 V', '12 V', '24 V', '12/√2 ≈ 8.49.'),
      _q('Frequency doubles. Period?', 'Halves', 'Doubles', 'Same',
          'Period is reciprocal frequency.')
    ],
    speed: [
      _q('AC direction…', 'Reverses periodically', 'Never reverses',
          'Is always zero', 'Alternating means changing sign.'),
      _q('Centred sine mean over a whole cycle?', 'Zero', 'Peak', 'RMS',
          'The two halves cancel.'),
      _q('A 2 A RMS current heats like what DC current?', '2 A', '4 A', '1 A',
          'RMS is the heating equivalent.')
    ]);

final _spectrum = _topic(
    '4.waves.spectrum',
    'Electromagnetic Waves & Spectrum',
    'Sunlight reaches Earth through nearly empty space.',
    _q(
        'What oscillates in travelling light?',
        'Electric and magnetic fields',
        'Air molecules',
        'Water particles',
        'Electromagnetic waves do not require matter.'),
    (
      'Order bands by frequency and wavelength.',
      'Convert wave frequency to vacuum wavelength.'
    ),
    (
      'Fields at right angles',
      'In a plane electromagnetic wave, electric and magnetic fields oscillate perpendicular to one another and to travel. All bands travel in vacuum at c ≈ 3 × 10⁸ m/s. Higher frequency means shorter wavelength because c = fλ.'
    ),
    ('Can a radio wave outrun visible light in vacuum?', 'No. Both move at c.'),
    [
      ('Electric field', 'Vertical ↕'),
      ('Magnetic field', 'Into and out of page'),
      ('Travel', 'Horizontal →')
    ],
    (
      'Walk the spectrum',
      'From low to high frequency: radio, microwave, infrared, visible, ultraviolet, X-ray and gamma. Microwaves are the shorter-wave part of radio. Visible runs from longer red to shorter violet. Warm objects commonly emit infrared; radio signals carry information.'
    ),
    ('Which lies just beyond red on the long-wave side?', 'Infrared.'),
    [('Vacuum', 'λ = c/f'), ('Prefixes', 'MHz = 10⁶ Hz; nm = 10⁻⁹ m')],
    'Find the wavelength of a 100 MHz broadcast in vacuum.',
    [
      '100 MHz = 100 × 10⁶ Hz.',
      'Divide 300 × 10⁶ m/s by 100 × 10⁶ Hz.',
      'Cancel the shared power of ten.'
    ],
    '3 m.',
    [
      'Convert MHz into hertz.',
      'Divide 300 million metres per second by that frequency.'
    ],
    _n('Vacuum wavelength at 60 MHz?', 5, 'm', '300 × 10⁶/(60 × 10⁶) = 5.'),
    (
      'Higher frequency means faster in vacuum.',
      'Keep c fixed and reduce wavelength when frequency rises.'
    ),
    'The spectrum is one family of transverse waves ordered by frequency. Wave speed links frequency and wavelength.',
    practice: [
      _q('Longer visible wavelength?', 'Red', 'Violet', 'Both equal',
          'Red lies near infrared.'),
      _n('Vacuum frequency in MHz for wavelength 10 m?', 30, 'MHz',
          '300 million/10 = 30 million Hz.'),
      _q('Common thermal imaging band?', 'Infrared', 'Radio only',
          'Visible only', 'Warm bodies emit infrared radiation.')
    ],
    mastery: [
      _n('Vacuum wavelength at 150 MHz?', 2, 'm', 'Divide vacuum light speed by frequency. Convert MHz to cycles per second.\n300,000,000 m/s / 150,000,000 Hz = 2 m.'),
      _n('Convert 0.0000005 m to nanometres.', 500, 'nm',
          'Multiply metres by 10⁹.'),
      _q('Highest frequency among these?', 'X-rays', 'Visible', 'Microwaves',
          'X-rays lie beyond ultraviolet.'),
      _q(
          'Electric field relative to travel in a plane EM wave?',
          'Perpendicular',
          'Parallel',
          'Always zero',
          'The wave is transverse.'),
      _q('Frequency triples in vacuum. Wavelength?', 'One third', 'Triples',
          'Same', 'The product stays c.')
    ],
    daily: [
      _q(
          'A 600 nm wave and a 400 nm wave in vacuum. Higher frequency?',
          '400 nm',
          '600 nm',
          'Same',
          'Shorter wavelength means higher frequency.'),
      _q('What comes between visible and X-rays by frequency?', 'Ultraviolet',
          'Infrared', 'Radio', 'Ultraviolet lies beyond violet.')
    ],
    speed: [
      _q('Vacuum light speed approximately?', '3 × 10⁸ m/s', '340 m/s',
          '3 × 10⁵ m/s', 'All EM waves travel at c in vacuum.'),
      _q('One MHz equals…', '10⁶ Hz', '10³ Hz', '10⁹ Hz',
          'Mega means million.'),
      _q('Can radio waves cross vacuum?', 'Yes', 'No', 'Only with air',
          'No material medium is needed.')
    ]);

final _rays = _topic(
    '4.optics.rays',
    'Geometric Optics: Reflection, Refraction & Images',
    'A straw looks bent at the water surface.',
    _q(
        'Why does its underwater part appear shifted?',
        'Light refracts',
        'The straw shortens',
        'Light stops',
        'Oblique rays change direction as speed changes.'),
    (
      'Trace reflected and refracted rays.',
      'Locate a thin-lens image and interpret its sign.'
    ),
    (
      'Draw a normal',
      'Measure angles from the perpendicular. Reflection returns at the incident angle. Refraction follows n₁ sin θ₁ = n₂ sin θ₂, with index n = c/v. A ray entering larger n bends toward the normal unless incident normally. From higher to lower n beyond the critical angle, reflection is total.'
    ),
    (
      'Which stays fixed at a stationary boundary?',
      'Frequency. Speed and wavelength can change.'
    ),
    [
      ('Air, n = 1', 'Incident angle 30°'),
      ('Boundary', 'n sin θ = 0.5'),
      ('Glass, n = 1.5', 'sin θ = 1/3, closer to normal')
    ],
    (
      'Trace two rays',
      'For a converging thin lens, a parallel ray exits through the far focus; a central ray goes straight. Where rays meet is a real image. If only backward extensions meet it is virtual. For a real object use positive object distance, positive converging focal length and negative virtual image distance. Negative magnification means inverted.'
    ),
    (
      'Object inside a converging lens focus?',
      'The emerging rays diverge, giving an upright virtual image.'
    ),
    [
      ('Reflection', 'θr = θi'),
      ('Thin lens', '1/f = 1/dₒ + 1/dᵢ'),
      ('Magnification', 'm = −dᵢ/dₒ')
    ],
    'An object is 30 cm from a converging lens of focal length 10 cm. Locate the image.',
    ['1/dᵢ = 1/10 − 1/30 = 2/30.', 'Invert: dᵢ = 15 cm.', 'm = −15/30 = −0.5.'],
    'Real, inverted image 15 cm beyond the lens, half size.',
    [
      'Subtract the reciprocal object distance from 1/f.',
      'Invert the remaining fraction.'
    ],
    _n('Converging lens f = 6 cm, object 12 cm away. Image distance?', 12, 'cm',
        'Subtract the reciprocal object distance from the reciprocal focal length.\n1/dᵢ = 1/(6 cm) − 1/(12 cm) = 1/(12 cm). Invert to find a real image 12 cm from the lens.'),
    (
      'Measure angles from the surface.',
      'Draw a line perpendicular to the surface and measure from that normal.'
    ),
    'Normals organize reflection and refraction. Intersect rays or their backward extensions to classify images.',
    practice: [
      _n('Angle of incidence 35°. Reflection angle?', 35, '°',
          'Reflection angles match.'),
      _n('Light speed 2 × 10⁸ m/s. Index if c = 3 × 10⁸ m/s?', 1.5, '', 'Refractive index compares vacuum speed with speed in the material.\n(3 × 10⁸ m/s) / (2 × 10⁸ m/s) = 1.5. The speed units cancel.'),
      _q('Which image can be caught directly on a screen?', 'Real', 'Virtual',
          'Neither', 'Actual rays meet there.')
    ],
    mastery: [
      _n('Ray makes 20° with mirror surface. Incidence angle?', 70, '°',
          'Incidence is measured from the normal, perpendicular to the mirror.\n90° − 20° = 70° from the normal.'),
      _q(
          'Oblique ray enters lower speed medium. It bends…',
          'Toward normal',
          'Away from normal',
          'Along surface always',
          'Lower speed means higher n.'),
      _n('Object 20 cm from lens with f = 5 cm. Image distance to two decimals?',
          6.67, 'cm', '1/dᵢ = 3/20, so dᵢ = 20/3.'),
      _n('Image distance +40 cm, object distance 20 cm. Signed magnification?',
          -2, '', 'Use the negative ratio of image distance to object distance.\n−40 cm / 20 cm = −2. The image is inverted and twice as tall.'),
      _q(
          'Total internal reflection needs incidence beyond critical angle and…',
          'Higher to lower n',
          'Lower to higher n',
          'Equal indices',
          'Only then can the refracted sine exceed one.')
    ],
    daily: [
      _q('Object at twice converging focal length. Image size?', 'Same', 'Half',
          'Double', 'dᵢ = 2f and |m| = 1.'),
      _q(
          'Plane mirror image appears…',
          'Behind mirror',
          'On mirror surface always',
          'On a screen in front',
          'Backward ray extensions meet behind it.')
    ],
    speed: [
      _q('Index of vacuum?', '1', '0', '3', 'c/c = 1.'),
      _q('Negative lens magnification means…', 'Inverted', 'Upright',
          'No image', 'The height changes sign.'),
      _q('Lens image distance below zero means…', 'Virtual', 'Real', 'No light',
          'Only extensions meet.')
    ]);

final _optics = _topic(
    '4.optics.waves',
    'Wave Optics: Interference, Diffraction & Polarization',
    'Two coherent beams can overlap and leave dark bands.',
    _q(
        'How can light plus light make darkness?',
        'Fields cancel',
        'Frequency vanishes',
        'Waves stop travelling',
        'Equal fields half a cycle apart cancel locally.'),
    (
      'Predict bright and dark fringes.',
      'Connect spreading and polarization to wave structure.'
    ),
    (
      'Compare distances travelled',
      'Coherent sources maintain a stable phase relationship. For two in-phase slits, a path difference of whole wavelengths reinforces. An extra half wavelength cancels equal amplitudes. On a distant screen at distance L, small-angle fringe spacing is λL/d for slit separation d.'
    ),
    ('What happens if d doubles?', 'Fringe spacing halves.'),
    [
      ('Path difference 0', 'Central bright band'),
      ('λ/2', 'First dark band'),
      ('λ', 'Next bright band')
    ],
    (
      'Spread and select',
      'Diffraction spreads waves through an opening, especially when width approaches wavelength. For one slit of width a the first minimum satisfies a sin θ = λ. A polarizer selects electric vibrations along its axis. Two ideal crossed polarizers block transmitted light.'
    ),
    ('What does polarization reveal?', 'Light has transverse oscillations.'),
    [
      ('Bright', 'Δpath = mλ'),
      ('Dark', 'Δpath = (m + ½)λ'),
      ('Spacing', 'Δy ≈ λL/d')
    ],
    'Two slits 0.5 mm apart receive 500 nm light. Screen distance 2 m. Find fringe spacing.',
    [
      'Use λ = 5 × 10⁻⁷ m and d = 5 × 10⁻⁴ m.',
      'λ/d = 0.001.',
      'Multiply by 2 m and convert to mm.'
    ],
    '2 mm.',
    [
      'For first cancellation take half a wavelength.',
      'Keep the answer in nanometres.'
    ],
    _n('Two equal in-phase waves of wavelength 600 nm. Smallest positive path difference for darkness?',
        300, 'nm', 'For initially in-phase waves, half a wavelength puts crests against troughs.\n600 nm / 2 = 300 nm for the first minimum.'),
    (
      'Confuse slit width and separation.',
      'Width controls single-slit spreading; separation controls two-slit fringe spacing.'
    ),
    'Relative phase sets brightness, aperture width sets spreading and polarizers select field direction.',
    practice: [
      _q('In-phase waves with path difference 2λ?', 'Bright', 'Dark',
          'No overlap possible', 'Two complete cycles reinforce.'),
      _q('Narrower single opening at fixed λ gives…', 'More spreading',
          'Less spreading', 'No diffraction', 'λ/a increases.'),
      _n('First bright band after centre at λ = 450 nm. Path difference?', 450,
          'nm', 'One full wavelength.')
    ],
    mastery: [
      _n('λ = 400 nm. Second dark band path difference from centre?', 600, 'nm',
          'The first dark band occurs at half a wavelength. Add one full wavelength for the second.\n1.5 × 400 nm = 600 nm of path difference.'),
      _n('Fringe spacing 3 mm. Double screen distance at small angles. New spacing?',
          6, 'mm', 'Spacing scales with L.'),
      _q('Replace red with shorter blue wavelength. Fringe spacing?', 'Smaller',
          'Larger', 'Same', 'Spacing scales with λ.'),
      _q('Ideal crossed polarizers transmit…', 'No light', 'All light',
          'Exactly half', 'The second rejects the selected direction.'),
      _n('Single slit width 4λ. First minimum sin θ?', 0.25, '',
          'λ/(4λ) = 0.25.')
    ],
    daily: [
      _q('Path difference 2.5λ from equal in-phase slits. Result?', 'Dark',
          'Bright', 'No phase difference', 'The extra half-cycle cancels.'),
      _q(
          'Why use coherent sources for stable bands?',
          'Stable relative phase',
          'Different light speeds',
          'Random phase jumps',
          'The cancellation sites stay put.')
    ],
    speed: [
      _q('Bending and spreading at an opening?', 'Diffraction', 'Reflection',
          'Absorption', 'An aperture spreads waves.'),
      _q('Zero path difference for in-phase slits?', 'Bright', 'Dark',
          'No light', 'Crests align.'),
      _q('A polarizer selects field…', 'Orientation', 'Speed', 'Mass',
          'It transmits one vibration direction.')
    ]);

final _relativity = _topic(
    '4.modern.relativity',
    'Special Relativity: Clocks, Lengths & Energy',
    'A light clock bounces a pulse between two mirrors on a moving train.',
    _q(
        'From the platform, does the pulse travel faster than c?',
        'No',
        'Yes',
        'Only moving forward',
        'All inertial observers measure the same vacuum light speed.'),
    (
      'Identify proper time and proper length.',
      'Calculate dilation and contraction using γ.'
    ),
    (
      'Compare the light paths',
      'Physics has the same laws in all inertial frames. In the train frame a pulse goes straight up. The platform sees a diagonal trip as the mirror moves. Same speed and longer path mean more platform time between ticks. Proper time Δτ is read by one clock present at both events.'
    ),
    (
      'Which clock records proper time between ticks of the train clock?',
      'The train clock itself.'
    ),
    [
      ('Train frame', 'Vertical path, time Δτ'),
      ('Platform frame', 'Longer diagonal, time Δt'),
      ('Both frames', 'Speed c')
    ],
    (
      'Use the Lorentz factor',
      'γ = 1/√(1 − v²/c²) is at least one. Moving clocks tick slowly relative to the observer’s synchronized clocks. A moving object measured at simultaneous endpoints is shorter along motion than its rest length L₀. Rest mass m also corresponds to energy mc².'
    ),
    ('What happens at ordinary speeds?', 'v/c is tiny so γ is nearly one.'),
    [
      ('Time dilation', 'Δt = γΔτ'),
      ('Length contraction', 'L = L₀/γ'),
      ('Rest energy', 'E₀ = mc²')
    ],
    'A spacecraft clock advances 8 s while coasting at 0.6c relative to Earth. Earth-frame interval?',
    [
      'Square speed ratio: 0.6² = 0.36.',
      'γ = 1/√0.64 = 1.25.',
      'Multiply proper time by 1.25.'
    ],
    '10 s in the Earth frame.',
    [
      'Rest length belongs to the craft frame.',
      'Divide by γ for motion along the length.'
    ],
    _n('A craft has rest length 90 m. What length along motion does an observer with γ = 1.5 measure?',
        60, 'm', 'Length along motion contracts. Divide the rest length by the Lorentz factor.\n90 m / 1.5 = 60 m measured in the observer frame.'),
    (
      'Multiply both proper time and rest length by γ.',
      'Multiply the tick interval, but divide length along motion.'
    ),
    'Invariant light speed links space and time. Compare intervals and lengths only after naming their frames.',
    practice: [
      _n('γ = 2 and proper interval 3 s. Observed interval?', 6, 's', 'Time dilation makes the measured interval longer than the time on the moving clock.\nMultiply proper time by γ: 2 × 3 s = 6 s.'),
      _q('Which length contracts?', 'Along motion', 'Perpendicular width',
          'All directions equally', 'Only the parallel dimension changes.'),
      _n('Lorentz factor at rest?', 1, '', '1/√(1 − 0) = 1.')
    ],
    mastery: [
      _n('At 0.8c find γ to two decimals.', 1.67, '', '1/√(1 − 0.64) = 1/0.6.'),
      _n('Observed interval 15 s at γ = 3. Proper interval?', 5, 's', 'Undo time dilation by dividing the observed interval by γ.\n15 s / 3 = 5 s on the clock present at both events.'),
      _n('Measured moving length 12 m along motion at γ = 2. Rest length?', 24,
          'm', 'The measured moving length is contracted. Multiply by γ to recover rest length.\n12 m × 2 = 24 m at rest.'),
      _q(
          'What must be simultaneous in the measuring frame for moving length?',
          'Endpoint positions',
          'All clock ticks',
          'Launch and arrival',
          'Measure both ends at the same frame time.'),
      _q('Double rest mass. Rest energy?', 'Doubles', 'Quadruples', 'Unchanged',
          'c² is constant.')
    ],
    daily: [
      _q(
          'A lamp moves toward you in vacuum. Measured light speed?',
          'c',
          'c plus lamp speed',
          'c minus lamp speed',
          'Light speed is invariant.'),
      _q(
          'Proper time is read where the two events occur…',
          'At one spatial position',
          'At different planets necessarily',
          'At the same time always',
          'One clock can be present at both.')
    ],
    speed: [
      _q('γ for sublight motion is…', 'At least 1', 'Negative', 'Always zero',
          'The denominator is positive and at most one.'),
      _q('Rest energy formula?', 'mc²', 'mv', 'm/c',
          'Mass corresponds to energy via c².'),
      _q(
          'Compared with proper time, the interval between ticks measured in a frame where the clock moves is…',
          'Longer',
          'Shorter',
          'Zero',
          'Synchronized clocks in that frame measure γ times the proper interval. The arrival times of light signals also depend on the changing travel distance.')
    ]);

final _quantum = _topic(
    '4.modern.quantum',
    'Quantum Physics: Photons & Matter Waves',
    'Bright red light may fail to release electrons that dim violet light can release.',
    _q('What controls the energy of one photon?', 'Frequency', 'Beam area',
        'Photon count', 'Each photon carries hf, with Planck constant h.'),
    (
      'Use a photoelectric threshold.',
      'Connect matter wavelength to momentum.'
    ),
    (
      'Pay the escape energy',
      'Light exchanges energy in photons. In the single-photon photoelectric effect one electron absorbs one photon. A material’s work function φ is the minimum energy to escape. Above threshold, extra energy becomes maximum kinetic energy. At fixed frequency more intensity means more photons, not larger energy per photon.'
    ),
    (
      'What if hf equals φ?',
      'Emission is just possible with zero maximum kinetic energy.'
    ),
    [
      ('Photon', '5 eV arrives'),
      ('Work function', '2 eV to escape'),
      ('Fastest electron', '3 eV remains')
    ],
    (
      'Waves and particles',
      'The electronvolt is energy gained by one elementary charge through one volt in magnitude. Using hc ≈ 1240 eV nm gives photon energy in eV from wavelength in nm. Matter also diffracts: de Broglie wavelength is h divided by momentum magnitude p.'
    ),
    (
      'Why are wave effects hard to see for a rolling ball?',
      'Its large momentum gives a tiny wavelength.'
    ),
    [
      ('Photon', 'E = hf = hc/λ'),
      ('Above threshold', 'Kmax = hf − φ'),
      ('Matter wave', 'λ = h/p')
    ],
    'A 400 nm photon hits a surface with φ = 2.1 eV. Use hc = 1240 eV nm.',
    [
      'Photon energy = 1240/400 = 3.1 eV.',
      '3.1 exceeds the 2.1 eV threshold.',
      'Subtract the escape energy.'
    ],
    'Maximum kinetic energy 1.0 eV.',
    [
      'Check the photon has enough energy.',
      'Subtract work function from photon energy.'
    ],
    _n('A 6 eV photon strikes a 2.5 eV work-function surface. Maximum kinetic energy?',
        3.5, 'eV', 'The work function is the energy needed to escape. The remainder is the maximum kinetic energy.\n6 eV − 2.5 eV = 3.5 eV.'),
    (
      'Enough brightness always beats a low frequency.',
      'In this single-photon model each photon must meet the threshold itself.'
    ),
    'Photon frequency sets packet energy. Emission needs a minimum packet energy, and moving matter also has a wavelength.',
    practice: [
      _n('Photon energy at 620 nm if hc = 1240 eV nm?', 2, 'eV', 'Photon energy decreases as wavelength increases. Use E = hc/λ.\n1240 eV nm / 620 nm = 2 eV.'),
      _q('Double photon frequency. Energy?', 'Doubles', 'Halves', 'Same',
          'E = hf.'),
      _q('Electron diffraction demonstrates…', 'Wave behaviour', 'Zero mass',
          'No momentum', 'A diffraction pattern requires wave superposition.')
    ],
    mastery: [
      _n('Photon energy 8 eV, maximum electron energy 3 eV. Work function?', 5,
          'eV', 'Photon energy pays the escape cost and supplies kinetic energy. Subtract the maximum kinetic energy.\n8 eV − 3 eV = 5 eV required for escape.'),
      _q(
          'Photon energy below work function in single-photon model. Result?',
          'No emission',
          'Negative kinetic energy',
          'Faster electrons',
          'There is insufficient energy to escape.'),
      _n('Wavelength for a 4 eV photon with hc = 1240 eV nm?', 310, 'nm',
          'Solve E = hc/λ for wavelength by dividing hc by energy.\n1240 eV nm / 4 eV = 310 nm.'),
      _q('Triple particle momentum. Matter wavelength?', 'One third', 'Triple',
          'Unchanged', 'λ varies inversely with p.'),
      _q(
          'Higher intensity at unchanged frequency above threshold primarily increases…',
          'Emission rate',
          'Maximum electron energy',
          'Work function',
          'More photons arrive each second.')
    ],
    daily: [
      _q('A surface needs 3 eV. Which photon can release an electron?', '4 eV',
          '2 eV', '1 eV', 'Only 4 eV exceeds threshold.'),
      _q(
          'Two particles have equal momentum magnitude. Matter wavelengths?',
          'Equal',
          'Heavier always longer',
          'Lighter always longer',
          'Only p enters h/p.')
    ],
    speed: [
      _q('A light energy packet?', 'Photon', 'Proton', 'Neutron',
          'Photon names one light quantum.'),
      _q('An electronvolt measures…', 'Energy', 'Voltage', 'Charge',
          'It equals charge times voltage.'),
      _q('Shorter vacuum wavelength means photon energy…', 'Higher', 'Lower',
          'Same', 'E = hc/λ.')
    ]);

final _atom = _topic(
    '4.modern.atom',
    'Atomic Energy Levels & Line Spectra',
    'A glowing gas makes distinct coloured lines rather than every colour.',
    _q(
        'What selects the line colours?',
        'Allowed energy gaps',
        'Atom size alone',
        'Viewing distance',
        'An emitted photon carries the difference between two levels.'),
    (
      'Distinguish ground and excited states.',
      'Predict emission and absorption energies.'
    ),
    (
      'Read an energy ladder',
      'Bound electrons occupy allowed quantum states, not arbitrary energies between them. The ground state has the lowest energy. An atom can absorb a photon matching an allowed upward transition, or emit one when it drops to a lower level.'
    ),
    (
      'What does a negative bound energy mean?',
      'It lies below the chosen zero for a free electron.'
    ),
    [
      ('Free electron', '0 eV'),
      ('Excited level', '−3 eV'),
      ('Ground level', '−8 eV')
    ],
    (
      'Match lines to gaps',
      'For emission subtract final from initial energy. A larger gap produces higher frequency and shorter wavelength. Different atoms have different sets of levels, so patterns of spectral lines can identify elements in a star. Ionization removes a bound electron entirely.'
    ),
    (
      'From −3 eV, how much energy just frees the electron?',
      '3 eV to reach zero.'
    ),
    [('Photon energy', 'E = |Efinal − Einitial|'), ('Wavelength', 'λ = hc/E')],
    'An atom drops from −2 eV to −6 eV. Find the emitted wavelength with hc = 1240 eV nm.',
    [
      'An electron moves to a lower energy level.',
      'Photon energy = −2 − (−6) = 4 eV.',
      'Divide 1240 by 4.'
    ],
    '310 nm.',
    [
      'An upward transition requires energy input.',
      'Subtract initial energy from final energy.'
    ],
    _n('Photon energy for absorption from −10 eV to −4 eV?', 6, 'eV',
        'Absorption raises the atom to a less negative energy. Subtract the initial level from the final one.\n−4 eV − (−10 eV) = 6 eV absorbed.'),
    (
      'Use the final level itself as photon energy.',
      'Take the positive size of the gap between levels.'
    ),
    'Discrete transitions give discrete colours. Upward transitions absorb energy and downward transitions emit it.',
    practice: [
      _n('Energy emitted from −1 to −3 eV?', 2, 'eV', 'The emitted photon carries the energy lost by the atom. Subtract the lower level from the upper one.\n−1 eV − (−3 eV) = 2 eV emitted.'),
      _q('Lowest allowed state?', 'Ground', 'Excited', 'Ionized',
          'No lower bound level exists.'),
      _n('Energy to ionize from −5 eV to zero?', 5, 'eV', 'Ionization requires reaching the zero-energy threshold.\n0 eV − (−5 eV) = 5 eV needed.')
    ],
    mastery: [
      _n('Drop from −3 to −12 eV. Photon energy?', 9, 'eV', 'The photon carries the positive gap between the starting and ending levels.\n−3 eV − (−12 eV) = 9 eV emitted.'),
      _q('Larger energy gap gives what emitted wavelength?', 'Shorter',
          'Longer', 'Same', 'λ = hc/E.'),
      _q(
          'An atom gains energy through an allowed upward photon transition. Process?',
          'Absorption',
          'Emission',
          'Nuclear decay',
          'The photon transfers energy to the atom.'),
      _n('An excited level of −2 eV emits 5 eV. Final energy?', -7, 'eV',
          'Emission removes energy, so subtract the photon energy from the original level.\n−2 eV − 5 eV = −7 eV. The lower level is more negative.'),
      _q(
          'Why do line patterns differ among elements?',
          'Different allowed levels',
          'Different vacuum speeds',
          'Different Planck constants',
          'Electron states depend on the atom.')
    ],
    daily: [
      _q('A 6 eV drop occurs in two steps. First photon 2 eV. Second?', '4 eV',
          '8 eV', '3 eV', 'The photon energies sum to 6 eV.'),
      _q(
          'A bound electron reaches the free-electron threshold. Process?',
          'Ionization',
          'Condensation',
          'Reflection',
          'The electron is no longer bound.')
    ],
    speed: [
      _q('Excited level lies where relative to ground?', 'Above', 'Below',
          'Always equal', 'Excitation adds energy.'),
      _q('A downward radiative transition releases…', 'A photon', 'An atom',
          'A proton', 'Light carries the gap energy.'),
      _q('Gap between −8 and −7 eV?', '1 eV', '15 eV', '8 eV',
          'Subtract the two levels.')
    ]);

final _decay = _topic(
    '4.modern.decay',
    'Nuclear Structure, Isotopes & Half-Life',
    'Two ancient leaves can contain different fractions of their original radioactive carbon.',
    _q(
        'Can we predict exactly when one unstable nucleus will decay?',
        'No',
        'Yes, after one half-life',
        'Yes, after two half-lives',
        'Individual events are random; large populations show predictable fractions.'),
    (
      'Read isotope notation.',
      'Calculate the expected fraction of undecayed nuclei.'
    ),
    (
      'Count the nucleus',
      'Atomic number Z counts protons and identifies the element. Mass number A counts protons plus neutrons. Isotopes share Z but differ in neutron number. Nuclear decay changes the nucleus, unlike ordinary electron transitions that leave the nucleus unchanged.'
    ),
    ('Carbon-14 has six protons. Neutrons?', '14 − 6 = 8.'),
    [
      ('Carbon-12', '6 protons + 6 neutrons'),
      ('Carbon-13', '6 protons + 7 neutrons'),
      ('Carbon-14', '6 protons + 8 neutrons')
    ],
    (
      'Halve what remains',
      'Half-life is the time for the expected number of undecayed parent nuclei to halve. The same fraction, not the same count, disappears each interval. Activity measures decays per second and falls in the same proportion for one parent isotope with no replenishment.'
    ),
    ('After two half-lives what fraction remains?', '½ × ½ = ¼.'),
    [
      ('Neutrons', 'N = A − Z'),
      ('Parent count', 'N(t) = N₀(½)^(t/T½)'),
      ('Activity', '1 Bq = 1 decay/s')
    ],
    'A model starts with 8000 parent nuclei of half-life 5 years. Expected parents after 15 years?',
    [
      'Intervals = 15/5 = 3.',
      'Halve 8000 to 4000, then to 2000.',
      'Halve again to 1000.'
    ],
    'About 1000 parent nuclei, or 12.5%.',
    [
      'Divide elapsed time by the half-life.',
      'Halve the current count once for each interval.'
    ],
    _n('Start with 6400 parents. Half-life 4 days. Expected count after 8 days?',
        1600, '', 'Two halvings: 6400 → 3200 → 1600.'),
    (
      'Subtract half the original amount every interval.',
      'Halve the remaining parent population, not the starting count.'
    ),
    'Proton count defines an element and neutron count distinguishes isotopes. Half-life predicts population trends, not individual events.',
    practice: [
      _n('Oxygen-18 has Z = 8. Neutron count?', 10, '', 'Mass number counts protons plus neutrons. Atomic number counts only protons.\n18 − 8 = 10 neutrons.'),
      _n('Expected percent remaining after one half-life?', 50, '%',
          'One half is 50%.'),
      _q('Isotopes share…', 'Proton number', 'Neutron number always',
          'Mass number always', 'The element is set by Z.')
    ],
    mastery: [
      _n('A nucleus has 7 protons and 8 neutrons. Mass number?', 15, '',
          'Mass number counts the particles in the nucleus, not electrons.\n7 protons + 8 neutrons = 15 nucleons.'),
      _n('Half-life 6 years. Years to reach one eighth of initial expected count?',
          18, 'years', 'Three halvings take 3 × 6 years.'),
      _n('Parent activity 400 Bq. Expected activity after two half-lives?', 100,
          'Bq', 'Each half-life halves the expected parent activity, not the original amount again.\n400 Bq → 200 Bq → 100 Bq. One quarter remains after two half-lives.'),
      _n('Expected parent fraction reaches ¼ after 10 days. Half-life?', 5,
          'days', 'Two intervals span 10 days.'),
      _q(
          'Why can a small group differ from the predicted fraction?',
          'Random decay times',
          'Every nucleus decays together',
          'Half-life counts electrons',
          'The fraction describes an expectation.')
    ],
    daily: [
      _q('Expected 25% of original parents remain. Fraction decayed?', '75%',
          '25%', '50%', 'Subtract remaining from 100%.'),
      _q('Two atoms have Z = 6 but A = 12 and 13. Difference?', 'One neutron',
          'One proton', 'Different elements', 'Equal Z fixes the proton count.')
    ],
    speed: [
      _q('Atomic number counts…', 'Protons', 'Neutrons', 'All nucleons',
          'Z identifies the element.'),
      _q('One becquerel means…', 'One decay per second', 'One joule',
          'One half-life', 'Activity counts events per time.'),
      _q('After three half-lives expected fraction left?', '⅛', '⅓', '⅙',
          'Multiply three factors of one half.')
    ]);
