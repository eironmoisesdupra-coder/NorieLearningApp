part of 'physical_sciences.dart';

final _essOne = [
  _earthUnit(
      'earth1.origins.disk',
      'Q1',
      'Origins of the Universe & Solar System',
      'From a Hot Universe to a Planetary Disk',
      goals: [
        'Separate evidence for cosmic expansion from evidence for planet formation.',
        'Explain how temperature sorted solids in the solar nebula.'
      ],
      opener: _eq(
          'Which came first?',
          'The hot early universe',
          'Earth’s oceans',
          'The Sun',
          'Many generations of stars preceded the Sun.'),
      cards: [
        (
          'An expanding universe',
          'On large scales, more distant galaxies generally show larger redshifts: light wavelengths stretch as space expands. Tracing expansion backward suggests a hotter, denser past. The cosmic microwave background is cooled radiation from when the universe became transparent.'
        ),
        (
          'Two clocks',
          'The Big Bang model describes the evolution of the universe, not the birth of our Sun. Much later gravity collapsed part of a rotating cloud of gas and dust. A young Sun grew near the center of a flattened disk. Compare these approximate ages before present.'
        ),
        (
          'From grains to worlds',
          'In the hot inner disk, metal and rock could condense while water remained vapor. Beyond the water snow line, ice added solid material for large cores. Grains stuck together, and gravity gathered larger bodies by accretion. Some cores captured thick gas envelopes.'
        ),
      ],
      diagram: [
        ('Universe', '13.8 billion years'),
        ('Solar System', '4.6 billion years'),
        ('Earth', '4.54 billion years')
      ],
      checks: [
        (
          'What stretched as space expanded?',
          'The wavelength of traveling light.'
        ),
        (
          'Why are many planets in similar orbital planes?',
          'They formed in a shared, flattened disk.'
        )
      ],
      example: (
        'Could our Sun have lit the earliest universe?',
        'Compare the ages of the universe and the Solar System in the same units.',
        'Subtract 4.6 from 13.8 billion years to estimate the age of the universe at solar birth.',
        'The Sun formed about 9.2 billion years after cosmic expansion began.'
      ),
      guided: (
        'Locate the water snow line.',
        'Think about which side allows ice to persist.',
        _eq(
            'Where could rocky grains collect extra water ice in the early disk?',
            'Outside the snow line',
            'Inside the Sun',
            'In the hottest inner disk',
            'Cooler outer regions supported solid ice.')
      ),
      mistakes: [
        (
          'The Sun formed in the Big Bang.',
          'Distinguish the age of the universe from that of our local star.'
        ),
        (
          'Gas giants lack heavy elements.',
          'Large cores could gather rock and ice before capturing gas.'
        )
      ],
      recap:
          'Redshift and relic radiation trace a hot expanding universe. A much later rotating nebula produced planets by accretion.',
      practice: [
        _eq(
            'Which evidence points to a hot early universe?',
            'Microwave background',
            'Daily tides',
            'Lunar craters',
            'The background preserves cooled thermal radiation.'),
        _eq('What drove the collapse of the solar cloud?', 'Gravity',
            'Ocean currents', 'Planetary shadows', 'Mass attracts other mass.'),
        _eq(
            'Why could ice survive farther from the young Sun?',
            'Lower temperatures',
            'More direct heating',
            'Faster rotation alone',
            'Water condenses into ice under sufficiently cold conditions.'),
        _eq(
            'Grains grow into planetesimals by what process?',
            'Accretion',
            'Redshift',
            'Erosion',
            'Smaller bodies combine to build larger ones.'),
      ],
      mastery: [
        _eq(
            'Which sequence runs oldest to youngest?',
            'Hot universe → Sun → Earth',
            'Earth → Sun → hot universe',
            'Sun → hot universe → Earth',
            'Earth accumulated around an already forming star.'),
        _eq(
            'A distant galaxy spectrum has lines shifted to longer wavelengths. What is observed?',
            'Redshift',
            'Accretion',
            'Condensation',
            'Longer visible wavelengths lie toward red.'),
        _eq(
            'Which observation best supports a common disk origin?',
            'Nearly coplanar planetary orbits',
            'Cosmic microwave radiation',
            'Different planet sizes alone',
            'A disk provides a shared orbital plane.'),
        _eq(
            'What condensed close to the hot young Sun?',
            'Heat-tolerant rock and metal',
            'Mostly methane ice',
            'Only water ice',
            'Rock and metal can solidify at higher temperatures than ice.'),
        _eq(
            'A 4.6-billion-year-old meteorite dates which stage most directly?',
            'Early Solar System solids',
            'First cosmic light',
            'First modern humans',
            'Meteorites preserve material from the young disk.'),
      ],
      daily: [
        _eq(
            'A young star has a disk with rings and gaps. Which process could that help investigate?',
            'Planet formation',
            'Cosmic background release',
            'Earth’s ocean tides',
            'Growing bodies can alter the distribution of disk material.'),
        _eq(
            'If a young star heats its disk more strongly, where should the water snow line move?',
            'Farther outward',
            'Toward the star',
            'To the star’s center',
            'Ice must be farther away to stay sufficiently cold.'),
      ],
      speed: [
        _eq(
            'Approximate cosmic age?',
            '13.8 billion years',
            '4.6 million years',
            '540 million years',
            'Cosmological measurements indicate about 13.8 billion years.'),
        _eq('Shape of the planet-forming nebula after flattening?', 'Disk',
            'Cube', 'Straight filament', 'Rotation favored a flat disk.'),
        _eq('Which is older?', 'Universe', 'Sun', 'Earth',
            'The universe existed long before the Solar System.'),
      ]),
  _earthUnit('earth1.systems.interior', 'Q1', 'Earth Subsystems & Interior',
      'Tracing Matter Above and Below the Crust',
      goals: [
        'Trace exchanges among four Earth subsystems.',
        'Infer internal layers from seismic waves and density.'
      ],
      opener: _eq(
          'Which sphere receives water when a leaf releases vapor?',
          'Atmosphere',
          'Solid inner core',
          'Geosphere alone',
          'Transpiration carries water from living tissue into air.'),
      cards: [
        (
          'Follow the material',
          'The atmosphere contains gases, the hydrosphere includes liquid water and ice, the biosphere includes organisms and the geosphere includes rocks and Earth’s interior. Rain dissolving limestone connects water and rock. Roots absorb dissolved ions, linking both to life.'
        ),
        (
          'Inside a differentiated planet',
          'When early Earth was hot enough for materials to separate, dense metal sank and lighter silicates rose. Read the layers from surface to center. The mantle is mostly solid but can deform over geologic time.'
        ),
        (
          'Listen through Earth',
          'Body waves change speed and bend at boundaries. Direct shear waves cannot pass through the outer core, and compressional waves refract strongly there. Together these observations indicate liquid. Deeper wave paths provide evidence for a solid inner core under enormous pressure.'
        ),
      ],
      diagram: [
        ('Crust', 'Thin silicate exterior'),
        ('Mantle', 'Mostly solid silicates'),
        ('Outer core', 'Liquid iron-rich alloy'),
        ('Inner core', 'Solid iron-rich alloy')
      ],
      checks: [
        (
          'Which sphere includes a mango tree?',
          'Biosphere, because the tree is alive.'
        ),
        (
          'Why can solid mantle move?',
          'Solid rock can deform gradually over millions of years.'
        )
      ],
      example: (
        'A volcanic island releases gas, then rain carries ash into a stream. Which exchanges occurred?',
        'Start at the volcanic vent: gas leaves the geosphere and enters the atmosphere.',
        'Track the ash separately. Flowing water carries geological material downstream.',
        'The eruption links rock and air; runoff connects the geosphere to the hydrosphere.'
      ),
      guided: (
        'Identify the wave that needs shear rigidity.',
        'Look just below the mantle.',
        _eq(
            'Which layer blocks direct S waves from crossing Earth’s center?',
            'Outer core',
            'Crust',
            'Upper mantle',
            'Liquid metal cannot support traveling shear waves.')
      ),
      mistakes: [
        (
          'The entire mantle is molten.',
          'Distinguish slow solid deformation from liquid flow.'
        ),
        (
          'Hotter always means liquid.',
          'Consider pressure as well as temperature in the inner core.'
        )
      ],
      recap:
          'Water, gases, life and rock exchange matter. Density separation and seismic evidence explain a layered Earth.',
      practice: [
        _eq(
            'A fish extracts oxygen from seawater. Which pair interacts?',
            'Hydrosphere and biosphere',
            'Core and mantle',
            'Crust and atmosphere only',
            'Dissolved oxygen passes from water to an organism.'),
        _eq('What drove dense early metal toward Earth’s center?', 'Gravity',
            'Evaporation', 'Wind', 'Denser material settled inward.'),
        _eq(
            'Which material dominates the mantle?',
            'Silicate rock',
            'Liquid iron',
            'Water ice',
            'Rock-forming silicates dominate the mantle.'),
        _eq(
            'Which seismic behavior suggests a material boundary?',
            'Abrupt change in speed',
            'Constant speed throughout',
            'Same arrival at every distance',
            'Elastic properties and density change across layers.'),
      ],
      mastery: [
        _eq(
            'Which transfer occurs during ocean evaporation?',
            'Hydrosphere → atmosphere',
            'Biosphere → core',
            'Atmosphere → geosphere',
            'Liquid becomes airborne vapor.'),
        _eq(
            'Which ordering goes inward?',
            'Crust → mantle → outer core',
            'Mantle → crust → inner core',
            'Core → mantle → crust',
            'The mantle separates crust from core.'),
        _eq(
            'Direct S waves cross most mantle paths. What does this imply?',
            'Mantle supports shear',
            'Mantle is entirely liquid',
            'Mantle is empty',
            'Shear transmission requires rigidity.'),
        _eq(
            'What helps keep the hot inner core solid?',
            'Extreme pressure',
            'Solar cooling',
            'Low gravity alone',
            'Pressure changes melting conditions.'),
        _eq(
            'Roots widen cracks in bedrock. Which interaction is most direct?',
            'Biosphere alters geosphere',
            'Atmosphere alters core',
            'Hydrosphere alters air',
            'Living roots mechanically disturb rock.'),
      ],
      daily: [
        _eq(
            'A bare slope loses soil faster after trees are removed. Which link was weakened?',
            'Roots binding geological material',
            'Heat from the core',
            'Rotation of the atmosphere',
            'Roots help hold soil against flowing water.'),
        _eq(
            'Why use several seismic stations rather than a single missing S arrival?',
            'Test a consistent shadow pattern',
            'Eliminate gravity',
            'Make waves faster',
            'A single absence might reflect recording problems rather than internal structure.'),
      ],
      speed: [
        _eq('Where is glacial ice classified among the four spheres?',
            'Hydrosphere', 'Atmosphere', 'Biosphere', 'Ice is frozen water.'),
        _eq('Which core layer is liquid?', 'Outer', 'Inner', 'Both',
            'The outer core is molten alloy.'),
        _eq('Which body wave crosses liquid?', 'P', 'S', 'Neither',
            'Compression can travel through liquids.'),
      ]),
  _earthUnit('earth1.materials.minerals', 'Q1', 'Mineral Identification',
      'Testing a Mineral Identification',
      goals: [
        'Identify minerals using several independent physical properties.',
        'Bracket hardness from scratch observations.'
      ],
      opener: _eq(
          'Two specimens are pink. What distinguishes them better than color alone?',
          'Hardness and cleavage',
          'Display position',
          'Sample size',
          'Trace impurities can give unrelated minerals similar colors.'),
      cards: [
        (
          'A crystal inside',
          'A mineral is a naturally occurring inorganic solid with an ordered atomic structure and a characteristic composition. A rock can contain several minerals. Quartz crystals and grains in granite share the same silicon dioxide structure.'
        ),
        (
          'Rank scratch resistance',
          'A harder mineral scratches a softer one. Read these Mohs ranks from softer to harder. A real scratch leaves a groove, not just a powder mark. The scale orders resistance but does not measure equal steps.'
        ),
        (
          'Check another clue',
          'Streak is powder color. Luster describes reflected light. Cleavage produces repeated flat break surfaces along weaker planes; fracture lacks these preferred planes. Quartz commonly shows curved fracture. Calcite cleaves in three directions that do not meet at right angles.'
        ),
      ],
      diagram: [
        ('Calcite', '3 • three cleavage directions'),
        ('Fluorite', '4 • four directions'),
        ('Feldspar', '6 • two directions'),
        ('Quartz', '7 • no cleavage')
      ],
      checks: [
        (
          'Is a granite slab usually one mineral?',
          'No. Granite typically includes quartz, feldspar and other minerals.'
        ),
        (
          'Is hardness 6 twice as hard as 3?',
          'No. Mohs numbers are ranks, not proportional measurements.'
        )
      ],
      example: (
        'An unknown scratches fluorite but quartz scratches it. It has two cleavage directions. Which listed mineral fits?',
        'The scratches place the sample above 4 and below 7.',
        'Feldspar ranks 6. Its two cleavage directions match the second observation.',
        'Feldspar fits both tests among the listed candidates.'
      ),
      guided: (
        'Find the sample softer than fluorite.',
        'Check for three directions of cleavage.',
        _eq(
            'A sample has three oblique cleavage directions and hardness 3. Identify it.',
            'Calcite',
            'Quartz',
            'Feldspar',
            'Calcite combines rank 3 with three nonperpendicular cleavage directions.')
      ),
      mistakes: [
        (
          'A powder mark proves a scratch.',
          'Look for a permanent groove after loose powder is removed.'
        ),
        (
          'A single flat face proves cleavage.',
          'Look for repeating parallel break surfaces.'
        )
      ],
      recap:
          'Use an ordered hardness bracket and a second clue such as cleavage, streak or luster to narrow a mineral identification.',
      practice: [
        _eq('What is streak?', 'Powder color', 'Crystal size', 'Break angle',
            'The finely powdered mineral gives its streak.'),
        _eq(
            'Which scratches calcite most readily among these?',
            'Quartz',
            'Talc at rank 1',
            'Gypsum at rank 2',
            'Quartz ranks above calcite.'),
        _eq('A glassy reflection describes what?', 'Luster', 'Hardness',
            'Density', 'Luster describes how a surface reflects light.'),
        _eq('Repeated planes of breakage indicate what?', 'Cleavage', 'Streak',
            'Magnetism', 'Cleavage follows weaker atomic planes.'),
      ],
      mastery: [
        _eq('A mineral scratches rank 3 but is scratched by rank 5. Which rank fits?',
            '4', '2', '7', 'It lies between 3 and 5.'),
        _eq('Which candidate has hardness 7 and curved fracture?', 'Quartz',
            'Calcite', 'Fluorite', 'Quartz lacks cleavage and has rank 7.'),
        _eq(
            'Why can one mineral have several colors?',
            'Trace impurities',
            'Each color has a different Mohs scale',
            'All colors imply different structures',
            'Small impurities can alter light absorption.'),
        _eq(
            'What separates a crystal from amorphous glass?',
            'Ordered internal pattern',
            'Large specimen size',
            'Bright color',
            'Crystals have repeating atomic order.'),
        _eq(
            'A white mark wipes off without a groove. What has been established?',
            'No confirmed scratch',
            'Target definitely softer',
            'Sample definitely quartz',
            'Powder transfer alone cannot demonstrate a scratch.'),
      ],
      daily: [
        _eq(
            'A clear sample scratches feldspar and has no cleavage. Which listed candidate fits?',
            'Quartz',
            'Calcite',
            'Fluorite',
            'It exceeds rank 6 and lacks preferred break planes.'),
        _eq(
            'Two yellow grains have different powder colors. What should a collector conclude?',
            'Surface color alone is insufficient',
            'Both must be gold',
            'Both must have equal hardness',
            'Streak supplies evidence independent of surface appearance.'),
      ],
      speed: [
        _eq('Mohs ranks what?', 'Hardness', 'Mass', 'Cleavage angle',
            'It compares scratch resistance.'),
        _eq('Harder: calcite or fluorite?', 'Fluorite', 'Calcite', 'Equal',
            'Four exceeds three.'),
        _eq('Which is usually a mineral aggregate?', 'Granite',
            'Quartz crystal', 'Calcite crystal', 'Granite is a rock.'),
      ]),
  _earthUnit('earth1.materials.rocks', 'Q1', 'The Rock Cycle',
      'Reading Rock Textures as Process Clues',
      goals: [
        'Link igneous, sedimentary and metamorphic textures to formation.',
        'Trace more than one pathway through the rock cycle.'
      ],
      opener: _eq(
          'Must a sandstone melt to become quartzite?',
          'No, it can recrystallize as a solid',
          'Yes, it must become lava',
          'Yes, then dissolve',
          'Metamorphism changes solid rock without complete melting.'),
      cards: [
        (
          'Cooling makes igneous rock',
          'Magma cools slowly underground, giving crystals time to grow. Lava cools faster at the surface and often forms fine grains or glass. Compare coarse granite with fine volcanic rock; grain size hints at cooling history, not just chemical composition.'
        ),
        (
          'Build and transform',
          'Weathering releases sediment. After transport and deposition, burial compacts sand and minerals cement the grains together. This forms sandstone, a sedimentary rock.\n\nHeat and pressure can reorganize minerals while the rock stays solid. For example, quartz-rich sandstone can recrystallize into quartzite, a metamorphic rock. Melting is not required.'
        ),
        (
          'A network, not a conveyor',
          'Any exposed rock can weather. Buried rock may metamorphose or melt. Melt that solidifies is igneous regardless of the original rock. Uplift and erosion expose deep rocks again, so a rock need not pass through all three classes in order.'
        ),
      ],
      diagram: [
        ('Quartz sand', 'Loose sediment'),
        ('Sandstone', 'Compaction and cementation'),
        ('Quartzite', 'Solid-state recrystallization')
      ],
      checks: [
        (
          'Which usually leaves larger crystals: rapid or slow cooling?',
          'Slow cooling allows crystals longer to grow.'
        ),
        (
          'Is loose beach sand already sandstone?',
          'No. Sediment must become consolidated rock.'
        )
      ],
      example: (
        'A roadcut exposes rounded pebbles cemented in finer material. Did the whole rock crystallize from magma?',
        'Rounded fragments indicate earlier rocks were broken and transported.',
        'Cement binding distinct pebbles indicates consolidation after deposition.',
        'The texture supports a sedimentary conglomerate.'
      ),
      guided: (
        'Ask whether melting occurred.',
        'Identify the process that changes a solid crystal fabric.',
        _eq(
            'Limestone recrystallizes under heat without melting. What class is the resulting marble?',
            'Metamorphic',
            'Igneous',
            'Loose sediment',
            'Solid-state alteration produces metamorphic rock.')
      ),
      mistakes: [
        (
          'Every cycle begins with magma.',
          'Start at the observed rock and follow the processes indicated.'
        ),
        (
          'Heating always makes igneous rock.',
          'Require melting followed by solidification for a new igneous rock.'
        )
      ],
      recap:
          'Cooling, consolidation and solid-state change produce different rock textures. A rock’s next pathway depends on its conditions.',
      practice: [
        _eq('What binds deposited grains into rock?', 'Cementation',
            'Melting alone', 'Erosion', 'Minerals precipitate between grains.'),
        _eq(
            'Which setting favors coarse igneous texture?',
            'Slow underground cooling',
            'Instant cooling',
            'River transport',
            'Slow cooling gives crystals time to grow.'),
        _eq(
            'What process releases fragments from exposed granite?',
            'Weathering',
            'Cementation',
            'Crystallization',
            'Weathering breaks down existing rock.'),
        _eq('What is molten rock beneath the surface?', 'Magma', 'Sandstone',
            'Slate', 'Magma is subsurface melt.'),
      ],
      mastery: [
        _eq(
            'A lava flow cools rapidly. Which texture is likely?',
            'Fine grains',
            'Rounded cemented pebbles',
            'Aligned metamorphic bands',
            'Rapid cooling limits crystal growth.'),
        _eq(
            'Which sequence makes sandstone from granite?',
            'Weather → deposit → consolidate',
            'Melt → cool only',
            'Heat without melting only',
            'Granite fragments can become sediment and then rock.'),
        _eq(
            'Quartzite melts completely and the melt solidifies. New class?',
            'Igneous',
            'Metamorphic',
            'Sedimentary',
            'Cooling melt forms igneous rock.'),
        _eq(
            'Which is evidence of solid-state metamorphism?',
            'Recrystallized grains without melting',
            'Newly deposited sand',
            'Liquid lava',
            'Minerals rearrange while largely solid.'),
        _eq(
            'How can deep granite enter a stream as sediment?',
            'Exposure, weathering and erosion',
            'Continued burial only',
            'Uninterrupted melting',
            'Exposure allows surface breakdown and transport.'),
      ],
      daily: [
        _eq(
            'A rock contains large crystals surrounded by fine igneous grains. Which history fits?',
            'Slow cooling then rapid cooling',
            'Only river sorting',
            'Only cementation',
            'Early crystals had time to grow before the remaining melt cooled quickly.'),
        _eq(
            'A cliff has sandstone above granite. Must the sand have come from that exact granite?',
            'No, sediment can travel',
            'Yes, by vertical position alone',
            'Yes, all sand is local',
            'Transport can move grains far from their source.'),
      ],
      speed: [
        _eq('Rock from cooled melt?', 'Igneous', 'Sedimentary', 'Metamorphic',
            'Melt solidifies into igneous rock.'),
        _eq('Sandstone transformed by heat and pressure?', 'Quartzite',
            'Marble', 'Basalt', 'Quartz grains recrystallize.'),
        _eq('Burial squeezes pore space. Process?', 'Compaction', 'Eruption',
            'Uplift', 'Overlying weight packs grains closer.'),
      ]),
  _earthUnit('earth1.resources.ores', 'Q2',
      'Philippine Mining & Sustainability', 'From Ore Grade to Rehabilitation',
      goals: [
        'Compute metal content and recovery from an ore grade.',
        'Evaluate environmental evidence across a mine’s life.'
      ],
      opener: _eq(
          'Is every metal-bearing rock an ore?',
          'No',
          'Always',
          'Only if magnetic',
          'Ore must be economically extractable under current conditions.'),
      cards: [
        (
          'Concentration matters',
          'Intense tropical weathering of certain magnesium- and iron-rich rocks can concentrate nickel in laterite, as in parts of Surigao. Ore grade is the mass fraction of valuable material. A grade of 2% means 2 tonnes of metal in 100 tonnes of ore before losses.'
        ),
        (
          'Follow the metal',
          'Recovery is the fraction of contained metal actually collected. Multiply ore mass by grade, then by recovery, converting each percentage to a decimal. This synthetic example illustrates why a large mass of rock can yield little metal.'
        ),
        (
          'Count long-term costs',
          'Waste rock and processing residues called tailings require management. Sediment and dissolved contaminants can affect streams. Compare water quality upstream and downstream before, during and after mining. Consult communities, restore disturbed land and monitor whether vegetation and water quality recover.'
        ),
      ],
      diagram: [
        ('Ore feed', '500 t × 0.02'),
        ('Contained metal', '10 t × 0.80 recovery'),
        ('Collected metal', '8 t')
      ],
      checks: [
        (
          'Can price affect ore status?',
          'Yes. Higher prices can make extraction economically feasible.'
        ),
        (
          'Where is the missing 2 t of metal?',
          'It remains unrecovered, for example in processing residues.'
        )
      ],
      example: (
        'How much nickel can a synthetic 200 t batch at 1.5% grade and 80% recovery yield?',
        'Contained nickel = 200 × 0.015 = 3 t.',
        'Apply recovery to metal, not total ore: 3 × 0.80 = 2.4 t.',
        'The batch yields 2.4 t of nickel; 0.6 t remains unrecovered.'
      ),
      guided: (
        'Convert 2% to 0.02.',
        'Apply recovery after calculating contained metal.',
        _eq('A model mine processes 100 t at 2% grade and 75% recovery. Yield?',
            '1.5 t', '2 t', '75 t', '100 × 0.02 × 0.75 = 1.5 t.')
      ),
      mistakes: [
        (
          'Grade equals recovery.',
          'Grade describes the feed; recovery describes collection efficiency.'
        ),
        (
          'Closure ends all effects.',
          'Track water quality and restoration after production stops.'
        )
      ],
      recap:
          'Metal yield depends on ore mass, grade and recovery. Sustainability also requires evidence about land, water and community impacts.',
      practice: [
        _eq(
            'What does 3% grade mean per 100 t?',
            '3 t contained',
            '30 t contained',
            '97 t collected',
            'Three percent means three parts per hundred.'),
        _eq(
            'Which Philippine resource occurs in laterite?',
            'Nickel',
            'Natural gas',
            'Coal seams',
            'Weathering can enrich nickel in residual material.'),
        _eq('What are tailings?', 'Processing residues', 'Recovered metal only',
            'Undisturbed forest', 'They remain after separation.'),
        _eq(
            'Which measurement gives a baseline?',
            'Pre-mining water quality',
            'Final profit',
            'Ore price',
            'A baseline describes conditions before disturbance.'),
      ],
      mastery: [
        _eq('A model 400 t feed grades 1%. Metal present?', '4 t', '40 t',
            '1 t', '400 × 0.01 = 4.'),
        _eq('A plant collects 6 t from 8 t contained. Recovery?', '75%', '25%',
            '80%', '6/8 = 0.75.'),
        _eq('Grade halves at fixed recovery. Ore needed for the same output?',
            'Double', 'Half', 'Unchanged', 'Each tonne yields half as much.'),
        _eq(
            'Best evidence of successful rehabilitation?',
            'Sustained recovery of vegetation and water quality',
            'More trucks',
            'Higher nickel price',
            'Track ecological outcomes over time.'),
        _eq(
            'Why sample upstream too?',
            'Estimate incoming conditions',
            'Increase metal grade',
            'Avoid downstream monitoring',
            'Upstream data help distinguish existing pollution.'),
      ],
      daily: [
        _eq(
            'Downstream water becomes muddy after storms even before mining. What comparison is fairest?',
            'Similar rainfall before and during operations',
            'Wet season against dry only',
            'Ore grade alone',
            'Matching storms reduces rainfall as a competing explanation.'),
        _eq(
            'Two sites yield equal metal. Which consideration favors the one disturbing less habitat?',
            'Lower land footprint per tonne',
            'Guaranteed zero pollution',
            'Guaranteed higher market price',
            'Equal output allows comparison of affected area per unit output.'),
      ],
      speed: [
        _eq('Ore grade measures?', 'Concentration', 'Price', 'Depth',
            'It is valuable content per mass of feed.'),
        _eq('1.5% as a fraction in decimal form?', '0.015', '0.15', '1.5',
            'Divide by 100.'),
        _eq('Recover half of 10 t. Yield?', '5 t', '10 t', '20 t',
            '10 × 0.5 = 5.'),
      ]),
  _earthUnit('earth1.resources.energy', 'Q2', 'Energy Resources',
      'Comparing Electricity Sources Fairly',
      goals: [
        'Distinguish renewable flows from finite fuel stocks.',
        'Compare actual output using capacity factor.'
      ],
      opener: _eq(
          'Do equal plant ratings guarantee equal annual output?',
          'No',
          'Yes',
          'Only on islands',
          'Output also depends on operating time and power level.'),
      cards: [
        (
          'Energy pathways',
          'Coal and natural gas store chemical energy accumulated over geologic time. Solar panels convert sunlight directly to electricity. In Philippine geothermal fields such as Leyte, underground heat supplies steam to drive turbines. Renewable resources still need careful land and water management.'
        ),
        (
          'Power versus energy',
          'Power in megawatts (MW) is a rate. Energy in megawatt-hours (MWh) equals average power times hours. Capacity factor is actual energy divided by the maximum possible over that interval. Compare these synthetic daily outputs for equal rated power.'
        ),
        (
          'Plan a mix',
          'Solar supply varies with clouds and day length. Storage can shift delivery to evening but loses some energy. Geothermal generation can run through the night where suitable reservoirs exist. Compare emissions, reliability, costs and ecological effects rather than choosing by one number.'
        ),
      ],
      diagram: [
        ('10 MW × 24 h', '240 MWh maximum'),
        ('Plant A • 25%', '60 MWh'),
        ('Plant B • 80%', '192 MWh')
      ],
      checks: [
        (
          'Why is gas nonrenewable?',
          'Natural formation is much slower than consumption.'
        ),
        (
          'Can a plant run all day below its rating?',
          'Yes. Operating time alone does not determine capacity factor.'
        )
      ],
      example: (
        'A model island needs 48 MWh each day. Can a 6 MW solar array at 25% capacity factor provide that much?',
        'Maximum daily energy is 6 × 24 = 144 MWh.',
        'Multiply by 0.25 to estimate 36 MWh. Compare with 48 MWh.',
        'The daily shortfall is 12 MWh even before storage losses.'
      ),
      guided: (
        'Calculate the maximum for 24 hours.',
        'Multiply by 0.5.',
        _eq('A 4 MW plant averages half its rating for a day. Energy?',
            '48 MWh', '96 MWh', '2 MWh', '4 × 24 × 0.5 = 48 MWh.')
      ),
      mistakes: [
        (
          'MW and MWh are interchangeable.',
          'Multiply mean MW by hours to get MWh.'
        ),
        (
          'Renewable means impact-free.',
          'Compare land, water and emissions across the project lifetime.'
        )
      ],
      recap:
          'Compare energy delivered over the same period and check when demand occurs, not only the rated power.',
      practice: [
        _eq('Which uses Earth’s internal heat?', 'Geothermal', 'Solar panels',
            'Coal combustion', 'Underground heat supplies geothermal energy.'),
        _eq(
            'Which stock forms over geological time?',
            'Coal',
            'Today’s wind',
            'Today’s sunlight',
            'Buried organic matter changes over long periods.'),
        _eq('Constant 3 MW for 5 hours delivers?', '15 MWh', '8 MWh', '0.6 MWh',
            '3 × 5 = 15.'),
        _eq(
            'What shifts midday power to evening?',
            'Charged storage',
            'A larger nameplate alone',
            'Higher daytime demand',
            'Storage releases previously collected energy.'),
      ],
      mastery: [
        _eq('A 5 MW unit produces 30 MWh in 10 hours. Capacity factor?', '60%',
            '30%', '50%', '30/(5 × 10) = 0.60.'),
        _eq(
            'Which produces more in one day: 8 MW at 25% or 4 MW at 75%?',
            '4 MW at 75%',
            '8 MW at 25%',
            'Equal',
            'Mean outputs are 3 and 2 MW respectively.'),
        _eq(
            'Why might a town lack geothermal generation?',
            'Unsuitable underground heat and fluid conditions',
            'Too little sunlight',
            'Too much wind',
            'Useful reservoirs are geographically limited.'),
        _eq(
            'An array meets total daily usage but not evening demand. What is missing?',
            'Time-of-day matching',
            'Coal formation',
            'A different energy unit',
            'Supply must coincide with demand or be shifted.'),
        _eq(
            'Which is a fair emissions comparison?',
            'Lifetime emissions per delivered MWh',
            'Number of buildings',
            'Rated MW alone',
            'Normalize emissions by useful output.'),
      ],
      daily: [
        _eq('A battery takes in 20 MWh and returns 90%. What reaches users?',
            '18 MWh', '20 MWh', '22 MWh', 'Losses remove 2 MWh.'),
        _eq(
            'Clouds reduce output while panel rating stays fixed. Which daily value falls?',
            'Capacity factor',
            'Hours in the day',
            'Rated power',
            'Less energy is produced against the same maximum.'),
      ],
      speed: [
        _eq('Unit of electrical energy?', 'MWh', 'MW', 'W',
            'Energy combines power and time.'),
        _eq('Photovoltaic panels convert what?', 'Sunlight', 'Steam',
            'Tidal currents', 'Light drives electrical generation.'),
        _eq('At full rating all day, capacity factor?', '100%', '50%', '0%',
            'Actual output equals maximum.'),
      ]),
  _earthUnit('earth1.resources.soils', 'Q2', 'Soils & Conservation',
      'From Soil Profiles to Contour Farming',
      goals: [
        'Read a soil profile and interpret texture.',
        'Select controls for erosion on cultivated slopes.'
      ],
      opener: _eq(
          'Which lets water drain fastest in a loose, equally deep sample?',
          'Coarse sand',
          'Dense clay',
          'Compacted mud',
          'Large connected spaces favor drainage.'),
      cards: [
        (
          'Making soil',
          'Weathered mineral particles mix with decomposed organic matter, air, water and organisms. Parent material, climate, life, slope and time shape the profile. Surface litter supplies carbon as organisms decompose it.'
        ),
        (
          'Read downward',
          'A horizon is a layer changed by soil-forming processes. Percolating water can move fine clay downward into the B horizon. This simplified profile is not universal: erosion can remove the A horizon faster than it develops.'
        ),
        (
          'Protect the surface',
          'Soil texture describes the proportions of sand, silt and clay. Infiltration is water entering the soil. Its average rate is the depth of water that enters divided by elapsed time. Fine pores hold water. Connected large pores let it drain.\n\nMulch softens raindrop impact. Rows at the same elevation across a hillside slow runoff. Roots hold soil together and keep pores open.'
        ),
      ],
      diagram: [
        ('A • topsoil', 'Minerals mixed with humus'),
        ('B • subsoil', 'Possible clay accumulation'),
        ('C • parent material', 'Partly weathered material')
      ],
      checks: [
        ('What adds humus?', 'Decomposition of organic remains.'),
        (
          'Why might a hillside lack topsoil?',
          'Rapid erosion can outpace new soil formation.'
        )
      ],
      example: (
        'Two synthetic plots receive equal rain. Bare soil loses 600 g; mulched soil loses 150 g. What reduction occurred?',
        'Subtract 150 from 600 to obtain 450 g of avoided loss.',
        'Divide by the original 600 g: 450/600 = 0.75.',
        'Mulching reduced measured soil loss by 75% in this comparison.'
      ),
      guided: (
        'Follow lines of equal height.',
        'Avoid direct downhill channels.',
        _eq(
            'Which layout slows runoff on a cultivated hillside?',
            'Rows across the slope',
            'Rows directly downhill',
            'Removing all ground cover',
            'Contour rows interrupt the downslope flow path.')
      ),
      mistakes: [
        (
          'Clay always drains fastest.',
          'Distinguish water retention in fine pores from rapid drainage.'
        ),
        (
          'All soils have identical layers.',
          'Check for erosion and local parent material.'
        )
      ],
      recap:
          'Read horizons and pore structure together. Protect topsoil by cushioning rainfall and shortening uninterrupted runoff paths.',
      practice: [
        _eq('Which horizon commonly mixes humus with minerals?', 'A', 'C',
            'Fresh bedrock', 'The A horizon is mineral topsoil.'),
        _eq('Which particles are finest?', 'Clay', 'Sand', 'Gravel',
            'Clay particles are smaller than silt and sand.'),
        _eq(
            'Which practice cushions raindrop impact?',
            'Mulching',
            'Clearing vegetation',
            'Paving downhill channels',
            'Surface cover absorbs impact.'),
        _eq('A soil has 40% sand and 35% silt. Remaining clay?', '25%', '75%',
            '5%', '100 − 40 − 35 = 25.'),
      ],
      mastery: [
        _eq(
            'Where might downward-moving clay accumulate?',
            'B horizon',
            'Leaf canopy',
            'Exposed fresh granite',
            'Subsoil often receives clay from above.'),
        _eq(
            'Compaction closes large pores. Likely result?',
            'Slower infiltration',
            'Instant drainage',
            'No runoff',
            'Less connected pore space limits entry.'),
        _eq('Model erosion falls from 80 to 20 kg. Percent avoided?', '75%',
            '25%', '60%', '60/80 = 0.75.'),
        _eq(
            'What should stay equal in a mulch erosion experiment?',
            'Rainfall and slope',
            'Mulch amount only',
            'Measured sediment yield',
            'Control competing influences, not the outcome.'),
        _eq(
            'Why retain living cover between crops?',
            'Roots stabilize topsoil',
            'Roots stop gravity',
            'Leaves convert clay into sand',
            'Roots reinforce soil and foliage intercepts rain.'),
      ],
      daily: [
        _eq(
            'Water ponds on a compacted footpath beside loose garden soil. Why?',
            'Fewer connected pores',
            'No gravity on paths',
            'More drainage channels',
            'Compaction restricts infiltration.'),
        _eq(
            'A farm loses nutrient-rich surface material after rain. Which intervention addresses the source?',
            'Keep cover on exposed rows',
            'Only dredge downstream',
            'Remove crop residue',
            'Cover limits initial detachment of soil particles.'),
      ],
      speed: [
        _eq('A contour joins equal what?', 'Elevations', 'Temperatures', 'Ages',
            'Contour farming follows equal heights.'),
        _eq('Decomposed soil organic matter?', 'Humus', 'Quartz', 'Gravel',
            'Organic remains form humus.'),
        _eq('Largest among sand, silt and clay?', 'Sand', 'Clay', 'Silt',
            'Sand has the coarsest grains of the three.'),
      ]),
  _earthUnit('earth1.resources.water', 'Q2', 'Watersheds & Water Resources',
      'Balancing Water in a Drainage Basin',
      goals: [
        'Trace runoff, infiltration and groundwater to an outlet.',
        'Calculate changes in watershed water storage.'
      ],
      opener: _eq(
          'What separates neighboring surface drainage basins?',
          'A drainage divide',
          'A river mouth',
          'An aquifer well',
          'High ground separates surface runoff paths.'),
      cards: [
        (
          'Follow the slope',
          'A watershed is the land draining to a chosen outlet. Tributaries join a main channel. Trace ridges around the outlet to mark the divide. In Luzon, runoff from upper Marikina River catchments can affect communities downstream.'
        ),
        (
          'Balance inputs and outputs',
          'Infiltration means water entering soil. A drop that soaks into the ground is still inside the basin. Water that evaporates, passes into the air through plants or flows past the outlet leaves the basin.\n\nIf groundwater crossing the boundary and withdrawals are negligible, storage change equals precipitation minus evapotranspiration (water returned to the air) and stream discharge. Compare depths over the same area and time. Use these model monthly values.'
        ),
        (
          'Below the surface',
          'Infiltration is entry into soil. Some water moves farther down to recharge an aquifer, a permeable formation that stores and transmits groundwater. Groundwater discharge can sustain streams between storms. Pavement can reduce infiltration and accelerate runoff.'
        ),
      ],
      diagram: [
        ('Rain P', '+180 mm'),
        ('Evapotranspiration ET', '−70 mm'),
        ('Streamflow Q', '−80 mm'),
        ('Storage ΔS', '+30 mm')
      ],
      checks: [
        (
          'Could one tributary have its own watershed?',
          'Yes. A smaller basin can nest inside a larger one.'
        ),
        (
          'Does infiltration leave the basin immediately?',
          'No. It can increase soil moisture or later recharge groundwater.'
        )
      ],
      example: (
        'A model basin receives 90 mm rain, loses 55 mm to ET and discharges 60 mm at its outlet. With no other inflows or outflows, what happens to storage?',
        'Sum outgoing water: 55 + 60 = 115 mm.',
        'Subtract outputs from rain: 90 − 115 = −25 mm.',
        'Storage drops by 25 mm. Previously stored water helps supply flow.'
      ),
      guided: (
        'Subtract both losses.',
        'Keep the sign of the remainder.',
        _eq('Model P = 140, ET = 50 and Q = 60 mm. Storage change?', '+30 mm',
            '−30 mm', '+90 mm', '140 − 50 − 60 = +30 mm.')
      ),
      mistakes: [
        (
          'A watershed is just a river.',
          'Include the land draining to the selected outlet.'
        ),
        (
          'Subtract infiltration as an external loss too.',
          'Track transfers within the basin separately from exports.'
        )
      ],
      recap:
          'Ridges divide surface watersheds. Storage rises when inflows exceed exports, and groundwater can support later streamflow.',
      practice: [
        _eq('Which feature joins a larger river?', 'Tributary', 'Divide',
            'Summit', 'A tributary contributes channel flow.'),
        _eq('Water entering soil is called?', 'Infiltration', 'Transpiration',
            'Condensation', 'Water moves through the ground surface.'),
        _eq(
            'What does ET include?',
            'Evaporation and transpiration',
            'Rain and snow',
            'Rock and sand',
            'Both processes transfer water vapor to air.'),
        _eq(
            'What transmits usable groundwater?',
            'Aquifer',
            'Drainage divide alone',
            'Cloud',
            'Connected pores or fractures allow groundwater flow.'),
      ],
      mastery: [
        _eq('Model P = 100 mm, Q = 70 mm and ET = 40 mm. ΔS?', '−10 mm',
            '+10 mm', '+30 mm', '100 − 70 − 40 = −10.'),
        _eq(
            'Why might a stream flow during rainless days?',
            'Groundwater discharge',
            'Only current rainfall',
            'River water moving uphill',
            'Stored groundwater can supply baseflow.'),
        _eq(
            'Which boundary traces a surface watershed?',
            'Ridge line around contributing slopes',
            'River centerline',
            'Municipal border by default',
            'Topography controls surface drainage.'),
        _eq(
            'How can paving change a storm hydrograph?',
            'Earlier runoff peak',
            'No streamflow',
            'Guaranteed more recharge',
            'Rapid overland routing reduces delay.'),
        _eq(
            'Why convert stream volume into basin depth?',
            'Compare with rainfall in mm',
            'Eliminate time dependence',
            'Increase actual rain',
            'Volume divided by area gives equivalent depth.'),
      ],
      daily: [
        _eq(
            'Upstream fields lose fertilizer to a creek. Which community could receive it by surface flow?',
            'One downstream in the same basin',
            'Only one across the ridge',
            'Only one uphill',
            'Tributaries transport dissolved material toward the outlet.'),
        _eq(
            'A basin gains water through an imported canal. How should its budget change?',
            'Add an inflow term',
            'Increase ET by definition',
            'Subtract canal inflow',
            'Water entering across the boundary adds to supply.'),
      ],
      speed: [
        _eq('Rain input symbol in P − ET − Q?', 'P', 'Q', 'ET',
            'P represents precipitation.'),
        _eq('Water refilling an aquifer?', 'Recharge', 'Evaporation',
            'Sublimation', 'Recharge adds groundwater.'),
        _eq('Equal basin inputs and outputs: ΔS?', 'Zero', 'Positive',
            'Negative', 'No net change remains.'),
      ]),
];
