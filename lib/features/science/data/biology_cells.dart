part of 'biology.dart';

final _theory = _topic('bio1.cells.theory', 'Cell Theory & Microscopy',
    'Two pictures of the same leaf fill different screens. Which one shows larger cells?',
    guess: _q('What lets you compare real sizes?', 'Scale bars', 'Screen width',
        'Colour', 'A bar represents a known length in the specimen.'),
    goals: [
      'Connect observations to the three classical claims of cell theory.',
      'Estimate cell size and distinguish resolution from magnification.'
    ],
    concept: (
      'Life in units',
      'All organisms consist of one or more cells. A cell is the basic unit of living structure and function: even a single-celled organism exchanges matter and uses energy. New cells arise from existing cells, as when one cell divides during growth.'
    ),
    check: (
      'Which claim explains how a seedling gains cells?',
      'Existing cells divide to give rise to new cells.'
    ),
    application: (
      'Read an image',
      'Magnification is image length divided by actual length in the same units. Resolution is the ability to distinguish nearby points. Enlarging a blurry image cannot restore missing detail. A scale bar resizes with the image; compare lengths as a ratio.'
    ),
    diagram: [
      ('Scale bar', '1 bar = 10 µm'),
      ('Cell width', '3 bars = 30 µm'),
      ('In millimetres', '1,000 µm = 1 mm → 0.030 mm')
    ],
    example: (
      'A 50 µm bar spans 20 pixels. How wide is an 80-pixel cell?',
      '80 ÷ 20 = 4 bar lengths.',
      'Multiply by the actual length per bar: 4 × 50 µm.',
      '200 µm, or 0.2 mm.'
    ),
    guided: (
      'Count bar lengths first.',
      'Multiply that ratio by 8 µm.',
      _q('A cell spans 30 mm on a page. A 10 mm bar represents 8 µm. Actual width?',
          '24 µm', '80 µm', '3 µm', '30/10 × 8 = 24 µm.')
    ),
    traps: [
      (
        'A bigger print reveals new details.',
        'Only details resolved in the original can be enlarged.'
      ),
      (
        'An organism must have tissues.',
        'One cell can carry out all basic life functions.'
      )
    ],
    recap:
        'Cells form living things, carry out life functions and arise from other cells. Scale shows size; resolution limits detail.',
    practice: [
      _q(
          'A growing root gains new cells through what event?',
          'Cell division',
          'Enlargement alone',
          'Diffusion',
          'One parent cell gives rise to daughter cells.'),
      _q('How long is 0.05 mm?', '50 µm', '5 µm', '500 µm',
          'Multiply millimetres by 1,000.'),
      _q(
          'A sharper image separates two dots. What improved?',
          'Resolution',
          'Cell size',
          'Cell number',
          'Separate points are now distinguishable.'),
    ],
    mastery: [
      _q(
          'A single amoeba obtains food and moves. Which claim does this illustrate?',
          'A cell is a functional unit',
          'All cells have walls',
          'All life is multicellular',
          'One cell performs these living functions.'),
      _q(
          'Which observation directly supports cell continuity?',
          'One cell splits into two',
          'A cell has a membrane',
          'A leaf contains water',
          'Division links new cells to an existing cell.'),
      _q('A nucleus spans half a 14 µm bar. Diameter?', '7 µm', '28 µm',
          '14 µm', 'Half the reference length represents 7 µm.'),
      _q('A 20 µm object appears 10 mm long. Magnification?', '500×', '2×',
          '200×', '10 mm = 10,000 µm. Divide by 20.'),
      _q(
          'A merged pair of dots stays merged after digital zoom. Why?',
          'Original detail was unresolved',
          'The dots physically joined',
          'The cells divided',
          'Zoom enlarges existing information.'),
    ],
    daily: [
      _q(
          'A photo and its scale bar both double in width. What happens to calculated cell size?',
          'Unchanged',
          'Doubles',
          'Halves',
          'The image-to-bar ratio stays constant.'),
      _q('A spans two 15 µm bars; B spans five 5 µm bars. Which is wider?', 'A',
          'B', 'Same width', 'A is 30 µm; B is 25 µm.'),
    ],
    speed: [
      _q('Basic living unit?', 'Cell', 'Organ', 'Atom',
          'A cell can perform life functions.'),
      _q('One millimetre equals how many µm?', '1,000', '100', '10',
          'Micro is one thousandth of milli.'),
      _q('Image size ÷ actual size?', 'Magnification', 'Resolution', 'Density',
          'The ratio gives the enlargement factor.'),
    ]);

