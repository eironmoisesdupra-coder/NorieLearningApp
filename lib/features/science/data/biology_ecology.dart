part of 'biology.dart';

final _evolution = _topic(
    'bio4.evolution.frequencies',
    'Evolution, Drift, Gene Flow & Hardy–Weinberg',
    'An island population begins with only a few birds. A rare mainland allele happens to be common among the founders.',
    guess: _q(
        'Must the allele be advantageous?',
        'No, chance sampling can explain it',
        'Yes, always',
        'Only if dominant',
        'The founder effect is a form of genetic drift.'),
    goals: [
      'Distinguish selection, genetic drift and gene flow.',
      'Calculate expected genotype frequencies under Hardy–Weinberg assumptions.'
    ],
    concept: (
      'Populations change',
      'Evolution includes changes in allele frequencies across generations. Natural selection reflects differences in reproductive success associated with inherited traits. Genetic drift is random sampling, strongest in small populations. Gene flow moves alleles between populations when migrants reproduce. Mutation supplies new variants.'
    ),
    check: (
      'Does a visiting bird necessarily cause gene flow?',
      'No. Its alleles must enter the breeding population.'
    ),
    application: (
      'A comparison model',
      'A diploid individual has two copies of each autosomal gene, one from each parent. For example, 50 individuals contribute 100 copies. If there are only two versions (alleles), their frequencies p and q add to one.\n\nThe Hardy–Weinberg model assumes random mating in a very large population with no selection, mutation or migration. It predicts stable allele frequencies and genotype proportions: AA = p², Aa = 2pq and aa = q². A mismatch alone cannot tell us which assumption failed.'
    ),
    diagram: [
      ('p = 0.7, q = 0.3', 'p + q = 1'),
      ('AA', 'p² = 0.49'),
      ('Aa', '2pq = 0.42'),
      ('aa', 'q² = 0.09')
    ],
    example: (
      'Under Hardy–Weinberg, 16% of birds show a fully recessive trait. How many heterozygous carriers are expected in a random sample of 500 birds?',
      'The phenotype counts aa birds, not a alleles: q² = 0.16. Take the positive square root to get q = 0.4. Then p = 1 − 0.4 = 0.6.',
      'The two ways to inherit Aa give 2pq = 2 × 0.6 × 0.4 = 0.48. Multiply by 500 birds. Check: 0.36 AA + 0.48 Aa + 0.16 aa = 1.',
      '240 expected carriers (48%). An actual sample can differ by chance.'
    ),
    guided: (
      'Use q² = 0.04 to find q, then p = 1 − q.',
      'Multiply the heterozygote frequency 2pq by the sample size. Do not count AA as carriers.',
      _q(
          'A population in Hardy–Weinberg equilibrium has an aa frequency of 4%. In a random sample of 250, how many Aa individuals are expected?',
          '80',
          '50',
          '160',
          'q = √0.04 = 0.2 and p = 0.8. The Aa frequency is 2 × 0.8 × 0.2 = 0.32, so expect 0.32 × 250 = 80 individuals.')
    ),
    traps: [
      (
        'Recessive phenotype frequency is q.',
        'For this equilibrium model it is q².'
      ),
      (
        'Every frequency change is adaptive.',
        'Drift can change frequencies without a selective advantage.'
      )
    ],
    recap:
        'Selection reflects reproductive differences, drift reflects chance and gene flow reflects allele movement. Compare data with p² + 2pq + q² = 1.',
    practice: [
      _q('What produces new alleles?', 'Mutation', 'Migration alone',
          'Random mating alone', 'Mutation changes sequence.'),
      _q('If p = 0.65, find q.', '0.35', '0.65', '0.4225',
          'The two frequencies sum to one.'),
      _q(
          'Which population is most affected by drift?',
          '20 breeders',
          '2,000 breeders',
          '20,000 breeders',
          'Chance sampling matters more in small populations.'),
    ],
    mastery: [
      _q(
          'Immigrants reproduce and introduce an allele. Mechanism?',
          'Gene flow',
          'Drift only',
          'New mutation required',
          'Migration transfers alleles through reproduction.'),
      _q(
          'An inherited beak shape increases surviving offspring. Mechanism?',
          'Natural selection',
          'Pure chance sampling',
          'Acquired inheritance',
          'The trait affects reproductive success.'),
      _q('Under equilibrium p = q = 0.5. Expected Aa fraction?', '0.50', '0.25',
          '1.00', '2 × 0.5 × 0.5 = 0.5.'),
      _q('For 500 individuals with q = 0.2 at equilibrium, expected aa count?',
          '20', '100', '200', '500 × 0.2² = 20.'),
      _q(
          'Which condition violates the standard Hardy–Weinberg model?',
          'Strong mate preference by genotype',
          'Random mating',
          'No migration',
          'Nonrandom mating can change genotype proportions.'),
    ],
    daily: [
      _q(
          'A chance storm leaves only a few survivors unrelated to trait differences. Which effect is likely?',
          'Bottleneck drift',
          'Guaranteed adaptation',
          'Gene flow from abroad',
          'Chance survival samples a small part of the gene pool.'),
      _q('Among 100 diploid birds, 30 AA and 40 Aa are counted. Frequency of A?',
          '0.50', '0.70', '0.30', '(2 × 30 + 40) ÷ 200 = 0.50.'),
    ],
    speed: [
      _q('Random allele-frequency change?', 'Drift', 'Translation', 'Digestion',
          'Chance shifts the sample.'),
      _q('Equilibrium heterozygote term?', '2pq', 'p²', 'q²',
          'Either parent can supply the first allele.'),
      _q('At a locus with only two alleles, what do their frequencies sum to?',
          '1', '2', '0', 'Together these two alleles account for all copies.'),
    ]);

