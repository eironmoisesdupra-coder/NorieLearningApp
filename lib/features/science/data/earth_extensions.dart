import '../domain/science_extension.dart';

const earthExtensions = <String, ScienceExtension>{
  'earth1.origins.disk': ScienceExtension(
    'Test accounts of planet formation against evidence from young stars',
    'A disk before a planet',
    'Kant and Laplace proposed early versions of a rotating nebula. Modern models also explain how dust becomes planetesimals, bodies large enough for gravity to help gather more material. Astronomers have imaged disks around young stars. In a model survey, 24 of 30 young stars but only 6 of 60 older stars have detectable dusty disks. Compare fractions: 80% versus 10%. This fits disks changing or dispersing with age, but a missing disk need not mean planets formed.',
    [('Young group', '24 ÷ 30 = 80%'), ('Older group', '6 ÷ 60 = 10%')],
    [
      ExamProblem(
          'In a mock survey, 12 of 20 young stars and 15 of 50 older stars show disks. Which group has the higher disk fraction?',
          'Young stars, by 30 percentage points',
          'Older stars, by 3 percentage points',
          'Young stars, by 60 percentage points',
          'Compare 12/20 = 60% with 15/50 = 30%. The difference is 30 percentage points.',
          'More detections need not mean a higher fraction when group sizes differ.',
          feedback: (
            '15 minus 12 counts stars, not percentage points. Divide by the number surveyed in each age group first.',
            '60% describes the young group alone. Subtract the older group fraction to measure the gap.'
          )),
      ExamProblem(
          'A telescope detects only bright disks. Older disks tend to be fainter. How can a team best test whether disks really disappear with age?',
          'Repeat with greater sensitivity in both groups',
          'Count every faint nondetection as a planet',
          'Observe only the brightest young disks',
          'A deeper survey could reveal disks missed disproportionately in the older sample.',
          'A detection limit can hide material that is still present.',
          feedback: (
            'A missing signal cannot distinguish a faint disk from an absent one, much less establish that a planet formed.',
            'Selecting bright young disks excludes the older group and the objects most likely to be missed.'
          )),
    ],
  ),
  'earth1.systems.interior': ScienceExtension(
    'Combine rock samples and seismic evidence to infer regional crust structure',
    'Two columns beneath Southeast Asia',
    'Imagine a survey from the Philippine Sea basin toward an island arc. At the basin site the seabed lies 5 km below sea level and the jump to mantle wave speeds lies 12 km below sea level. Subtract the water column: crust is about 7 km thick. At a coastal site at sea level the jump is 28 km down. Basalt samples support a volcanic origin for the basin surface; the waves probe far deeper than the samples.',
    [
      ('Model basin crust', '12 − 5 = 7 km'),
      ('Model arc crust', '28 − 0 = 28 km')
    ],
    [
      ExamProblem(
          'A model sounding places the crust–mantle boundary 13 km below sea level under 4 km of ocean. How thick is the crust?',
          '9 km',
          '13 km',
          '17 km',
          'Measure from the seafloor to the boundary: 13 − 4 = 9 km.',
          'The water above the seafloor is not rock in the crust.'),
      ExamProblem(
          'A lava flow carries fragments of mantle rock to an island. What can comparing those fragments with regional seismic speeds add?',
          'A test of candidate minerals for the deep layer',
          'A direct sample of the entire outer core',
          'Proof that the whole mantle is molten',
          'Mineral assemblages have characteristic wave speeds under pressure. Lab measurements can be compared with seismic estimates.',
          'A fragment samples only its source region, not every deeper layer.'),
    ],
  ),
  'earth1.materials.minerals': ScienceExtension(
    'Connect mineral chemistry to industrial use and identification',
    'Two brassy grains in a copper prospect',
    'A mock Philippine ore survey finds two yellow metallic minerals. Pyrite (FeS₂) and chalcopyrite (CuFeS₂) both look brassy, but a steel point of hardness 5 leaves a groove only in the softer chalcopyrite. Its formula also shows why it can supply copper for electric wiring. Confirm copper content with a chemical test before estimating the value of the deposit.',
    [
      ('Chalcopyrite', 'Mohs 3.5–4; contains Cu'),
      ('Pyrite', 'Mohs 6–6.5; no Cu in ideal formula')
    ],
    [
      ExamProblem(
          'A cleaned grain is either pyrite (hardness 6–6.5) or chalcopyrite (3.5–4). A point of hardness 5 cuts a lasting groove. Which identification fits?',
          'Chalcopyrite',
          'Pyrite',
          'Neither, because both are metallic',
          'The point is harder than chalcopyrite but softer than pyrite.',
          'Metallic luster describes reflection, not resistance to scratching.'),
      ExamProblem(
          'A recycler needs a source of copper. Which pure mineral contains it according to its formula: FeS₂, Cu₂O or SiO₂?',
          'Cu₂O',
          'FeS₂',
          'SiO₂',
          'Cu is copper. Each formula unit of copper oxide here contains two copper atoms.',
          'A metallic appearance or an oxygen atom does not establish copper content.'),
    ],
  ),
  'earth1.materials.rocks': ScienceExtension(
    'Infer the dominant local rock type from representative field evidence',
    'Why a river pebble can mislead',
    'In a simulated Luzon survey, students record bedrock at 20 evenly spaced, exposed sites. Twelve show interlocking crystals in cooled lava, five have cemented sand and three have recrystallized bands from deformation. Igneous rock accounts for 12/20 = 60% of sites. Loose limestone pebbles in the channel could have come from upstream, so counting pebbles instead would answer a different question.',
    [
      ('Igneous bedrock', '12 of 20 sites'),
      ('Sedimentary / metamorphic', '5 / 3 sites')
    ],
    [
      ExamProblem(
          'At 16 model outcrops, nine contain cemented shell fragments, four show cooled lava and three show slate. Which rock class occurs at most sites?',
          'Sedimentary',
          'Igneous',
          'Metamorphic',
          'Cemented shells make a sedimentary rock. Nine of sixteen is more than half.',
          'Shell material can form rock by accumulation and cementation without melting.'),
      ExamProblem(
          'Only resistant lava forms cliffs along a route; softer beds lie under soil. Why might cliff counts overestimate lava coverage?',
          'Resistant rock is more likely to be exposed',
          'Buried sediment changes into lava under soil',
          'The number of cliffs gives the exact area of each unit',
          'A cliff-only sample favors rocks that survive erosion as steep faces.',
          'Visible exposure is not a random sample of all underlying bedrock.'),
    ],
    prerequisite: 'earth1.materials.minerals',
  ),
  'earth1.resources.ores': ScienceExtension(
    'Evaluate safeguards for streams downstream of mineral extraction',
    'Clearer water, unchanged sediment load?',
    'In a model nickel district, a stream above a work site carries 10 mg of suspended sediment per liter at 200 L/s. Below the site it carries only 8 mg/L but flows at 400 L/s. Multiply concentration by flow: transport rises from 2,000 to 3,200 mg/s. Check tributaries and pre-mining measurements before assigning the increase to the mine. Stabilizing bare soil limits material entering runoff.',
    [('Upstream load', '2.0 g/s'), ('Downstream load', '3.2 g/s')],
    [
      ExamProblem(
          'A model settling pond releases water at 50 L/s with 12 mg/L suspended solids. What mass leaves per second?',
          '600 mg',
          '62 mg',
          '0.24 mg',
          'Multiply 12 mg/L by 50 L/s. The liter units cancel, leaving 600 mg/s.',
          'Dividing by the discharge does not convert a concentration to a mass flow.'),
      ExamProblem(
          'A muddy tributary joins a river between a mine and a downstream gauge. What additional measurement best isolates the tributary contribution?',
          'Its simultaneous sediment concentration and flow',
          'The color of ore stored at the mine',
          'Only the tributary width in dry weather',
          'The tributary adds its own mass per second. Measure both factors under matching conditions before comparing loads.',
          'Not all sediment measured below a mine necessarily came from that mine.'),
    ],
    prerequisite: 'earth1.materials.rocks',
  ),
  'earth1.resources.energy': ScienceExtension(
    'Compare electricity mixes and quantify a conservation proposal',
    'A school cuts its evening demand',
    'Use generation in MWh, not installed MW, when reading Philippine Department of Energy tables. In this fictional island grid, coal supplies 60 MWh, geothermal 25 and solar 15 each day. Renewables supply 40 of 100 MWh. If efficiency saves 10 MWh at night and only coal output falls, the share becomes 40/90 ≈ 44%. Less fuel is burned even though no new renewable plant opened.',
    [('Model baseline', '40% renewable'), ('After savings', '44.4% renewable')],
    [
      ExamProblem(
          'A model grid delivers 45 MWh from gas, 20 from wind and 10 from hydro. What fraction of the total comes from renewables?',
          '40%',
          '30%',
          '60%',
          'Wind and hydro supply 30 MWh. Divide by the full 75 MWh to get 0.40.',
          'A quantity in MWh is not a percentage unless the total happens to be 100 MWh.'),
      ExamProblem(
          'A school replaces 50 lamps rated 40 W with equally bright 16 W lamps used 5 hours daily. How much electricity does it save each day?',
          '6 kWh',
          '1.2 kWh',
          '10 kWh',
          'The power reduction is 50 × 24 W = 1.2 kW. Multiply by 5 hours to find 6 kWh.',
          'The old lamps used 10 kWh; the replacement lamps still use 4 kWh.'),
    ],
  ),
  'earth1.resources.soils': ScienceExtension(
    'Diagnose how land use changes infiltration in local soil',
    'Foot traffic on a school garden plot',
    'On a simulated Philippine school farm, equal rings on the same soil receive 30 mm of water. After ten minutes 18 mm remains on a path but only 6 mm on a protected bed. With evaporation and leakage negligible, 12 mm entered the path soil and 24 mm entered the bed. Compaction can squeeze large pores shut. Keep traffic on marked paths and repeat at matched initial moisture.',
    [('Path infiltration', '1.2 mm/min'), ('Bed infiltration', '2.4 mm/min')],
    [
      ExamProblem(
          'A sealed-edge ring starts with 25 mm of water. After 5 minutes 10 mm remains. Ignoring evaporation, what was the mean infiltration rate?',
          '3 mm/min',
          '2 mm/min',
          '5 mm/min',
          'The water depth fell by 15 mm in 5 minutes, so the rate was 15/5.',
          'Use the depth that entered the soil, not the depth left in the ring.'),
      ExamProblem(
          'Two plots have identical sand, silt and clay percentages. After machinery passes, one admits less water. Which test most directly checks compaction?',
          'Compare dry soil mass in equal intact core volumes',
          'Compare the color of leaves above each plot',
          'Count cloud cover on the sampling day',
          'Squeezing pores reduces volume per unit mass, so dry bulk density should rise.',
          'Identical particle sizes do not imply identical pore spaces.'),
    ],
  ),
  'earth1.resources.water': ScienceExtension(
    'Model groundwater storage, stream support and subsidence risk',
    'A well field and a shrinking spring',
    'In a fictional coastal aquifer, monthly recharge is 90,000 m³. Wells remove 75,000 m³ and springs feed a stream with 25,000 m³. With no other flows, storage drops by 10,000 m³. Sustained head decline can reduce spring flow and compact compressible sediments as grains carry more load. Compare well levels with repeated elevation surveys; a single low well reading cannot establish land subsidence.',
    [('Monthly inflow', '90,000 m³'), ('Monthly outflow', '100,000 m³')],
    [
      ExamProblem(
          'An aquifer gains 80,000 m³ per month. To maintain 30,000 m³ of spring flow with no net storage change or other flows, what pumping volume balances the budget?',
          '50,000 m³ per month',
          '80,000 m³ per month',
          '110,000 m³ per month',
          'Recharge must cover both the spring and pumping. Subtract 30,000 from 80,000.',
          'Using all recharge for pumping leaves no allowance for the stream.'),
      ExamProblem(
          'A model town suspects groundwater withdrawal is lowering land. Which paired time series best tests this against a nearby unpumped comparison area?',
          'Well pressure and land elevation relative to a stable reference',
          'Cloud height and daily air temperature',
          'Water taste and well diameter',
          'A pressure decline alongside greater settling than in the comparison area supports compaction. Other causes still need checking.',
          'A falling water level alone is not a measurement of ground motion.'),
    ],
    prerequisite: 'earth1.resources.soils',
  ),
  'earth2.plates.spreading': ScienceExtension(
    'Test a plate reconstruction with independent magnetic and fossil evidence',
    'A missing stripe in the Atlantic',
    'Matching fossils on South America and Africa suggest a former connection. Magnetic stripes on the South American and African plates test how the South Atlantic later widened. On a model profile, the 2 and 5 million year reversal marks lie 30 and 90 km east of the ridge. The crust between them formed over 3 million years, giving 60/3 = 20 mm/yr on this flank. A constant rate in that interval predicts a 4 million year mark at 70 km.',
    [
      ('Model age interval', '5 − 2 = 3 million years'),
      ('Predicted position', '30 + 2 × 20 = 70 km')
    ],
    [
      ExamProblem(
          'On one flank, 3 and 7 million year marks lie 45 and 125 km from a ridge. What was the average flank speed between reversals? One km per million years equals one mm/yr.',
          '20 mm/yr',
          '40 mm/yr',
          '15 mm/yr',
          'The intervening 80 km formed over 4 million years. Divide 80 by 4.',
          'The distance to the first marker reflects a different, more recent interval.'),
      ExamProblem(
          'Two continents have matching coastal shapes. Which finding independently tests whether they shared a land connection rather than merely similar outlines?',
          'Matching fossils of a short-lived land species unable to cross oceans in beds of the same age',
          'A closer fit after stretching one map',
          'The same ocean tides today',
          'Age and dispersal constraints make a shared habitat plausible independently of map shape.',
          'Changing the map to fit the prediction supplies no new evidence.'),
    ],
  ),
  'earth2.plates.strain': ScienceExtension(
    'Use a deformation model to explain earthquakes on locked faults',
    'A sliding block that sticks',
    'Pull a model block across a rough surface through a spring. During four steps the handle advances 2 mm each time, but the block sticks. The spring stretches 8 mm, storing elastic energy. At fixed handle position the block then slips 6 mm, leaving 2 mm of stretch. In rock, steady plate motion can build elastic strain around a locked fault; sudden slip releases some energy as seismic waves.',
    [
      ('Before slip', '4 × 2 = 8 mm stretch'),
      ('After slip', '8 − 6 = 2 mm stretch')
    ],
    [
      ExamProblem(
          'In a fault model a spring stretches 12 mm. With the handle fixed, the block slips 9 mm toward it. What stretch remains?',
          '3 mm',
          '9 mm',
          '21 mm',
          'The slipping block shortens the spring by 9 mm. Its remaining extension is 12 − 9.',
          'Slip distance measures motion, not the strain left behind.'),
      ExamProblem(
          'Across a locked segment of the Philippine Fault, distant markers move steadily but markers at the fault show little immediate slip. Which interpretation fits elastic rebound?',
          'Rock around the segment may be storing strain',
          'Plate motion has ceased everywhere',
          'The next rupture date is known exactly',
          'A locked patch can resist sliding while surrounding rock deforms.',
          'An absence of visible slip does not establish an absence of stress.'),
    ],
    prerequisite: 'earth2.plates.spreading',
  ),
  'earth1.tectonics.plates': ScienceExtension(
    'Resolve oblique plate movement into shortening and sideways motion',
    'Two directions on one map',
    'In a model of a north–south trench, the eastern plate moves 12 mm west and 5 mm north each year relative to the western plate. The westward component closes the gap; the northward component runs along the trench. A right triangle gives a total speed of √(12² + 5²) = 13 mm/yr. Only 12 mm/yr contributes to convergence across this boundary.',
    [
      ('Across the trench', '12 mm/yr toward it'),
      ('Along the trench', '5 mm/yr north')
    ],
    [
      ExamProblem(
          'At a north–south boundary, the east block moves 8 mm west and 6 mm south each year relative to the west block. How much does the east–west gap shrink in 5 years?',
          '40 mm',
          '50 mm',
          '30 mm',
          'The westward component is 8 mm/yr. Multiply by 5 years.',
          'The full speed of 10 mm/yr includes motion parallel to the boundary.'),
      ExamProblem(
          'An east–west ridge separates two blocks. Relative to the southern block the northern one moves 3 cm north and 4 cm east each year. What kind of motion occurs?',
          'Opening with sideways shear',
          'Closing with sideways shear',
          'Pure sideways shear',
          'Northward motion takes the northern block away from the ridge. Eastward motion is parallel to it.',
          'The larger component does not erase the smaller component.'),
    ],
    prerequisite: 'earth2.plates.strain',
  ),
  'earth1.tectonics.slab': ScienceExtension(
    'Infer the positions of a Philippine trench, descending plate and volcanic arc',
    'Where could a volcanic belt lie?',
    'At the Manila Trench, oceanic lithosphere descends east beneath Luzon. In a simplified section the slab top is 20 km deep at the trench and deepens by 40 km every 60 km east. A model marks 100 km slab depth as a reference for the volcanic arc. Reaching that depth takes two steps, or 120 km east. Real magma paths and slab geometry vary; this is not a volcano location forecast.',
    [
      ('Required depth increase', '100 − 20 = 80 km'),
      ('Model eastward run', '2 × 60 = 120 km')
    ],
    [
      ExamProblem(
          'A model slab dips west from a trench. It is 10 km deep there and gains 30 km depth per 50 km westward. Where does it reach 100 km depth?',
          '150 km west',
          '150 km east',
          '90 km west',
          'An extra 90 km of depth takes three steps of 50 km toward the west.',
          'The vertical depth increase and horizontal map distance are not interchangeable.'),
      ExamProblem(
          'A west-dipping slab crosses beneath a model island. Which rock volume is in the best position for melting triggered by water released from the slab?',
          'Hot mantle above the slab west of the trench',
          'Incoming ocean crust far east of the trench',
          'Cold sediment at the seafloor trench axis',
          'The slab deepens westward, so the overlying hot mantle wedge lies on that side.',
          'Magma need not come from wholesale melting of the descending plate.'),
    ],
    prerequisite: 'earth1.tectonics.plates',
  ),
  'earth1.tectonics.waves': ScienceExtension(
    'Distinguish body waves from waves traveling along the surface',
    'A late train of long waves',
    'A model shallow earthquake sends a P wave through rock at 6 km/s and a Rayleigh wave along the surface at 3 km/s. For paths of 180 km each, arrival times are 30 s and 60 s after rupture. Rayleigh waves roll the ground in a vertical plane; Love waves shear it horizontally across their travel direction. Surface waves can produce large, prolonged motion even after the first body waves arrive.',
    [
      ('Model P arrival', '180 ÷ 6 = 30 s'),
      ('Rayleigh arrival', '180 ÷ 3 = 60 s')
    ],
    [
      ExamProblem(
          'A model surface wave travels 240 km at 3 km/s. A P wave arrives 40 s after the same rupture. How much later does the surface wave arrive?',
          '40 s',
          '80 s',
          '120 s',
          'The surface trip lasts 240/3 = 80 s. Subtract the first arrival at 40 s.',
          'Total travel time is not the interval between arrivals.'),
      ExamProblem(
          'A surface wave travels east. A sensor traces loops in the east–vertical plane. Which wave fits: rolling Rayleigh, horizontally transverse Love or purely longitudinal P?',
          'Rayleigh',
          'Love',
          'P',
          'Rayleigh motion includes both vertical and along-path components, producing loops.',
          'A Love wave traveling east would move the ground horizontally north and south.'),
    ],
    prerequisite: 'earth1.systems.interior',
  ),
  'earth1.tectonics.shaking': ScienceExtension(
    'Evaluate seismic retrofits while accounting for exposure and shaking',
    'Two school building records',
    'A fictional district compares similar buildings exposed to the same reported shaking intensity. Of 80 retrofitted buildings, 8 suffered major damage. Of 30 without retrofits, 6 did. The larger damage count hides a lower rate: 10% versus 20%. Retrofitting can strengthen weak connections, but compare age, design and site conditions before attributing the entire difference to the work.',
    [
      ('Retrofitted', '8/80 = 10% damaged'),
      ('Not retrofitted', '6/30 = 20% damaged')
    ],
    [
      ExamProblem(
          'In a model earthquake survey, 9 of 60 buildings in group A and 8 of 40 in B have severe damage. Which has the lower damage fraction?',
          'A, at 15%',
          'B, at 8%',
          'B, at 20%',
          'Divide damage counts by totals: 9/60 = 15% and 8/40 = 20%.',
          'B has fewer damaged buildings but a larger fraction damaged.'),
      ExamProblem(
          'All strengthened schools sit on rock, while all unstrengthened ones sit on soft sediment. Why compare like sites before estimating retrofit benefits?',
          'Ground conditions can alter local shaking',
          'Retrofitting lowers the earthquake magnitude',
          'Soft ground changes the earthquake origin time',
          'Different soils can amplify different frequencies. Matching sites helps separate shaking effects from construction effects.',
          'A retrofit changes structural vulnerability, not the rupture itself.'),
    ],
    prerequisite: 'earth1.tectonics.waves',
  ),
  'earth2.plates.volcanism': ScienceExtension(
    'Relate gas expansion and escape to eruption style',
    'Bubbles in a rising melt',
    'In a simplified model, a trapped bubble occupies 2 cm³ at 6 units of pressure. At constant temperature and fixed gas amount, pressure times volume stays constant. At 2 pressure units it expands to 12/2 = 6 cm³. Real magma may release additional gas as pressure falls. If bubbles cannot escape a viscous melt, expansion can break it into fragments; connected pores may let gas vent instead.',
    [
      ('Initial pressure × volume', '6 × 2 = 12'),
      ('Final volume', '12 ÷ 2 = 6 cm³')
    ],
    [
      ExamProblem(
          'A model bubble has volume 3 cm³ at pressure 8 units. If pressure falls to 2 units with pressure × volume constant, what is its new volume?',
          '12 cm³',
          '0.75 cm³',
          '6 cm³',
          'The initial product is 24. Divide by the final pressure of 2 to find 12 cm³.',
          'Lower pressure allows expansion rather than squeezing a fixed gas amount smaller.'),
      ExamProblem(
          'Two model magmas start with equal gas content and rise equally fast. One develops connected escape channels while the other traps bubbles. Which is more prone to gas-driven fragmentation, all else equal?',
          'The melt trapping bubbles',
          'The melt venting gas freely',
          'Both must fragment equally',
          'Retained gas can expand against the surrounding melt until it breaks apart.',
          'Initial gas content alone cannot tell how much gas remains confined.'),
    ],
    prerequisite: 'earth1.tectonics.slab',
  ),
  'earth2.surface.weathering': ScienceExtension(
    'Use slope measurements to assess landslide susceptibility and drainage',
    'A rain-soaked road cut',
    'A simulated upland road cut has 80 kPa of stress pressing across a weak layer. Water in the pores supports 20 kPa, leaving 60 kPa pressing grains together. After rain, pore pressure rises to 50 kPa. Effective stress falls to 30 kPa, halving the frictional resistance if friction properties stay fixed. Engineers assess drainage, geometry and weak layers together; this calculation alone cannot declare a slope safe.',
    [('Before rain', '80 − 20 = 60 kPa'), ('After rain', '80 − 50 = 30 kPa')],
    [
      ExamProblem(
          'A modeled slope has total normal stress 110 kPa and pore pressure 45 kPa. What effective normal stress holds the grains together?',
          '65 kPa',
          '155 kPa',
          '45 kPa',
          'Subtract the fluid contribution: 110 − 45 = 65 kPa.',
          'Pore pressure carries part of the applied load instead of adding to grain contact.'),
      ExamProblem(
          'At unchanged slope geometry and total stress, which monitoring result would support a claim that engineered drainage improved frictional resistance?',
          'Lower pore pressure during comparable storms',
          'Higher pore pressure during comparable storms',
          'A new paint color on the retaining wall',
          'Lower pore pressure raises effective contact stress and therefore frictional resistance under the model.',
          'Installing a structure does not establish its performance without relevant measurements.'),
    ],
    prerequisite: 'earth1.resources.soils',
  ),
  'earth2.surface.landforms': ScienceExtension(
    'Use sediment budgets to compare coastal protection options',
    'The beach beyond a new barrier',
    'In a model Philippine bay, waves drive sand eastward. A beach gains 900 m³ each year from the west and loses 800 m³ to the east. A new groyne traps 400 m³ before it reaches the beach. With losses initially unchanged, the beach shifts from gaining 100 to losing 300 m³ per year. Compare both sides of a structure; a wider beach on one side may come at the expense of the other.',
    [
      ('Before construction', '+100 m³/yr'),
      ('Downstream of barrier', '−300 m³/yr')
    ],
    [
      ExamProblem(
          'A model beach receives 700 m³ of sand each year and loses 850 m³. With no other changes, what is the net change over 4 years?',
          'Loss of 600 m³',
          'Gain of 600 m³',
          'Loss of 150 m³',
          'The yearly balance is 700 − 850 = −150 m³. Multiply by four.',
          'A one-year deficit must be accumulated over the stated interval.'),
      ExamProblem(
          'After a dam traps most river sediment, waves still remove sand at the old rate from a previously balanced delta. What change is expected initially?',
          'Net retreat as removal exceeds supply',
          'Faster advance because the water is clearer',
          'No change unless wave direction reverses',
          'Reduced delivery leaves a sediment deficit even when wave activity remains unchanged.',
          'A change upstream can reshape a coast without any change in waves.'),
    ],
    prerequisite: 'earth2.surface.weathering',
  ),
  'earth2.time.dating': ScienceExtension(
    'Reconstruct island uplift from dated shorelines and former sea levels',
    'A reef stranded above the sea',
    'Uplift, volcanism and erosion have shaped different parts of the Philippine archipelago. In a simulated terrace survey, coral that grew at sea level 100,000 years ago now sits 18 m above the sea. Former sea level was 3 m above today’s in the same reference frame. Subtract 3 m: net land rise was 15 m. Convert to 15,000 mm and divide by age for 0.15 mm/yr. The motion may have occurred in jumps.',
    [
      ('Corrected rise', '18 − 3 = 15 m'),
      ('Mean rate', '15,000 ÷ 100,000 = 0.15 mm/yr')
    ],
    [
      ExamProblem(
          'A model ancient shoreline now lies 12 m above present sea level. At formation sea level stood 4 m below present. How much did the land rise?',
          '16 m',
          '8 m',
          '12 m',
          'The starting elevation was −4 m. The final minus initial elevation is 12 − (−4) = 16 m.',
          'A lower ancient sea level increases the inferred rise, not decreases it.'),
      ExamProblem(
          'A dated terrace records 20 m of net uplift over 50,000 years. What does the resulting 0.4 mm/yr average tell us about earthquake timing?',
          'It cannot distinguish steady uplift from episodic jumps',
          'It proves an earthquake every year',
          'It proves no earthquakes occurred',
          'The elevation and age supply two endpoints, not a sequence of intermediate motions.',
          'An average rate is not a recurrence interval.'),
    ],
    prerequisite: 'earth2.surface.landforms',
  ),
  'earth2.time.life': ScienceExtension(
    'Trace carbon and oxygen through photosynthesis, decay and burial',
    'Why oxygen did not accumulate immediately',
    'Early photosynthetic microbes released oxygen, but reactions with reduced iron and other materials consumed it. In a simplified annual carbon budget, photosynthesis fixes 100 mol of carbon and releases 100 mol of oxygen. Respiration returns 90 mol of carbon to CO₂ and consumes 90 mol of oxygen. If the remaining organic carbon is buried and minerals consume 7 mol of oxygen, only 3 mol of oxygen accumulate. Sunlight supplies energy; atoms cycle between reservoirs.',
    [
      ('After respiration', '100 − 90 = 10 mol O₂'),
      ('After mineral reactions', '10 − 7 = 3 mol O₂')
    ],
    [
      ExamProblem(
          'A model microbial mat releases 70 mol O₂. Respiration uses 55 mol and mineral oxidation uses 12 mol. What net amount remains?',
          '3 mol',
          '15 mol',
          '27 mol',
          'Both sinks draw on the oxygen supplied: 70 − 55 − 12 = 3 mol.',
          'Ignoring chemical reactions overestimates the oxygen available to accumulate.'),
      ExamProblem(
          'Two model basins fix equal amounts of carbon by oxygenic photosynthesis. In one, more organic carbon is buried instead of aerobically decomposed. With other sinks equal, which retains more oxygen?',
          'The basin with greater burial',
          'The basin with greater aerobic decay',
          'Both must retain equal oxygen',
          'Burial limits the organic matter available for oxygen-consuming decomposition.',
          'Equal gross oxygen production does not require equal net oxygen accumulation.'),
    ],
    prerequisite: 'earth1.systems.interior',
  ),
  'earth3.ocean.enso': ScienceExtension(
    'Separate ocean height change from land motion at a Philippine coast',
    'Why a gauge and a satellite disagree',
    'Satellite altimetry measures sea surface height against a reference surface. A tide gauge measures water relative to nearby land. In a simulated coastal record spanning several ENSO cycles, the sea rises 3 mm/yr while land sinks 4 mm/yr. Relative rise is 3 − (−4) = 7 mm/yr, or 140 mm in 20 years. That higher starting level can make the same storm surge reach farther inland. Short records can be distorted by ENSO.',
    [('Model ocean trend', '+3 mm/yr'), ('Model gauge trend', '+7 mm/yr')],
    [
      ExamProblem(
          'A satellite record in a model bay shows the sea rising 5 mm/yr. The shore rises 2 mm/yr in the same frame. What rise would a gauge fixed to the shore record?',
          '3 mm/yr',
          '7 mm/yr',
          '5 mm/yr',
          'Subtract land motion from ocean motion: 5 − 2 = 3 mm/yr.',
          'Uplift offsets some relative sea rise; it does not add to it.'),
      ExamProblem(
          'An island gauge shows a sharp sea level drop in one El Niño year. Which comparison best tests whether a longer rising trend persists?',
          'Compare decades of gauge and satellite records, checking land motion',
          'Use only that year’s lowest tide',
          'Treat the one-year drop as the permanent rate',
          'Multiple ENSO cycles help distinguish temporary redistribution of water from a sustained trend.',
          'A short reversal can occur within a long-term increase.'),
    ],
    prerequisite: 'earth1.resources.water',
  ),
  'earth3.air.layers': ScienceExtension(
    'Interpret atmospheric carbon dioxide measurements and heat transfer',
    'A satellite sees a column, not a classroom',
    'Satellites can infer the average CO₂ fraction through a column of dry air from absorbed wavelengths. In a simplified two-layer column, 80% of dry air molecules occupy a lower layer at 425 parts per million (ppm) and 20% an upper layer at 415 ppm. Weight by air amount: 0.8 × 425 + 0.2 × 415 = 423 ppm. More CO₂ absorbs and emits more infrared radiation in key bands, initially reducing heat loss to space at fixed temperature.',
    [('Lower contribution', '340 ppm'), ('Upper contribution', '83 ppm')],
    [
      ExamProblem(
          'A model air column has 75% of its dry air molecules in a layer at 420 ppm CO₂ and 25% at 400 ppm. What is its column average?',
          '415 ppm',
          '410 ppm',
          '405 ppm',
          'Multiply each fraction by its concentration and sum: 315 + 100 = 415 ppm.',
          'A simple midpoint assumes equal numbers of air molecules in both layers.'),
      ExamProblem(
          'A satellite reports a regional column average of 420 ppm CO₂ while a roadside sensor reads 470 ppm at the same time. Must either instrument be faulty?',
          'No, a shallow local plume can have a higher concentration',
          'Yes, every altitude must equal the column average',
          'Yes, CO₂ occurs only at ground level',
          'The surface sensor samples a small air volume that can be affected by nearby exhaust. The satellite averages a much larger column.',
          'An average does not specify every local measurement.'),
      ExamProblem(
          'A balloon records −42 °C at 9 km, −56 °C at 12 km and −48 °C at 20 km. Pressure falls throughout. Which observation best supports a transition into the stratosphere?',
          'Warming with height above the cold region',
          'Falling pressure alone',
          'Cooling from 9 to 12 km alone',
          'From 9 to 12 km temperature falls by 14 °C. From 12 to 20 km it rises by 8 °C. That reversal is consistent with a tropopause near the cold region and UV absorption by ozone higher up.',
          'Three readings suggest a transition but cannot pin down its exact height.',
          feedback: (
            'Pressure generally falls in both layers.',
            'Cooling alone fits a tropospheric profile, not the reversal above it.'
          )),
      ExamProblem(
          'In a simplified atmosphere, pressure halves for every 5.5 km climbed. A station reads 800 hPa. What pressure does the model predict 11 km above the station?',
          '200 hPa',
          '400 hPa',
          '0 hPa',
          'Divide 11 km by 5.5 km to count two intervals. The first halves 800 to 400 hPa. The second halves the remaining 400 to 200 hPa. Actual profiles also depend on temperature.',
          'Equal altitude steps remove equal fractions in this model, not equal pressure amounts.',
          feedback: (
            '400 hPa is the intermediate value after 5.5 km.',
            'The second decrease is 200 hPa, not another 400 hPa.'
          )),
    ],
    prerequisite: 'earth1.systems.interior',
  ),
  'earth3.air.winds': ScienceExtension(
    'Assess wind generation using seasonal output and demand',
    'Is a windy ridge enough?',
    'Seasonal pressure patterns change the winds that reach a ridge. In a fictional island study, a 2 MW turbine averages 40% of its rating for 12 hours and 10% for 12 hours. Output totals 9.6 + 2.4 = 12 MWh. A steady 0.5 MW load also needs 12 MWh, yet the weaker half-day lacks 3.6 MWh. Compare local wind records with turbine performance and storage losses before proposing a project.',
    [
      ('Windy half-day', '9.6 MWh; load 6 MWh'),
      ('Calm half-day', '2.4 MWh; load 6 MWh')
    ],
    [
      ExamProblem(
          'A 3 MW model turbine averages 20% of its rating over 10 hours. A clinic network requires 8 MWh during that interval. What energy shortfall remains?',
          '2 MWh',
          '6 MWh',
          '22 MWh',
          'The turbine supplies 3 × 0.20 × 10 = 6 MWh. Demand exceeds this by 2 MWh.',
          'Energy produced and demand left unmet are different quantities.'),
      ExamProblem(
          'A windy period offers 5 MWh of surplus. A battery returns 80% of what enters. Can it cover a later 4.5 MWh deficit?',
          'No, 0.5 MWh is still needed',
          'Yes, with 0.5 MWh to spare',
          'No, 1.0 MWh is still needed',
          'The battery returns 0.8 × 5 = 4 MWh. Subtract from 4.5 MWh.',
          'The full 1 MWh lost in storage is not the same as the remaining shortage.'),
      ExamProblem(
          'On a weather map, pressure falls 6 hPa in 150 km near Cebu and 10 hPa in 500 km offshore. At equal air density, where is pressure-gradient acceleration larger?',
          'Near Cebu, by a factor of two',
          'Offshore, because the total change is larger',
          'Equal in both places',
          'Compare the same distance. Near Cebu, 6 / 150 × 100 = 4 hPa per 100 km. Offshore, 10 / 500 × 100 = 2. The ratio is 4 / 2 = 2.',
          'This compares acceleration from pressure alone, not actual wind speed.',
          feedback: (
            'Divide by distance before comparing the pressure changes.',
            'The two gradients differ even though both point toward lower pressure.'
          )),
      ExamProblem(
          'On two maps the pressure change is 8 hPa. The distance shrinks from 400 km to 200 km while air density doubles. If pressure-gradient acceleration equals gradient magnitude divided by density, how does its magnitude change?',
          'It stays the same',
          'It doubles',
          'It quadruples',
          'First compare gradients: 8/400 = 0.02 and 8/200 = 0.04 hPa per km. The gradient doubles. Dividing by twice the density cancels that factor: the ratio is 2/2 = 1.',
          'This isolates one acceleration, not the resulting wind speed.',
          feedback: (
            'Doubling the gradient doubles acceleration only at fixed density.',
            'Density divides the gradient; it does not multiply it.'
          )),
    ],
    prerequisite: 'earth1.resources.energy',
  ),
  'earth3.weather.philippines': ScienceExtension(
    'Link monsoon rainfall, catchment area and dry-season water supplies',
    'Rain on two sides of a ridge',
    'During a model Habagat month, a western school gets 200 mm of rain while a sheltered eastern school gets 80 mm. Each has a 100 m² roof. One millimeter on one square meter gives one liter. At 75% collection efficiency, the roofs supply 15,000 L and 6,000 L before storage limits. The same design may need different backup supplies. Rain collection alone does not establish drinking-water safety.',
    [
      ('Western school', '200 × 100 × 0.75 L'),
      ('Eastern school', '80 × 100 × 0.75 L')
    ],
    [
      ExamProblem(
          'A school receives 60 mm of rain on a 50 m² roof and collects 80% of runoff. Assume 1 mm on 1 m² gives 1 L. How much is captured before tank limits?',
          '2,400 L',
          '3,000 L',
          '600 L',
          'Gross rainfall supplies 60 × 50 = 3,000 L. Multiply by 0.8 for the collected volume.',
          'The remaining 600 L is the loss, not the usable collection.'),
      ExamProblem(
          'Two towns collect equal annual rainfall on identical roofs. One receives nearly all rain in two months. With steady daily demand, which needs more storage to bridge its rainless season?',
          'The town with concentrated rainfall',
          'The town with evenly spread rain',
          'Both must need identical storage',
          'A longer gap between refills requires a larger reserve for the same demand.',
          'Annual totals hide the timing of water availability.'),
      ExamProblem(
          'In a fictional station record, July rainfall totals 360 mm against a July normal of 300 mm. August totals 280 mm against an August normal of 200 mm. Which month is wetter relative to its own normal?',
          'August, 40% above normal',
          'July, 20% above normal',
          'July, 60% above normal',
          'July is 60 / 300 = 20% above normal. August is 80 / 200 = 40% above normal. August has the larger relative anomaly despite its lower rainfall total.',
          'Use the normal for the matching month and location.'),
    ],
    investigation: (
      question:
          'Which station had the larger percentage increase over its July normal during Habagat?',
      steps: [
        'Use fictional July data from two Philippine stations. The west station records 450 mm against its 30-year July average of 375 mm. The east records 180 mm against 120 mm.',
        'Subtract each local average. West is 75 mm above normal; east is 60 mm above normal. West has the larger absolute departure.',
        'Divide each departure by its own average. West is 75 / 375 = 20% above normal; east is 60 / 120 = 50% above. East has the larger relative departure.'
      ],
      caution:
          'A percentage departure does not tell you how rare the event was. That requires the spread of historical values.'
    ),
    prerequisite: 'earth3.air.winds',
  ),
  'earth3.climate.evidence': ScienceExtension(
    'Calculate a school footprint and distinguish mitigation from adaptation',
    'A climate action plan for a hot school',
    'The Philippines’ 2021 Paris Agreement pledge (NDC) targeted a 75% reduction and avoidance of projected 2020–2030 emissions against business as usual, mostly conditional on support. RA 9729 calls for local climate action plans. A fictional school saves 400 kWh monthly. At a model factor of 0.6 kg CO₂e/kWh it avoids 400 × 12 × 0.6 = 2,880 kg CO₂e annually. This is mitigation; shading waiting areas helps students adapt to heat.',
    [('Annual savings', '4,800 kWh'), ('Avoided emissions', '2.88 t CO₂e/yr')],
    [
      ExamProblem(
          'A model school uses 1,500 kWh monthly. At 0.4 kg CO₂e/kWh, what annual emissions come from this electricity alone?',
          '7.2 tonnes CO₂e',
          '0.6 tonnes CO₂e',
          '720 tonnes CO₂e',
          'Monthly emissions are 600 kg. Multiply by 12 and divide by 1,000 kg per tonne.',
          'A monthly electricity estimate is neither an annual total nor the entire school footprint.'),
      ExamProblem(
          'An LGU wants both mitigation and adaptation in its local climate plan. Which pair directly addresses both?',
          'Replace diesel generation with solar and restore coastal mangroves to buffer waves',
          'Issue heat alerts and open cooling shelters only',
          'Improve motor efficiency and cut fuel waste only',
          'Replacing diesel reduces emissions. A suitable mangrove belt can lessen wave exposure as coastal conditions change.',
          'Two useful measures can still target the same goal; check the mechanism of each.'),
    ],
    prerequisite: 'earth3.air.layers',
  ),
  'earth3.risk.drrm': ScienceExtension(
    'Use historical records to evaluate local preparedness under RA 10121',
    'Did the warning reach more households?',
    'Under the Philippine DRRM Act (RA 10121), local DRRM councils approve and monitor local plans; local DRRM offices operate warning systems. In two fictional flood drills, 90 of 150 exposed households then 144 of 180 received alerts. Reach improved from 60% to 80%, but 36 homes still missed the second alert. Map those gaps, add accessible backup channels and retest. Receipt alone does not show everyone can evacuate.',
    [
      ('First drill', '60% reached'),
      ('Second drill', '80% reached; 36 missed')
    ],
    [
      ExamProblem(
          'In two model drills, alerts reach 120 of 200 exposed homes and then 180 of 240. How does coverage change?',
          'Up 15 percentage points',
          'Up 60 percentage points',
          'Up 25 percentage points',
          'Coverage rises from 60% to 75%. Subtract the two percentages for a 15-point increase.',
          'A 25% relative increase from 60% is not 25 percentage points.'),
      ExamProblem(
          'A flood drill confirms every household received a warning, but wheelchair users could not use the only route to the shelter. What improvement best addresses the observed gap?',
          'Provide an accessible route and test assisted transport with residents',
          'Send the same message more frequently',
          'Reduce the mapped flood zone on paper',
          'The barrier is mobility after receipt. A joint drill tests whether people can reach shelter.',
          'Message coverage does not measure the ability to act on a warning.'),
    ],
    prerequisite: 'earth3.weather.philippines',
  ),
  'earth4.solar.worlds': ScienceExtension(
    'Evaluate habitability using stellar energy, orbit and atmospheric evidence',
    'Two rocky planets, different suns',
    'Earth receives enough sunlight for liquid surface water under its present atmosphere. Compare a model rocky planet orbiting a star with one quarter of the Sun’s luminosity at half the Earth–Sun distance. Relative incoming energy per area equals relative luminosity divided by distance squared: 0.25/0.5² = 1. The planet receives Earth-like flux. Its air pressure, greenhouse warming and reflected fraction still determine whether surface water could persist.',
    [
      ('Model star', '0.25 solar luminosities'),
      ('Model planet', '0.5 AU; Earth-like flux')
    ],
    [
      ExamProblem(
          'A planet circles a star four times as luminous as the Sun at 2 AU. Using relative flux = stellar luminosity in solar units divided by distance in AU squared, what flux does it receive?',
          '1 times Earth’s flux',
          '2 times Earth’s flux',
          '4 times Earth’s flux',
          'Divide 4 by 2². The greater distance exactly offsets the greater luminosity.',
          'Radiation spreads over area, which increases with distance squared.'),
      ExamProblem(
          'An exoplanet receives Earth-like sunlight and shows water vapor in its spectrum. What additional evidence most directly tests whether liquid water could persist at its surface?',
          'Estimates of surface pressure and temperature',
          'The number of nearby constellations',
          'The color of its host galaxy alone',
          'Pressure and temperature constrain whether water can remain liquid rather than freeze or boil.',
          'Atmospheric vapor does not demonstrate oceans or life.'),
    ],
    prerequisite: 'earth1.origins.disk',
  ),
  'earth4.solar.geometry': ScienceExtension(
    'Apply Kepler’s laws to repeated planetary alignments',
    'When will the shadow return?',
    'A transit occurs when a planet crosses its star as seen by an observer. In a model light curve, dips on days 10, 74 and 138 give a period of 64 days. For a negligible-mass planet around a solar-mass star, Kepler’s third law gives P² = a³ with P in years and orbital semimajor axis a in AU. Here P ≈ 0.175 years, so a ≈ 0.31 AU. An inclined orbit can miss the stellar disk from our viewpoint.',
    [
      ('Spacing of dips', '74 − 10 = 64 days'),
      ('Orbital size', '∛(0.175²) ≈ 0.31 AU')
    ],
    [
      ExamProblem(
          'A model planet orbits a solar-mass star with semimajor axis 4 AU. Using P² = a³ for years and AU, what is the period?',
          '8 years',
          '16 years',
          '64 years',
          'The cube of 4 is 64. The period is the positive square root of 64.',
          'Kepler’s relation gives the square of the period, not the period itself.'),
      ExamProblem(
          'Two planets have equal periods around identical stars. One orbit is seen edge-on and one face-on. Why might only the edge-on planet cause periodic transits?',
          'Its path can cross the stellar disk in projection',
          'A face-on orbit has no gravity',
          'A face-on planet must have a longer period',
          'An edge-on line of sight allows a planet to pass between the star and observer.',
          'A nondetection by transit does not rule out a planet in a differently oriented orbit.'),
    ],
    prerequisite: 'earth4.solar.worlds',
  ),
  'earth4.tools.spectra': ScienceExtension(
    'Combine transit depth with stellar Doppler shifts to investigate exoplanets',
    'The star that rocks back and forth',
    'A simulated star dims by 1% every 12 days. For a dark planet crossing fully in front of a uniformly bright disk, the blocked fraction equals the square of the planet-to-star radius ratio. Thus √0.01 = 0.10. Absorption lines also alternate between red and blue shifts every orbit as the star moves around the shared center of mass. Matching periods support the companion interpretation; check for eclipsing stars too.',
    [
      ('Transit depth', '1% of stellar light'),
      ('Inferred radius', '10% of stellar radius')
    ],
    [
      ExamProblem(
          'A model planet blocks 0.25% of a uniformly bright stellar disk during full transit. If depth equals the squared radius ratio, what is its radius relative to the star?',
          '5%',
          '0.25%',
          '25%',
          'Convert 0.25% to 0.0025. Its square root is 0.05, or 5%.',
          'Transit depth compares areas, not diameters or radii directly.'),
      ExamProblem(
          'A model star’s lines shift alternately toward longer and shorter wavelengths every 20 days, but its brightness shows no dips. Which explanation is physically possible?',
          'An orbiting companion moves the star along our line of sight but misses the disk in projection',
          'Every orbit producing Doppler shifts must also transit',
          'A star moving only sideways produces the alternating radial signal',
          'An intermediate orbital inclination can give a radial velocity component without a transit.',
          'The alignment required for a transit is more restrictive than for a radial velocity signal.'),
    ],
    prerequisite: 'earth4.solar.geometry',
  ),
  'earth4.stars.hr': ScienceExtension(
    'Use a spectrum and luminosity together to locate a star on an H–R diagram',
    'Two red stars with different radii',
    'For a thermal spectrum plotted per unit wavelength, approximate temperature in kelvin by dividing 2,900,000 by the peak wavelength in nanometers. Two model stars peak near 830 nm, so both are about 3,500 K on the cool right of the H–R diagram. One emits 100 solar luminosities and the other 0.01. At equal temperature the radius ratio is √(100/0.01) = 100. Their colors alone would hide a giant and a dwarf.',
    [
      ('Cool luminous star', 'Upper right; giant region'),
      ('Cool faint star', 'Lower right; dwarf region')
    ],
    [
      ExamProblem(
          'A model stellar spectrum per unit wavelength peaks at 500 nm. Estimate its temperature using T in kelvin = 2,900,000 divided by peak wavelength in nm.',
          '5,800 K',
          '1,450 K',
          '58,000 K',
          'Divide 2,900,000 by 500 to get 5,800 K.',
          'The wavelength must be in the units specified by the numerical constant.'),
      ExamProblem(
          'Two stars have equal luminosity. One is twice as hot in kelvin. Given luminosity proportional to radius squared times temperature to the fourth power, how large is the hotter star?',
          'One quarter the cooler star’s radius',
          'One half the cooler star’s radius',
          'Four times the cooler star’s radius',
          'Doubling temperature multiplies the temperature term by 16. Radius squared must fall to 1/16, so radius falls to 1/4.',
          'Equal luminosity does not mean equal radii at unequal temperatures.'),
    ],
    prerequisite: 'earth4.tools.spectra',
  ),
  'earth4.cosmos.galaxies': ScienceExtension(
    'Distinguish expanding cosmological models using relic radiation and redshift',
    'Two models allow expansion',
    'Both classical steady-state cosmology and the hot Big Bang allow galaxy recession. A model line shifted from 500 to 600 nm gives redshift z = (600 − 500)/500 = 0.20. That alone cannot choose between them. The observed thermal microwave background at about 2.7 K favors a hot past. Its light traveled freely from about 380,000 years after the Big Bang. Tiny density differences grew under gravity; the first stars and galaxies developed hundreds of millions of years later.',
    [
      ('Model galaxy', 'z = 0.20'),
      ('Observed background', 'Nearly thermal; about 2.7 K')
    ],
    [
      ExamProblem(
          'In a model spectrum a line shifts from its laboratory wavelength of 400 nm to 460 nm. Using z = (observed − rest)/rest, what is the redshift?',
          '0.15',
          '0.60',
          '1.15',
          'The wavelength increase is 60 nm. Divide by 400 nm to get 0.15.',
          'The full wavelength ratio is 1 + z, not z.'),
      ExamProblem(
          'Two models both predict a galaxy redshift–distance trend. Only model H predicts relic thermal radiation from a dense early stage. Which finding favors H over the other model?',
          'A nearly uniform thermal microwave background with the predicted spectrum',
          'One more galaxy following the shared trend',
          'A nearby planet reflecting its star’s light',
          'The background tests a prediction not shared by the two models.',
          'Repeated confirmation of a common prediction alone cannot distinguish the alternatives.'),
    ],
    prerequisite: 'earth1.origins.disk',
  ),
  'earth4.space.gis': ScienceExtension(
    'Combine satellite change maps and hazard layers in a community resilience plan',
    'Where should a coastal shelter go?',
    'A Philippine planning team could compare PhilSA imagery with Copernicus radar and local field surveys. In a fictional bay, 18 of 60 mapped mangrove hectares changed to other cover between matched seasons: a 30% loss. Verify the change in the field. A proposed shelter lies outside mapped surge but its only access road crosses the zone. Compare an elevated inland route, solar backup and restoration of suitable shoreline habitat; mangroves can reduce waves but cannot guarantee protection.',
    [
      ('Model mangrove extent', '60 ha → 42 ha; no gains'),
      ('Access overlay', '1 of 1 routes crosses surge zone')
    ],
    [
      ExamProblem(
          'A model map shows 80 ha of mangroves in year one. Twelve hectares were cleared and 4 ha established elsewhere by year two. What was the net percentage decrease from the initial area?',
          '10%',
          '15%',
          '20%',
          'The net loss is 12 − 4 = 8 ha. Divide by the initial 80 ha to get 10%.',
          'Gross clearing ignores gains; adding both changes measures turnover, not net loss.'),
      ExamProblem(
          'A shelter and solar battery are outside mapped flooding, but both approach roads cross the same low bridge. What GIS check best tests whether access can survive loss of that bridge?',
          'Remove the bridge from the road network and map reachable routes from exposed homes',
          'Count rooftop solar panels',
          'Measure only the straight-line distance from homes to shelter',
          'Network analysis can reveal communities cut off when a shared crossing fails.',
          'Two named roads are not independent escape routes if both rely on one crossing.'),
    ],
    prerequisite: 'earth3.risk.drrm',
  ),
};