final _organelles = _topic('bio1.cells.organelles', 'Organelles & Cell Types',
    'A leaf cell and a root cell belong to one plant, but only one picture shows chloroplasts.',
    guess: _q(
        'Can a typical root cell be a plant cell without chloroplasts?',
        'Yes',
        'Only if dead',
        'No',
        'Roots usually obtain sugars from photosynthetic tissues.'),
    goals: [
      'Compare prokaryotic and eukaryotic cells using internal structures.',
      'Use organelle functions to interpret plant and animal cell diagrams.'
    ],
    concept: (
      'Shared machinery',
      'Typical cells share a plasma membrane, cytoplasm, DNA and protein-making ribosomes. Prokaryotes such as bacteria lack a membrane-bound nucleus; their main DNA occupies a nucleoid. Eukaryotes usually enclose DNA in a nucleus and divide work among membrane-bound organelles.'
    ),
    check: (
      'Do ribosomes alone identify a eukaryote?',
      'No. Both groups use ribosomes to make proteins.'
    ),
    application: (
      'Different jobs, different compartments',
      'Plant and animal cells both use mitochondria for aerobic ATP production. Proteins for export pass from ribosomes on rough endoplasmic reticulum to the Golgi for sorting. Plants have cellulose walls and often a large central vacuole that helps maintain pressure. Photosynthetic cells contain chloroplasts.'
    ),
    diagram: [
      ('Leaf cell', 'Cellulose wall + chloroplasts + mitochondria'),
      ('Typical root cell', 'Cellulose wall + mitochondria'),
      ('Animal muscle cell', 'Mitochondria, no cell wall')
    ],
    example: (
      'A cell has a nucleus, cellulose wall and no chloroplasts. Could it be from a root?',
      'A nucleus places it among eukaryotes.',
      'Cellulose supports plant identity. Underground cells need not capture light.',
      'Yes, these features fit a root cell.'
    ),
    guided: (
      'Look for a boundary around DNA.',
      'A wall alone does not identify a plant.',
      _q(
          'A cell has ribosomes, a wall and a nucleoid instead of a nucleus. Best match?',
          'Bacterium',
          'Leaf cell',
          'Animal neuron',
          'A nucleoid is typical of prokaryotes.')
    ),
    traps: [
      (
        'Plants do not need mitochondria.',
        'Plant cells also release energy from nutrients.'
      ),
      (
        'Any wall means plant.',
        'Bacteria can have walls of different material.'
      )
    ],
    recap:
        'A membrane-bound nucleus distinguishes eukaryotic organization. Compare several organelles, not just one missing feature.',
    practice: [
      _q('Where are proteins assembled?', 'Ribosomes', 'Vacuole', 'Cell wall',
          'Ribosomes join amino acids.'),
      _q('Which compartment sorts proteins for export?', 'Golgi', 'Nucleoid',
          'Chloroplast', 'The Golgi sorts cargo for delivery.'),
      _q(
          'Which plant structure stores much of the cell water?',
          'Central vacuole',
          'Ribosome',
          'Wall',
          'The large vacuole helps maintain pressure.'),
    ],
    mastery: [
      _q(
          'Which observation rules out a typical prokaryote?',
          'DNA enclosed in a nucleus',
          'DNA present',
          'Plasma membrane present',
          'Prokaryotes lack a nuclear envelope.'),
      _q(
          'Which combination best fits a photosynthetic leaf cell?',
          'Chloroplasts and mitochondria',
          'Nucleoid only',
          'Chloroplasts without ribosomes',
          'The cell captures light and also respires.'),
      _q(
          'Which pair occurs in both bacteria and animal cells?',
          'Membrane and ribosomes',
          'Nucleus and Golgi',
          'Wall and central vacuole',
          'Both regulate exchange and make proteins.'),
      _q(
          'A cell exports many proteins. Which route fits?',
          'Rough ER → Golgi',
          'Wall → nucleus',
          'Vacuole → nucleoid',
          'The rough ER receives newly made export proteins before Golgi sorting.'),
      _q(
          'Why are mitochondria abundant in active muscle?',
          'High ATP demand',
          'Light capture',
          'Cellulose support',
          'Contraction requires rapid ATP turnover.'),
    ],
    daily: [
      _q(
          'A diagram shows DNA but omits every enclosing membrane. Why is classification uncertain?',
          'The nuclear boundary may be omitted',
          'Only bacteria have DNA',
          'DNA rules out plants',
          'DNA is shared; the diagram hides its compartment.'),
      _q(
          'A plant root grows in darkness. Which organelle can still supply ATP from sugars?',
          'Mitochondrion',
          'Cell wall',
          'Golgi',
          'Respiration does not require light.'),
    ],
    speed: [
      _q('Prokaryotic DNA region?', 'Nucleoid', 'Golgi', 'Vacuole',
          'The nucleoid lacks a nuclear envelope.'),
      _q('Light-capturing plant organelle?', 'Chloroplast', 'Ribosome',
          'Nucleus', 'Chloroplasts carry photosynthetic pigments.'),
      _q('Main plant wall fibre?', 'Cellulose', 'Collagen', 'Actin',
          'Cellulose reinforces plant cell walls.'),
    ]);

