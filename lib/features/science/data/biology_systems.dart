part of 'biology.dart';

final _plants = _topic('bio2.systems.plants', 'Plant Transport & Growth',
    'A developing mango fruit gains sugars even though mature leaves do most of the photosynthesis.',
    guess: _q('How do sugars reach the fruit?', 'Phloem', 'Xylem only',
        'Stomata', 'Phloem carries sugars from sources to sinks.'),
    goals: [
      'Trace water and sugar along separate transport routes.',
      'Relate meristems and unequal growth to shoot bending.'
    ],
    concept: (
      'Two transport networks',
      'Water evaporates from leaf surfaces and escapes through stomata. This transpiration creates tension that pulls a cohesive column of water and dissolved minerals up xylem. In phloem, sugar loading at a source draws in water. Pressure drives sap towards a sink where sugar is used or stored.'
    ),
    check: (
      'Is a growing fruit a source or sink?',
      'A sink: it imports sugars.'
    ),
    application: (
      'Growth changes demand',
      'Cells divide in growing regions called meristems. Near a shoot tip, new cells elongate. When light comes from one side, more auxin accumulates on the shaded side of a typical shoot, promoting elongation there. The longer side becomes the outside of the curve.'
    ),
    diagram: [
      ('Root → leaf', 'Xylem: water and minerals'),
      ('Mature leaf → growing tip', 'Phloem: sugars'),
      ('Shaded side grows faster', 'Shoot bends towards light')
    ],
    example: (
      'A shoot is lit from the right. Which side elongates faster?',
      'The left is shaded and receives more auxin.',
      'Greater left-side extension puts that side outside the bend.',
      'The left grows faster; the shoot bends right.'
    ),
    guided: (
      'A source exports.',
      'A sink imports for growth.',
      _q(
          'A tuber releases stored sugars to a sprout. Which is the source?',
          'Tuber',
          'Sprout',
          'Both are sinks',
          'The tuber supplies sugar through phloem.')
    ),
    traps: [
      (
        'Phloem always flows down.',
        'Flow depends on source and sink positions.'
      ),
      (
        'A bending shoot grows faster on the lit side.',
        'The longer shaded side curves around the shorter side.'
      )
    ],
    recap:
        'Transpiration pulls xylem water. Pressure carries phloem sugars. Division and unequal elongation shape growing shoots.',
    practice: [
      _q(
          'Where are new shoot cells produced?',
          'Apical meristem',
          'Mature xylem vessels',
          'Stomatal pore',
          'Meristem cells divide near the tip.'),
      _q('Which force holds water molecules together?', 'Cohesion', 'Digestion',
          'Gravity alone', 'Cohesion maintains the water column.'),
      _q('What typically enters phloem when sugar is loaded?', 'Water',
          'Air bubbles', 'Cellulose fibres', 'Water enters by osmosis.'),
    ],
    mastery: [
      _q(
          'What directly generates transpiration pull?',
          'Leaf evaporation',
          'Sugar storage',
          'Shoot division',
          'Water loss places the column under tension.'),
      _q(
          'Which route delivers dissolved minerals from roots?',
          'Xylem',
          'Phloem only',
          'Pollen tube',
          'Minerals travel with ascending water.'),
      _q('A young leaf imports more sugar than it exports. Its role?', 'Sink',
          'Source', 'Meristem by definition', 'Net import defines a sink.'),
      _q(
          'Left shoot cells elongate more than right cells. Direction of bending?',
          'Right',
          'Left',
          'No bend',
          'The shoot curves towards the shorter side.'),
      _q(
          'Closing stomata reduces which process most directly?',
          'Water vapour loss',
          'Root cell division',
          'Fruit sugar breakdown',
          'Pores provide a route for vapour escape.'),
    ],
    daily: [
      _q(
          'A leaf shifts from importing sugar to exporting it. What changed?',
          'Sink became source',
          'Xylem became phloem',
          'Sugar became mineral',
          'The direction of net sugar transfer reversed.'),
      _q(
          'Why can humid air weaken transpiration pull at equal temperature?',
          'Smaller vapour gradient',
          'More light',
          'Stronger evaporation',
          'Less difference in humidity reduces net vapour loss.'),
    ],
    speed: [
      _q('Shoot elongation hormone?', 'Auxin', 'Insulin', 'ADH',
          'Auxin promotes shoot cell extension.'),
      _q('Sugar transport tissue?', 'Phloem', 'Xylem', 'Epidermis',
          'Phloem carries assimilates.'),
      _q('Water loss as vapour from plants?', 'Transpiration', 'Translation',
          'Fertilization', 'Vapour escapes mainly through stomata.'),
    ]);