final _speciation = _topic(
    'bio4.evolution.speciation',
    'Speciation & Evidence for Evolution',
    'Two bird populations live on separate islands. Is the sea between them enough to call them different species?',
    guess: _q(
        'Does separation alone prove speciation?',
        'No',
        'Yes',
        'Only for birds',
        'Distance reduces contact but does not establish reproductive isolation.'),
    goals: [
      'Distinguish geographical separation from reproductive isolation.',
      'Compare evidence for ancestry and convergence.'
    ],
    concept: (
      'When gene flow declines',
      'Allopatric speciation starts with geographic isolation. In parapatric speciation, neighboring populations diverge despite limited interbreeding along their boundary. Mutation, drift and selection can all contribute.\n\nThe biological species concept asks whether populations can interbreed and produce fertile offspring. A zygote is a fertilized egg. A prezygotic barrier acts before it forms: different mating seasons can prevent fertilization. A postzygotic barrier acts after it forms: a hybrid may survive but be sterile, unable to reproduce.\n\nWe usually cannot observe interbreeding in fossils, and asexual organisms reproduce without it.'
    ),
    check: (
      'Is hybrid sterility a barrier before fertilization?',
      'No. A hybrid has already formed.'
    ),
    application: (
      'Several lines of evidence',
      'Homologous structures share an ancestral origin even when functions differ. Whale flippers and human arms retain a similar arrangement of bones. Convergent evolution produces similar adaptations independently. Fossils reveal changes through time, while inherited DNA similarities can support branching relationships.'
    ),
    diagram: [
      ('Shared ancestor', 'Forelimb bones → arm and flipper'),
      ('Convergence', 'Streamlined shark and dolphin bodies'),
      (
        'Isolation',
        'Reduced gene flow → divergence → possible reproductive barriers'
      )
    ],
    example: (
      'Two island groups meet again. They court in different months and rarely mate. What barrier fits?',
      'The groups now overlap geographically.',
      'Different timing limits mating before fertilization.',
      'Temporal isolation, a prezygotic barrier.'
    ),
    guided: (
      'Ask whether fertilization occurred.',
      'Then consider whether the offspring reproduce.',
      _q(
          'Hybrid offspring survive but are sterile. Barrier type?',
          'Postzygotic',
          'Prezygotic',
          'Geographical only',
          'The barrier acts after a zygote forms.')
    ),
    traps: [
      (
        'All similar traits indicate close ancestry.',
        'Shared pressures can favour convergence.'
      ),
      (
        'Different islands always mean different species.',
        'Geography alone does not establish reproductive barriers.'
      )
    ],
    recap:
        'Restricted gene flow can permit divergence. Evaluate reproductive barriers alongside fossil, anatomical and molecular evidence.',
    practice: [
      _q(
          'What begins allopatric divergence?',
          'Geographical separation',
          'Universal interbreeding',
          'Identical habitats required',
          'A physical barrier reduces gene flow.'),
      _q(
          'Similar features evolved independently are examples of what?',
          'Convergence',
          'Segregation',
          'Fertilization',
          'Similar pressures can produce similar forms.'),
      _q(
          'Which evidence records earlier life in rock layers?',
          'Fossils',
          'Current mating calls',
          'Recent migration',
          'Preserved remains document past organisms.'),
    ],
    mastery: [
      _q(
          'Different courtship calls prevent mating. What barrier?',
          'Behavioural prezygotic',
          'Hybrid sterility',
          'Postzygotic mortality',
          'The difference acts before fertilization.'),
      _q(
          'What supports homology of arms and whale flippers?',
          'Shared inherited bone arrangement',
          'Identical function required',
          'Same habitat',
          'The ancestral pattern persists despite different uses.'),
      _q(
          'Why is the biological species concept difficult for fossils?',
          'Interbreeding usually cannot be observed',
          'Fossils contain no structures',
          'All fossils are one species',
          'The concept relies on reproductive compatibility.'),
      _q(
          'Separated groups freely exchange alleles after reunion. What is weakened?',
          'Claim of strong reproductive isolation',
          'Evidence they once lived apart',
          'Possibility of any differences',
          'Extensive interbreeding indicates ongoing gene flow.'),
      _q(
          'Why might sharks and dolphins share streamlined shapes?',
          'Similar swimming pressures',
          'Both are mammals',
          'They are one species',
          'Convergence can reduce drag in different lineages.'),
    ],
    daily: [
      _q(
          'Why can isolated populations diverge even under similar climates?',
          'Independent drift and mutation',
          'Identical climate stops all change',
          'Alleles cannot be inherited',
          'Chance events differ between populations.'),
      _q(
          'Anatomical and DNA evidence support the same branching pattern. Why is this useful?',
          'Independent evidence strengthens the inference',
          'It proves no future revision is possible',
          'It erases fossil evidence',
          'Agreement across evidence types supports common ancestry.'),
    ],
    speed: [
      _q('Barrier before a zygote forms?', 'Prezygotic', 'Postzygotic',
          'Embryonic', 'Pre means before fertilization.'),
      _q('Shared structural origin?', 'Homology', 'Convergence', 'Competition',
          'Homology reflects common ancestry.'),
      _q(
          'Speciation involving geographical separation?',
          'Allopatric',
          'Sympatric',
          'Isotonic',
          'Allopatric populations occupy separate areas.'),
    ]);