final _tissues = _topic('bio1.cells.tissues', 'Specialized Cells & Tissues',
    'A nerve cell may span a long distance while a lining cell may be thinner than a sheet of paper.',
    guess: _q(
        'Which shape favours fast gas diffusion?',
        'Thin and flat',
        'Long and insulated',
        'Thick and layered',
        'A thin barrier shortens the path for gas molecules.'),
    goals: [
      'Explain how cell shape supports a specific job.',
      'Distinguish cells, tissues, organs and organ systems.'
    ],
    concept: (
      'One genome, many forms',
      'Differentiation occurs as cells use different sets of genes. A neuron extends a long axon to carry signals. A muscle fibre contains many contractile proteins. A root hair cell projects into soil, increasing its surface area for water and mineral exchange.'
    ),
    check: (
      'Why does a long root hair help exchange?',
      'It adds membrane area in contact with the soil.'
    ),
    application: (
      'From cells to a working organ',
      'A tissue is a group of cells and associated material working together. Epithelium lines surfaces, connective tissue supports them, muscle contracts and nervous tissue coordinates activity. An organ combines tissues for a larger task. Organs cooperate in systems.'
    ),
    diagram: [
      ('Cell', 'Smooth muscle cell → shortens'),
      ('Tissue', 'Muscle layer → coordinated squeeze'),
      ('Organ', 'Stomach → mixes and digests food'),
      ('System', 'Digestive tract and accessory organs')
    ],
    example: (
      'Why is the stomach an organ rather than a tissue?',
      'Its lining releases substances while its muscle layers mix food.',
      'Different tissue types cooperate in digestion.',
      'The stomach combines multiple tissues in one organ.'
    ),
    guided: (
      'Identify the job: exchange.',
      'Compare the distance molecules must travel.',
      _q(
          'Which lining fits a lung air sac?',
          'One layer of flat cells',
          'Many layers of thick cells',
          'A bundle of axons',
          'Thin epithelium shortens the gas diffusion path.')
    ),
    traps: [
      (
        'Different cells need unrelated genomes.',
        'Most specialized cells use different parts of the same genome.'
      ),
      (
        'Any group of cells is an organ.',
        'Organs combine distinct tissues in coordinated roles.'
      )
    ],
    recap:
        'Differentiation produces specialized cells. Form supports function at the level of cells, tissues, organs and systems.',
    practice: [
      _q('What carries a signal far along a neuron?', 'Axon', 'Root hair',
          'Cellulose wall', 'An axon conducts nerve signals over distance.'),
      _q('Which tissue lines the intestine?', 'Epithelial', 'Nervous', 'Bone',
          'Epithelium covers and lines surfaces.'),
      _q('Which tissue actively shortens?', 'Muscle', 'Cartilage',
          'Skin epidermis', 'Contractile proteins generate tension.'),
    ],
    mastery: [
      _q(
          'Which change increases exchange area without greatly increasing volume?',
          'Thin surface projections',
          'A thicker flat barrier',
          'Fewer surface folds',
          'Projections add surface with little extra volume.'),
      _q(
          'A lining and muscle layer work together with nerves in a bladder. What level is the bladder?',
          'Organ',
          'Tissue',
          'Cell',
          'Different tissues cooperate in one structure.'),
      _q(
          'Why can two cells with the same DNA make different proteins?',
          'Different genes are active',
          'All genes are absent',
          'Each lacks ribosomes',
          'Gene activity determines which proteins are produced.'),
      _q(
          'Which tissue best supports and binds a lining to deeper layers?',
          'Connective',
          'Nervous',
          'Muscle',
          'Connective tissue provides structural support.'),
      _q(
          'Where do several cooperating organs fit?',
          'Organ system',
          'One cell',
          'Single tissue',
          'The digestive system, for example, includes stomach and intestines.'),
    ],
    daily: [
      _q(
          'Two equal-volume root cells differ only in projections. Which offers more entry sites for water?',
          'The one with long hairs',
          'The smooth one',
          'Neither has a membrane',
          'Projections increase available membrane area.'),
      _q(
          'Why can a thick protective lining be a poor gas exchanger?',
          'Longer diffusion distance',
          'Shorter diffusion distance',
          'No cells present',
          'Additional layers increase the path through the lining.'),
    ],
    speed: [
      _q('Becoming a specialized cell?', 'Differentiation', 'Digestion',
          'Diffusion', 'Differentiation establishes specialized features.'),
      _q('Tissue for rapid signalling?', 'Nervous', 'Bone', 'Fat',
          'Neurons carry signals.'),
      _q('What level sits between cell and organ?', 'Tissue', 'System',
          'Organism', 'Tissues combine to form organs.'),
    ]);