final _digestion = _topic(
    'bio2.systems.exchange',
    'Animal Digestion & Gas Exchange',
    'Bread starts as starch, yet blood leaving the intestine carries glucose. Air enters the lungs, yet only some gases enter the blood.',
    guess: _q(
        'What do intestinal villi and lung air sacs both increase?',
        'Exchange area',
        'Barrier thickness',
        'Food particle size',
        'Many small projections or sacs provide large surfaces.'),
    goals: [
      'Separate digestion from absorption.',
      'Explain gas diffusion using partial pressure differences.'
    ],
    concept: (
      'From food to circulating nutrients',
      'Chewing breaks food into smaller pieces. Enzymes split starch into smaller sugars and ultimately glucose, and proteins into amino acids. Bile disperses fat droplets so lipase has more surface to act on. Villi and tiny microvilli increase intestinal area. Glucose crosses the lining into blood; most absorbed long-chain fat travels first via lymph.'
    ),
    check: (
      'Does bile chemically split fat molecules?',
      'No. Bile disperses droplets; lipase splits fat.'
    ),
    application: (
      'From air to blood',
      'Ventilation renews air in alveoli. Across their thin, moist walls each gas diffuses from higher to lower partial pressure, its own contribution to pressure. Blood flow carries oxygen away and brings more carbon dioxide, sustaining gradients.'
    ),
    diagram: [
      ('O₂ · example mmHg', 'Alveolus 100 → incoming blood 40'),
      ('CO₂ · example mmHg', 'Incoming blood 46 → alveolus 40'),
      ('Intestine', 'Starch → glucose → capillary')
    ],
    example: (
      'Which way does CO₂ move at the illustrated lung surface?',
      'Compare CO₂ alone: blood 46, air 40 mmHg.',
      'The blood side is higher by 6 mmHg.',
      'CO₂ moves into the alveolus overall.'
    ),
    guided: (
      'Use oxygen values only.',
      'Start on the higher-pressure side.',
      _q(
          'Blood O₂ is 90 mmHg and tissue O₂ is 35. Net direction?',
          'Blood to tissue',
          'Tissue to blood',
          'No movement',
          'Oxygen diffuses down a 55 mmHg difference.')
    ),
    traps: [
      (
        'Digestion means entering blood.',
        'Digestion breaks food down; absorption crosses the lining.'
      ),
      (
        'All gases move together.',
        'Each gas follows its own partial pressure gradient.'
      )
    ],
    recap:
        'Enzymes make absorbable products. Large, thin surfaces speed exchange. Gases follow separate partial pressure gradients.',
    practice: [
      _q('What is chewing?', 'Mechanical digestion', 'Absorption',
          'Gas exchange', 'Chewing reduces particle size physically.'),
      _q('Protein digestion yields which building blocks?', 'Amino acids',
          'Glucose', 'Fat droplets', 'Proteins are amino acid chains.'),
      _q('Where does lung gas exchange occur?', 'Alveoli', 'Stomach',
          'Oesophagus', 'Air sacs lie beside capillaries.'),
    ],
    mastery: [
      _q(
          'How does bile aid lipase?',
          'Increases droplet surface area',
          'Turns fat into glucose',
          'Acts as a protein enzyme',
          'Small droplets expose more fat surface.'),
      _q(
          'Glucose crosses an intestinal lining. What process is this?',
          'Absorption',
          'Chewing',
          'Emulsification',
          'Nutrients move into the body across the gut lining.'),
      _q(
          'Equal O₂ partial pressures across a membrane imply what?',
          'No net O₂ diffusion',
          'No CO₂ diffusion',
          'One-way O₂ flow',
          'Opposing oxygen fluxes balance.'),
      _q(
          'How would thicker alveolar walls affect exchange at a fixed gradient?',
          'Slow diffusion',
          'Speed diffusion',
          'Reverse the gradient',
          'Molecules travel farther.'),
      _q(
          'Where do most absorbed long-chain fats enter circulation first?',
          'Lymph vessels',
          'Alveoli',
          'Gut cavity',
          'Fat-rich particles enter intestinal lymph vessels.'),
    ],
    daily: [
      _q(
          'Why can oxygen enter blood as carbon dioxide leaves?',
          'Their gradients point opposite ways',
          'They move only in pairs',
          'Pressure is equal for both',
          'Each gas diffuses independently.'),
      _q(
          'Flattening villi leaves digestion intact but reduces nutrient entry. Why?',
          'Less absorbing surface',
          'More enzymes',
          'A shorter intestine is required',
          'Fewer folds reduce exchange area.'),
    ],
    speed: [
      _q('Fat-digesting enzyme?', 'Lipase', 'Bile', 'Amylase',
          'Lipase splits fat molecules.'),
      _q('Intestinal fingerlike projections?', 'Villi', 'Alveoli', 'Axons',
          'Villi expand the absorbing area.'),
      _q('Renewal of air in the lungs?', 'Ventilation', 'Absorption',
          'Filtration', 'Breathing moves air in and out.'),
    ]);