final _phylogeny = _topic(
    'bio4.ecology.phylogeny',
    'Taxonomy & Phylogenetic Trees',
    'A tree drawing can be rotated at a fork without changing which groups are closest relatives.',
    guess: _q(
        'What matters more than neighbouring tip labels?',
        'Shared branching points',
        'Font size',
        'Left-to-right order',
        'Relatedness follows the most recent shared ancestor.'),
    goals: [
      'Read binomial names and nested ranks.',
      'Identify sister groups and clades from branching order.'
    ],
    concept: (
      'Names within groups',
      'Taxonomy names and classifies organisms. Broad to narrow ranks include domain, kingdom, phylum, class, order, family, genus and species. A scientific species name pairs a capitalized genus with a lowercase specific epithet, normally italicized, as in Homo sapiens. The epithet alone is not the species name.'
    ),
    check: (
      'Which rank is narrower: family or genus?',
      'Genus. A family can include several genera.'
    ),
    application: (
      'Read a rooted tree',
      'A node represents a common ancestor. Sister lineages share an immediate ancestral node. A clade includes an ancestor and all its descendants. Follow each tip backwards to find the first shared node. Unless a scale is given, branch lengths need not indicate time.'
    ),
    diagram: [
      ('Root R', 'Branches to A and node S'),
      ('Node S', 'Branches to B and node T'),
      ('Node T', 'Branches to C and D'),
      ('Nested clades', '(C,D) within (B,C,D)')
    ],
    example: (
      'Is B closer to C or D in this tree?',
      'Trace B back to S.',
      'Both C and D also reach B at S, not at T.',
      'B is equally related to C and D.'
    ),
    guided: (
      'Start at node S.',
      'Include both descendants of T as well as B.',
      _q('Which tips form the complete clade rooted at S?', 'B, C and D',
          'B and C only', 'A and B', 'D also descends from S.')
    ),
    traps: [
      ('Leftmost means oldest species.', 'Tip order can change by rotation.'),
      (
        'A branch is a ladder towards perfection.',
        'Branches represent divergent lineages, not ranks of progress.'
      )
    ],
    recap:
        'Names identify nested groups. Nodes reveal ancestry. A complete clade includes every descendant of its root.',
    practice: [
      _q('In Homo sapiens, what is Homo?', 'Genus', 'Family',
          'Specific epithet', 'The first word names the genus.'),
      _q(
          'What does an internal node represent?',
          'Common ancestor',
          'Always a living species',
          'Population size',
          'Branches descend from the node.'),
      _q('Which rank contains several related families?', 'Order', 'Genus',
          'Species', 'Order is broader than family.'),
    ],
    mastery: [
      _q('In (A,(B,C)), which pair shares the most recent node?', 'B and C',
          'A and B', 'A and C', 'The inner parentheses link B and C.'),
      _q('Which rotation preserves (A,(B,C))?', '((C,B),A)', '((A,B),C)',
          '((A,C),B)', 'The B–C pairing remains intact.'),
      _q(
          'Can a group omit one descendant and still be the complete clade of that ancestor?',
          'No',
          'Yes, if rare',
          'Yes, if small',
          'All descendants must be included.'),
      _q(
          'A tree has no time scale. What can be inferred from branching order?',
          'Relative common ancestry',
          'Exact age in years',
          'Current population size',
          'Topology alone does not supply dates.'),
      _q(
          'Which is correctly capitalized as a scientific name?',
          'Homo sapiens',
          'homo Sapiens',
          'Homo Sapiens',
          'Only the genus starts with a capital.'),
    ],
    daily: [
      _q(
          'Two tips lie side by side but share only the root. Are they necessarily sister groups?',
          'No, trace their immediate nodes',
          'Yes, adjacency proves it',
          'Yes, if equally long',
          'Layout alone does not determine ancestry.'),
      _q(
          'In ((A,B),(C,D)), how does A relate to C versus D?',
          'Equally related',
          'Closer to C',
          'Closer to D',
          'The same root connects A to either lineage.'),
    ],
    speed: [
      _q('Next major rank below genus?', 'Species', 'Family', 'Order',
          'Species sits below genus.'),
      _q('Ancestor plus all descendants?', 'Clade', 'Ecosystem', 'Population',
          'A clade is a complete branch.'),
      _q(
          'Two groups sharing an immediate ancestor?',
          'Sister groups',
          'Identical species',
          'Trophic levels',
          'Their branches meet at one immediate node.'),
    ]);