final _division = _topic(
    'bio1.cells.division',
    'Mitosis, Meiosis & Checkpoints',
    'Skin replaces lost cells without halving chromosome number. Gametes carry only one chromosome set.',
    guess: _q(
        'Which division reduces the number of sets?',
        'Meiosis I',
        'Mitosis',
        'Meiosis II',
        'Homologous chromosomes separate in the first meiotic division.'),
    goals: [
      'Track chromosome sets and chromatids during division.',
      'Explain why checkpoints can delay division.'
    ],
    concept: (
      'Copy once, check before moving on',
      'A diploid cell has two sets of chromosomes, one from each parent. In S phase each chromosome is copied into two sister chromatids joined at a centromere. Count joined sisters as one chromosome. G1 and G2 checkpoints can delay progression after DNA damage. The spindle checkpoint delays separation until chromosome attachments are correct.'
    ),
    check: (
      'A cell has six chromosomes before S. How many immediately after?',
      'Six duplicated chromosomes, with twelve chromatids.'
    ),
    application: (
      'Two ways to distribute copies',
      'In mitosis, chromosomes align individually and sisters separate. In meiosis I, matching maternal and paternal homologues pair, can exchange segments by crossing over, and separate. Pairs orient independently. Meiosis II separates sisters without another round of DNA replication.'
    ),
    diagram: [
      ('Start: 2n = 4', 'Two homologous pairs'),
      ('Mitosis + cell division', '2 cells × 4 chromosomes'),
      ('After meiosis I', '2 cells × 2 duplicated chromosomes'),
      ('After meiosis II', '4 haploid products × 2 chromosomes')
    ],
    example: (
      'For 2n = 10, what does one cell contain just after meiosis I?',
      'Five pairs separate so each cell receives five chromosomes.',
      'Each chromosome still has two chromatids: 5 × 2 = 10.',
      'Five duplicated chromosomes, ten chromatids.'
    ),
    guided: (
      'Halve the diploid count once.',
      'The second division separates sisters, not sets.',
      _q('For 2n = 14, how many chromosomes per final meiotic product?', '7',
          '14', '28', 'Each product gets one member of each of seven pairs.')
    ),
    traps: [
      (
        'Replication doubles chromosome sets.',
        'Joined sisters increase DNA quantity, not ploidy.'
      ),
      (
        'Meiosis copies DNA twice.',
        'Only one S phase precedes the two divisions.'
      )
    ],
    recap:
        'Mitosis preserves sets. Meiosis I separates homologues; II separates sisters. Checkpoints help prevent errors from passing to daughter cells.',
    practice: [
      _q('Which phase copies DNA?', 'S', 'G1', 'G2', 'S stands for synthesis.'),
      _q('What separates in meiosis I?', 'Homologues', 'Sister chromatids',
          'Individual genes', 'Members of each pair move to opposite poles.'),
      _q('Which division typically replaces skin cells?', 'Mitosis',
          'Meiosis I', 'Meiosis II', 'Mitosis maintains the chromosome set.'),
    ],
    mastery: [
      _q('An 8-chromosome cell completes S phase. Chromatids?', '16', '8', '4',
          'Eight duplicated chromosomes each have two sisters.'),
      _q(
          'A chromosome lacks proper spindle attachment. Which checkpoint delays separation?',
          'Spindle',
          'G1',
          'G2',
          'Attachment is checked before chromosomes separate.'),
      _q('A cell has 12 chromosomes before S. After normal mitosis, how many per daughter?',
          '12', '6', '24', 'Each receives one copy of every chromosome.'),
      _q(
          'What produces new combinations along paired chromosomes?',
          'Crossing over',
          'Cytoplasmic division',
          'Cell growth',
          'Homologues exchange DNA segments in meiosis I.'),
      _q(
          'After homologues separate in meiosis, which division separates sister chromatids?',
          'Meiosis II',
          'Meiosis I',
          'S phase',
          'One set remains after the first division; sisters then separate.'),
    ],
    daily: [
      _q(
          'Why does fertilization normally restore rather than double the parental diploid number?',
          'Two haploid sets unite',
          'Two diploid sets unite',
          'All chromosomes disappear',
          'Meiosis halves the set count before gametes unite.'),
      _q(
          'DNA damage is detected after S but before mitosis. Which delay allows time for repair?',
          'G2 pause',
          'Skipping G2',
          'Immediate sister separation',
          'The G2 checkpoint acts after DNA copying.'),
    ],
    speed: [
      _q('One chromosome set?', 'Haploid', 'Diploid', 'Triploid',
          'Haploid means n.'),
      _q('Two attached copies of a chromosome?', 'Sister chromatids', 'Gametes',
          'Daughter cells', 'Replication forms sisters.'),
      _q('How many divisions in meiosis?', 'Two', 'One', 'Four',
          'Meiosis I and II follow one DNA replication.'),
    ]);