final _circulation = _topic(
    'bio2.systems.circulation',
    'Double Circulation & Blood Flow',
    'A pulmonary artery carries oxygen-poor blood. Its name still makes sense when you follow its direction.',
    guess: _q(
        'What defines an artery?',
        'Carries blood away from heart',
        'Always carries oxygen-rich blood',
        'Always has thin walls',
        'Direction, not oxygen content, defines the vessel.'),
    goals: [
      'Trace blood through pulmonary and systemic circuits.',
      'Calculate cardiac output from rate and stroke volume.'
    ],
    concept: (
      'Two linked circuits',
      'Atria receive blood and ventricles pump it out. Valves resist backflow. Arteries carry blood away from the heart; veins return it. Direction, not oxygen content, determines the name.\n\nThe right ventricle pumps blood through pulmonary arteries to the lungs. Oxygen binds to haemoglobin in red blood cells. Pulmonary veins return oxygen-rich blood to the left atrium.\n\nThe thick muscle of the left ventricle generates pressure for the body. Thin capillaries allow exchange with tissues.'
    ),
    check: (
      'Why is a pulmonary vein a vein?',
      'It returns blood to the left atrium.'
    ),
    application: (
      'Follow one minute of flow',
      'Cardiac output is the volume one ventricle pumps in a minute. Multiply heart rate in beats/min by stroke volume in mL/beat. In steady circulation both ventricles pump the same average volume because the circuits are connected in series.'
    ),
    diagram: [
      ('Body → heart', 'Venae cavae → right atrium → right ventricle'),
      ('Lung circuit', 'Pulmonary arteries → lungs → pulmonary veins'),
      ('Heart → body', 'Left atrium → left ventricle → aorta → tissues')
    ],
    example: (
      'At 70 beats/min and 80 mL/beat, what is the output?',
      '70 × 80 = 5,600 mL/min.',
      'Divide by 1,000 for litres.',
      '5.6 L/min.'
    ),
    guided: (
      'Convert litres to millilitres.',
      'Divide volume per minute by beats per minute.',
      _q('Output is 6 L/min at 75 beats/min. Stroke volume?', '80 mL', '8 mL',
          '450 mL', '6,000 ÷ 75 = 80 mL/beat.')
    ),
    traps: [
      (
        'Add both ventricular outputs.',
        'The same blood goes through both pumps in sequence.'
      ),
      (
        'Veins always carry less oxygen.',
        'Pulmonary veins bring oxygen-rich blood from lungs.'
      )
    ],
    recap:
        'Right heart to lungs, left heart to body. Cardiac output = heart rate × stroke volume.',
    practice: [
      _q(
          'Which chamber receives blood from the body?',
          'Right atrium',
          'Left atrium',
          'Left ventricle',
          'Venae cavae empty into the right atrium.'),
      _q('What resists backflow?', 'Valves', 'Haemoglobin', 'Plasma',
          'Valves close with reversed pressure differences.'),
      _q('Which blood protein carries much of the oxygen?', 'Haemoglobin',
          'Collagen', 'Myosin', 'Oxygen binds haemoglobin in red cells.'),
    ],
    mastery: [
      _q(
          'Which route follows the right ventricle?',
          'Pulmonary artery → lungs',
          'Aorta → body',
          'Pulmonary vein → lungs',
          'The right ventricle supplies the lung circuit.'),
      _q('Which vessel returns oxygenated blood to the heart?',
          'Pulmonary vein', 'Vena cava', 'Aorta', 'It returns from the lungs.'),
      _q(
          'Why is left ventricular muscle thicker?',
          'Higher systemic pressure required',
          'It receives no blood',
          'It pumps only air',
          'The body circuit requires more pressure.'),
      _q('At 90 beats/min and 60 mL/beat, output?', '5.4 L/min', '9 L/min',
          '1.5 L/min', '90 × 60 = 5,400 mL/min.'),
      _q(
          'What makes capillaries effective exchange vessels?',
          'Thin walls',
          'Thick muscle layers',
          'Large valves',
          'A thin wall shortens diffusion distance.'),
    ],
    daily: [
      _q('Rate doubles while stroke volume halves. What happens to output?',
          'Unchanged', 'Doubles', 'Halves', 'The factors 2 and ½ cancel.'),
      _q(
          'Which path lets a red cell pick up oxygen before reaching the aorta?',
          'Lung → left atrium → left ventricle',
          'Body → right atrium → aorta',
          'Lung → right ventricle → aorta',
          'Pulmonary veins feed the left side.'),
    ],
    speed: [
      _q('Main artery leaving the left ventricle?', 'Aorta', 'Vena cava',
          'Pulmonary trunk', 'The aorta supplies the body.'),
      _q('Blood ejected per beat?', 'Stroke volume', 'Heart rate', 'Pressure',
          'Stroke volume measures one ventricular ejection.'),
      _q('Chamber pumping towards lungs?', 'Right ventricle', 'Left atrium',
          'Left ventricle', 'It pumps into pulmonary arteries.'),
    ]);