final _populations = _topic(
    'bio4.ecology.populations',
    'Population Growth & Communities',
    'A lake fish count rises quickly for several years, then levels off. The fish have not necessarily stopped reproducing.',
    guess: _q(
        'Can births continue while population size stays steady?',
        'Yes, gains can match losses',
        'No',
        'Only if no animals die',
        'Net change depends on all entries and exits.'),
    goals: [
      'Calculate population change and density.',
      'Interpret carrying capacity and interactions among species.'
    ],
    concept: (
      'Count one species',
      'A population includes individuals of one species in a defined place and time. Density is number per area or volume. Births and immigration add individuals; deaths and emigration remove them. With constant positive per-capita growth, numbers increase exponentially. Logistic growth slows near carrying capacity, the population a habitat can sustain under current conditions.'
    ),
    check: (
      'Can carrying capacity change after a drought?',
      'Yes. Reduced water or food can lower the sustainable number.'
    ),
    application: (
      'More than one species',
      'A community includes populations of different species. Competition intensifies when individuals need the same limited resource. Predators gain food at a cost to prey. Mutualism benefits both partners, as when a visitor gains nectar while moving pollen that helps a plant reproduce.'
    ),
    diagram: [
      ('Competition − / −', 'Two species share scarce food'),
      ('Predation + / −', 'Heron eats fish'),
      ('Mutualism + / +', 'Pollinator and flowering plant')
    ],
    example: (
      'A population starts at 120 in 4 km². There are 30 births, 8 arrivals, 20 deaths and 6 departures. Find final size and density if area stays fixed.',
      'Gains = 30 + 8 = 38. Losses = 20 + 6 = 26.',
      'Change = 38 − 26 = 12. Final count = 120 + 12 = 132. Divide the final count, not just the change, by 4 km².',
      '132 individuals, averaging 33 per km² compared with 30 per km² initially.'
    ),
    guided: (
      'Add births and arrivals, then subtract deaths and departures.',
      'Use the remaining area, not the original 6 km². A smaller population can still be more crowded.',
      _q(
          'A habitat shrinks from 6 to 4 km². Of 180 initial birds, 24 die and 16 leave; 12 hatch and 8 arrive. Final average density?',
          '40 birds/km²',
          '30 birds/km²',
          '45 birds/km²',
          'Final count = 180 + 12 + 8 − 24 − 16 = 160. Density rises from 180/6 = 30 to 160/4 = 40 birds/km² even as abundance falls.')
    ),
    traps: [
      (
        'Stable population means no births.',
        'Net change can be zero with rapid turnover.'
      ),
      (
        'Carrying capacity never changes.',
        'Resources and habitat conditions vary.'
      )
    ],
    recap:
        'Population change = births + arrivals − deaths − departures. Resources limit growth; community interactions can benefit or harm each partner.',
    practice: [
      _q('Which process adds individuals from outside?', 'Immigration',
          'Emigration', 'Mortality', 'Immigration means arrival.'),
      _q(
          'What includes several species in one area?',
          'Community',
          'One population',
          'One individual',
          'A community includes interacting populations.'),
      _q('Which interaction benefits both partners?', 'Mutualism',
          'Competition', 'Predation', 'Both receive a benefit.'),
    ],
    mastery: [
      _q('50 birds: 8 births, 3 arrivals, 6 deaths, 4 departures. Final count?',
          '51', '53', '61', '50 + 8 + 3 − 6 − 4 = 51.'),
      _q(
          'At unchanged abundance, habitat area halves. Average density?',
          'Doubles',
          'Halves',
          'Unchanged',
          'Dividing by half the area doubles density.'),
      _q(
          'Which model predicts slowing as numbers approach a resource limit?',
          'Logistic',
          'Unlimited exponential',
          'Constant positive growth per person',
          'Logistic growth includes carrying capacity.'),
      _q(
          'Two bird species lose feeding opportunities when both seek scarce seeds. Interaction?',
          'Competition',
          'Predation',
          'Mutualism',
          'Both suffer from sharing a limited resource.'),
      _q(
          'Which limit is most directly density dependent?',
          'Competition for nest sites',
          'Volcanic eruption',
          'Storm arrival',
          'As numbers rise, more individuals compete for each site.'),
    ],
    daily: [
      _q(
          'A population grows from 50 to 100, then 100 to 200 over equal intervals. What stays constant?',
          'Proportional growth',
          'Absolute growth',
          'Population size',
          'Each interval doubles the population, but gains are 50 then 100.'),
      _q('A closed population has 15 births and unchanged size. How many deaths?',
          '15', 'Zero', '30', 'Without migration, losses must match births.'),
    ],
    speed: [
      _q('Leaving a population?', 'Emigration', 'Immigration', 'Birth',
          'Emigration removes individuals.'),
      _q('Count divided by area?', 'Population density', 'Birth count',
          'Species richness', 'Density is abundance per unit space.'),
      _q('Sustainable population limit?', 'Carrying capacity', 'Food chain',
          'Mutation rate', 'The limit depends on resources.'),
    ]);