final _transport = _topic(
    'bio1.cells.transport',
    'Membrane Transport & Osmosis',
    'A plant can wilt even in wet ground if dissolved salts make water less available.',
    guess: _q(
        'Can water leave a root surrounded by salty water?',
        'Yes',
        'Only by an ATP pump',
        'Never',
        'Water can move out when external water potential is lower.'),
    goals: [
      'Predict net movement from gradients and membrane permeability.',
      'Separate simple diffusion, facilitated diffusion, osmosis and active transport.'
    ],
    concept: (
      'Which way is downhill?',
      'The lipid bilayer lets small nonpolar molecules such as oxygen diffuse down a concentration gradient. Channels and carriers help selected substances move downhill by facilitated diffusion. For ions, both charge and concentration matter. Active transport moves substances uphill using energy directly from ATP or indirectly from another gradient.'
    ),
    check: (
      'Does a transport protein always spend ATP?',
      'No. A channel can allow passive downhill movement.'
    ),
    application: (
      'Water across a selective barrier',
      'Osmosis is net water movement through a selectively permeable membrane from higher to lower water potential. At equal pressure with only nonpenetrating solutes, water moves towards the more concentrated solution. In plant cells a wall can resist further entry as internal pressure rises.'
    ),
    diagram: [
      ('Outside vs cell', 'Assume equal starting pressures'),
      ('Hypotonic', 'Fewer nonpenetrating solutes → water in'),
      ('Isotonic', 'Equal effective concentrations → no net flow'),
      ('Hypertonic', 'More nonpenetrating solutes → water out')
    ],
    example: (
      'A cell contains 0.2 M sucrose; outside is 0.4 M. Only water crosses and pressure starts equal. Initial direction?',
      'Sucrose stays on its own side.',
      'More sucrose outside means lower external water potential.',
      'Water moves out overall.'
    ),
    guided: (
      'Compare only solutes unable to cross.',
      'At equal pressure, water moves towards more of that solute.',
      _q(
          'Only water crosses. Inside has 3% sugar and outside 1% of the same sugar, equal pressure. Initial net flow?',
          'Inward',
          'Outward',
          'Zero',
          'The higher internal sugar concentration favours water entry.')
    ),
    traps: [
      (
        'Equilibrium stops molecular motion.',
        'Equal opposing rates cancel net flow.'
      ),
      (
        'All protein transport is active.',
        'A protein can assist movement down a gradient.'
      )
    ],
    recap:
        'Passive transport follows a gradient. Active transport requires an energy source. Osmosis depends on water potential, including pressure and solute effects.',
    practice: [
      _q(
          'Oxygen crosses lipid directly down its gradient. Mechanism?',
          'Simple diffusion',
          'Active pumping',
          'Osmosis',
          'Oxygen crosses without a protein.'),
      _q(
          'Glucose moves downhill through a carrier. Mechanism?',
          'Facilitated diffusion',
          'Osmosis',
          'Active pumping',
          'A carrier assists passive transfer.'),
      _q(
          'Which term describes a solution that draws water from a cell?',
          'Hypertonic',
          'Hypotonic',
          'Isotonic',
          'Higher effective solute concentration favours outward flow.'),
    ],
    mastery: [
      _q(
          'An ion moves against its electrochemical gradient. What is required?',
          'Energy coupling',
          'Simple diffusion',
          'Equal concentrations alone',
          'Uphill movement requires an energy source.'),
      _q(
          'At diffusion equilibrium, what happens to individual molecules?',
          'They cross both ways',
          'They stop moving',
          'They move one way only',
          'Opposing fluxes balance.'),
      _q(
          'What limits further water entry into a firm plant cell?',
          'Pressure against the wall',
          'Loss of all water',
          'Sugar becoming oxygen',
          'Rising internal pressure offsets the solute effect.'),
      _q(
          'An animal cell enters a hypotonic solution. Initial volume change?',
          'Increases',
          'Decreases',
          'None by definition',
          'Net water entry increases volume.'),
      _q(
          'A downhill ion drives another solute uphill. What powers the uphill step directly?',
          'Ion gradient',
          'Random motion alone',
          'Cell wall force',
          'The transporter couples the two flows.'),
    ],
    daily: [
      _q(
          'Two compartments have equal ion concentrations but different voltages. Why might ions still move through a channel?',
          'Charge feels an electrical force',
          'Equal concentration blocks channels',
          'Ions are uncharged',
          'Voltage contributes to the electrochemical gradient.'),
      _q(
          'A root loses water despite damp soil. Which comparison fits?',
          'Soil water potential is lower',
          'Soil water potential is higher',
          'Both potentials match',
          'Net water movement follows falling water potential.'),
    ],
    speed: [
      _q('Net water flow across a selective membrane?', 'Osmosis', 'Mitosis',
          'Translation', 'Osmosis follows a water potential difference.'),
      _q('Downhill via a channel?', 'Facilitated diffusion', 'Active transport',
          'Replication', 'Channels permit passive movement.'),
      _q(
          'Equal effective solute concentrations?',
          'Isotonic',
          'Hypertonic',
          'Hypotonic',
          'Isotonic solutions produce no net osmotic volume change.'),
    ]);