final _kidney = _topic(
    'bio2.regulation.kidney',
    'Homeostasis & Kidney Function',
    'After water loss through sweating, the kidneys can conserve water while still removing dissolved waste.',
    guess: _q(
        'Which urine pattern conserves water?',
        'Small, concentrated volume',
        'Large, dilute volume',
        'Large pure water loss',
        'More filtered water returns to blood.'),
    goals: [
      'Distinguish filtration, reabsorption and secretion.',
      'Trace negative feedback through ADH.'
    ],
    concept: (
      'The nephron sorts material',
      'The glomerulus is a cluster of tiny blood vessels. Pressure pushes water and small dissolved substances into a surrounding capsule. This fluid is the filtrate. Blood cells and most proteins stay in the blood.\n\nReabsorption returns water and useful substances such as glucose from the tubule to blood. Secretion moves additional substances the other way, from blood into the tubule. Only the remaining fluid becomes urine.'
    ),
    check: (
      'Does finding glucose in the initial filtrate mean it must leave in urine?',
      'No. Normally nearly all filtered glucose is reabsorbed.'
    ),
    application: (
      'Water balance by negative feedback',
      'When blood becomes too concentrated, hypothalamic sensors trigger increased antidiuretic hormone (ADH) release from the posterior pituitary. ADH makes collecting ducts more permeable to water. Water moves by osmosis into surrounding tissue and returns to blood, reducing the original stimulus.'
    ),
    diagram: [
      ('Water loss', 'Blood concentration rises'),
      ('More ADH', 'More collecting-duct water reabsorption'),
      ('Response', 'Less urine → blood concentration falls towards normal')
    ],
    example: (
      'A solute has 90 units filtered, 70 reabsorbed and 5 secreted. Excreted amount?',
      'Remove returned material: 90 − 70 = 20.',
      'Add secreted material: 20 + 5.',
      '25 units excreted.'
    ),
    guided: (
      'Start with filtrate volume.',
      'Subtract water returned to blood.',
      _q('A model filters 150 L and returns 148.5 L of water. Volume remaining?',
          '1.5 L', '148.5 L', '298.5 L', '150 − 148.5 = 1.5 L.')
    ),
    traps: [
      ('Filtrate equals urine.', 'Tubules change its composition.'),
      ('ADH adds water to urine.', 'ADH increases water recovery.')
    ],
    recap:
        'Excretion = filtration − reabsorption + secretion. ADH helps oppose excess blood concentration.',
    practice: [
      _q('Which structure filters blood under pressure?', 'Glomerulus',
          'Bladder', 'Ureter', 'Glomerular capillaries supply filtrate.'),
      _q('Tubule to blood movement?', 'Reabsorption', 'Secretion', 'Excretion',
          'Useful materials are reclaimed.'),
      _q(
          'What usually stays in glomerular blood?',
          'Red blood cells',
          'All water',
          'All glucose',
          'Blood cells are too large for normal filtration.'),
    ],
    mastery: [
      _q(
          'How does high ADH affect collecting ducts?',
          'Greater water permeability',
          'Less water permeability',
          'No water movement',
          'More water can leave by osmosis.'),
      _q(
          'When blood becomes too dilute, what response helps restore balance?',
          'Lower ADH',
          'Higher ADH',
          'More water recovery',
          'Less ADH allows extra water excretion.'),
      _q(
          'What distinguishes secretion from filtration?',
          'Transfer from blood into a tubule after initial filtration',
          'Removal of whole blood cells',
          'Return of water to blood',
          'Secretion adds selected solutes to tubular fluid.'),
      _q('40 units filtered, 15 returned, 8 secreted. Excreted?', '33', '17',
          '63', '40 − 15 + 8 = 33.'),
      _q(
          'What makes ADH regulation negative feedback?',
          'Response reduces initial change',
          'It always lowers hormone levels',
          'It increases initial water loss',
          'Water recovery counters rising concentration.'),
    ],
    daily: [
      _q(
          'Equal waste amounts leave in half the urine volume. How does waste concentration change?',
          'Doubles',
          'Halves',
          'Unchanged',
          'Concentration is amount divided by volume.'),
      _q(
          'A substance has 12 units filtered but 16 excreted. What must have occurred?',
          'Net secretion',
          'Only reabsorption',
          'No tubular transfer',
          'Four additional units entered the fluid overall.'),
    ],
    speed: [
      _q('Kidney functional unit?', 'Nephron', 'Neuron', 'Alveolus',
          'The nephron processes filtrate.'),
      _q('Hormone increasing water recovery?', 'ADH', 'Insulin', 'Auxin',
          'ADH increases collecting-duct permeability.'),
      _q('Water moves across collecting ducts by what process?', 'Osmosis',
          'Mitosis', 'Digestion', 'Water follows water potential differences.'),
    ]);

