part of 'physical_sciences.dart';

final _essFour = [
  _earthUnit('earth4.solar.worlds', 'Term 2',
      'Comparative Planets & Small Bodies', 'Sorting Worlds by Evidence',
      goals: [
        'Compare terrestrial planets, gas giants and ice giants.',
        'Distinguish small bodies and estimate bulk density.'
      ],
      opener: _eq(
          'Is the planet closest to the Sun the hottest at its surface?',
          'No, Venus is hotter',
          'Yes, Mercury is hottest',
          'All are equally hot',
          'Venus has a dense greenhouse atmosphere.'),
      cards: [
        (
          'Compare bulk properties',
          'Mean density equals mass divided by volume. Rocky planets generally have higher density than giant planets. Pressure also changes density, so composition needs additional clues such as atmospheric spectra. Venus and Earth have similar sizes but vastly different atmospheric conditions.'
        ),
        (
          'Planet families',
          'The inner planets have solid surfaces. Gas giants consist largely of hydrogen and helium. Ice giants contain higher proportions of heavier compounds such as water and methane; their interiors need not be frozen. A dwarf planet such as Ceres is nearly round but has not cleared its orbital neighborhood.'
        ),
        (
          'Smaller visitors',
          'Asteroids are typically rocky or metallic. A comet’s ices can turn directly to gas near the Sun, releasing dust. Solar wind drives the ion tail away from the Sun. A small orbiting fragment is a meteoroid, its atmospheric glow a meteor, and a surviving ground fragment a meteorite.'
        ),
      ],
      diagram: [
        ('Terrestrial', 'Mercury, Venus, Earth, Mars'),
        ('Gas giants', 'Jupiter and Saturn'),
        ('Ice giants', 'Uranus and Neptune')
      ],
      checks: [
        (
          'What changes density at fixed mass?',
          'Greater volume means lower mean density.'
        ),
        ('Is Ceres a moon?', 'No. It orbits the Sun in the asteroid belt.')
      ],
      example: (
        'A model planet has four Earth masses and eight Earth volumes. How does its density compare with Earth’s?',
        'Use relative density = relative mass divided by relative volume.',
        'Compute 4/8 = 0.5. The volume grew more than the mass.',
        'Its mean density is half Earth’s; this alone does not uniquely identify composition.'
      ),
      guided: (
        'Compare the mass factor.',
        'Divide by the volume factor, not radius.',
        _eq('A model world has six Earth masses and three Earth volumes. Relative density?',
            '2', '18', '0.5', '6/3 = 2 times Earth’s density.')
      ),
      mistakes: [
        (
          'Ice giants are entirely frozen.',
          'Ice refers to composition, not current physical state.'
        ),
        (
          'Comet tails always trail motion.',
          'Use the direction away from the Sun for the ion tail.'
        )
      ],
      recap:
          'Compare density, composition and atmosphere. Distinguish solid bodies in space from the light produced during entry.',
      practice: [
        _eq('Which is terrestrial?', 'Mars', 'Jupiter', 'Neptune',
            'Mars has a rocky surface.'),
        _eq(
            'Which pair are gas giants?',
            'Jupiter and Saturn',
            'Earth and Venus',
            'Uranus and Neptune',
            'Hydrogen and helium dominate both.'),
        _eq('Where is Ceres?', 'Asteroid belt', 'Earth orbit as a moon',
            'Sun’s surface', 'Ceres orbits between Mars and Jupiter.'),
        _eq('Direct transition from ice to gas?', 'Sublimation', 'Condensation',
            'Freezing', 'No liquid stage intervenes.'),
      ],
      mastery: [
        _eq('Model mass doubles while volume quadruples. Density becomes?',
            'Half', 'Double', 'Eight times', '2/4 = 0.5.'),
        _eq(
            'Why compare atmosphere before predicting surface temperature?',
            'Greenhouse gases affect heat loss',
            'Atmospheres erase all sunlight',
            'Only mass matters',
            'Infrared absorption changes surface energy balance.'),
        _eq('Which world is an ice giant?', 'Neptune', 'Saturn', 'Mercury',
            'Neptune has relatively more heavy compounds than gas giants.'),
        _eq(
            'A small extraterrestrial fragment survives on the ground. Name?',
            'Meteorite',
            'Meteor',
            'Ion tail',
            'The surviving material is the meteorite.'),
        _eq(
            'Which observation most suggests an active comet?',
            'A coma develops near the Sun',
            'A completely inert surface alone',
            'A circular outline only',
            'Sublimating ices create a gas and dust envelope.'),
      ],
      daily: [
        _eq(
            'A comet moves outward from the Sun. Which way does its ion tail point?',
            'Generally outward too',
            'Toward the Sun',
            'Always opposite its velocity',
            'Solar wind drives the ion tail away from the Sun even on departure.'),
        _eq(
            'Two worlds share a radius but one has greater mass. What follows?',
            'Higher mean density',
            'Equal density',
            'Lower density',
            'Equal spherical volumes make density proportional to mass.'),
      ],
      speed: [
        _eq('Planet closest to the Sun?', 'Mercury', 'Venus', 'Earth',
            'Mercury has the innermost planetary orbit.'),
        _eq('Atmospheric streak from a meteoroid?', 'Meteor', 'Meteorite',
            'Moon', 'The visible event is a meteor.'),
        _eq('Mean density formula?', 'Mass / volume', 'Volume / mass',
            'Mass × volume', 'Density is mass per unit volume.'),
      ]),
  _earthUnit('earth4.solar.geometry', 'Term 2', 'Earth, Moon & Sun',
      'Seasons, Lunar Phases and Eclipses',
      secondCardVisual: 'moon-phases',
      goals: [
        'Relate seasonal sunlight to axial tilt.',
        'Use alignment and orbital inclination to explain phases and eclipses.'
      ],
      opener: _eq(
          'Does Earth’s shadow cause the ordinary crescent Moon?',
          'No',
          'Yes',
          'Only before dawn',
          'We see part of the Moon’s sunlit hemisphere.'),
      cards: [
        (
          'Tilt changes sunlight',
          'Earth’s axis tilts about 23.4° from perpendicular to its orbital plane. As Earth orbits, the hemisphere tilted toward the Sun gets longer days and more direct light. The hemispheres therefore have opposite astronomical seasons. Philippine wet and dry seasons also depend on atmospheric circulation.'
        ),
        (
          'Look from Earth',
          'Sunlight illuminates about half the Moon. Its orbit changes how much of that lit half we see. Read the schematic alignments. A quarter Moon looks half lit because it has traveled a quarter or three quarters of a phase cycle.'
        ),
        (
          'Crossing the plane',
          'The lunar orbit tilts about 5° relative to Earth’s orbital plane. Eclipses need a new or full Moon near a node where the planes cross. In a solar eclipse the Moon’s shadow reaches Earth. In a lunar eclipse Earth’s shadow falls on the Moon.'
        ),
      ],
      diagram: [
        ('New Moon', 'Sun → Moon → Earth, approximately'),
        ('Quarter', 'Sun–Earth–Moon angle near 90°'),
        ('Full Moon', 'Sun → Earth → Moon, approximately')
      ],
      checks: [
        (
          'Can Earth–Sun distance alone explain opposite seasons?',
          'No. Both hemispheres share almost the same distance.'
        ),
        (
          'Which face points sunward at new Moon?',
          'The far side is mostly illuminated while the near side is mostly dark.'
        )
      ],
      example: (
        'Why is a solar eclipse possible at new Moon but uncommon at most new Moons?',
        'The Moon must be between Earth and the Sun for its shadow to reach Earth.',
        'The tilted orbit usually places it above or below the necessary alignment.',
        'Only new Moons sufficiently close to a node can produce solar eclipses.'
      ),
      guided: (
        'Identify the object casting the shadow.',
        'Put Earth between Sun and Moon.',
        _eq(
            'Which phase can enter Earth’s shadow?',
            'Full Moon',
            'First quarter',
            'New Moon',
            'At full Moon the Moon is opposite the Sun in our sky.')
      ),
      mistakes: [
        (
          'Earth is much closer to the Sun during northern summer.',
          'Use day length and sunlight angle to explain seasons.'
        ),
        (
          'Every full Moon is eclipsed.',
          'Check the Moon’s distance from an orbital node.'
        )
      ],
      recap:
          'Tilt changes seasonal sunlight. Changing viewing geometry creates phases. Precise alignment near nodes produces eclipses.',
      practice: [
        _eq('Approximate axial tilt from the orbital normal?', '23.4°', '5°',
            '90°', 'Earth’s rotation axis tilts about 23.4°.'),
        _eq('Which phase appears nearly fully lit?', 'Full Moon', 'New Moon',
            'First quarter', 'Most of the illuminated hemisphere faces us.'),
        _eq('Which shadow produces a lunar eclipse?', 'Earth’s', 'Moon’s',
            'Venus’s', 'Earth blocks sunlight from reaching the Moon.'),
        _eq(
            'What is a lunar orbital node?',
            'Crossing of orbital planes',
            'A lunar mountain',
            'A cloud',
            'The Moon passes through Earth’s orbital plane there.'),
      ],
      mastery: [
        _eq(
            'Northern Hemisphere tilted sunward. Southern midlatitude days are generally?',
            'Shorter than nights',
            'Longer than nights',
            'Always exactly 12 hours',
            'The southern half tilts away.'),
        _eq(
            'Why does more direct sunlight warm a surface more effectively?',
            'Same beam covers less area',
            'Light slows to a stop',
            'Gravity adds sunlight',
            'Concentrated energy per area increases.'),
        _eq(
            'Which configuration permits a solar eclipse?',
            'New Moon near a node',
            'Full Moon far from nodes',
            'Quarter Moon overhead',
            'Both phase and close alignment are needed.'),
        _eq(
            'What fraction of the visible lunar disk is bright near first quarter?',
            'Half',
            'One quarter',
            'All',
            'We see half of the illuminated hemisphere projected onto the disk.'),
        _eq(
            'Full Moon misses Earth’s shadow. Why?',
            'Lunar orbital inclination',
            'No sunlight reaches Earth',
            'Moon stops orbiting',
            'The Moon can pass above or below the shadow.'),
      ],
      daily: [
        _eq(
            'If Earth had no axial tilt and a circular orbit, what major seasonal driver would vanish?',
            'Annual shifts of solar angle and day length',
            'Daily rotation',
            'Moon phases',
            'Axial tilt produces the annual hemispheric contrast.'),
        _eq(
            'A class sees a crescent while its dark side is faintly visible. Why is it not a lunar eclipse?',
            'The phase is not full',
            'Lunar eclipses need crescents',
            'The Moon emits sunlight',
            'Earth’s shadow can cover the Moon only near full phase.'),
      ],
      speed: [
        _eq('Solar eclipse shadow caster?', 'Moon', 'Earth', 'Mars',
            'The Moon blocks sunlight.'),
        _eq('Approximate lunar orbital inclination to the ecliptic?', '5°',
            '45°', '90°', 'A small tilt suffices to miss most alignments.'),
        _eq(
            'Earth’s yearly motion around the Sun?',
            'Revolution',
            'Rotation on its axis',
            'Lunar phase',
            'An orbit takes about one year.'),
      ]),
  _earthUnit('earth4.tools.spectra', 'Term 3', 'Telescopes & Spectroscopy',
      'Extracting Evidence from Starlight',
      goals: [
        'Calculate relative light collection from aperture.',
        'Use spectral line patterns to infer composition and motion.'
      ],
      opener: _eq(
          'Does twice the aperture diameter collect twice the light?',
          'No, four times',
          'Yes, twice',
          'No, half',
          'Collection area scales with diameter squared.'),
      cards: [
        (
          'Gather and resolve',
          'A refractor focuses light with a lens; a reflector uses a mirror. Larger aperture gathers more photons and improves theoretical angular resolution at a given wavelength. Turbulent air can blur images. Magnification alone cannot recover unresolved detail.'
        ),
        (
          'A chemical fingerprint',
          'A spectrograph separates light by wavelength. Cooler gas in front of a bright continuum absorbs specific wavelengths. A hot thin gas can emit bright lines. Compare several lines with laboratory patterns to identify elements. These synthetic lines have the same fractional shift.'
        ),
        (
          'Read a shift',
          'For slow line-of-sight motion, radial velocity ≈ c × (observed − rest wavelength)/rest wavelength. Use c ≈ 300,000 km/s. Longer wavelengths indicate recession in a Doppler model, shorter ones approach. This formula does not measure sideways motion.'
        ),
      ],
      diagram: [
        ('Rest 400 nm', 'Observed 400.4 nm'),
        ('Rest 500 nm', 'Observed 500.5 nm'),
        ('Fractional shift', '+0.001 for both')
      ],
      checks: [
        (
          'What limits a blurry ground-based image?',
          'Atmospheric turbulence can limit resolution.'
        ),
        (
          'Why compare multiple lines?',
          'A matching pattern reduces ambiguity from coincidental matches.'
        )
      ],
      example: (
        'A synthetic nearby star has a 600 nm line observed at 600.6 nm. Estimate its radial velocity.',
        'Fractional shift = (600.6 − 600)/600 = 0.001.',
        'Multiply by 300,000 km/s to obtain +300 km/s.',
        'The star recedes at about 300 km/s along the line of sight.'
      ),
      guided: (
        'Form the aperture diameter ratio.',
        'Square that ratio for area.',
        _eq(
            'A 30 cm mirror versus a 10 cm mirror collects how much light ideally?',
            '9 times',
            '3 times',
            '30 times',
            '(30/10)² = 9 at equal throughput.')
      ),
      mistakes: [
        (
          'Zoom always reveals more detail.',
          'Distinguish angular resolution from magnification.'
        ),
        (
          'Use wavelength change without dividing.',
          'Compute the fractional shift using the rest wavelength.'
        )
      ],
      recap:
          'Aperture controls collection. Spectral patterns constrain chemistry, while small fractional shifts estimate radial motion.',
      practice: [
        _eq('What focuses light in a refractor?', 'Lens', 'Mirror only',
            'Radio antenna only', 'A lens refracts light toward focus.'),
        _eq(
            'What does a spectrograph separate?',
            'Wavelengths',
            'Planets by mass',
            'Ages directly',
            'It spreads light into a spectrum.'),
        _eq(
            'Which feature is a dark dip in a continuum?',
            'Absorption line',
            'Emission peak',
            'Orbit',
            'Intervening gas removes selected wavelengths.'),
        _eq('A line shifts from 500 to 499 nm. Which shift?', 'Blue', 'Red',
            'None', 'The wavelength shortened.'),
      ],
      mastery: [
        _eq('An ideal aperture grows from 20 to 40 cm. Light factor?', '4', '2',
            '8', 'Area ratio = (40/20)².'),
        _eq('Model line 500 nm shifts to 500.1 nm. Radial speed?', '60 km/s',
            '600 km/s', '30 km/s', '300,000 × 0.1/500 = 60.'),
        _eq(
            'What supports identifying hydrogen in starlight?',
            'Several matching hydrogen lines',
            'Brightness alone',
            'Telescope mass',
            'Each element has characteristic transitions.'),
        _eq(
            'A nearby star shows Doppler blueshift. Its radial motion?',
            'Approaching',
            'Receding',
            'No movement possible',
            'Motion toward us shortens observed wavelengths.'),
        _eq(
            'Why place some telescopes above the atmosphere?',
            'Avoid atmospheric absorption and blur',
            'Increase light speed',
            'Remove all cosmic distances',
            'Air blocks some wavelengths and distorts others.'),
      ],
      daily: [
        _eq(
            'No measurable Doppler shift is found. Could a star still move?',
            'Yes, across the sky',
            'No, completely stationary',
            'Only toward us rapidly',
            'Doppler shifts primarily measure the radial component.'),
        _eq(
            'Two apertures have equal diameter but one detector wastes more photons. Must equal counts result?',
            'No, efficiency matters',
            'Yes, always',
            'Only the less efficient counts more',
            'Collection area and detection efficiency both affect measured counts.'),
      ],
      speed: [
        _eq('Reflector’s main optical element?', 'Mirror', 'Prism alone',
            'Film', 'A curved mirror focuses light.'),
        _eq('SI prefix nano means?', '10⁻⁹', '10⁻³', '10³',
            'A nanometre is a billionth of a metre.'),
        _eq('Longer observed wavelength shift?', 'Redshift', 'Blueshift',
            'No shift', 'Red lies at longer visible wavelengths.'),
      ]),
  _earthUnit('earth4.stars.hr', 'Term 3', 'Stars & the H–R Diagram',
      'Reading Stellar Temperatures and Life Cycles',
      goals: [
        'Locate stars on a Hertzsprung–Russell diagram.',
        'Relate radius, temperature and initial mass to stellar evolution.'
      ],
      opener: _eq(
          'Can a cool star emit more total light than a hotter star?',
          'Yes, if much larger',
          'Never',
          'Only if closer to us',
          'A large surface area can compensate for a lower temperature.'),
      cards: [
        (
          'Read the axes',
          'Luminosity is energy emitted per second, not apparent brightness at Earth. On a conventional H–R diagram luminosity increases upward while surface temperature decreases to the right. Hot blue stars lie left and cool red stars right.'
        ),
        (
          'Place the populations',
          'Main-sequence stars fuse hydrogen into helium in their cores. Their band runs from upper left to lower right. At fixed temperature, luminosity scales as radius squared. In general L is proportional to R²T⁴ for absolute temperature T. Compare the corners.'
        ),
        (
          'Mass shapes the journey',
          'A collapsing gas cloud can form a star. Massive main-sequence stars burn fuel so rapidly that they live shorter lives. A Sun-like star becomes a red giant, sheds outer layers and leaves a white dwarf. Massive stars can end in core collapse, leaving neutron stars or black holes.'
        ),
      ],
      diagram: [
        ('Upper left', 'Hot and luminous • massive main sequence'),
        ('Upper right', 'Cool and luminous • red giants'),
        ('Lower left', 'Hot but faint • white dwarfs'),
        ('Lower right', 'Cool and faint • red dwarfs')
      ],
      checks: [
        (
          'Does distance change luminosity?',
          'No. It changes how bright a source appears.'
        ),
        (
          'Why can white dwarfs be hot yet faint?',
          'Their small radii provide little emitting surface.'
        )
      ],
      example: (
        'Two model stars have equal temperatures. Star A emits 100 times as much light as B. Compare their radii.',
        'At equal temperature the T⁴ factors cancel, leaving a squared radius ratio.',
        'Take the square root of 100 to recover the radius ratio.',
        'Star A has ten times the radius of B.'
      ),
      guided: (
        'Locate low temperature on the right.',
        'High luminosity means move up.',
        _eq(
            'A cool star emits thousands of solar luminosities. Which region fits?',
            'Upper right',
            'Lower left',
            'Lower right',
            'Large cool giants lie in the bright right-hand region.')
      ),
      mistakes: [
        (
          'Right means hotter on this plot.',
          'Read temperature labels: hot is conventionally left.'
        ),
        (
          'A bright-looking star must be luminous.',
          'Consider distance before inferring intrinsic output.'
        )
      ],
      recap:
          'Position on the H–R diagram links temperature, luminosity and radius. Initial mass strongly influences lifetime and stellar remnants.',
      practice: [
        _eq(
            'Which axis commonly shows luminosity?',
            'Vertical',
            'Horizontal temperature axis',
            'Neither',
            'Greater output lies higher.'),
        _eq(
            'Which color suggests higher stellar surface temperature?',
            'Blue',
            'Red',
            'Both identical',
            'Hotter stars peak at shorter wavelengths.'),
        _eq(
            'What fuels the main sequence?',
            'Core hydrogen fusion',
            'Coal burning',
            'Cooling alone',
            'Hydrogen nuclei combine into helium.'),
        _eq(
            'What remnant is expected for the Sun?',
            'White dwarf',
            'Neutron star',
            'Black hole',
            'Solar mass is too low for core collapse.'),
      ],
      mastery: [
        _eq(
            'A hot low-luminosity star fits which group?',
            'White dwarfs',
            'Red giants',
            'Cool main-sequence stars',
            'Small hot remnants lie lower left.'),
        _eq('Radius triples at equal surface temperature. Luminosity factor?',
            '9', '3', '27', 'Radiating area scales as radius squared.'),
        _eq('At equal radius, absolute temperature doubles. Luminosity factor?',
            '16', '2', '4', 'Two to the fourth power is sixteen.'),
        _eq(
            'Why can a massive star leave the main sequence sooner?',
            'It consumes fuel much faster',
            'It never had hydrogen',
            'It emits no energy',
            'High luminosity demands rapid fuel use.'),
        _eq(
            'Which path suits a Sun-like star?',
            'Main sequence → red giant → white dwarf',
            'White dwarf → Sun → cloud',
            'Main sequence → neutron star directly',
            'A low-mass star leaves a compact core after losing its envelope.'),
      ],
      daily: [
        _eq(
            'Two cluster stars at nearly equal distance have equal temperatures but different luminosities. Which is larger?',
            'The more luminous one',
            'The less luminous one',
            'Sizes must match',
            'At fixed temperature more radiating area means more light.'),
        _eq(
            'A model star moves upward and right on the H–R diagram. What changed?',
            'Brighter intrinsically and cooler',
            'Fainter and hotter',
            'Hotter at equal luminosity',
            'Up means greater luminosity; right means lower temperature.'),
      ],
      speed: [
        _eq('Hot side of a standard H–R plot?', 'Left', 'Right', 'Bottom only',
            'Temperature decreases rightward.'),
        _eq('Energy output per second of a star?', 'Luminosity', 'Distance',
            'Diameter', 'Luminosity is emitted power.'),
        _eq('Cool faint main-sequence star?', 'Red dwarf', 'Red giant',
            'Blue giant', 'Red dwarfs occupy the lower right.'),
      ]),
  _earthUnit('earth4.cosmos.galaxies', 'Term 3',
      'Galaxies, Cosmology & Dark Matter', 'Testing Expansion and Hidden Mass',
      goals: [
        'Apply the nearby Hubble–Lemaître relation.',
        'Compare evidence for dark matter and accelerated expansion.'
      ],
      opener: _eq(
          'Can astronomers infer matter without seeing its light?',
          'Yes, via gravity',
          'No',
          'Only by counting stars',
          'Orbital speeds and gravitational lensing reveal gravitational effects.'),
      cards: [
        (
          'Galaxies and scale',
          'A galaxy contains stars, gas, dust and unseen gravitating matter. The Milky Way is a barred spiral. Ellipticals often contain older stars and less cold gas; irregulars lack a simple symmetric form. One megaparsec (Mpc) is about 3.26 million light-years.'
        ),
        (
          'Rotation as evidence',
          'For a simple spherical mass model, circular speed squared is proportional to enclosed mass divided by radius. If almost all mass lay inside the bright disk, outer speeds should fall. These synthetic nearly flat speeds instead suggest enclosed mass keeps increasing. Lensing offers independent gravitational evidence.'
        ),
        (
          'Expansion is a different question',
          'For relatively nearby galaxies following cosmic expansion, recession speed v ≈ H₀d. Local motions cause scatter. Distant supernova observations indicate accelerated cosmic expansion, often modeled with dark energy. Dark matter instead helps explain extra gravitational attraction. Neither name identifies a known material composition.'
        ),
      ],
      diagram: [
        ('Radius 10 kpc', '200 km/s'),
        ('Radius 20 kpc', '201 km/s'),
        ('Radius 30 kpc', '199 km/s')
      ],
      checks: [
        (
          'Is a light-year a time interval?',
          'No. It is the distance light travels in one year.'
        ),
        (
          'If speed stays fixed as radius doubles, what happens to enclosed mass?',
          'It approximately doubles in this spherical model.'
        )
      ],
      example: (
        'A model galaxy follows the expansion flow at 100 Mpc. Use H₀ = 70 km/s per Mpc to estimate recession speed.',
        'Multiply the model expansion rate by distance: 70 × 100.',
        'Mpc cancels, leaving km/s. Local motion is ignored.',
        'The estimated recession speed is 7,000 km/s.'
      ),
      guided: (
        'Rearrange v = H₀d.',
        'Divide velocity by the assumed expansion rate.',
        _eq('Using model H₀ = 70 km/s/Mpc, what distance corresponds to 3,500 km/s?',
            '50 Mpc', '5 Mpc', '245 Mpc', '3,500/70 = 50 Mpc.')
      ),
      mistakes: [
        (
          'Dark energy and dark matter are identical.',
          'Separate expansion evidence from attractive gravity in galaxies.'
        ),
        (
          'All nearby galaxies recede.',
          'Local gravitational motions can outweigh expansion nearby.'
        )
      ],
      recap:
          'Galaxy dynamics and lensing indicate extra gravitating matter. Redshift–distance trends probe expansion, whose acceleration is a separate observation.',
      practice: [
        _eq('Milky Way morphology?', 'Barred spiral', 'Elliptical', 'Irregular',
            'A central bar lies within its spiral disk.'),
        _eq('A megaparsec measures?', 'Distance', 'Temperature', 'Pressure',
            'A megaparsec is a million parsecs.'),
        _eq(
            'What does gravitational lensing bend?',
            'Light paths',
            'Only metal rods',
            'Time zones',
            'Gravity alters the path light follows.'),
        _eq(
            'Which term is associated with accelerated expansion?',
            'Dark energy',
            'Stellar fusion',
            'Ocean tides',
            'Dark energy models the observed acceleration.'),
      ],
      mastery: [
        _eq('Model H₀ = 70 km/s/Mpc and distance 40 Mpc. Speed?', '2,800 km/s',
            '110 km/s', '1,400 km/s', '70 × 40 = 2,800.'),
        _eq(
            'At fixed enclosed mass, what should outer circular speeds do as radius increases?',
            'Decrease',
            'Increase',
            'Stay exactly constant',
            'Speed squared scales inversely with radius.'),
        _eq(
            'Which pairing best supports dark matter?',
            'Flat outer rotation curves and lensing mass',
            'Moon phases and tides',
            'Solar eclipses alone',
            'Independent gravitational observations indicate more mass than visible.'),
        _eq(
            'A nearby galaxy approaches ours. Why is this allowed?',
            'Local motion can dominate',
            'All cosmic expansion stopped',
            'Redshift always means approach',
            'Bound systems can depart from the average flow.'),
        _eq(
            'In a linear expansion model, doubling distance changes recession speed how?',
            'Doubles',
            'Halves',
            'Quadruples',
            'At fixed H₀, v is proportional to d.'),
      ],
      daily: [
        _eq(
            'Model orbital speed stays constant from 5 to 15 kpc. Enclosed mass ratio in a spherical model?',
            'Threefold',
            'Unchanged',
            'One third',
            'At fixed speed mass scales with radius; 15/5 = 3.'),
        _eq(
            'Lensing indicates more mass than luminous matter accounts for. What remains unresolved?',
            'The identity of unseen matter',
            'Whether light can be measured',
            'The existence of visible stars',
            'Gravity constrains total mass but not a specific particle identity.'),
      ],
      speed: [
        _eq('One Mpc in parsecs?', 'One million', 'One thousand', 'Ten',
            'Mega denotes a million.'),
        _eq(
            'Galaxy lacking a regular form?',
            'Irregular',
            'Spiral only',
            'Elliptical only',
            'Irregular galaxies lack a well-defined symmetric shape.'),
        _eq('Symbol for present expansion rate?', 'H₀', 'CO₂', 'Δt',
            'H₀ relates recession speed to distance today.'),
      ]),
  _earthUnit(
      'earth4.space.gis',
      'Term 3',
      'Remote Sensing & GIS in the Philippines',
      'Mapping Change from Satellite Pixels',
      goals: [
        'Choose satellite observations suited to cloud cover and scale.',
        'Estimate mapped area and combine evidence in a geographic information system.'
      ],
      opener: _eq(
          'Can satellites observe terrain through many cloud layers?',
          'Yes, with suitable radar',
          'Never',
          'Only visible-light cameras can',
          'Microwave radar often penetrates clouds that obscure optical images.'),
      cards: [
        (
          'Observe from orbit',
          'Passive optical sensors measure reflected sunlight in several wavelength bands. Active radar sends microwave pulses and measures returns, even at night. Philippine Earth observation projects such as Diwata-1 and Diwata-2 demonstrate optical monitoring. Choose a sensor that fits the season and feature size.'
        ),
        (
          'Measure pixels',
          'Raster imagery divides the ground into cells. In this synthetic flood map each square cell represents 10 m by 10 m. Multiply cell count by ground area per cell. A cell can contain both water and land, so mapped boundaries are approximate.'
        ),
        (
          'Overlay and verify',
          'GIS combines raster images with vector points, lines and polygons such as schools, roads and barangay boundaries. Align coordinate systems and acquisition dates. Compare pre-event and post-event water, exclude permanent channels and check independent observations. A mapped overlap indicates possible exposure, not confirmed damage.'
        ),
      ],
      diagram: [
        ('One 10 m cell', '10 × 10 = 100 m²'),
        ('250 flagged cells', '25,000 m²'),
        ('1 hectare', '10,000 m²')
      ],
      checks: [
        (
          'What makes radar active?',
          'It supplies its own outgoing microwave signal.'
        ),
        (
          'Can a pixel show every small detail inside it?',
          'No. Mixed surfaces can contribute to a single measured value.'
        )
      ],
      example: (
        'A synthetic Luzon flood map flags 250 cells, each 10 m square. Fifty are permanent river cells. Estimate newly mapped water area.',
        'Subtract 50 permanent cells: 200 candidate new water cells remain.',
        'Multiply by 100 m² per cell and divide by 10,000 m² per hectare.',
        'About 2 hectares are newly mapped as water, pending validation.'
      ),
      guided: (
        'Square the ground width.',
        'Multiply by the flagged count.',
        _eq(
            'A synthetic map shows 25 square pixels of width 20 m. Area?',
            '1 hectare',
            '0.05 hectare',
            '10 hectares',
            '25 × 20² = 10,000 m² = 1 hectare.')
      ),
      mistakes: [
        (
          'Pixel width equals area.',
          'Multiply ground width by height for each cell.'
        ),
        (
          'Every dark radar pixel is flooding.',
          'Compare baseline water, terrain shadows and independent observations.'
        )
      ],
      recap:
          'Select appropriate sensors, calculate cell area and align GIS layers. Validate changes before drawing conclusions about Philippine communities.',
      practice: [
        _eq(
            'Which sensor supplies its own microwave signal?',
            'Radar',
            'Passive visible camera',
            'Thermometer only',
            'Radar transmits and measures returns.'),
        _eq('Which data model uses a grid?', 'Raster', 'A single vector line',
            'A place name', 'Raster cells store spatial values.'),
        _eq(
            'Which vector geometry represents a barangay boundary enclosing an area?',
            'Polygon',
            'Point alone',
            'Single unclosed line',
            'A polygon defines an area.'),
        _eq('Area of one 30 m square pixel?', '900 m²', '30 m²', '60 m²',
            '30 × 30 = 900.'),
      ],
      mastery: [
        _eq(
            'Which is suitable for imaging a cloud-covered region at night?',
            'Microwave radar',
            'Reflected visible sunlight alone',
            'A daytime photograph only',
            'Active radar supplies energy and often penetrates clouds.'),
        _eq('Synthetic 500 cells at 10 m square each. Total area?', '5 ha',
            '50 ha', '0.5 ha', '500 × 100/10,000 = 5 ha.'),
        _eq(
            'Why align coordinate systems before overlay?',
            'Locations must correspond',
            'Increase satellite speed',
            'Remove clouds automatically',
            'Misaligned layers can create false intersections.'),
        _eq(
            'How can permanent water be separated from new inundation?',
            'Compare a suitable pre-event map',
            'Count every water pixel as new',
            'Ignore dates',
            'A baseline identifies existing water.'),
        _eq(
            'A school point overlaps a modeled flood polygon. What is supported?',
            'Possible exposure',
            'Confirmed building damage',
            'Exact water depth indoors',
            'Overlap alone cannot establish actual effects.'),
      ],
      daily: [
        _eq(
            'A narrow canal disappears in a coarser image. What could explain this besides drying?',
            'Mixed pixels blur its signal',
            'Larger pixels always reveal more detail',
            'Water cannot reflect light',
            'A canal smaller than a pixel shares its signal with surrounding land.'),
        _eq(
            'Two farm images come from planting and harvest months. Why avoid calling every difference storm damage?',
            'Seasonal crop growth changes reflectance',
            'Satellite images never change',
            'All fields must be flooded',
            'Compare similar crop stages and verify ground conditions.'),
      ],
      speed: [
        _eq(
            'GIS stands for?',
            'Geographic information system',
            'Global infrared star',
            'Geothermal intensity scale',
            'GIS organizes and analyzes spatial information.'),
        _eq('One hectare in square metres?', '10,000', '100', '1,000',
            'One hectare is 100 m by 100 m.'),
        _eq('Which pixel width usually shows finer detail?', '5 m', '50 m',
            '500 m', 'Smaller ground cells capture finer spatial differences.'),
      ]),
];