final _enzymes = _topic('bio1.energy.enzymes', 'Enzymes & Reaction Rates',
    'A little lactase can split many lactose molecules, but it cannot digest every sugar.',
    guess: _q(
        'Why can lactase act again?',
        'It is regenerated',
        'It becomes sugar',
        'It supplies all the energy',
        'Catalysts return to a usable state.'),
    goals: [
      'Explain specificity and activation energy.',
      'Interpret saturation in reaction-rate data.'
    ],
    concept: (
      'A lower barrier',
      'An enzyme is a biological catalyst, usually a protein. Its active site binds a substrate through compatible shape and chemistry. Binding can adjust the fit and stabilize the transition state, lowering the activation energy without changing the overall energy difference or equilibrium.'
    ),
    check: (
      'Why might a different sugar not bind?',
      'Its chemical groups may not match the active site.'
    ),
    application: (
      'A limit to turnover',
      'At fixed enzyme concentration, adding substrate initially raises the reaction rate. When nearly all active sites are occupied most of the time, turnover limits the rate. Extreme temperature or pH can disrupt protein structure and activity.'
    ),
    diagram: [
      ('Relative substrate 1', '4 product units/s'),
      ('Relative substrate 5', '11 units/s'),
      ('Relative substrate 50', '15 units/s'),
      ('Relative substrate 100', '15.5 units/s')
    ],
    example: (
      'Does doubling substrate from 50 to 100 double rate?',
      'Doubling 15 would give 30 units/s.',
      'The actual gain is only 0.5 units/s.',
      'No. The small gain fits near-saturation.'
    ),
    guided: (
      'Compare equal time intervals.',
      'Subtract the initial product amount.',
      _q('Product rises from 6 to 18 units in 4 s. Average rate?', '3 units/s',
          '6 units/s', '4.5 units/s', '(18 − 6)/4 = 3 units/s.')
    ),
    traps: [
      ('Enzymes supply energy.', 'They lower a barrier.'),
      (
        'A plateau means no reaction.',
        'A positive plateau means steady production.'
      )
    ],
    recap:
        'Specific binding lowers activation energy. The number of available active sites limits turnover.',
    practice: [
      _q('What binds the substrate?', 'Active site', 'Centromere', 'Cell wall',
          'The site recognizes chemical groups.'),
      _q('Lactase acts on which substrate?', 'Lactose', 'Cellulose', 'Protein',
          'Lactase splits lactose.'),
      _q(
          'Which energy changes with a catalyst?',
          'Activation energy',
          'Energy of products',
          'Energy of reactants',
          'A different route lowers the barrier.'),
    ],
    mastery: [
      _q(
          'Why can extreme heat reduce enzyme activity?',
          'The active site loses shape',
          'Energy disappears',
          'More sites appear',
          'Unfolding disrupts substrate binding.'),
      _q('At saturation most sites are what?', 'Occupied', 'Destroyed',
          'Always empty', 'Substrate is abundant relative to sites.'),
      _q(
          'Which outcome stays unchanged by a catalyst?',
          'Equilibrium position',
          'Time to equilibrium',
          'Activation barrier',
          'Both directions are accelerated.'),
      _q('A rate stays at 7 units/s for 3 s. Product formed?', '21 units',
          '7 units', 'Zero', '7 × 3 = 21.'),
      _q(
          'Two sugars have similar size but different charges. Why might only one bind?',
          'Chemical compatibility matters',
          'Only mass matters',
          'All sugars bind equally',
          'Active-site interactions depend on chemical groups.'),
    ],
    daily: [
      _q(
          'A reaction releases energy overall but starts slowly. Why?',
          'An initial barrier remains',
          'Products have no energy',
          'All reactions need sunlight',
          'Net energy release does not remove activation energy.'),
      _q(
          'Product rises 0 → 8 → 12 at equal intervals. How did the rate change?',
          'Halved',
          'Doubled',
          'Stayed constant',
          'Gains fell from eight to four.'),
    ],
    speed: [
      _q('Biological catalyst?', 'Enzyme', 'Substrate', 'Product',
          'An enzyme accelerates a reaction.'),
      _q('Reactant bound by an enzyme?', 'Substrate', 'ATP only', 'Ribosome',
          'The substrate enters the active site.'),
      _q('Loss of folded protein structure?', 'Denaturation', 'Osmosis',
          'Replication', 'Unfolding can disrupt function.'),
    ]);