final _immunity = _topic(
    'bio2.regulation.immunity',
    'Immunity, Memory & Vaccines',
    'The immune system can recognize a familiar antigen even after antibody levels have declined.',
    guess: _q(
        'What can persist after an initial response?',
        'Memory cells',
        'Only inflammation',
        'A permanent fever',
        'Long-lived memory cells can respond on re-exposure.'),
    goals: [
      'Compare innate defences with adaptive specificity.',
      'Explain vaccine protection through immune memory.'
    ],
    concept: (
      'Layers of defence',
      'Skin and mucus form barriers. Innate cells such as phagocytes respond quickly to broad patterns. Adaptive B and T cells recognize particular targets called antigens or fragments of them. Plasma cells derived from B cells secrete antibodies that bind targets. Helper T cells coordinate responses; cytotoxic T cells recognize and remove affected cells.'
    ),
    check: (
      'Is an antibody a cell?',
      'No. It is a binding protein secreted by a plasma cell.'
    ),
    application: (
      'Remembering a target',
      'Vaccination gives the adaptive system a chance to recognize an antigen and form memory. Later recognition can lead to a faster, stronger response, reducing risk of illness or severe outcomes. Protection varies. Passive immunity transfers ready-made antibodies, providing temporary protection without creating the recipient’s own memory by that transfer.'
    ),
    diagram: [
      ('First recognition', 'Specific lymphocytes respond → some persist'),
      ('Later recognition', 'Memory cells respond rapidly'),
      ('Passive transfer', 'Antibodies available immediately → decline')
    ],
    example: (
      'An infant receives maternal antibodies. Is this active or passive immunity?',
      'The antibodies were produced by the mother.',
      'Receiving finished proteins does not itself train memory cells.',
      'Passive immunity.'
    ),
    guided: (
      'Identify whether the body made its own response.',
      'Look for evidence of memory.',
      _q(
          'A familiar antigen prompts a quicker response months later. What explains it?',
          'Adaptive memory',
          'Thicker skin',
          'Faster digestion',
          'Specific memory lymphocytes persist after earlier recognition.')
    ),
    traps: [
      (
        'Innate means unimportant.',
        'Barriers and rapid responses act before specific responses expand.'
      ),
      (
        'Protection is a guarantee.',
        'Immune protection varies and can reduce severity without preventing every case.'
      )
    ],
    recap:
        'Innate defences act broadly. Adaptive responses recognize specific antigens. Vaccination can build memory; transferred antibodies give temporary passive protection.',
    practice: [
      _q('Which is a physical barrier?', 'Skin', 'Antibody', 'Memory B cell',
          'Intact skin limits entry.'),
      _q('Which cells secrete antibodies?', 'Plasma cells', 'Red cells',
          'Neurons', 'Activated B cells can become plasma cells.'),
      _q(
          'What is an antigen?',
          'An immune recognition target',
          'A kidney filter',
          'A digestive hormone',
          'Adaptive receptors recognize antigen features.'),
    ],
    mastery: [
      _q(
          'Which response is innate?',
          'Phagocytes responding to broad patterns',
          'Antibody memory',
          'Specific memory T cells',
          'Innate cells recognize shared features rapidly.'),
      _q(
          'What role distinguishes helper T cells?',
          'Coordinating immune responses',
          'Carrying oxygen',
          'Making skin cells',
          'Helper signals support other immune cells.'),
      _q(
          'Which is evidence of active immunity?',
          'Own memory cells formed',
          'Only borrowed antibodies',
          'Mucus present',
          'Active immunity involves the recipient’s response.'),
      _q(
          'Why does passive protection decline?',
          'Received antibodies break down',
          'Antibodies turn into memory cells',
          'Skin loses all barriers',
          'The transfer alone provides no lasting source of replacement.'),
      _q(
          'What vaccine outcome can matter even when illness occurs?',
          'Reduced severity',
          'No adaptive response ever',
          'Identical symptoms guaranteed',
          'Faster recognition can reduce the impact of illness.'),
    ],
    daily: [
      _q(
          'Low circulating antibodies but a rapid later response: why is this possible?',
          'Memory cells remain',
          'Blood no longer has proteins',
          'Skin stores antibodies forever',
          'Antibody amount does not measure all immune memory.'),
      _q(
          'Why might recognition of one antigen not extend to an unrelated one?',
          'Adaptive receptors are selective',
          'Every receptor binds everything',
          'Memory is a physical wall',
          'Different molecular features may require different receptors.'),
    ],
    speed: [
      _q('Broad, rapid defence?', 'Innate', 'Passive only', 'Endocrine',
          'Innate defences recognize broad patterns.'),
      _q('Antibody is which type of molecule?', 'Protein', 'Starch', 'Fat',
          'Antibodies are binding proteins.'),
      _q('Borrowed antibodies give which immunity?', 'Passive', 'Active',
          'Genetic', 'Another individual made the antibodies.'),
    ]);

