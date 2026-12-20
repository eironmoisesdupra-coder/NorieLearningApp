part of 'physical_sciences.dart';

final _essTwoOpening = [
  _earthUnit(
      'earth2.plates.spreading',
      'Q3',
      'Continental Drift & Seafloor Spreading',
      'Reconstructing a Moving Ocean Floor',
      goals: [
        'Connect fossil and magnetic patterns to continental motion.',
        'Compute half and full spreading rates.'
      ],
      opener: _eq(
          'Where is ocean crust generally youngest?',
          'At a spreading ridge',
          'Near every continent',
          'At an old trench',
          'Melt solidifies along the spreading axis.'),
      cards: [
        (
          'A continent-sized puzzle',
          'Wegener proposed that continents once joined in Pangaea moved apart. Matching fossils, rock belts and glacial traces support past connections. But what moved the continents?\n\nModern plate theory says that the rigid outer layer of Earth, the lithosphere, moves in plates. These carry continents and seafloor. At subduction zones, oceanic lithosphere sinks back into the mantle.'
        ),
        (
          'A magnetic recorder',
          'At a spreading ridge basalt cools and magnetic minerals record field polarity. Earth’s field reverses irregularly. Crust moving away on both sides carries matching bands. This synthetic profile shows the ages of one matched pair.'
        ),
        (
          'Two different rates',
          'Divide one flank’s distance by age for its average half-rate. Add both outward rates to obtain the full opening rate. Plates carry continents with ocean floor rather than pushing continents through fixed crust. Old ocean floor can return to the mantle by subduction.'
        ),
      ],
      diagram: [
        ('60 km west', '3 million years'),
        ('Ridge axis', 'New crust'),
        ('60 km east', '3 million years')
      ],
      checks: [
        (
          'Why compare fossils across oceans?',
          'Matching land fossils suggest former connections.'
        ),
        (
          'Why do stripe widths differ?',
          'Polarity intervals vary in duration, and spreading rates can change.'
        )
      ],
      example: (
        'How quickly does the synthetic 120 km gap between 3-million-year-old bands open?',
        'Each flank moved 60/3 = 20 km per million years. One km per million years equals one mm per year.',
        'Add the two half-rates: 20 + 20 = 40 mm/yr.',
        'The full rate is 40 mm/yr or 4 cm/yr.'
      ),
      guided: (
        'Use only one flank.',
        'Divide distance in km by age in million years.',
        _eq(
            'A model stripe lies 90 km from a ridge and is 3 million years old. Half-rate?',
            '30 mm/yr',
            '60 mm/yr',
            '270 mm/yr',
            '90/3 = 30 km per million years.')
      ),
      mistakes: [
        ('One flank gives full opening.', 'Add rates of opposite flanks.'),
        (
          'All stripes last equal times.',
          'Compare reversal ages before interpreting width.'
        )
      ],
      recap:
          'Fossils support former continental connections. Matching magnetic bands and crust ages provide a spreading record.',
      practice: [
        _eq('Wegener’s joined supercontinent?', 'Pangaea', 'Pacific', 'Luzon',
            'Pangaea included today’s separated continents.'),
        _eq(
            'What locks a magnetic record in basalt?',
            'Cooling',
            'River erosion',
            'Plant growth',
            'Magnetic grains retain magnetization below a critical temperature.'),
        _eq(
            'What usually increases away from a ridge?',
            'Crust age',
            'Fresh lava supply',
            'Youth of basalt',
            'Older material has traveled longer.'),
        _eq('Where is oceanic lithosphere recycled?', 'Subduction zones',
            'Ridge crests only', 'Sand dunes', 'It descends into the mantle.'),
      ],
      mastery: [
        _eq('Model flanks move apart at 12 and 18 mm/yr. Full rate?',
            '30 mm/yr', '6 mm/yr', '15 mm/yr', 'Add outward rates.'),
        _eq('A model stripe moved 80 km in 4 million years. Average flank rate?',
            '20 mm/yr', '40 mm/yr', '320 mm/yr', '80/4 = 20.'),
        _eq(
            'Which pattern supports spreading?',
            'Matching polarity sequences across a ridge',
            'Random ages everywhere',
            'Oldest crust on axis',
            'Both flanks record the same reversal history.'),
        _eq(
            'Matching ancient land fossils across an ocean suggest what?',
            'Former land connection',
            'A current land bridge necessarily',
            'Equal spreading speeds',
            'The organisms could spread before separation.'),
        _eq(
            'What moves in modern plate theory?',
            'Lithosphere carrying continents and seafloor',
            'Continents through fixed crust',
            'Only ocean water',
            'Rigid plates include crust and uppermost mantle.'),
      ],
      daily: [
        _eq(
            'At fixed spreading speed, one stripe is twice as wide as another. What follows?',
            'Its polarity interval lasted twice as long',
            'The field was twice as strong',
            'The crust was twice as thick',
            'Width equals speed times duration.'),
        _eq(
            'A ridge produces crust but Earth’s size barely changes. What balances production?',
            'Subduction elsewhere',
            'Atmospheric expansion',
            'Moonlight',
            'Old lithosphere descends as new material forms.'),
      ],
      speed: [
        _eq(
            'Ocean crust forms at which boundary?',
            'Divergent',
            'Transform only',
            'Collisional only',
            'Separation allows melt to fill the gap.'),
        _eq('1 km per million years equals?', '1 mm/yr', '1 m/yr', '1 cm/yr',
            'A kilometre contains a million millimetres.'),
        _eq('Who proposed continental drift?', 'Wegener', 'Kepler', 'Hubble',
            'Wegener assembled continental evidence.'),
      ]),
  _earthUnit('earth2.plates.strain', 'Q3', 'Deformation & Plate Boundaries',
      'Reading Folds and Fault Offsets',
      goals: [
        'Connect compression, tension and shear to deformation.',
        'Classify faults using relative block motion.'
      ],
      opener: _eq(
          'Can rock bend without breaking?',
          'Yes, by ductile deformation',
          'Only after vaporizing',
          'Never',
          'Warm rock under sustained stress can fold.'),
      cards: [
        (
          'Stress and strain',
          'Stress is force per area; strain describes deformation. Elastic changes reverse when stress is removed. Brittle rock fractures; ductile rock changes shape permanently without breaking. Higher temperature and slow deformation often favor ductile behavior.'
        ),
        (
          'Find the hanging wall',
          'A fault is a fracture with displacement. On an inclined fault the block above the plane is the hanging wall; the block beneath is the footwall. Compare matching beds across the fault. Vertical labels refer to relative motion.'
        ),
        (
          'From outcrop to plate',
          'Extension near divergent boundaries favors normal faults. Convergence can shorten crust through reverse faults and folds. Transform motion favors strike-slip faults. In upright folds, an anticline arches up with older beds at its center; a syncline has younger central beds.'
        ),
      ],
      diagram: [
        ('Normal', 'Hanging wall down • extension'),
        ('Reverse', 'Hanging wall up • shortening'),
        ('Strike-slip', 'Horizontal offset • shear')
      ],
      checks: [
        (
          'Is permanent folding elastic?',
          'No. The change remains after unloading.'
        ),
        (
          'What distinguishes a joint from a fault?',
          'A joint lacks appreciable displacement across the fracture.'
        )
      ],
      example: (
        'A matching ash bed sits lower on the block above an inclined fault. What stress regime fits?',
        'The block above the fault is the hanging wall.',
        'It moved down relative to the footwall, indicating normal fault motion.',
        'The offset is consistent with extension.'
      ),
      guided: (
        'Identify the upper block.',
        'Compare its movement to the lower block.',
        _eq(
            'A hanging wall rose relative to its footwall. Which fault?',
            'Reverse',
            'Normal',
            'Pure strike-slip',
            'Upward hanging-wall motion indicates shortening.')
      ),
      mistakes: [
        (
          'Higher terrain always marks the hanging wall.',
          'Use the inclined fault plane, not surface elevation.'
        ),
        (
          'All deformation breaks rock.',
          'Look for continuous folded beds as evidence of bending.'
        )
      ],
      recap:
          'Relative displacement identifies fault type. Rock conditions affect whether stress causes folding or fracture.',
      practice: [
        _eq('What is force per area?', 'Stress', 'Strain', 'Slip distance',
            'Stress describes an applied load per area.'),
        _eq('Which change is recoverable?', 'Elastic', 'Permanent folding',
            'Fault offset', 'Elastic strain reverses on unloading.'),
        _eq('Which block lies beneath an inclined fault?', 'Footwall',
            'Hanging wall', 'Fold crest', 'The lower block is the footwall.'),
        _eq('Which stress pulls rock apart?', 'Tension', 'Compression',
            'Pure confinement', 'Tension extends material.'),
      ],
      mastery: [
        _eq(
            'Which fault commonly accommodates crustal stretching?',
            'Normal',
            'Reverse',
            'Thrust',
            'Downward hanging-wall motion accommodates extension.'),
        _eq(
            'A stream is shifted sideways along a fracture. Dominant motion?',
            'Strike-slip',
            'Pure dip-slip',
            'No displacement',
            'Horizontal offset indicates lateral slip.'),
        _eq(
            'Older beds occupy the center of an upright arch. Structure?',
            'Anticline',
            'Syncline',
            'Joint',
            'An anticline exposes older central layers.'),
        _eq(
            'Which setting favors ductile folding?',
            'Warm rock strained slowly',
            'Cold rock loaded abruptly',
            'Loose air',
            'Warmth and time allow internal rearrangement.'),
        _eq('Reverse faults and tight folds together suggest?', 'Shortening',
            'Spreading', 'No strain', 'Both can accommodate compression.'),
      ],
      daily: [
        _eq(
            'A cliff has cracks but marker beds align. Is fault motion demonstrated?',
            'No measurable offset is shown',
            'Yes, reverse motion',
            'Yes, normal motion',
            'Fractures alone do not establish slip.'),
        _eq(
            'Two rocks under similar stress deform differently at different depths. Why?',
            'Temperature and confinement differ',
            'Stress cannot act at depth',
            'All deep rock is liquid',
            'Rock response depends on surrounding conditions.'),
      ],
      speed: [
        _eq('Deformation resulting from stress?', 'Strain', 'Density', 'Mass',
            'Strain measures deformation.'),
        _eq('Hanging wall down?', 'Normal fault', 'Reverse fault', 'Syncline',
            'Normal faults accommodate extension.'),
        _eq('Younger beds in an upright trough?', 'Syncline', 'Anticline',
            'Joint', 'Synclines have younger cores.'),
      ]),
];