final _cycles = _topic(
    'bio4.ecology.cycles',
    'Ecosystem Energy & Nutrient Cycles',
    'A fallen leaf returns carbon to the air and nutrients to soil. Does its energy make the same round trip?',
    guess: _q(
        'What can cycle repeatedly through a food web?',
        'Carbon atoms',
        'All usable energy',
        'Sunlight itself',
        'Atoms are reused while energy disperses as heat.'),
    goals: [
      'Calculate transfer efficiency between feeding levels.',
      'Trace carbon, nitrogen and water through ecosystem reservoirs.'
    ],
    concept: (
      'Energy moves through food webs',
      'An ecosystem includes organisms and their physical surroundings. Producers capture light energy in organic molecules. Arrows point from food to consumer. Only part of production becomes biomass at the next feeding level. Some material remains uneaten or passes to decomposers; respiration releases heat. Transfer efficiency varies.'
    ),
    check: (
      'Does grass → grasshopper mean grass eats insects?',
      'No. The arrow follows food energy into the grasshopper.'
    ),
    application: (
      'Matter changes form',
      'Carbon: Photosynthesis takes CO₂ into organic matter. Aerobic respiration uses oxygen and returns CO₂. When decomposers break down dead algae this way, dissolved oxygen can fall.\n\nNitrogen: Fixation converts nitrogen gas into forms such as ammonia. Plants absorb ammonium or nitrate. Decomposers return nitrogen to soil. Denitrification returns nitrogen gas.\n\nWater: Evaporation and transpiration move water into the air. It condenses and falls as precipitation.'
    ),
    diagram: [
      ('Carbon', 'CO₂ → plant → consumer → CO₂'),
      ('Nitrogen', 'N₂ → usable nitrogen → biomass → soil → N₂'),
      ('Water', 'Surface → vapour → clouds → rain → runoff'),
      ('Energy', 'Sun → biomass → consumers → dispersed heat')
    ],
    example: (
      'Over one season, net production in a food chain is 8,000 kJ in plants, 960 kJ in herbivores and 96 kJ in predators. What fraction of plant production reaches predators?',
      'Compare adjacent levels: 960/8,000 = 0.12, then 96/960 = 0.10. The second percentage acts on what reached the herbivores, not the original 8,000 kJ.',
      'Multiply the fractions: 0.12 × 0.10 = 0.012. Check directly: predator production divided by plant production is 96/8,000 = 0.012.',
      '1.2% of net plant production becomes predator production, not 12% + 10%.'
    ),
    guided: (
      'Convert 15% to a decimal and multiply by net plant production.',
      'Apply 8% to herbivore production, not to the starting energy.',
      _q(
          'Net plant production is 2,000 kJ. Transfer efficiency is 15% to herbivores and 8% from herbivores to predators. Predator production?',
          '24 kJ',
          '300 kJ',
          '460 kJ',
          'Herbivores produce 0.15 × 2,000 = 300 kJ of biomass. Predators receive only a fraction of that as production: 0.08 × 300 = 24 kJ.')
    ),
    traps: [
      (
        'Every transfer is exactly 10%.',
        'Use the given efficiency; actual values vary.'
      ),
      (
        'Decomposers recycle energy back to sunlight.',
        'They recycle matter and release heat through respiration.'
      )
    ],
    recap:
        'Energy flows and disperses. Carbon, nitrogen and water cycle. Efficiency compares production at adjacent feeding levels.',
    practice: [
      _q(
          'Which process removes atmospheric CO₂ into biomass?',
          'Photosynthesis',
          'Respiration',
          'Evaporation',
          'Photosynthetic carbon fixation builds organic matter.'),
      _q(
          'Which process releases plant water vapour?',
          'Transpiration',
          'Condensation',
          'Precipitation',
          'Leaves release vapour through stomata.'),
      _q(
          'Which group breaks down dead material?',
          'Decomposers',
          'Only herbivores',
          'Only predators',
          'Decomposition returns nutrients to circulation.'),
    ],
    mastery: [
      _q('In algae → snail → fish, which is the primary consumer?', 'Snail',
          'Fish', 'Algae', 'The snail consumes the producer.'),
      _q('500 kJ of prey production supports 50 kJ of predator production. Efficiency?',
          '10%', '1%', '90%', '50/500 × 100 = 10%.'),
      _q(
          'Why does a food web need an ongoing energy source?',
          'Usable energy disperses as heat',
          'Carbon atoms disappear',
          'Energy is completely recycled',
          'Respiration transfers energy to the surroundings.'),
      _q(
          'Which step converts atmospheric N₂ into more usable nitrogen compounds?',
          'Nitrogen fixation',
          'Denitrification',
          'Condensation',
          'Fixation brings atmospheric nitrogen into usable forms.'),
      _q(
          'Which process returns nitrogen gas to air?',
          'Denitrification',
          'Plant nitrate uptake',
          'Water evaporation',
          'Denitrification converts nitrate towards gaseous nitrogen.'),
    ],
    daily: [
      _q('A chain starts with 5,000 kJ of production. Two transfers each pass 10%. Final production?',
          '50 kJ', '500 kJ', '1,000 kJ', '5,000 × 0.1 × 0.1 = 50.'),
      _q(
          'How can carbon in a fallen leaf later enter a new leaf?',
          'Decomposer respiration then photosynthesis',
          'Evaporation of carbon atoms as water',
          'Heat becomes carbon',
          'CO₂ released during decay can be fixed again.'),
    ],
    speed: [
      _q('Water vapour becomes liquid droplets?', 'Condensation', 'Evaporation',
          'Transpiration', 'Condensation forms liquid water.'),
      _q('First feeding level in a grazing chain?', 'Producers', 'Predators',
          'Herbivores', 'Producers supply energy to grazers.'),
      _q('Carbon gas released in aerobic respiration?', 'CO₂', 'O₂', 'N₂',
          'Organic carbon is oxidized to CO₂.'),
    ]);