final _control = _topic(
    'bio2.regulation.control',
    'Nervous & Endocrine Control',
    'Your pupils adjust quickly to light, while blood glucose regulation can continue long after a meal.',
    guess: _q(
        'Which signal normally travels in blood to distant targets?',
        'Hormone',
        'Axon impulse',
        'Synaptic gap',
        'Endocrine cells release hormones into circulation.'),
    goals: [
      'Trace a neural response and an endocrine feedback loop.',
      'Explain why only some cells respond to a circulating signal.'
    ],
    concept: (
      'A directed pathway',
      'A sensory receptor detects change. Sensory neurons carry impulses to the central nervous system, which integrates information. Motor neurons signal effectors such as muscles. Electrical impulses travel along axons. At chemical synapses a neurotransmitter crosses a narrow gap and binds receptors on the receiving cell.'
    ),
    check: (
      'Is a motor neuron the muscle?',
      'No. It carries a command to the muscle, the effector.'
    ),
    application: (
      'A circulating signal',
      'Hormones often act more slowly and for longer than nerve impulses. Only cells with suitable receptors respond. When blood glucose rises, pancreatic beta cells release insulin, encouraging glucose uptake in muscle and storage in the liver. When glucose falls, glucagon promotes liver glucose release.'
    ),
    diagram: [
      ('Neural', 'Receptor → sensory neuron → CNS → motor neuron → muscle'),
      ('Glucose high', 'Insulin → uptake and storage → level falls'),
      ('Glucose low', 'Glucagon → liver releases glucose → level rises')
    ],
    example: (
      'Why does insulin release normally subside after glucose returns towards normal?',
      'Insulin promotes storage and uptake.',
      'The rise that stimulated beta cells becomes smaller.',
      'Negative feedback reduces further insulin release.'
    ),
    guided: (
      'Identify the deviation: glucose is low.',
      'Choose the response that raises it.',
      _q(
          'Which signal promotes liver glucose release between meals?',
          'Glucagon',
          'Insulin',
          'Auxin',
          'Glucagon opposes a fall in blood glucose.')
    ),
    traps: [
      (
        'Every cell responds to every hormone.',
        'A matching receptor is needed.'
      ),
      (
        'Nerves are entirely electrical.',
        'Chemical synapses use neurotransmitters.'
      )
    ],
    recap:
        'Neurons direct rapid signals along pathways. Hormones circulate to receptor-bearing targets. Opposing responses stabilize glucose.',
    practice: [
      _q('Which neuron carries information towards the CNS?', 'Sensory',
          'Motor', 'Muscle fibre', 'Sensory neurons bring input.'),
      _q(
          'What crosses a chemical synaptic gap?',
          'Neurotransmitter',
          'Whole neuron',
          'Axon',
          'The messenger binds postsynaptic receptors.'),
      _q('Which organ releases insulin?', 'Pancreas', 'Lung', 'Bladder',
          'Pancreatic beta cells secrete insulin.'),
    ],
    mastery: [
      _q(
          'Which is the effector in a muscle reflex?',
          'Muscle',
          'Sensory receptor',
          'Synaptic gap',
          'The muscle produces the response.'),
      _q(
          'Why may a cell ignore a hormone passing nearby?',
          'No matching receptor',
          'It contains DNA',
          'Hormones never travel in blood',
          'Detection requires specific binding.'),
      _q(
          'Which sequence counters high glucose?',
          'Insulin → increased storage',
          'Glucagon → glucose release',
          'Insulin → less uptake',
          'Storage reduces circulating glucose.'),
      _q(
          'What normally conducts an electrical impulse away from a neuron’s cell body?',
          'Axon',
          'Blood plasma',
          'Hormone',
          'An axon carries the impulse to terminals.'),
      _q(
          'Why do glucagon and insulin form an opposing pair?',
          'Their effects on glucose differ in direction',
          'Both lower glucose',
          'Both act only at synapses',
          'One raises glucose while the other lowers it.'),
    ],
    daily: [
      _q(
          'Two tissues receive equal hormone concentrations but only one responds. Which difference best explains this?',
          'Receptor expression',
          'Distance from the Sun',
          'Number of chromosomes alone',
          'The signal must bind a suitable receptor.'),
      _q(
          'Why can one endocrine signal coordinate distant tissues?',
          'Blood distributes the signal',
          'Every organ shares one axon',
          'Hormones stay inside glands',
          'Circulation reaches many targets with suitable receptors.'),
    ],
    speed: [
      _q('Signal released by an endocrine gland?', 'Hormone', 'Axon',
          'Platelet', 'Endocrine cells release hormones.'),
      _q('Hormone lowering blood glucose?', 'Insulin', 'Glucagon', 'ADH',
          'Insulin favours uptake and storage.'),
      _q('Neuron carrying commands to muscles?', 'Motor', 'Sensory',
          'Photoreceptor', 'Motor neurons supply effectors.'),
    ]);