final _photosynthesis = _topic(
    'bio1.energy.photosynthesis',
    'Photosynthesis: C3, C4 & CAM',
    'Pineapple leaves can take in carbon dioxide at night even though they need light to make sugars.',
    guess: _q(
        'What can bridge night and day?',
        'Stored organic acids',
        'Stored sunlight in pores',
        'Night-only photosystems',
        'CAM plants temporarily store carbon in acids.'),
    goals: [
      'Trace carbon and oxygen through photosynthesis.',
      'Compare spatial and temporal separation of carbon fixation.'
    ],
    concept: (
      'Two linked processes',
      'Light reactions in thylakoid membranes split water, releasing oxygen, and produce ATP and NADPH. In the chloroplast stroma the Calvin cycle uses these carriers to convert carbon dioxide into three-carbon sugar precursors. Rubisco can also react with oxygen, causing photorespiration that reduces carbon gain.'
    ),
    check: (
      'Where does the carbon in sugar originate?',
      'Carbon dioxide, not water or sunlight.'
    ),
    application: (
      'Keeping carbon near Rubisco',
      'Closing stomata conserves water but limits CO₂ entry. C3 rice fixes CO₂ directly with Rubisco. C4 maize first captures carbon in a four-carbon compound and releases CO₂ in bundle-sheath cells. CAM pineapple separates initial capture and daytime release in time. Concentrating carbon costs extra energy but can limit photorespiration.'
    ),
    diagram: [
      ('C3 · rice', 'CO₂ → first stable three-carbon product'),
      ('C4 · maize', 'Mesophyll → bundle sheath'),
      ('CAM · pineapple', 'Night storage → daytime release')
    ],
    example: (
      'A leaf stores acids at night and uses their carbon by day. Which path?',
      'Capture and use occur at different times.',
      'This differs from transfer between two cell types.',
      'CAM, which allows daytime pore closure.'
    ),
    guided: (
      'Identify where carbon moves.',
      'Separate cell types indicate separation in space.',
      _q('Carbon moves from mesophyll to bundle sheath before the Calvin cycle. Which strategy?',
          'C4', 'CAM', 'C3', 'C4 concentrates CO₂ in another cell type.')
    ),
    traps: [
      ('Released oxygen comes from CO₂.', 'Light reactions split water.'),
      (
        'CAM skips the Calvin cycle.',
        'All three routes deliver carbon to this cycle.'
      )
    ],
    recap:
        'Light supplies energy, water supplies released oxygen and CO₂ supplies carbon. C4 separates by space and CAM by time.',
    practice: [
      _q('Where are light reactions located?', 'Thylakoid membranes', 'Nucleus',
          'Cell wall', 'Thylakoids contain the photosystems.'),
      _q('What enters through stomata for carbon fixation?', 'CO₂', 'Glucose',
          'ATP', 'CO₂ supplies carbon.'),
      _q('Which crop uses C3 fixation?', 'Rice', 'Maize', 'Pineapple',
          'Rice initially fixes carbon with Rubisco.'),
    ],
    mastery: [
      _q('What directly supplies oxygen gas released by leaves?', 'Water',
          'Sugar', 'CO₂', 'Water splitting releases O₂.'),
      _q(
          'What does the Calvin cycle receive from light reactions?',
          'ATP and NADPH',
          'Starch and soil',
          'Carbon atoms',
          'These carriers supply energy and reducing power.'),
      _q(
          'Why can closed stomata increase photorespiration in C3 leaves?',
          'CO₂ falls relative to O₂',
          'Rubisco disappears',
          'Water becomes carbon',
          'Oxygen competes more effectively at Rubisco.'),
      _q('Which strategy shifts most atmospheric CO₂ uptake to night?', 'CAM',
          'Typical C4', 'Typical C3', 'Carbon is stored overnight.'),
      _q(
          'Why might C4 not always outperform C3?',
          'Carbon concentration costs energy',
          'C4 lacks chloroplasts',
          'C4 cannot use CO₂',
          'When photorespiration is low the extra cost matters.'),
    ],
    daily: [
      _q(
          'A leaf gains carbon while losing less water through cooler night air. What best explains this?',
          'CAM night uptake',
          'No stomata ever open',
          'Roots absorb all carbon',
          'Night opening can reduce evaporative loss.'),
      _q(
          'Both maize and pineapple concentrate carbon. Which observation distinguishes maize?',
          'Transfer between cell types',
          'Use of ATP',
          'Presence of Rubisco',
          'Both use ATP and Rubisco; C4 separates steps spatially.'),
    ],
    speed: [
      _q('Calvin cycle location?', 'Stroma', 'Nucleus', 'Vacuole',
          'The cycle runs in chloroplast stroma.'),
      _q('Leaf gas pores?', 'Stomata', 'Xylem', 'Axons',
          'Stomata regulate gas exchange.'),
      _q('Carbon count in first stable C4 compound?', 'Four', 'Three', 'Six',
          'C4 names this initial carbon count.'),
    ]);