final _biodiversity = _topic(
    'bio4.ecology.philippines',
    'Philippine Biodiversity & Conservation',
    'Mindoro is the only natural home of the tamaraw. Losing habitat on one island can therefore affect an entire species.',
    guess: _q(
        'What does endemic to Mindoro mean?',
        'Native only to Mindoro',
        'Common on every island',
        'Introduced from abroad',
        'Endemism refers to a restricted natural range.'),
    goals: [
      'Distinguish genetic, species and ecosystem diversity in the Philippines.',
      'Use range, abundance and habitat evidence to compare conservation needs.'
    ],
    concept: (
      'Many islands, many histories',
      'Seas and mountains can restrict gene flow, allowing lineages to diverge. The tamaraw is endemic to Mindoro. The Philippine eagle is endemic to the country but occurs on several islands. Native species occur naturally in a place; endemic species occur naturally only in the specified region. Threat status is a separate question.'
    ),
    check: (
      'Can a bird found on several islands be Philippine-endemic?',
      'Yes, if its natural range is confined to the Philippines.'
    ),
    application: (
      'Count more than names',
      'Genetic diversity is variation within a species. Species richness counts species, while evenness compares their relative abundances. Ecosystem diversity includes forests, mangroves, seagrass beds and reefs. Habitat fragmentation can isolate populations. Mangroves provide nursery habitat for many fish and reduce wave energy, linking biodiversity to coastal livelihoods.'
    ),
    diagram: [
      ('Illustrative forest A', 'Three bird species: 10, 10, 10'),
      ('Illustrative forest B', 'Three bird species: 28, 1, 1'),
      ('Richness', 'Both 3 species; 30 birds each'),
      ('Evenness', 'A higher; B dominated by one species')
    ],
    example: (
      'Which forest has more even bird abundances?',
      'Both have three species, so richness is tied.',
      'A divides 30 equally. In B one species accounts for 28/30.',
      'Forest A is more even. Counts alone do not indicate endemism.'
    ),
    guided: (
      'Check natural range, not just current abundance.',
      'Ask whether any populations occur naturally elsewhere.',
      _q(
          'A bird is native to Palawan and Borneo. Is it endemic to the Philippines?',
          'No',
          'Yes because native',
          'Only if abundant',
          'Its natural range extends beyond the Philippines.')
    ),
    traps: [
      ('Endemic means endangered.', 'Range and extinction risk are distinct.'),
      (
        'Equal totals mean equal diversity.',
        'Check species count and how evenly individuals are distributed.'
      )
    ],
    recap:
        'Island isolation can promote endemism. Assess diversity at several levels and compare range, habitat connections and population trends.',
    practice: [
      _q('Which Philippine island is the tamaraw native to?', 'Mindoro', 'Cebu',
          'Bohol', 'Its natural range is confined to Mindoro.'),
      _q('Which metric counts different species?', 'Richness', 'Evenness',
          'Total abundance', 'Each distinct species counts once.'),
      _q(
          'Variation in inherited traits within one eagle population represents what?',
          'Genetic diversity',
          'Ecosystem diversity',
          'Species richness',
          'The variation is within a species.'),
    ],
    mastery: [
      _q(
          'Why can island separation promote endemism?',
          'Reduced gene flow permits divergence',
          'All islands share one gene pool',
          'Seas prevent all evolution',
          'Isolated lineages can acquire distinct histories.'),
      _q('A site has bird counts 7, 7, 6 and 5 for four species. Richness?',
          '4', '25', '7', 'Count species, not individual birds.'),
      _q('Which counts show greater evenness at equal richness?', '6, 6, 6',
          '16, 1, 1', '12, 4, 2', 'Equal numbers give maximum evenness.'),
      _q(
          'Which comparison describes ecosystem diversity?',
          'Forest, reef and mangrove habitats',
          'Three alleles in one tree',
          'Two birds of one species',
          'It compares different communities and physical settings.'),
      _q(
          'Why can mangrove loss affect local fisheries?',
          'Loss of juvenile fish habitat',
          'All fish live only in forests',
          'Wave energy becomes food',
          'Many fish use mangroves for shelter as juveniles.'),
    ],
    daily: [
      _q(
          'Two birds have equal global counts. One occurs in a single valley and one across many islands. Which is more exposed to one local landslide?',
          'Single-valley species',
          'Multi-island species',
          'Equal exposure by definition',
          'A local event can affect a larger share of the restricted population.'),
      _q(
          'After forest fragmentation the same species remain but movement between patches falls. Which change may occur before richness drops?',
          'Reduced gene flow',
          'Automatic increase in richness',
          'All populations merge',
          'Fewer individuals reproduce across patches.'),
    ],
    speed: [
      _q('Naturally confined to one region?', 'Endemic', 'Introduced',
          'Worldwide', 'Endemic describes restricted natural range.'),
      _q('Similarity of species abundances?', 'Evenness', 'Richness', 'Area',
          'Evenness compares relative numbers.'),
      _q('Coastal trees that shelter juvenile fish?', 'Mangroves', 'Pine trees',
          'Grassland herbs', 'Mangrove roots provide sheltered habitat.'),
    ]);
