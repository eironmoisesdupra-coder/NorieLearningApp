part of 'physical_sciences.dart';

final _essThree = [
  _earthUnit('earth3.ocean.enso', 'Term 1', 'Oceanography & ENSO',
      'Following Heat Across the Pacific',
      goals: [
        'Relate temperature, salinity and wind to ocean circulation.',
        'Interpret Pacific anomalies and Philippine rainfall tendencies.'
      ],
      opener: _eq(
          'Does El Niño mean all oceans become equally warm?',
          'No',
          'Yes',
          'Only inland seas warm',
          'It describes a coupled tropical Pacific pattern.'),
      cards: [
        (
          'Moving seawater',
          'Wind transfers momentum to surface currents. At equal pressure, cooling and increasing salinity generally make seawater denser. Dense water can sink and contribute to deep circulation. Upwelling brings deeper, often nutrient-rich water toward the surface.'
        ),
        (
          'A tilted Pacific',
          'Normally easterly trade winds push warm surface water west. Cold water rises near South America. During El Niño weakened trades allow warming farther east and often weaken upwelling. La Niña tends to strengthen the trades. Compare sustained departures from the seasonal average.'
        ),
        (
          'Local consequences',
          'ENSO means El Niño–Southern Oscillation: ocean and atmospheric changes interact. El Niño often increases dry-spell risk in the Philippines, while La Niña can raise rainfall risk. Effects vary by region and season. Check PAGASA outlooks rather than inferring local weather from one sea reading.'
        ),
      ],
      diagram: [
        ('El Niño', 'Warmer central/eastern equatorial Pacific'),
        ('Neutral', 'Near typical conditions'),
        ('La Niña', 'Cooler central/eastern equatorial Pacific')
      ],
      checks: [
        (
          'Which sinks more readily at equal temperature?',
          'Saltier water is generally denser.'
        ),
        (
          'Which way do easterlies blow?',
          'From east to west, toward the western Pacific.'
        )
      ],
      example: (
        'A synthetic Pacific index region averages 28.1°C against a seasonal normal of 27.0°C. Does this prove El Niño?',
        'Subtract normal: 28.1 − 27.0 = +1.1°C.',
        'A warm anomaly fits El Niño, but persistence and atmospheric response also matter.',
        'One warm observation is suggestive, not a complete ENSO diagnosis.'
      ),
      guided: (
        'Use observed minus normal.',
        'Negative means cooler than typical.',
        _eq('Synthetic observed 25.5°C, normal 26.5°C. Anomaly?', '−1°C',
            '+1°C', '−2°C', '25.5 − 26.5 = −1.')
      ),
      mistakes: [
        (
          'A warm ocean means El Niño.',
          'Compare with the seasonal normal in the relevant Pacific region.'
        ),
        (
          'An ENSO outlook predicts every day.',
          'Treat seasonal risks as probabilities.'
        )
      ],
      recap:
          'Winds redistribute ocean heat. Pacific temperature anomalies and trade-wind changes together help explain ENSO.',
      practice: [
        _eq(
            'What mainly drives broad surface currents?',
            'Wind stress',
            'Earthquakes alone',
            'Seafloor age',
            'Wind passes momentum to water.'),
        _eq(
            'Which water generally has greater density at equal salinity?',
            'Colder seawater',
            'Warmer seawater',
            'Both always equal',
            'Cooling usually contracts seawater.'),
        _eq('What is upwelling?', 'Deep water rising', 'Air sinking',
            'Rain reaching land', 'Subsurface water reaches upper layers.'),
        _eq('A measurement equals its normal. Anomaly?', 'Zero', 'One degree',
            'The measured temperature', 'Observed minus normal is zero.'),
      ],
      mastery: [
        _eq(
            'Stronger trades and sustained eastern Pacific cooling fit?',
            'La Niña',
            'El Niño',
            'A solar eclipse',
            'Stronger easterlies favor cold upwelling.'),
        _eq(
            'Why can weaker upwelling reduce marine productivity?',
            'Less nutrient supply',
            'More deep nutrients arrive',
            'Sunlight disappears',
            'Surface plankton need nutrients supplied from below.'),
        _eq('Fresh rain mixes into seawater at fixed temperature. Density tends to?',
            'Decrease', 'Increase', 'Double', 'Freshening lowers salinity.'),
        _eq('Synthetic sea temperature 29°C against normal 28.4°C. Anomaly?',
            '+0.6°C', '−0.6°C', '+1.4°C', '29 − 28.4 = 0.6.'),
        _eq(
            'What Philippine tendency often accompanies El Niño?',
            'Higher dry-spell risk',
            'Guaranteed daily drought',
            'Permanent snowfall',
            'Rain-producing convection may shift away.'),
      ],
      daily: [
        _eq(
            'A wet Philippine day occurs during El Niño. Does this disprove the regional pattern?',
            'No, daily weather varies',
            'Yes, rain is impossible',
            'Yes, one station defines ENSO',
            'Seasonal probabilities do not specify every day.'),
        _eq(
            'Two Pacific sites are 28°C. Which has the larger warm anomaly?',
            'Site normally at 26°C',
            'Site normally at 29°C',
            'Both equal',
            'Their departures are +2 and −1°C.'),
      ],
      speed: [
        _eq('Salinity describes?', 'Dissolved salt content', 'Wave height',
            'Depth', 'It measures salt concentration.'),
        _eq('Warm ENSO phase?', 'El Niño', 'La Niña', 'Amihan',
            'Central or eastern Pacific temperatures rise above normal.'),
        _eq('Typical Pacific trade-wind direction?', 'East to west',
            'West to east', 'Vertical only', 'They are easterlies.'),
      ]),
  _earthUnit('earth3.air.layers', 'Term 1', 'Atmospheric Layers',
      'Reading a Vertical Temperature Profile',
      goals: [
        'Identify atmospheric layers by temperature trends.',
        'Explain pressure decrease and stratospheric warming.'
      ],
      opener: _eq(
          'Does air get colder at every greater height?',
          'No',
          'Always',
          'Only above oceans',
          'Different gases absorb energy at different heights.'),
      cards: [
        (
          'A thinning column',
          'Air pressure reflects the weight of overlying air per area. Climbing leaves less air above you, so pressure falls. The lowest layer, the troposphere, contains most water vapor and weather. Air rising to lower pressure expands and usually cools.'
        ),
        (
          'Temperature reversals',
          'Atmospheric layers are defined by how temperature changes with height. In the stratosphere, ozone absorbs ultraviolet radiation, warming upper levels. Read this simplified global profile upward from the surface; actual boundary heights vary.'
        ),
        (
          'Sparse upper air',
          'Many meteors glow in the mesosphere. In the thermosphere, sparse particles absorb energetic solar radiation. High temperature means large average particle kinetic energy, not much total heat in a small volume. The exosphere gradually merges into space.'
        ),
      ],
      diagram: [
        ('Troposphere', 'Temperature generally falls'),
        ('Stratosphere', 'Rises'),
        ('Mesosphere', 'Falls'),
        ('Thermosphere', 'Rises')
      ],
      checks: [
        (
          'Why is pressure lower on a summit?',
          'Less atmospheric mass remains above it.'
        ),
        (
          'Which gas absorbs much solar UV?',
          'Stratospheric ozone absorbs much harmful ultraviolet radiation.'
        )
      ],
      example: (
        'A synthetic sounding gives −40°C at 8 km, −56°C at 12 km and −50°C at 20 km. Where does the trend reverse?',
        'The first interval cools by 16°C; the second warms by 6°C.',
        'A transition from cooling to warming suggests the boundary above the weather layer.',
        'Near 12 km is a plausible tropopause in this simplified profile.'
      ),
      guided: (
        'Subtract the starting temperature.',
        'A less negative value means warming.',
        _eq('Air changes from −60°C to −42°C higher up. Change?', '+18°C',
            '−18°C', '+102°C', '−42 − (−60) = +18.')
      ),
      mistakes: [
        (
          'Lower pressure means lower temperature everywhere.',
          'Track pressure and temperature separately.'
        ),
        (
          'The thermosphere is dense because it is hot.',
          'Distinguish individual particle energy from particle count.'
        )
      ],
      recap:
          'Pressure declines with height. Temperature trends reverse as radiation absorption and energy transfer change.',
      practice: [
        _eq('Where does most weather occur?', 'Troposphere', 'Thermosphere',
            'Exosphere', 'Most atmospheric water vapor is low.'),
        _eq(
            'Which layer overlies the troposphere?',
            'Stratosphere',
            'Mesosphere',
            'Exosphere',
            'The tropopause separates the first two layers.'),
        _eq(
            'What warms the upper stratosphere?',
            'UV absorption by ozone',
            'Sea spray',
            'Rock friction',
            'Absorbed radiation transfers energy.'),
        _eq(
            'What happens to rising unsaturated air as pressure drops without heat exchange?',
            'Expands and cools',
            'Contracts and warms',
            'Becomes solid',
            'Expansion uses internal energy.'),
      ],
      mastery: [
        _eq(
            'Which sequence moves upward?',
            'Troposphere → stratosphere → mesosphere',
            'Mesosphere → stratosphere → troposphere',
            'Thermosphere → troposphere → stratosphere',
            'The weather layer is lowest.'),
        _eq(
            'A pressure decrease with a temperature increase is possible where?',
            'Stratosphere',
            'Nowhere',
            'Only underground',
            'Ozone heating allows warming despite thinning air.'),
        _eq('Synthetic air cools 24°C over 4 km. Average cooling per km?',
            '6°C/km', '20°C/km', '96°C/km', 'Divide 24 by 4.'),
        _eq(
            'Why is gas pressure small in the thermosphere?',
            'Little air above',
            'No particle motion',
            'No solar energy',
            'The overlying column is thin.'),
        _eq(
            'What determines a thermal layer boundary?',
            'Change in vertical temperature trend',
            'A political border',
            'A daily rainfall total',
            'Thermal structure defines these layers.'),
      ],
      daily: [
        _eq(
            'A mountain climber breathes a similar oxygen percentage but less oxygen per breath. Why?',
            'Lower pressure and air density',
            'Oxygen becomes ozone entirely',
            'Higher gravity',
            'Fewer gas molecules occupy the same inhaled volume.'),
        _eq(
            'A balloon expands as it rises even though its gas cools. Which external change can explain this?',
            'Falling pressure',
            'Increasing pressure',
            'Constant density everywhere',
            'Reduced external pressure permits expansion.'),
      ],
      speed: [
        _eq('Top of the troposphere?', 'Tropopause', 'Mesopause', 'Exosphere',
            'The tropopause marks its upper boundary.'),
        _eq('Many meteors glow in which layer?', 'Mesosphere', 'Troposphere',
            'Ocean', 'Air interactions heat incoming particles.'),
        _eq('Which outer layer blends into space?', 'Exosphere', 'Stratosphere',
            'Troposphere', 'Gas becomes extremely sparse.'),
      ]),
  _earthUnit('earth3.air.winds', 'Term 1', 'Pressure & Global Winds',
      'From Isobars to Circulation Cells',
      goals: [
        'Compare pressure gradients from map spacing.',
        'Explain global wind belts using heating and rotation.'
      ],
      opener: _eq(
          'Where is the pressure gradient stronger for equal contour intervals?',
          'Closely spaced isobars',
          'Widely spaced isobars',
          'Uniform pressure',
          'The same change occurs over less distance.'),
      cards: [
        (
          'Read an isobar map',
          'Isobars join equal pressure. The pressure-gradient force points from higher toward lower pressure. Estimate its driving gradient by dividing pressure difference by distance. Friction and rotation mean actual wind need not point directly toward low pressure.'
        ),
        (
          'Uneven heating',
          'Strong tropical heating supports rising air and equatorial low pressure. Air moves poleward aloft, descends around 30° and returns near the surface in Hadley cells. The three-cell model also includes midlatitude Ferrel and polar cells.'
        ),
        (
          'Deflection on a rotating Earth',
          'Relative to Earth, Coriolis deflection acts right of motion in the Northern Hemisphere and left in the Southern Hemisphere. It vanishes at the equator. Equatorward tropical surface flow bends westward, producing trade winds named for their origin.'
        ),
      ],
      diagram: [
        ('0–30°', 'Trades • generally easterly'),
        ('30–60°', 'Midlatitude westerlies'),
        ('60–90°', 'Polar easterlies')
      ],
      checks: [
        (
          'Do equal pressure lines indicate elevation?',
          'No. Isobars connect equal pressures.'
        ),
        (
          'Why are many subtropical regions dry?',
          'Descending air warms, lowering relative humidity and discouraging clouds.'
        )
      ],
      example: (
        'Two synthetic maps show 8 hPa difference over 200 km and 400 km. Which gradient is larger?',
        'First: 8/200 = 0.04 hPa/km. Second: 8/400 = 0.02 hPa/km.',
        'Compare the magnitudes: 0.04/0.02 = 2.',
        'The first gradient is twice as large; actual wind also depends on other forces.'
      ),
      guided: (
        'Find the pressure difference.',
        'Divide by separation.',
        _eq('Model pressures 1012 and 1000 hPa are 300 km apart. Gradient magnitude?',
            '0.04 hPa/km', '0.4 hPa/km', '12 hPa/km', '12/300 = 0.04.')
      ),
      mistakes: [
        (
          'Wind always follows the pressure force exactly.',
          'Account for rotation and friction.'
        ),
        ('A westerly travels west.', 'Name winds by where they come from.')
      ],
      recap:
          'Pressure differences accelerate air. Rotation deflects motion, producing broad wind belts organized by latitude.',
      practice: [
        _eq('What do isobars connect?', 'Equal pressure', 'Equal height only',
            'Equal rain', 'They contour pressure observations.'),
        _eq('Where does Hadley air generally rise?', 'Near the equator',
            'Only at poles', 'Near 30° only', 'Strong heating favors ascent.'),
        _eq(
            'Which winds usually dominate midlatitudes?',
            'Westerlies',
            'Trade winds',
            'Polar easterlies',
            'They commonly blow from the west.'),
        _eq('Where is horizontal Coriolis deflection weakest?', 'Equator',
            'North Pole', 'South Pole', 'It depends on latitude.'),
      ],
      mastery: [
        _eq('Which gradient is stronger?', '6 hPa in 100 km', '8 hPa in 200 km',
            '3 hPa in 100 km', '0.06 exceeds 0.04 and 0.03 hPa/km.'),
        _eq('A northward wind in the Northern Hemisphere deflects toward?',
            'East', 'West', 'South only', 'Right of north is east.'),
        _eq(
            'Which conditions favor subtropical high pressure?',
            'Descending air',
            'Persistent equatorial ascent',
            'No atmosphere',
            'Air subsides in the outer Hadley branch.'),
        _eq('A wind from northeast is named?', 'Northeasterly', 'Southwesterly',
            'Northwesterly', 'Name the origin rather than destination.'),
        _eq(
            'Which direction does the pressure-gradient force point?',
            'High to low pressure',
            'Low to high pressure',
            'Always north',
            'Unequal pressure produces a net force toward low pressure.'),
      ],
      daily: [
        _eq(
            'Two maps have identical line spacing but intervals of 2 and 4 hPa. Which gradient is larger?',
            '4 hPa map',
            '2 hPa map',
            'Same gradient',
            'The pressure change doubles over equal distance.'),
        _eq(
            'Why do equatorward surface winds bend west in both hemispheres?',
            'Motion and deflection side both reverse',
            'Earth spins differently in each half',
            'Coriolis points north everywhere',
            'Right of south and left of north both point west.'),
      ],
      speed: [
        _eq('Southern Hemisphere Coriolis side?', 'Left', 'Right',
            'Straight upward', 'Deflection is left of horizontal motion.'),
        _eq('Which cell spans tropical latitudes?', 'Hadley', 'Polar', 'Ferrel',
            'It links equatorial ascent to subtropical descent.'),
        _eq('Common map pressure unit?', 'hPa', 'km/h', 'mm/day',
            'Hectopascals measure pressure.'),
      ]),
  _earthUnit('earth3.weather.philippines', 'Term 1', 'Philippine Meteorology',
      'Distinguishing Monsoons, ITCZ and Cyclones',
      goals: [
        'Identify Philippine rain mechanisms using winds and terrain.',
        'Explain the role of warm water and shear in tropical cyclones.'
      ],
      opener: _eq(
          'Can heavy Philippine rainfall occur without a named cyclone?',
          'Yes',
          'Never',
          'Only during eclipses',
          'Monsoon flow and convergence can produce heavy rainfall independently.'),
      cards: [
        (
          'Seasonal winds',
          'Amihan is the northeast monsoon. Moisture picked up over the sea can bring rain to eastern slopes. Habagat is the southwest monsoon, often wet on western exposures. Air forced uphill expands, cools and may condense; descending air can create a rain shadow.'
        ),
        (
          'Find the uplift',
          'The Intertropical Convergence Zone (ITCZ) is a shifting belt where trade winds meet. Moist air rises and thunderstorms can develop. A tropical cyclone instead has an organized rotating low-pressure circulation. These systems can interact, so a single rain gauge cannot distinguish them.'
        ),
        (
          'Sustaining a cyclone',
          'Warm ocean water provides moisture. Condensation releases energy that supports rising air. Weak vertical wind shear helps keep circulation organized; sufficient rotational influence usually requires some distance from the equator. A distant cyclone can enhance monsoon flow. Follow PAGASA bulletins for current conditions.'
        ),
      ],
      diagram: [
        ('Northeast flow', 'Amihan'),
        ('Southwest flow', 'Habagat'),
        ('Broad convergence belt', 'ITCZ'),
        ('Organized rotating low', 'Tropical cyclone')
      ],
      checks: [
        (
          'Why can two sides of a mountain differ?',
          'Windward ascent cools moist air; descending leeward air warms.'
        ),
        (
          'Does every ITCZ storm become a cyclone?',
          'No. Many thunderstorms never develop organized circulation.'
        )
      ],
      example: (
        'A synthetic map shows southwesterlies crossing the sea toward western Luzon with no closed rotating low nearby. What explains upland rain?',
        'Southwesterly winds suggest Habagat, carrying ocean moisture.',
        'Western slopes force the air upward; cooling promotes condensation.',
        'Monsoon flow with terrain uplift fits the observations without requiring a local cyclone.'
      ),
      guided: (
        'Identify whether winds converge or circle a center.',
        'Look for a belt rather than one rotating low.',
        _eq(
            'Which fits a long band of tropical thunderstorms where opposing trades meet?',
            'ITCZ',
            'A single cyclone eye',
            'A rain shadow',
            'Trade-wind convergence favors broad uplift.')
      ),
      mistakes: [
        (
          'Amihan means dry everywhere.',
          'Check the windward side and moisture path.'
        ),
        (
          'Rain alone proves a cyclone.',
          'Seek organized circulation and official analysis.'
        )
      ],
      recap:
          'Use wind direction, terrain and circulation shape together to separate Philippine rain mechanisms.',
      practice: [
        _eq('Which monsoon arrives from the southwest?', 'Habagat', 'Amihan',
            'Polar easterlies', 'Habagat is southwesterly.'),
        _eq(
            'What happens to moist air forced upslope?',
            'Expands and cools',
            'Compresses and heats',
            'Loses all pressure instantly',
            'Lower external pressure allows expansion.'),
        _eq(
            'What usually supplies a cyclone’s moisture?',
            'Warm ocean',
            'Cold dry desert',
            'Solid mantle',
            'Evaporation transfers water to air.'),
        _eq('What does the C in ITCZ represent?', 'Convergence', 'Cyclone',
            'Climate', 'Trade winds converge in this belt.'),
      ],
      mastery: [
        _eq(
            'Northeasterlies bring rain to eastern slopes. Which monsoon fits?',
            'Amihan',
            'Habagat',
            'Neither can bring rain',
            'The flow comes from the northeast.'),
        _eq(
            'Which feature separates an organized tropical cyclone from a broad rain band?',
            'Closed rotating low',
            'Any cloud',
            'One wet station',
            'A cyclone has organized circulation.'),
        _eq(
            'Why can strong vertical shear disrupt cyclone growth?',
            'Winds displace convection from the center',
            'It stops Earth rotating',
            'It heats all oceans',
            'Different winds aloft disrupt vertical alignment.'),
        _eq(
            'Why is cyclone formation rare very near the equator?',
            'Weak Coriolis effect',
            'No tropical moisture',
            'No warm ocean',
            'Planetary rotation provides little local turning effect.'),
        _eq(
            'Which slope usually experiences a rain shadow?',
            'Leeward',
            'Windward',
            'Both equally by definition',
            'Descending air warms and relative humidity falls.'),
      ],
      daily: [
        _eq(
            'A cyclone remains far north yet southwest rains intensify over Luzon. Why?',
            'The cyclone can strengthen monsoon flow',
            'Only its eye produces rain',
            'Rain requires landfall',
            'A distant low can alter the pressure pattern and moisture transport.'),
        _eq(
            'A mountain station becomes wetter when prevailing winds reverse. What should be checked first?',
            'Which slope now faces moist winds',
            'Whether latitude changed',
            'Whether the mountain moved',
            'Wind reversal can change the windward side.'),
      ],
      speed: [
        _eq('Amihan wind origin?', 'Northeast', 'Southwest', 'Due south',
            'Amihan is the northeast monsoon.'),
        _eq('Official Philippine weather agency?', 'PAGASA', 'PHIVOLCS',
            'DepEd', 'PAGASA issues weather bulletins.'),
        _eq(
            'Cyclone center pressure relative to surroundings?',
            'Lower',
            'Higher',
            'Always identical',
            'Cyclones organize around low pressure.'),
      ]),
  _earthUnit(
      'earth3.climate.evidence',
      'Term 2',
      'Climate Classification & Change',
      'Reading Rainfall Regimes and Climate Records',
      goals: [
        'Classify Philippine climates from seasonal rainfall patterns.',
        'Distinguish climate proxies, natural variability and human forcing.'
      ],
      opener: _eq(
          'Can one cold day disprove long-term warming?',
          'No',
          'Yes',
          'Only near sea level',
          'Weather fluctuates around a longer-term climate.'),
      cards: [
        (
          'Weather versus climate',
          'Climate describes distributions of weather over decades. Standard normals commonly cover 30 years. Köppen classification uses temperature and precipitation patterns. The Philippine Modified Coronas system emphasizes rainfall seasonality. Compare monthly averages, not just annual totals.'
        ),
        (
          'Four Philippine patterns',
          'Read these simplified Modified Coronas descriptions. Type II has a pronounced rain maximum generally around November to January without a dry season. Type III has a short or less pronounced dry period. Mountains and seasonal winds help explain contrasts.'
        ),
        (
          'Looking backward',
          'Tree rings and sediment layers preserve indirect climate evidence; trapped air in ice cores samples ancient gases. Orbital changes and volcanic aerosols affect climate naturally. Burning fossil fuels adds CO₂ that absorbs outgoing infrared radiation. Observations and models identify human influence as the main cause of recent global warming.'
        ),
      ],
      diagram: [
        ('Type I', 'Dry Nov–Apr; wet remainder'),
        ('Type II', 'No dry season; marked rain peak'),
        ('Type III', 'Short, less distinct dry season'),
        ('Type IV', 'Rain distributed fairly evenly')
      ],
      checks: [
        (
          'Do equal annual totals imply equal climates?',
          'No. Monthly rainfall distributions can differ.'
        ),
        (
          'Which type has nearly even rainfall?',
          'Type IV has relatively even rainfall through the year.'
        )
      ],
      example: (
        'Two synthetic towns each average 2,400 mm annually. One receives 200 mm every month; another has a pronounced November–April dry season. Same climate type?',
        'The first town has even rainfall: 12 × 200 = 2,400 mm.',
        'The second has sharply contrasting dry and wet seasons.',
        'The first fits Type IV and the second Type I despite equal totals.'
      ),
      guided: (
        'Check for a dry season.',
        'Look next for a pronounced peak.',
        _eq(
            'A model station has rain throughout the year with a strong December maximum. Best type?',
            'II',
            'I',
            'IV',
            'No dry season and a pronounced late-year peak fit Type II.')
      ),
      mistakes: [
        (
          'Weather and climate use the same timescale.',
          'Use multiple decades to describe climate.'
        ),
        (
          'Any past natural change rules out human influence.',
          'Compare causes and observed patterns for the period being studied.'
        )
      ],
      recap:
          'Seasonal rainfall distinguishes Philippine climate types. Proxy and instrument records help separate long-term forcing from short-term weather.',
      practice: [
        _eq('What is a typical climate normal period?', '30 years', '30 hours',
            'One week', 'Decades smooth short weather fluctuations.'),
        _eq(
            'Which proxy records annual growth?',
            'Tree rings',
            'Today’s forecast',
            'One lightning strike',
            'Ring properties respond to growth conditions.'),
        _eq(
            'What can air bubbles in ice preserve?',
            'Past atmospheric gases',
            'Tomorrow’s winds',
            'Modern river flow',
            'Ice seals samples of older air.'),
        _eq(
            'Which radiation does CO₂ absorb strongly in some bands?',
            'Infrared',
            'Radio broadcasts only',
            'Visible green only',
            'Earth emits thermal infrared energy.'),
      ],
      mastery: [
        _eq('Which type fits a short weak dry period?', 'III', 'I', 'II',
            'Type III has less pronounced seasonality than Type I.'),
        _eq(
            'Which record supports a local climate trend?',
            'Consistent multi-decade measurements',
            'A single storm',
            'One chilly dawn',
            'Long comparable records separate trends from fluctuations.'),
        _eq(
            'What adds geological carbon to today’s atmosphere?',
            'Burning fossil fuels',
            'Plant carbon uptake',
            'Cloud condensation',
            'Combustion transfers stored carbon into CO₂.'),
        _eq(
            'How can volcanic sulfate aerosols temporarily cool climate?',
            'Reflect incoming sunlight',
            'Increase direct sunlight',
            'Stop all infrared radiation',
            'Less solar energy reaches the surface.'),
        _eq(
            'Which analysis tests human influence?',
            'Compare observed warming with natural-only and combined forcing models',
            'Choose one hot day',
            'Compare rainfall totals alone',
            'Different forcing combinations test competing explanations.'),
      ],
      daily: [
        _eq(
            'A farmer chooses planting dates. Why compare monthly rain rather than annual totals alone?',
            'Crop water needs vary by growth stage',
            'Months always receive equal rain',
            'Total rainfall is always zero',
            'Seasonal distribution controls water availability when needed.'),
        _eq(
            'A tree ring narrows in a cool or dry year. What strengthens a temperature reconstruction?',
            'Calibrate against measured temperature and moisture',
            'Assume only heat matters',
            'Discard every narrow ring',
            'Several environmental factors affect growth.'),
      ],
      speed: [
        _eq('Fairly even Philippine rainfall type?', 'IV', 'I', 'III',
            'Type IV has weak seasonal contrasts.'),
        _eq(
            'Short-term atmospheric conditions?',
            'Weather',
            'Climate normal',
            'Geologic time',
            'Weather describes current or short-term conditions.'),
        _eq('Carbon dioxide formula?', 'CO₂', 'O₂', 'N₂',
            'One carbon combines with two oxygen atoms.'),
      ]),
  _earthUnit('earth3.risk.drrm', 'Term 2', 'Hazards & Disaster Risk Reduction',
      'From a Hazard Map to a Community Plan',
      goals: [
        'Distinguish hazard, exposure, vulnerability and capacity.',
        'Match risk reduction measures to Philippine DRRM phases.'
      ],
      opener: _eq(
          'Do two barangays facing the same flood depth necessarily suffer equal losses?',
          'No',
          'Always',
          'Only if the storm is named',
          'Exposure, vulnerability and capacity also matter.'),
      cards: [
        (
          'Read the risk',
          'A hazard is a potentially damaging event or process. Exposure counts people or assets in its reach. Vulnerability describes susceptibility to harm. Capacity includes resources and abilities that reduce harm. A mapped flood zone alone is not a loss prediction.'
        ),
        (
          'Compare two communities',
          'These synthetic barangays face the same modeled inundation. Multiply households by the exposed fraction. Then ask about mobility, building conditions and access to warnings. The greater percentage need not correspond to more exposed households.'
        ),
        (
          'Plan before and after',
          'Philippine DRRM covers prevention and mitigation, preparedness, response, and rehabilitation and recovery. Keeping new development outside hazardous zones reduces exposure. Accessible drills improve readiness. Emergency assistance addresses immediate needs; resilient rebuilding reduces future vulnerability. Follow official LGU and national agency guidance.'
        ),
      ],
      diagram: [
        ('Barangay A', '200 households × 30% = 60'),
        ('Barangay B', '100 households × 50% = 50'),
        ('Difference', '10 more exposed in A')
      ],
      checks: [
        (
          'What does an accessible alert improve?',
          'Capacity to act on information.'
        ),
        (
          'Which community has the larger exposed fraction?',
          'B at 50%, though A has more exposed households.'
        )
      ],
      example: (
        'A synthetic coastal barangay has 300 homes, 40% in a mapped storm-surge zone. How many homes are exposed, and what remains unknown?',
        'Multiply 300 by 0.40 to get 120 homes in the zone.',
        'Exposure does not specify event probability, building resistance or actual water depths.',
        '120 homes are exposed in this scenario, not necessarily damaged.'
      ),
      guided: (
        'Convert the percentage to a decimal.',
        'Count only households inside the modeled zone.',
        _eq('A model map places 25% of 240 homes in a flood zone. Count?', '60',
            '25', '180', '240 × 0.25 = 60 homes.')
      ),
      mistakes: [
        (
          'A hazard automatically produces a disaster.',
          'Assess exposed people and their ability to cope.'
        ),
        (
          'Rebuilding must reproduce the old risk.',
          'Include resilience and accessibility in recovery planning.'
        )
      ],
      recap:
          'Use hazard information with exposure, vulnerability and capacity. Reduce risk before emergencies and during recovery.',
      practice: [
        _eq(
            'A possible storm surge is a?',
            'Hazard',
            'Capacity',
            'Population count',
            'It is a potentially damaging coastal water rise.'),
        _eq(
            'Homes inside a hazard footprint measure?',
            'Exposure',
            'Storm frequency',
            'Wind speed',
            'They are assets in harm’s reach.'),
        _eq(
            'A fragile roof illustrates?',
            'Vulnerability',
            'Rainfall intensity',
            'Epicentral distance',
            'It increases susceptibility to damage.'),
        _eq(
            'Which activity is preparedness?',
            'Accessible community drill',
            'Counting losses afterward',
            'Restoring utilities afterward',
            'Drills develop readiness before emergencies.'),
      ],
      mastery: [
        _eq(
            'Which planning action directly reduces exposure?',
            'Site new housing outside mapped high-risk zones',
            'Change house colors',
            'Rename the hazard',
            'Fewer assets are placed in the hazard area.'),
        _eq('Synthetic zone contains 15% of 400 homes. How many?', '60', '15',
            '340', '0.15 × 400 = 60.'),
        _eq(
            'Emergency relief during an event belongs to?',
            'Response',
            'Long-term mitigation only',
            'Hazard mapping only',
            'It addresses immediate needs.'),
        _eq(
            'Which is rehabilitation and recovery?',
            'Restoring services with more resilient infrastructure',
            'Forecasting tomorrow’s wind',
            'Measuring rainfall alone',
            'Recovery rebuilds community functions.'),
        _eq(
            'Two communities have equal exposure. What else helps estimate loss?',
            'Building vulnerability and coping capacity',
            'Names of streets alone',
            'Identical risk by definition',
            'Similar exposure can produce different damage.'),
      ],
      daily: [
        _eq(
            'A warning arrives only as audio. What improves access for deaf residents?',
            'Add visual and text alerts',
            'Repeat audio alone',
            'Remove warnings',
            'Multiple accessible formats increase capacity.'),
        _eq(
            'New houses appear inside an unchanged flood zone. Which factor clearly increases?',
            'Asset exposure',
            'Flood depth necessarily',
            'Rain intensity necessarily',
            'More structures occupy the hazard footprint.'),
      ],
      speed: [
        _eq('DRRM includes disaster risk reduction and what?', 'Management',
            'Magnetism', 'Meteorites', 'The final M stands for management.'),
        _eq('Resources for coping describe?', 'Capacity', 'Hazard', 'Exposure',
            'Capacity helps reduce harm.'),
        _eq(
            'Reducing potential impacts before an event?',
            'Mitigation',
            'Damage counting',
            'Emergency relief',
            'Mitigation limits expected harm.'),
      ]),
];