final _development = _topic(
    'bio2.regulation.development',
    'Reproduction & Development',
    'A single fertilized cell gives rise to skin, nerve and muscle. How do more cells become different cells?',
    guess: _q(
        'What produces different cell identities?',
        'Differentiation',
        'Fertilization alone',
        'Random loss of all genes',
        'Cells adopt different patterns of gene activity.'),
    goals: [
      'Compare inheritance in sexual and asexual reproduction.',
      'Connect early animal development with tissue formation.'
    ],
    concept: (
      'Continuity and variation',
      'Asexual reproduction, such as strawberry runners, can produce genetically similar offspring without gamete fusion. In sexual reproduction, meiosis generates varied haploid products through independent assortment and crossing over. At fertilization, two haploid gametes unite to form a diploid zygote.'
    ),
    check: (
      'Why do siblings usually differ genetically?',
      'Meiosis reshuffles inherited variants and different gametes unite.'
    ),
    application: (
      'Building a body',
      'During early cleavage a zygote divides by mitosis into smaller cells with little increase in overall size. Gastrulation rearranges cells into germ layers. Signals and selective gene activity guide differentiation. In humans the placenta permits exchange between maternal and fetal circulations, which normally remain separate.'
    ),
    diagram: [
      ('Ectoderm', 'Epidermis and nervous system'),
      ('Mesoderm', 'Limb muscles and bones'),
      ('Endoderm', 'Most digestive and respiratory linings')
    ],
    example: (
      'How can an eight-cell embryo be about the same size as the zygote?',
      'Three equal cleavage rounds produce 2 → 4 → 8 cells.',
      'The original cytoplasm is partitioned among more cells.',
      'Each cell has about one eighth of the starting volume.'
    ),
    guided: (
      'Each gamete contributes one set.',
      'Add the two haploid counts.',
      _q('Each gamete carries 12 chromosomes. How many in the zygote?', '24',
          '12', '6', 'Fertilization combines two sets of 12.')
    ),
    traps: [
      ('Cleavage is meiosis.', 'Cleavage uses mitosis after fertilization.'),
      (
        'All organs arise from one layer.',
        'Different tissues in an organ can have different origins.'
      )
    ],
    recap:
        'Meiosis and fertilization combine inherited variation. Cleavage increases cell number, gastrulation organizes layers and differentiation specializes cells.',
    practice: [
      _q(
          'A strawberry runner illustrates what?',
          'Asexual reproduction',
          'Fertilization',
          'Gastrulation',
          'A new plant arises without gamete fusion.'),
      _q('What is the first cell after gamete fusion?', 'Zygote', 'Neuron',
          'Gamete', 'Gametes unite into a zygote.'),
      _q('What organizes germ layers?', 'Gastrulation', 'Ovulation',
          'Respiration', 'Cells rearrange during gastrulation.'),
    ],
    mastery: [
      _q(
          'Which process shuffles chromosome pairs before fertilization?',
          'Independent assortment',
          'Cleavage',
          'Placental exchange',
          'Pairs orient independently in meiosis I.'),
      _q('Which layer contributes to the nervous system?', 'Ectoderm',
          'Mesoderm', 'Endoderm', 'Nervous tissue develops from ectoderm.'),
      _q(
          'Which pair of human tissues shares a mesodermal origin?',
          'Limb bone and skeletal muscle',
          'Epidermis and gut lining',
          'Nerves and epidermis',
          'Limb bones and skeletal muscles develop from mesoderm. Some skull bones instead come from neural crest cells.'),
      _q('How many cells after four complete doubling rounds from one zygote?',
          '16', '8', '4', '1 → 2 → 4 → 8 → 16.'),
      _q(
          'How does oxygen normally reach fetal blood from maternal blood?',
          'Exchange across placental tissue',
          'Both circulations become one',
          'Fetal lungs breathe air',
          'Oxygen crosses a barrier between the circulations.'),
    ],
    daily: [
      _q(
          'Why can a gut lining and its surrounding muscle have different developmental origins?',
          'Several germ layers contribute to one organ',
          'Each organ has one tissue',
          'Muscle is never specialized',
          'Most gut lining is endodermal while muscle is mesodermal.'),
      _q(
          'Why can a runner and parent differ slightly despite asexual reproduction?',
          'New mutations can occur',
          'Gametes must have fused',
          'Their chromosome numbers must halve',
          'DNA copying is not perfectly error-free.'),
    ],
    speed: [
      _q('Gamete fusion?', 'Fertilization', 'Cleavage', 'Transpiration',
          'Fusion forms a zygote.'),
      _q('Early divisions without much overall growth?', 'Cleavage',
          'Gastrulation', 'Meiosis', 'Cleavage partitions cytoplasm.'),
      _q('Origin of most gut lining?', 'Endoderm', 'Ectoderm', 'Mesoderm',
          'Endoderm forms much digestive epithelium.'),
    ]);