final _essTwoRemaining = [
  _earthUnit('earth2.plates.volcanism', 'Q3', 'Philippine Volcanism',
      'Why Volcanoes Form Above Subduction Zones',
      goals: [
        'Explain melting above a descending slab.',
        'Distinguish lava, ash and rain-remobilized deposits.'
      ],
      opener: _eq(
          'What can lower the melting temperature of hot mantle rock?',
          'Water released from a slab',
          'Cooling alone',
          'Removing all volatiles',
          'Water helps mantle rock begin melting at lower temperatures.'),
      cards: [
        (
          'Melt above the slab',
          'As a hydrated oceanic plate descends, minerals release water into the hot mantle wedge above it. Water lowers the melting threshold. Partial melting supplies magma that can rise and feed a volcanic arc, as in western Luzon above the Manila Trench system.'
        ),
        (
          'Gas and viscosity',
          'Viscosity is resistance to flow. Cooler, silica-rich magma often resists flow more strongly. As pressure falls, dissolved gas can form bubbles. If gas cannot escape easily, expanding bubbles can fragment magma into ash. Compare these products.'
        ),
        (
          'After an eruption',
          'The 1991 Pinatubo eruption left loose volcanic deposits. Subsequent heavy rains remobilized sediment in channels as lahars. A lahar need not mean new magma is erupting. For current Philippine conditions use PHIVOLCS advisories and local government instructions.'
        ),
      ],
      diagram: [
        ('Lava', 'Melt reaching the surface'),
        ('Ash', 'Fine fragmented volcanic material'),
        ('Lahar', 'Water and volcanic debris flowing downslope')
      ],
      checks: [
        (
          'Where does much arc melting occur?',
          'In the mantle wedge above the descending slab.'
        ),
        (
          'Is volcanic ash burnt wood?',
          'No. It includes small fragments of rock, minerals and volcanic glass.'
        )
      ],
      example: (
        'After a rainy week near an old volcanic deposit, a valley fills with muddy rock debris. Is new lava required?',
        'Identify a source of loose volcanic material left by earlier activity.',
        'Rain supplies water and gravity carries the mixture down the channel.',
        'A rain-triggered lahar can occur without new lava.'
      ),
      guided: (
        'Compare how easily gas bubbles escape.',
        'Higher viscosity resists bubble motion.',
        _eq(
            'Which equally gas-rich melt tends to retain more bubbles?',
            'More viscous melt',
            'More fluid melt',
            'Both must release all gas',
            'High resistance to flow can hinder escape.')
      ),
      mistakes: [
        (
          'The entire slab melts.',
          'Locate partial melting in hot mantle above the slab.'
        ),
        (
          'Every volcanic flow is lava.',
          'Distinguish molten rock from water-driven debris.'
        )
      ],
      recap:
          'Slab fluids promote melting. Magma properties affect gas escape, and loose deposits can move again during rain.',
      practice: [
        _eq('What is magma at the surface called?', 'Lava', 'Humus', 'Loess',
            'Lava is erupted molten rock.'),
        _eq(
            'What measures resistance to flow?',
            'Viscosity',
            'Altitude',
            'Seismic intensity',
            'Viscous materials deform more slowly under similar stress.'),
        _eq(
            'Which setting supplies water to a mantle wedge?',
            'Subduction',
            'River deposition',
            'Wind erosion',
            'Descending hydrated minerals release fluids.'),
        _eq(
            'Which Philippine eruption left major deposits in 1991?',
            'Pinatubo',
            'Apo',
            'Arayat',
            'Pinatubo erupted explosively in 1991.'),
      ],
      mastery: [
        _eq(
            'How do slab fluids affect hot mantle?',
            'Lower the melting threshold',
            'Freeze all rock',
            'Prevent partial melting',
            'Water promotes melting at a given temperature.'),
        _eq(
            'Why can rising magma develop bubbles?',
            'Pressure decreases',
            'Pressure always increases',
            'Gravity vanishes',
            'Lower pressure reduces gas solubility.'),
        _eq(
            'Which observation suggests a lahar rather than lava?',
            'Water-rich debris in a channel',
            'A stream of molten rock',
            'A solid crystal underground',
            'Lahars contain water and volcanic sediment.'),
        _eq(
            'Why can a viscous gas-rich magma fragment?',
            'Expanding trapped bubbles',
            'Absence of gases',
            'Permanent pressure increase upward',
            'Gas expansion can break the melt apart.'),
        _eq(
            'Why do arcs lie inland from trenches?',
            'The slab reaches fluid-releasing depths farther along its descent',
            'Wind pushes all volcanoes inland',
            'The trench deposits ash inland',
            'The mantle wedge overlies the descending plate.'),
      ],
      daily: [
        _eq(
            'Lahar reports rise during rainy months years after an eruption. Which hypothesis fits?',
            'Stored sediment is remobilized',
            'Fresh lava is required daily',
            'Rain produces new magma',
            'Rain can transport old deposits.'),
        _eq(
            'Two magmas have similar composition but different temperatures. Which tends to flow more easily?',
            'Hotter magma',
            'Cooler magma',
            'The colder one always melts more',
            'Higher temperature generally lowers viscosity.'),
      ],
      speed: [
        _eq('Pinatubo is on which island?', 'Luzon', 'Cebu', 'Bohol',
            'It lies in western Luzon.'),
        _eq('Fine volcanic fragments?', 'Ash', 'Lava lake', 'Magma chamber',
            'Ash is fragmented volcanic material.'),
        _eq('Official Philippine volcano monitoring agency?', 'PHIVOLCS',
            'DepEd', 'PSA', 'PHIVOLCS issues volcano bulletins.'),
      ]),
  _earthUnit('earth2.surface.weathering', 'Q4',
      'Weathering, Erosion & Mass Wasting', 'Following Material Down a Slope',
      goals: [
        'Separate breakdown, transport and gravity-driven movement.',
        'Explain how saturation affects slope stability.'
      ],
      opener: _eq('Can a boulder weather without moving?', 'Yes',
          'Only in a river', 'Never', 'Weathering occurs in place.'),
      cards: [
        (
          'Break or react',
          'Physical weathering breaks rock into smaller pieces without changing the minerals. Roots widening a crack are one example. Smaller pieces expose more surface per unit mass.\n\nChemical weathering changes or dissolves minerals. For example, oxidation can turn iron in a mineral into reddish iron oxides. Mildly acidic rain can dissolve limestone. Both changes can happen without moving the rock.'
        ),
        (
          'Follow a fragment',
          'Erosion removes material, often by flowing water, wind or ice. Mass wasting is downslope movement driven directly by gravity. A single rock can experience several processes. Identify the main agent in each stage.'
        ),
        (
          'Why rain matters',
          'Water can add weight and increase pressure in soil pores. Higher pore pressure reduces effective contact between grains, lowering frictional resistance. Steepness, weak layers and loss of roots also affect stability; rainfall alone does not determine failure.'
        ),
      ],
      diagram: [
        ('Crack widens', 'Physical weathering'),
        ('Block falls', 'Gravity • mass wasting'),
        ('Stream carries chips', 'Water erosion')
      ],
      checks: [
        (
          'Is dissolution physical splitting?',
          'No. Material enters solution chemically.'
        ),
        (
          'What drives a rockfall?',
          'Gravity moves the block directly downslope.'
        )
      ],
      example: (
        'A hillside breaks into slabs, slips after rain and supplies muddy river water. What changed at each step?',
        'Separate in-place cracking from the later downslope slide.',
        'Once in the river, particles move with flowing water.',
        'Weathering preceded mass wasting, then stream transport.'
      ),
      guided: (
        'Look for a composition change.',
        'Check whether the material moved first.',
        _eq(
            'An iron-bearing rock reddens in place through oxidation. Main process?',
            'Chemical weathering',
            'River erosion',
            'Rockfall',
            'Oxidation forms new compounds.')
      ),
      mistakes: [
        (
          'Movement is necessary for weathering.',
          'Check for breakdown before transport.'
        ),
        (
          'Rain alone guarantees failure.',
          'Compare slope, material and drainage too.'
        )
      ],
      recap:
          'Breakdown, removal and movement by gravity differ. Wet slopes can lose resistance as pore pressure rises.',
      practice: [
        _eq('Roots split a boulder. Process?', 'Physical weathering',
            'Oxidation', 'Deposition', 'The mineral identity need not change.'),
        _eq(
            'Rain dissolves limestone. Process?',
            'Chemical weathering',
            'Sliding',
            'Compaction',
            'Dissolution transfers ions into solution.'),
        _eq('Wind removes sand. Process?', 'Erosion', 'Melting', 'Folding',
            'Moving air carries loose grains.'),
        _eq('Slow gradual downslope soil motion?', 'Creep', 'Uplift',
            'Evaporation', 'Creep is slow mass wasting.'),
      ],
      mastery: [
        _eq(
            'Why can crushed rock weather faster chemically?',
            'Greater exposed area',
            'Less surface contact',
            'More mass necessarily',
            'More mineral surface meets reacting water.'),
        _eq(
            'A detached slab slides intact downhill. Primary driver?',
            'Gravity',
            'Oxidation',
            'Solar radiation',
            'Sliding is mass wasting.'),
        _eq(
            'What tends to reduce effective grain contact?',
            'Higher pore pressure',
            'Lower pore pressure',
            'Less water pressure',
            'Pore fluid supports more of the load.'),
        _eq(
            'Which comparison isolates slope angle?',
            'Same soil and rain on different slopes',
            'Different soils and rain',
            'Only different minerals',
            'Keep other factors fixed.'),
        _eq('Which event does not require transport?', 'Mineral oxidation',
            'Wind removal', 'A slide', 'Oxidation can occur in place.'),
      ],
      daily: [
        _eq(
            'Why can a saturated hillside weaken after prolonged rain?',
            'Pore pressure reduces frictional resistance',
            'Gravity reverses',
            'All grains melt',
            'Less effective contact reduces shear resistance.'),
        _eq(
            'A rock breaks before a stream removes its chips. Which process happened first?',
            'Weathering',
            'Channel transport',
            'Deposition downstream',
            'Breakdown preceded removal.'),
      ],
      speed: [
        _eq('Rockfall belongs to?', 'Mass wasting', 'Condensation',
            'Cementation', 'Gravity drives falling rock.'),
        _eq('Oxidation changes what?', 'Chemical composition', 'Location only',
            'Latitude only', 'New compounds form.'),
        _eq('Water pressure between soil grains?', 'Pore pressure',
            'Air temperature', 'River gradient', 'It acts within pore spaces.'),
      ]),
  _earthUnit('earth2.surface.landforms', 'Q4', 'Geomorphology',
      'Reading Rivers, Coasts and Karst',
      goals: [
        'Interpret landforms from erosion and deposition patterns.',
        'Calculate stream gradient and explain sediment sorting.'
      ],
      opener: _eq(
          'Where does a meander commonly build a sand bar?',
          'Inner bend',
          'Outer cut bank',
          'At every waterfall',
          'Slower inner-bend flow favors deposition.'),
      cards: [
        (
          'From upland to mouth',
          'Stream gradient is elevation drop divided by channel distance. Steeper channels can drive faster flow, though discharge and roughness matter. As transport capacity falls, coarse sediment generally settles before finer particles.'
        ),
        (
          'Read the bends',
          'In many meanders, faster flow near the outer bank cuts into it while slower water deposits sediment inside. At a river mouth, sediment may accumulate into a delta if supply exceeds removal by waves and currents.'
        ),
        (
          'Other landscape clues',
          'Waves erode exposed headlands and currents redistribute sand. In limestone areas such as parts of Bohol, water dissolves rock along fractures. Caves, sinkholes and residual hills characterize karst; some drainage runs underground.'
        ),
      ],
      diagram: [
        ('Outer bend', 'Erosion • cut bank'),
        ('Inner bend', 'Deposition • point bar'),
        ('River mouth', 'Possible delta growth')
      ],
      checks: [
        (
          'Which usually settles first as flow slows?',
          'Gravel generally settles before silt.'
        ),
        (
          'Can a bend migrate?',
          'Yes. Erosion and deposition can shift the channel sideways.'
        )
      ],
      example: (
        'A model river falls from 240 m to 60 m over 30 km. What is its mean gradient?',
        'Drop = 240 − 60 = 180 m.',
        'Divide by channel length: 180/30 = 6.',
        'The river drops 6 m per kilometre on average.'
      ),
      guided: (
        'Subtract outlet elevation.',
        'Divide by river length.',
        _eq('A channel falls from 100 to 40 m over 20 km. Gradient?', '3 m/km',
            '7 m/km', '60 m/km', '(100 − 40)/20 = 3.')
      ),
      mistakes: [
        (
          'Every river mouth builds a delta.',
          'Compare sediment input with coastal removal.'
        ),
        (
          'All valleys form by one process.',
          'Check rock type and evidence of water or other agents.'
        )
      ],
      recap:
          'Gradient, moving water and rock properties explain where channels cut, sediment accumulates and limestone dissolves.',
      practice: [
        _eq('Which bend commonly erodes faster?', 'Outer', 'Inner',
            'Both never erode', 'Faster flow often attacks the outside bank.'),
        _eq('What is a point bar made of?', 'Deposited sediment', 'Fresh magma',
            'Core metal', 'It grows on the inside of a bend.'),
        _eq('Karst commonly develops in?', 'Limestone', 'Glacial ice only',
            'Fresh basalt only', 'Weakly acidic water dissolves limestone.'),
        _eq('Gradient units for metres lost per kilometre?', 'm/km', 'm/s',
            'kg/m³', 'Divide height by channel length.'),
      ],
      mastery: [
        _eq('Which synthetic river is steeper?', '50 m drop over 5 km',
            '60 m over 10 km', '30 m over 5 km', '10 m/km exceeds 6 m/km.'),
        _eq(
            'When can a delta shrink?',
            'Removal exceeds supply',
            'Supply exceeds removal',
            'No net sediment loss',
            'Export reduces stored sediment.'),
        _eq(
            'A stream disappears into limestone cracks. Likely drainage?',
            'Underground karst flow',
            'Complete instantaneous evaporation',
            'Lava flow',
            'Dissolved openings can carry streams.'),
        _eq(
            'Which pair commonly faces across a meander?',
            'Cut bank and point bar',
            'Two volcanic vents',
            'Two ridge axes',
            'Erosion and deposition occur on opposite sides.'),
        _eq(
            'Flow slows in a lake. Which particles may travel farthest?',
            'Fine clay',
            'Large gravel',
            'Boulders',
            'Fine particles settle slowly.'),
      ],
      daily: [
        _eq(
            'An upstream reservoir traps sediment. What may happen to the delta if coastal removal continues?',
            'Retreat',
            'Guaranteed growth',
            'Instant uplift',
            'Less replenishment may leave a sediment deficit.'),
        _eq(
            'Two channels have the same drop. Which has greater average gradient?',
            'Shorter channel',
            'Longer channel',
            'Always equal',
            'Dividing by a smaller length raises gradient.'),
      ],
      speed: [
        _eq('River-mouth sediment buildup?', 'Delta', 'Cave', 'Headland',
            'Deltas accumulate at outlets.'),
        _eq('Inside-bend deposit?', 'Point bar', 'Cut bank', 'Sinkhole',
            'Lower velocity promotes deposition.'),
        _eq('Dissolution landscape?', 'Karst', 'Glacier', 'Dune field',
            'Karst develops in soluble rock.'),
      ]),
  _earthUnit('earth2.time.dating', 'Q4', 'Relative & Radiometric Dating',
      'Bracketing a Fossil’s Age',
      goals: [
        'Order rock events using layer and cross-cutting relationships.',
        'Compute elapsed half-lives and bracket fossil ages.'
      ],
      opener: _eq(
          'A dike cuts sandstone. Which is younger?',
          'Dike',
          'Sandstone',
          'Necessarily equal',
          'The sandstone had to exist before the intrusion.'),
      cards: [
        (
          'Order before numbers',
          'By superposition, lower layers in an undisturbed sedimentary sequence are older. A fault or intrusion is younger than what it cuts. An unconformity represents missing time through erosion or nondeposition. These relationships give order without numerical ages.'
        ),
        (
          'A radioactive clock',
          'A half-life is the time required for half the remaining radioactive parent atoms to decay. In a closed mineral with known initial conditions, the remaining fraction after n half-lives is (½)ⁿ. If each parent decays to one stable daughter and none was present initially, the original parent count equals surviving parents plus daughters. This model uses a 2-million-year half-life.'
        ),
        (
          'Date the right event',
          'The clock dates mineral closure, when parent and daughter atoms stopped entering or escaping. In a fresh ash fall, suitable minerals may record the eruption. In undisturbed layers, ash below and above an unreworked fossil can bracket its age. An older grain carried into younger sediment does not directly date deposition. Carbon-14 is for relatively recent organic remains, not dinosaur-age rock.'
        ),
      ],
      diagram: [
        ('0 million years', '100% parent'),
        ('2 million years', '50%'),
        ('4 million years', '25%'),
        ('6 million years', '12.5%')
      ],
      checks: [
        (
          'Does a fault give an exact age by itself?',
          'No. Cross-cutting gives relative order.'
        ),
        (
          'Why require a closed system?',
          'Loss or gain of isotopes can distort the clock.'
        )
      ],
      example: (
        'An undisturbed sequence has a fossil preserved in place between two ash falls. Mineral clocks started at eruption and stayed closed. With a 2-million-year half-life, 12.5% of the original parent remains below and 50% above. What fossil age range fits?',
        'Lower ash: 100% → 50% → 25% → 12.5%. Three half-lives give 3 × 2 = 6 million years. The fossil formed later, so it is younger than 6 million years.',
        'Upper ash: 100% → 50%. One half-life gives 2 million years. The fossil was already present, so it is older than 2 million years.',
        'Between 2 and 6 million years old. Without a deposition rate, there is no reason to choose the midpoint.'
      ),
      guided: (
        'Add surviving parents and daughter atoms to recover each original parent count. Divide surviving parents by this total, not by daughters alone.',
        'Count halvings separately for each ash and multiply by 3 million years. The lower ash must have the larger age in years before present.',
        _eq(
            'An in-place fossil lies between undisturbed ash beds. Closed clocks began at eruption with no daughters; each decay makes one stable daughter. Parent: daughter counts are 25:175 below and 50:150 above. Half-life: 3 million years. Tightest age bracket?',
            '6 to 9 million years',
            '3 to 6 million years',
            '9 to 12 million years',
            'Below: 25/200 = 1/8, or three half-lives (9 million years). Above: 50/200 = 1/4, or two half-lives (6 million years). The fossil is younger than the lower bed but older than the upper one.')
      ),
      mistakes: [
        ('Half vanishes in every year.', 'Halve only once per half-life.'),
        (
          'A grain dates sediment deposition directly.',
          'Identify what event reset the mineral clock.'
        )
      ],
      recap:
          'Superposition and cross-cutting give order; isotope decay can supply numerical constraints under suitable conditions.',
      practice: [
        _eq('Oldest undisturbed bed?', 'Bottom', 'Top', 'Middle always',
            'Younger sediment accumulates above older material.'),
        _eq(
            'A gap in deposition or erosion surface?',
            'Unconformity',
            'Half-life',
            'Mineral streak',
            'Missing rock records missing time.'),
        _eq('Parent after one half-life?', '50%', '25%', '0%', 'Half remains.'),
        _eq('Parent after three half-lives?', '12.5%', '33%', '75%',
            '100 → 50 → 25 → 12.5.'),
      ],
      mastery: [
        _eq(
            'A fault cuts beds A and B but is sealed by C. Which came last?',
            'C deposition',
            'Fault movement',
            'A deposition',
            'C covers the fault without offset.'),
        _eq('Model half-life 5 years; 12.5% remains. Elapsed?', '15 years',
            '10 years', '20 years', 'Three half-lives times five.'),
        _eq(
            'A fossil lies between 9 and 4 million-year ash beds. Possible age?',
            '6 million years',
            '10 million years',
            '2 million years',
            'Six falls within the bracket.'),
        _eq(
            'Why avoid carbon-14 for a 100-million-year fossil?',
            'Too little parent remains',
            'Carbon never decays',
            'Fossils cannot be bracketed',
            'Many thousands of half-lives have passed.'),
        _eq(
            'What threatens an isotopic age?',
            'Parent loss during alteration',
            'A known half-life',
            'A closed mineral',
            'Loss can mimic radioactive decay.'),
      ],
      daily: [
        _eq(
            'A sandstone contains a much older zircon. Why?',
            'The grain came from older rock',
            'The entire bed must match its age',
            'All dates must be zero',
            'Grains can survive erosion and redeposition.'),
        _eq(
            'Two synthetic minerals have 50% parent remaining but different half-lives. Are their ages equal?',
            'No, each elapsed one different half-life',
            'Yes, percentages match',
            'Both are newborn',
            'The duration per halving differs.'),
      ],
      speed: [
        _eq('Half of 25%?', '12.5%', '5%', '20%', 'Divide by two.'),
        _eq('Layer-order principle?', 'Superposition', 'Refraction',
            'Diffusion', 'Undisturbed younger beds overlie older ones.'),
        _eq('Radioactive starting isotope?', 'Parent', 'Daughter', 'Sediment',
            'Parent atoms decay to daughters.'),
      ]),
  _earthUnit('earth2.time.life', 'Q4', 'Geologic Time & History of Life',
      'Scaling Earth’s Biological Timeline',
      goals: [
        'Order major events in Earth history.',
        'Interpret fossil succession, extinction and preservation bias.'
      ],
      opener: _eq(
          'Did most Earth history occur before abundant animal fossils?',
          'Yes',
          'No',
          'Only the last century',
          'The Precambrian spans most of Earth history.'),
      cards: [
        (
          'A long microbial past',
          'Earth formed about 4.54 billion years ago. Microbial life predates animals by billions of years. Oxygen-producing photosynthesis helped oxygen accumulate in the atmosphere. The Precambrian includes the Hadean, Archean and Proterozoic eons.'
        ),
        (
          'Read the eras',
          'Eons divide into eras and eras into periods. These approximate boundaries divide the Phanerozoic Eon. The Paleozoic includes diversification of marine animals and colonization of land. Non-avian dinosaurs flourished in the Mesozoic. Mammals diversified strongly in the Cenozoic.'
        ),
        (
          'Limits of fossils',
          'Rapid burial and hard parts favor preservation. A widespread species restricted to a short time interval can serve as an index fossil for correlating beds. Abrupt widespread losses across many groups can mark a mass extinction; a local absence alone is weaker evidence.'
        ),
      ],
      diagram: [
        ('Paleozoic', '539–252 million years ago'),
        ('Mesozoic', '252–66 million years ago'),
        ('Cenozoic', '66 million years ago to now')
      ],
      checks: [
        ('Which predates animals?', 'Early microbial life.'),
        (
          'Did all dinosaurs disappear at the end of the Mesozoic?',
          'No. Birds survive as a dinosaur lineage.'
        )
      ],
      example: (
        'On a 4.54 m timeline representing Earth history, how much length represents the last 66 million years?',
        '4.54 billion years equals 4,540 million years, so 1 mm represents 1 million years.',
        'Multiply 66 by 1 mm, then convert to centimetres.',
        'The Cenozoic occupies the final 6.6 cm.'
      ),
      guided: (
        'Read ages backward from today.',
        'Compare with 252 and 66 million years.',
        _eq('A 150-million-year-old fossil falls in which era?', 'Mesozoic',
            'Cenozoic', 'Paleozoic', '150 is between 252 and 66.')
      ),
      mistakes: [
        (
          'A missing fossil proves extinction.',
          'Check preservation and multiple locations.'
        ),
        (
          'Larger ages mean more recent events.',
          'Count years ago backward from the present.'
        )
      ],
      recap:
          'Most of Earth history precedes the Phanerozoic. Fossils help correlate rock layers, but preservation filters the record.',
      practice: [
        _eq(
            'What helped raise early atmospheric oxygen?',
            'Microbial photosynthesis',
            'Modern cars',
            'Dinosaur fossils',
            'Photosynthesis released oxygen.'),
        _eq('Which span came first?', 'Precambrian', 'Cenozoic', 'Mesozoic',
            'Precambrian time precedes the Phanerozoic.'),
        _eq('Which generally preserves better?', 'Buried shell',
            'Exposed soft tissue', 'Loose vapor', 'Hard parts resist decay.'),
        _eq('Which is larger in the time hierarchy?', 'Eon', 'Era', 'Period',
            'Eons contain eras.'),
      ],
      mastery: [
        _eq('Which era contains 300 million years ago?', 'Paleozoic',
            'Mesozoic', 'Cenozoic', '300 falls between 539 and 252.'),
        _eq('Approximate Mesozoic duration?', '186 million years',
            '318 million years', '66 million years', '252 − 66 = 186.'),
        _eq(
            'Best index fossil?',
            'Widespread, short-lived species',
            'Local species spanning many eras',
            'Unidentified fragment',
            'A narrow range constrains time across regions.'),
        _eq(
            'Which evidence supports a global extinction?',
            'Many groups disappear across continents',
            'One empty local bed',
            'One broken shell',
            'Multiple records reduce local explanations.'),
        _eq(
            'Which order is oldest first?',
            'Microbes → non-avian dinosaurs → humans',
            'Humans → microbes → dinosaurs',
            'Dinosaurs → humans → microbes',
            'Microbial life has the longest record.'),
      ],
      daily: [
        _eq(
            'A fossil assemblage contains many shells and few worms. Can living abundance be read directly?',
            'No, shells preserve better',
            'Yes, all tissues preserve equally',
            'Yes, worms never lived there',
            'Preservation can bias counts.'),
        _eq(
            'Two distant beds share a short-ranging marine fossil. What is supported?',
            'Similar deposition ages',
            'Identical thickness',
            'Equal elevation today',
            'Its restricted time range helps correlate beds.'),
      ],
      speed: [
        _eq('Current geologic era?', 'Cenozoic', 'Mesozoic', 'Paleozoic',
            'It began about 66 million years ago.'),
        _eq('One billion years in millions?', '1,000', '100', '10',
            'A billion is a thousand million.'),
        _eq(
            'Which era immediately precedes the Cenozoic?',
            'Mesozoic',
            'Paleozoic',
            'Archean',
            'The boundary is about 66 million years ago.'),
      ]),
];