final _respiration = _topic(
    'bio1.energy.respiration',
    'Respiration & Fermentation',
    'A moving muscle can keep getting some ATP from glucose even when aerobic supply falls behind demand.',
    guess: _q(
        'Which process can still provide ATP without oxygen?',
        'Glycolysis',
        'Aerobic electron transport',
        'Oxygen reduction',
        'Glycolysis does not directly require oxygen.'),
    goals: [
      'Trace glucose carbon and electrons through aerobic respiration.',
      'Explain why fermentation permits continued glycolysis.'
    ],
    concept: (
      'From glucose to a gradient',
      'Glycolysis in the cytosol splits one glucose into two pyruvate, yielding two net ATP and NADH. In aerobic eukaryotic cells, pyruvate oxidation and the citric acid cycle release CO₂ and load electron carriers. Electron transfer to oxygen in the inner mitochondrial membrane drives proton pumping. Protons returning through ATP synthase power ATP formation.'
    ),
    check: (
      'Where do electrons go at the end?',
      'Oxygen accepts electrons and combines with protons to form water.'
    ),
    application: (
      'Recycling an electron carrier',
      'Glycolysis needs NAD⁺ to accept electrons. When mitochondrial oxidation cannot keep up, conversion of pyruvate to lactate restores NAD⁺ from NADH. Alcoholic fermentation instead yields ethanol and CO₂. Neither fermentation route adds ATP beyond glycolysis.'
    ),
    diagram: [
      ('Glycolysis', 'Glucose → 2 pyruvate + net 2 ATP'),
      ('Aerobic route', 'Carbon → CO₂; electrons → O₂; more ATP'),
      ('Lactate route', 'Pyruvate → lactate; NADH → NAD⁺')
    ],
    example: (
      'Three glucose molecules follow glycolysis and lactate fermentation. Net ATP?',
      'Each glycolysis gives two net ATP.',
      'Fermentation restores NAD⁺ but adds none: 3 × 2.',
      'Six net ATP.'
    ),
    guided: (
      'Count pyruvate per glucose.',
      'Each pyruvate becomes one lactate.',
      _q(
          'How many lactate molecules result from two glucose molecules entirely following this route?',
          '4',
          '2',
          '6',
          'Two glucose yield four pyruvate and thus four lactate.')
    ),
    traps: [
      (
        'Fermentation provides the extra ATP.',
        'Its role here is to restore NAD⁺.'
      ),
      ('Oxygen supplies CO₂ carbon.', 'The carbon comes from organic fuel.')
    ],
    recap:
        'Glycolysis supplies a small ATP yield. Aerobic electron transfer powers much more. Fermentation recycles NAD⁺.',
    practice: [
      _q('Which molecule ends glycolysis?', 'Pyruvate', 'Ethanol', 'Oxygen',
          'One glucose yields two pyruvate.'),
      _q('Which enzyme uses proton flow?', 'ATP synthase', 'Lactase', 'Rubisco',
          'Proton flow drives ATP synthesis.'),
      _q('What carries electrons after accepting them as NAD⁺?', 'NADH', 'ADP',
          'CO₂', 'NADH is the reduced carrier.'),
    ],
    mastery: [
      _q(
          'Why can fermentation sustain glycolysis?',
          'It regenerates NAD⁺',
          'It supplies oxygen',
          'It makes mitochondria',
          'Glycolysis needs an available electron acceptor.'),
      _q(
          'Which route releases CO₂ unlike lactate fermentation?',
          'Alcoholic fermentation',
          'Glycolysis alone',
          'ATP hydrolysis',
          'Carbon leaves as CO₂ during ethanol formation.'),
      _q(
          'Where is most aerobic ATP production coupled to electron transfer?',
          'Inner mitochondrial membrane',
          'Cell wall',
          'Nucleus',
          'The membrane holds the proton gradient.'),
      _q(
          'If proton concentrations and voltage equalize, what loses its driving force?',
          'ATP synthesis by proton flow',
          'Glucose uptake by simple diffusion',
          'Water splitting in leaves',
          'ATP synthase relies on an electrochemical gradient.'),
      _q('One glucose is fully oxidized. How many CO₂ contain its six carbons?',
          '6', '2', '12', 'Each CO₂ has one carbon.'),
    ],
    daily: [
      _q(
          'Why does a red blood cell lacking mitochondria rely on glycolysis for ATP?',
          'It lacks the respiratory membrane',
          'It lacks glucose carbon',
          'It cannot make lactate',
          'Mitochondrial electron transport is unavailable.'),
      _q(
          'A model spends two ATP and produces four during glycolysis. Why report two?',
          'Net gain subtracts investment',
          'Two turn into carbon',
          'Four are all lost',
          '4 − 2 = 2 net ATP.'),
    ],
    speed: [
      _q('Glycolysis location?', 'Cytosol', 'Nucleus', 'Golgi',
          'Glucose splitting begins in cytosol.'),
      _q('Muscle fermentation product?', 'Lactate', 'Ethanol', 'Oxygen',
          'Pyruvate accepts electrons to form lactate.'),
      _q('Particle flowing through mitochondrial ATP synthase?', 'Proton',
          'Glucose', 'Lactate', 'H⁺ flow powers ATP formation.'),
    ]);
