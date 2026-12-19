import '../domain/science_extension.dart';

const biologyExtensions = <String, ScienceExtension>{
  'bio1.cells.theory': ScienceExtension(
    'Connect historical evidence and microscope limits to modern cell theory',
    'What could the cork drawing prove?',
    'Hooke saw compartments in dead cork, not living contents. Van Leeuwenhoek saw living single cells. Schleiden and Schwann extended cellular organization to plants and animals; Virchow popularized the idea that cells come from cells. Modern accounts add inheritance of DNA to cellular composition, function and continuity. Evidence has limits: a light image resolving gaps down to 200 nm cannot separate walls 80 nm apart, even if enlarged.',
    [
      ('Light image', '200 nm limit: gap unresolved'),
      ('Electron image', '5 nm limit: 80 nm gap resolved')
    ],
    [
      ExamProblem(
          'A historical drawing shows empty cork compartments but no division. Which claim has direct support?',
          'Cork has repeated structural units',
          'Each unit is alive in the drawing',
          'Each unit passed DNA to offspring',
          'The visible walls mark repeated boundaries. Neither activity nor inheritance is shown.',
          'An empty outline is not evidence of a living cell dividing.',
          feedback: (
            'Walls can remain after the contents die. Look for evidence of living activity before inferring that a cell is alive.',
            'To support inheritance you would need evidence linking parent and daughter cells. A single outline cannot show that transfer.'
          )),
      ExamProblem(
          'A moving cell changes shape every second. Its outline spans 8 µm. Which record best shows the change?',
          'Live light images every 0.2 s at 0.3 µm resolution',
          'One fixed electron image at 2 nm resolution',
          'One enlarged drawing of the initial outline',
          'The outline is much larger than 0.3 µm and five frames per second record its motion.',
          'Fine spatial detail cannot supply missing time points.'),
    ],
  ),
  'bio1.cells.organelles': ScienceExtension(
    'Compare scaled cell diagrams with evidence of internal compartments',
    'Two portraits of equal width',
    'Two cells each fill a 6 cm panel. A spans three bars of 1 µm each; B spans three bars of 8 µm each. B is 24 ÷ 3 = 8 times as wide in life. A shows DNA in a nucleoid, B a nucleus with an envelope. The envelope, rather than the size difference, supports classifying B as eukaryotic.',
    [('A: nucleoid', '3 µm across'), ('B: enclosed nucleus', '24 µm across')],
    [
      ExamProblem(
          'A 4 µm cell and a 20 µm cell both appear 40 mm wide. Which image has greater magnification?',
          'The smaller cell, by a factor of five',
          'The larger cell, by a factor of five',
          'Both have equal magnification',
          'Equal image widths require 20 ÷ 4 = 5 times as much enlargement for the smaller cell.',
          'Matching printed sizes need not represent matching scales.'),
      ExamProblem(
          'A tiny single-celled pond organism has a nuclear envelope and a cell wall. What follows?',
          'It is eukaryotic',
          'It is bacterial because it has a wall',
          'It must be a multicellular plant',
          'An enclosed nucleus indicates eukaryotic organization even in a single cell.',
          'Cell walls occur in several groups and do not establish plant identity.'),
    ],
    prerequisite: 'bio1.cells.theory',
  ),
  'bio1.cells.tissues': ScienceExtension(
    'Relate the organization of four animal tissues to organ function',
    'How an airway keeps its shape',
    'A bronchus contains four tissue types. Ciliated epithelium moves mucus along its lining. Cartilage, a connective tissue, supports the wall. Nervous tissue signals smooth muscle, which changes the airway radius. A radius change from 4 to 2 mm leaves one quarter of the opening area because circular area depends on radius squared.',
    [
      ('Radius 4 mm', 'Opening area 16π mm²'),
      ('Radius 2 mm', 'Opening area 4π mm²')
    ],
    [
      ExamProblem(
          'In a bronchus, mucus stops travelling along the surface but the wall stays supported. Which function is most directly impaired?',
          'Cilia moving on lining cells',
          'Cartilage resisting collapse',
          'Smooth muscle narrowing the tube',
          'Coordinated beating of epithelial cilia moves the mucus layer.',
          'Support from connective tissue keeps a passage open but does not sweep its surface.'),
      ExamProblem(
          'A circular vessel narrows from radius 3 mm to 2 mm after a nerve signal. Which tissue actively narrows it and what fraction of area remains?',
          'Smooth muscle; 4/9',
          'Smooth muscle; 2/3',
          'Nervous tissue; 4/9',
          'Muscle supplies tension. The area ratio is 2² ÷ 3² = 4/9.',
          'A nerve carries the command; the contractile tissue changes the radius.'),
    ],
    prerequisite: 'bio1.cells.organelles',
  ),
  'bio1.cells.division': ScienceExtension(
    'Distinguish chromosome copying, nuclear division and cell separation',
    'Two nuclei in one cell',
    'A growing root cell with 10 chromosomes passes through interphase: growth in G1, DNA copying in S and preparation in G2. Mitosis in M phase sorts the 20 chromatids into two nuclei of 10 chromosomes each. Until cytokinesis separates the cytoplasm there can still be one cell. In contrast, typical bacterial binary fission partitions copied DNA without dividing a nucleus.',
    [
      ('After S phase', '10 chromosomes, 20 chromatids'),
      ('After mitosis', '10 chromosomes per nucleus')
    ],
    [
      ExamProblem(
          'A 16-chromosome body cell completes normal mitosis but not cytokinesis. What is present immediately afterwards?',
          'One cell with two nuclei of 16 each',
          'Two cells with eight chromosomes each',
          'One nucleus with 16 paired sisters',
          'Mitosis preserves chromosome number per nucleus. The cytoplasm has not separated.',
          'Two daughter nuclei do not by themselves make two daughter cells.'),
      ExamProblem(
          'A diagram shows a nucleoid copied and partitioned as a bacterium becomes two cells. Why is this not mitosis?',
          'No membrane-bound nucleus divides',
          'There is no inherited DNA',
          'Chromosome sets must be halved',
          'Binary fission distributes genetic material without nuclear division.',
          'The appearance of two descendants does not identify the division mechanism.'),
    ],
    prerequisite: 'bio1.cells.organelles',
  ),
  'bio1.cells.transport': ScienceExtension(
    'Explain membrane balance during vesicle transport',
    'A membrane that gains and loses area',
    'A gland cell exports large protein packages by exocytosis: each vesicle fuses with the surface and adds membrane. Endocytosis brings material inward in a pocket of surface membrane. If fusion adds 18 µm² and inward budding removes 15 µm², surface area gains 3 µm², ignoring other changes. Both processes require energy but neither threads a package through an ion channel.',
    [
      ('Exocytosis', '+18 µm² at the surface'),
      ('Endocytosis', '−15 µm² at the surface')
    ],
    [
      ExamProblem(
          'A cell maintains constant surface area while 12 vesicles each add 2 µm². How much surface must endocytosis remove if nothing else changes?',
          '24 µm²',
          '6 µm²',
          '0 µm²',
          'Fusion adds 12 × 2 = 24 µm². Equal removal offsets that gain.',
          'A steady surface can hide a large exchange of membrane.'),
      ExamProblem(
          'A large droplet outside a cell ends up surrounded by a pocket pinched off from the cell surface. Which mechanism fits?',
          'Endocytosis',
          'Facilitated diffusion',
          'An ion pump moving uphill',
          'The pocket encloses external material and moves inward as a vesicle.',
          'Energy use alone does not identify a pump; pumps transport selected solutes across a membrane.'),
    ],
    prerequisite: 'bio1.cells.organelles',
  ),
  'bio1.energy.enzymes': ScienceExtension(
    'Connect enzyme catalysis to digestion and osmotic balance',
    'One sugar becomes two',
    'Lactase at the intestinal lining helps split lactose into glucose and galactose. If 7 of 10 lactose molecules split before absorption, 3 remain and 14 smaller sugar molecules appear. The products are readily absorbed. Unabsorbed lactose can retain water in the intestine by osmosis, explaining why reduced enzyme activity can affect water balance.',
    [
      ('Before absorption', '3 lactose + 14 smaller sugars'),
      ('After products leave', '3 lactose still in the lumen')
    ],
    [
      ExamProblem(
          'Of 16 lactose molecules, 10 split into glucose and galactose. Before absorption, how many sugar molecules of all kinds are present?',
          '26',
          '20',
          '32',
          'Six remain intact and ten pairs of products add twenty: 6 + 20 = 26.',
          'Counting only the products omits the remaining substrate.'),
      ExamProblem(
          'At equal pressure, two intestinal regions contain equal amounts of water and otherwise identical solutes. One retains more nonabsorbed sugar. What does this favour?',
          'More water retained on the sugar-rich side',
          'Water moving away from the sugar-rich side',
          'No effect because sugar is uncharged',
          'Additional dissolved particles lower water potential on that side, favouring water entry across a water-permeable lining.',
          'Osmotic effects do not require charged particles.'),
    ],
    prerequisite: 'bio1.cells.transport',
  ),
  'bio1.energy.photosynthesis': ScienceExtension(
    'Balance carbon fixation against carbon returned to the air',
    'Does every leaf become a carbon store?',
    'Chlorophyll captures light and accessory pigments broaden the wavelengths absorbed. Light reactions supply energy carriers for carbon fixation. The net summary 6CO₂ + 6H₂O → C₆H₁₂O₆ + 6O₂ represents one glucose equivalent, not a single reaction. A grove fixing 120 kg of carbon and returning 85 kg by respiration and decay gains 35 kg of carbon if no material crosses its boundary otherwise.',
    [
      ('Gross carbon fixed', '120 kg C this month'),
      ('Net carbon retained', '120 − 85 = 35 kg C')
    ],
    [
      ExamProblem(
          'In the net photosynthesis equation, how many CO₂ molecules supply carbon for four six-carbon sugar molecules?',
          '24',
          '6',
          '12',
          'Four sugars contain 4 × 6 = 24 carbon atoms. Each CO₂ supplies one.',
          'The two oxygen atoms in CO₂ do not double its carbon contribution.'),
      ExamProblem(
          'A park fixes 90 tonnes of carbon in a year. Respiration including decay returns 70 tonnes and exported wood carries 8 tonnes away. What is the change in carbon inside the park?',
          'Gain of 12 tonnes',
          'Gain of 20 tonnes',
          'Gain of 28 tonnes',
          'Both returns to air and exported wood leave the park: 90 − 70 − 8 = 12.',
          'Carbon stored in wood elsewhere is outside the stated boundary.'),
    ],
    prerequisite: 'bio1.cells.organelles',
  ),
  'bio1.energy.respiration': ScienceExtension(
    'Trace carbon loss and connect mitochondrial folds with ATP supply',
    'Where did the six carbons go?',
    'Glycolysis leaves all six glucose carbons in two pyruvates. Conversion to two acetyl-CoA releases two CO₂. Two turns of the citric acid cycle release four more CO₂ in net accounting, not necessarily the same incoming atoms. Electron carriers feed a chain on the folded inner membrane. More folds provide room for the chain and ATP synthase, which couples proton flow to ATP formation by chemiosmosis.',
    [
      ('Pyruvate to acetyl-CoA', '2 CO₂ per glucose'),
      ('Citric acid cycle', '4 CO₂ per glucose, net')
    ],
    [
      ExamProblem(
          'Three glucose molecules undergo complete aerobic breakdown. How many CO₂ molecules are released during conversion of pyruvate to acetyl-CoA alone?',
          '6',
          '12',
          '18',
          'Each glucose gives two pyruvates and each loses one carbon at this stage: 3 × 2 = 6.',
          'The full carbon total includes later releases in the cycle.'),
      ExamProblem(
          'Two mitochondria have equal volume and equal ATP synthase density per unit inner membrane. One has 50% more inner membrane. What follows?',
          'It has 50% more ATP synthase complexes',
          'It must make 50% more ATP every second',
          'It has the same number of complexes',
          'Number equals density times area. Multiplying area by 1.5 multiplies the count by 1.5.',
          'Capacity is not actual output; proton flow and available ADP also matter.'),
    ],
    prerequisite: 'bio1.energy.enzymes',
  ),
  'bio1.energetics.atp': ScienceExtension(
    'Link cellular energy turnover to signalling and everyday activity',
    'The energy cost of listening',
    'Even while the listener sits still, nerve cells spend ATP maintaining ion differences. A sodium–potassium pump moves three sodium ions out and two potassium ions in per ATP used. For 60 sodium ions exported, 60 ÷ 3 = 20 cycles use 20 ATP and import 40 potassium ions. This accounts for pump work only, not the entire energy budget of the brain.',
    [
      ('Per ATP', '3 sodium out, 2 potassium in'),
      ('20 cycles', '60 out, 40 in')
    ],
    [
      ExamProblem(
          'A pump imports 2 potassium ions and exports 3 sodium ions per ATP. How many ATP does it use to import 36 potassium ions?',
          '18',
          '12',
          '72',
          'The import count is two per cycle, so 36 ÷ 2 = 18 cycles.',
          'The factor of three belongs to sodium export.'),
      ExamProblem(
          'A resting nerve cell uses 45 ATP units for pumps and 15 for other work each second. Its ATP pool is steady. What fraction of regenerated ATP supports pumps?',
          '75%',
          '33⅓%',
          '25%',
          'Regeneration matches total use of 60 units per second. Pumps account for 45 ÷ 60.',
          'A stable pool means replacement keeps pace, not that the cell is inactive.'),
    ],
    prerequisite: 'bio1.energy.respiration',
  ),
  'bio2.systems.plants': ScienceExtension(
    'Distinguish simple and complex plant tissues in crop production',
    'Why a full root does not guarantee full grains',
    'A rice stem contains storage parenchyma, a simple permanent tissue made chiefly of one cell type. Complex tissues combine cell types: xylem brings root water and minerals to shoots, while phloem carries sugars from sources to sinks. A leaf exporting 50 sugar units to grains, roots and young leaves has only 32 for grains if roots receive 11 and young leaves 7. Grain filling depends on more than water supply.',
    [('Leaf export', '50 sugar units'), ('Other sinks', '11 + 7 = 18 units')],
    [
      ExamProblem(
          'A rice shoot exports 80 sugar units. Roots receive 20 and new leaves receive 12. Which tissue delivers the entire remainder to developing grain, and how much?',
          'Phloem, 48 units',
          'Xylem, 48 units',
          'Phloem, 68 units',
          'Sugar travels in phloem. The remaining share is 80 − 20 − 12 = 48.',
          'Roots can import sugar even while supplying water.'),
      ExamProblem(
          'A plant tissue contains conducting sieve elements and companion cells that support them. Why is this a complex permanent tissue?',
          'Several differentiated cell types cooperate',
          'Its cells must all be dividing',
          'It extends through more than one organ',
          'The two different cell types work together in phloem transport.',
          'Simple versus complex refers to cell types, not the length of the tissue.'),
    ],
    prerequisite: 'bio1.cells.tissues',
  ),
  'bio2.systems.exchange': ScienceExtension(
    'Explain how chronic airway and air-sac changes affect oxygen exchange',
    'Breathing faster, exchanging less',
    'Long-term exposure to tobacco smoke raises the risk of chronic obstructive pulmonary disease. Narrow airways can limit ventilation; emphysema destroys partitions between air sacs, reducing exchange area. In a simple diffusion model, rate is proportional to area × pressure difference ÷ thickness. Losing 40% of area at unchanged gradient and thickness leaves 60% of the former transfer rate, even if the enlarged air spaces still contain air.',
    [
      ('Original area index', '100'),
      ('Reduced area index', '60 at the same gradient')
    ],
    [
      ExamProblem(
          'Air sacs retain 70% of their original area. At unchanged pressure difference and barrier thickness, an initial diffusion rate of 50 units/min becomes what?',
          '35 units/min',
          '15 units/min',
          '50 units/min',
          'The remaining fraction multiplies the initial rate: 0.70 × 50 = 35.',
          'Fifteen units per minute is the loss, not the remaining rate.'),
      ExamProblem(
          'An intestinal fold doubles the exchange area but the diffusion distance also doubles. At a fixed gradient, what happens to passive transfer proportional to area divided by distance?',
          'It stays the same',
          'It doubles',
          'It falls to one quarter',
          'The new ratio is 2 × area divided by 2 × distance. The factors cancel.',
          'More area alone does not guarantee faster transfer when the barrier changes too.'),
    ],
    prerequisite: 'bio1.cells.tissues',
  ),
  'bio2.systems.circulation': ScienceExtension(
    'Combine blood flow with oxygen content to explain tissue supply',
    'Two runners with the same pulse',
    'At 100 beats/min and 80 mL per beat, each heart pumps 8 L/min. Arterial blood carrying 180 mL oxygen per litre delivers 8 × 180 = 1,440 mL oxygen per minute. At 150 mL/L it delivers 1,200 mL/min. Lung exchange and haemoglobin loading determine how much oxygen each litre carries. Some oxygen returns in venous blood, so delivery exceeds tissue use.',
    [('Runner A', '8 L/min × 180 mL/L'), ('Runner B', '8 L/min × 150 mL/L')],
    [
      ExamProblem(
          'A heart pumps 70 mL per beat at 100 beats/min. Arterial oxygen content is 160 mL/L. What is the oxygen delivery rate?',
          '1,120 mL/min',
          '112 mL/min',
          '7,000 mL/min',
          'Output is 7,000 mL blood/min or 7 L/min. Multiply 7 by 160.',
          'A volume of pumped blood is not the volume of oxygen it carries.'),
      ExamProblem(
          'Blood enters a muscle with 190 mL oxygen per litre and leaves with 130 mL/L. At 2 L/min of flow, how much oxygen does the muscle take up?',
          '120 mL/min',
          '380 mL/min',
          '60 mL/min',
          'Each litre loses 190 − 130 = 60 mL. Two litres supply 120 mL each minute.',
          'Incoming oxygen includes some that leaves without being used.'),
    ],
    prerequisite: 'bio2.systems.exchange',
  ),
  'bio2.regulation.kidney': ScienceExtension(
    'Connect blood glucose regulation, kidney transport and water balance',
    'When recovery cannot keep up',
    'In a simplified kidney, glucose carriers return at most 90 units per minute to blood. A filtered load of 75 can all return, but at 110 at least 20 remain in the tubule without secretion. Persistent high blood glucose in diabetes can raise the filtered load. Unrecovered glucose holds water in the tubule, so more water may leave despite signals to conserve it.',
    [
      ('Filtered glucose', '110 units/min'),
      ('Maximum recovery', '90 units/min')
    ],
    [
      ExamProblem(
          'A kidney filters 145 units of glucose per minute, recovers up to 120 and secretes none. At full recovery capacity, what fraction of the filtered load leaves in urine?',
          '25/145',
          '120/145',
          '25/120',
          'Excretion is 145 − 120 = 25. Compare this with the full filtered load of 145.',
          'The recovery limit is not the amount originally filtered.'),
      ExamProblem(
          'During persistent high blood glucose, urine contains abundant glucose and water despite a strong ADH signal. What explains this combination?',
          'Glucose remaining in the tubule opposes water recovery',
          'ADH normally pumps glucose into urine',
          'Glucose makes the tubule fluid more dilute',
          'Unrecovered glucose lowers tubular water potential, reducing the drive for water to leave the tubule.',
          'ADH increases water permeability; it cannot guarantee a particular volume of water recovery.'),
    ],
    prerequisite: 'bio1.cells.transport',
  ),
  'bio2.regulation.immunity': ScienceExtension(
    'Relate lymphatic drainage to immune surveillance and circulation',
    'The return route through a lymph node',
    'Fluid leaving blood capillaries bathes tissue cells. Lymphatic vessels collect excess fluid and carry it through lymph nodes, where immune cells can encounter antigens, before it returns to veins. If a tissue gains 12 mL of fluid from capillaries after local reabsorption but lymph drains only 9 mL in the same hour, 3 mL accumulates. Swelling alone does not identify an immune cause.',
    [
      ('Net capillary input', '12 mL in one hour'),
      ('Lymphatic return', '9 mL in one hour')
    ],
    [
      ExamProblem(
          'A tissue gains a net 5 mL/h from blood and loses 3 mL/h to lymph. With no other changes, how much extra fluid is present after four hours?',
          '8 mL',
          '2 mL',
          '12 mL',
          'Net retention is 5 − 3 = 2 mL each hour, or 8 mL over four hours.',
          'Drainage is fluid leaving the tissue, not its accumulated volume.'),
      ExamProblem(
          'Lymph returns fluid normally, but a later response to a familiar antigen is unusually rapid. Which feature explains the speed rather than the drainage?',
          'Antigen-specific memory cells',
          'A larger volume of tissue fluid',
          'One-way valves in lymph vessels',
          'Memory cells recognize a previously encountered target and can respond rapidly.',
          'Fluid transport helps bring materials together but does not encode antigen specificity.'),
    ],
    prerequisite: 'bio2.systems.circulation',
  ),
  'bio2.regulation.control': ScienceExtension(
    'Trace negative feedback from temperature sensors to effectors',
    'A humid afternoon in the gym',
    'Temperature-sensitive cells provide signals to the hypothalamus. When core temperature rises, nerve signals promote sweating and greater skin blood flow. Evaporating sweat transfers heat away. If 300 g of sweat forms but only 120 g evaporates, just 40% contributes to evaporative cooling. Humid air can slow evaporation even when the glands respond strongly.',
    [('Sweat produced', '300 g'), ('Sweat evaporated', '120 g, or 40%')],
    [
      ExamProblem(
          'Athlete A produces 400 g of sweat and 25% evaporates. Athlete B produces 240 g and 50% evaporates. Whose evaporation removes more heat, at equal heat loss per gram?',
          'B, by 20 g of evaporation',
          'A, by 160 g of evaporation',
          'Both evaporate 100 g',
          'A evaporates 100 g and B evaporates 120 g. B therefore loses more heat this way.',
          'Sweat that drips away does not provide the same evaporative cooling.'),
      ExamProblem(
          'After a meal, glucose rises, insulin secretion increases and glucose returns towards its previous range. What makes this like cooling through sweating?',
          'The response reduces the original deviation',
          'Both signals travel only along nerves',
          'Both responses increase the initial change',
          'Insulin helps lower raised glucose, just as evaporative cooling opposes a temperature rise.',
          'Negative feedback describes the effect on the disturbance, not the route of the signal.'),
    ],
    prerequisite: 'bio1.cells.tissues',
  ),
  'bio2.regulation.development': ScienceExtension(
    'Explain how differentiated tissues cooperate in a developing organ',
    'A tube that can move food',
    'In the developing intestine, endoderm gives rise to most lining cells, mesoderm contributes smooth muscle and connective tissue, and neural crest cells from ectoderm contribute enteric neurons. In a model segment, 60 lining cells and 40 muscle cells have the same inherited genome. The 60% lining fraction describes cell count, not the fraction of DNA devoted to absorption.',
    [
      ('Inner surface', '60 absorptive lining cells'),
      ('Moving wall', '40 smooth muscle cells')
    ],
    [
      ExamProblem(
          'A developing intestinal wall has normal endoderm-derived lining but little mesoderm-derived smooth muscle. Which action is most directly weakened?',
          'Propelling contents along the tube',
          'Forming the lining from endoderm',
          'Sending an impulse along an intact neuron',
          'Smooth muscle contracts in waves to move the contents forward.',
          'A functional surface does not replace a missing contractile layer.'),
      ExamProblem(
          'A heart contains 30 nerve cells and 270 muscle cells in a simplified model. What does the 10% nerve-cell fraction tell us?',
          'One in ten counted cells is a nerve cell',
          'Only 10% of each cell’s DNA is inherited',
          'Nerves perform exactly 10% of cardiac work',
          'Thirty divided by the total of 300 is 0.10. This is a count by cell identity.',
          'Cell abundance alone measures neither genetic similarity nor contribution to function.'),
    ],
    prerequisite: 'bio1.cells.division',
  ),
  'bio1.movement.bones': ScienceExtension(
    'Connect skeletal support with the living cells of connective tissue',
    'The changing wall of a forearm bone',
    'Beneath the elbow joint, the ulna is continually remodelled. Osteoclasts remove older bone matrix and osteoblasts deposit new matrix. In one model region, removal of 8 mm³ and deposition of 11 mm³ give a net gain of 3 mm³. Mineral and collagen contribute different mechanical properties, so greater volume alone does not establish greater strength.',
    [('Osteoclast removal', '8 mm³'), ('Osteoblast deposition', '11 mm³')],
    [
      ExamProblem(
          'A region under the olecranon gains 4 mm³ of matrix while osteoclasts remove 7 mm³. How much matrix did osteoblasts deposit?',
          '11 mm³',
          '3 mm³',
          '7 mm³',
          'Deposition minus 7 equals 4, so deposition is 11 mm³.',
          'Net growth leaves out the material replaced during turnover.'),
      ExamProblem(
          'Two humerus shafts have the same dimensions and mineral content. One has less intact collagen. Which property is most directly at risk?',
          'Resistance to tension on the stretched side',
          'Lubrication of the joint space',
          'Rotation of the radial head within its ligament ring',
          'Collagen fibres help the matrix withstand pulling forces during bending.',
          'Identical mineral content does not imply identical fibre reinforcement.'),
    ],
    prerequisite: 'bio1.cells.tissues',
  ),
  'bio1.movement.joints': ScienceExtension(
    'Explain how articular cartilage spreads a joint load',
    'The same force on a smaller patch',
    'At the bent elbow, cartilage helps distribute contact force between the humerus and ulna. Average pressure equals perpendicular force divided by contact area. For 90 N over 3 cm² the average is 30 N/cm². Across only 2 cm² it rises to 45 N/cm². Joint fluid limits friction during sliding, a different role from distributing the load.',
    [
      ('Broad contact', '90 ÷ 3 = 30 N/cm²'),
      ('Narrow contact', '90 ÷ 2 = 45 N/cm²')
    ],
    [
      ExamProblem(
          'A hinge joint carries a 120 N normal force. Contact area grows from 2 to 4 cm². How does average pressure change?',
          '60 to 30 N/cm²',
          '30 to 60 N/cm²',
          '60 to 60 N/cm²',
          'Divide the same force by each area. Twice the area halves average pressure.',
          'Pressure can change even when the total force is unchanged.'),
      ExamProblem(
          'A model elbow has normal contact area and lubrication but opens sideways too far under a small load. What is most likely missing?',
          'A stabilizing ligament',
          'The smooth cartilage layer',
          'The lubricating fluid',
          'Ligaments resist movement beyond the normal range and help guide the hinge.',
          'Low friction and well-distributed pressure do not by themselves constrain sideways motion.'),
    ],
    prerequisite: 'bio1.movement.bones',
  ),
  'bio1.movement.muscles': ScienceExtension(
    'Connect motor neuron signals with graded skeletal muscle force',
    'How a hand changes its grip',
    'A motor unit consists of one motor neuron and the muscle fibres it controls. A stronger grip can recruit more units. If three active units contribute 2, 3 and 5 N in the same direction, their combined pull is 10 N. Recruiting another 2 N unit raises force by 20% even if the fingers remain still and the muscles act isometrically.',
    [
      ('Three active units', '2 + 3 + 5 = 10 N'),
      ('Four active units', '12 N at unchanged length')
    ],
    [
      ExamProblem(
          'A muscle holds its length while active units exert 4 N and 6 N. Another 5 N unit joins them in the same direction. Which description fits?',
          '15 N, isometric',
          '15 N, concentric',
          '5 N, eccentric',
          'The forces add to 15 N. The unchanged length makes the action isometric.',
          'Greater tension does not require shortening.'),
      ExamProblem(
          'A pianist needs especially fine increments of finger force. All fibres contribute equal force. Which arrangement gives the smallest change when one additional motor unit is recruited?',
          '5 fibres per motor neuron',
          '50 fibres per motor neuron',
          '500 fibres per motor neuron',
          'Recruiting a unit activates its fibres together. A smaller group adds a smaller increment.',
          'The largest unit gives a larger step in force, not finer control.'),
    ],
    prerequisite: 'bio2.regulation.control',
  ),
  'bio1.movement.levers': ScienceExtension(
    'Balance opposing muscle and load torques at a joint',
    'Why a steady elbow can use extra effort',
    'A bag creates 3 N·m of extension torque. If the triceps also pulls with 20 N at a 0.025 m moment arm, it adds 0.5 N·m in the same direction. The flexors must balance 3.5 N·m, so at a 0.05 m moment arm their force is 70 N. Coactivation can steady the joint while increasing the required muscle force.',
    [
      ('Extension torque', '3 + 0.5 = 3.5 N·m'),
      ('Flexor pull', '3.5 ÷ 0.05 = 70 N')
    ],
    [
      ExamProblem(
          'A load and triceps exert 2.4 and 0.8 N·m of extension torque. Only a flexor with a 4 cm moment arm opposes them. What pull balances the elbow?',
          '80 N',
          '40 N',
          '60 N',
          'Both extension torques add. Divide 3.2 N·m by 0.04 m to get 80 N.',
          'Subtracting the triceps torque would treat it as a flexor.'),
      ExamProblem(
          'A support supplies 1 N·m of flexion torque against a 3 N·m extension load. What flexor pull at a 5 cm moment arm supplies the rest, with no other torques?',
          '40 N',
          '80 N',
          '60 N',
          'The support helps the flexor, leaving 3 − 1 = 2 N·m. Divide by 0.05 m.',
          'An assisting torque reduces the muscular demand even if the load stays fixed.'),
    ],
    prerequisite: 'bio1.movement.muscles',
  ),
  'bio3.inheritance.mendel': ScienceExtension(
    'Combine independent probabilities for two inherited traits',
    'Two traits in a pea family',
    'In a pea pedigree, both parents are RrYy. Round seeds need at least one R; yellow seeds need at least one Y. The loci assort independently. Each trait has a 3/4 chance of the dominant appearance, so 3/4 × 3/4 = 9/16 of offspring are expected to be round and yellow. The remaining seven parts include three other appearances, not just double recessives.',
    [
      ('Round and yellow', '9 of 16 expected'),
      ('Wrinkled and green', '1 of 16 expected')
    ],
    [
      ExamProblem(
          'For two RrYy parents with independent loci, round requires R and green requires yy. Among 160 offspring, how many are expected to be round and green?',
          '30',
          '90',
          '10',
          'Round has probability 3/4 and yy has probability 1/4. Their product is 3/16, giving 30.',
          'The 9/16 class shows both dominant phenotypes, not one recessive phenotype.'),
      ExamProblem(
          'In a pedigree with independent autosomal loci, one parent is AaBb and the other aaBb. What is the probability of an aabb child?',
          '1/8',
          '1/16',
          '3/4',
          'Aa and aa give a 1/2 chance of aa. Two Bb parents give a 1/4 chance of bb. Multiply to get 1/8.',
          'Do not assume that both parents are heterozygous at both loci.'),
    ],
    prerequisite: 'bio1.cells.division',
  ),
  'bio3.inheritance.patterns': ScienceExtension(
    'Separate sex-influenced expression from sex-linked inheritance',
    'The same genotype, different horn patterns',
    'In a simplified sheep pedigree, an autosomal horn allele H shows in Hh males but not Hh females. HH animals of either sex have horns and hh animals do not. With two Hh parents the expected HH:Hh:hh ratio is 1:2:1 in each sex. Thus 3/4 of males but only 1/4 of females show horns. The difference is expression, not which chromosome carries H.',
    [('Males with horns', 'HH or Hh'), ('Females with horns', 'HH only')],
    [
      ExamProblem(
          'Two Hh sheep have 40 female offspring in a pedigree model. Only HH females show horns. How many horned females are expected?',
          '10',
          '20',
          '30',
          'The HH probability is 1/2 × 1/2 = 1/4, giving 10 of the 40 females.',
          'The group already consists of females; do not halve it again.'),
      ExamProblem(
          'A trait is more frequent in males. Its allele is known to lie on chromosome 7, an autosome, and the same genotype is expressed differently by sex. Which interpretation fits?',
          'Sex-influenced expression',
          'Inheritance on the Y chromosome',
          'Inheritance on the X chromosome',
          'The chromosome location establishes autosomal inheritance while the difference concerns phenotype.',
          'Unequal frequency across sexes alone does not show sex linkage.'),
    ],
    prerequisite: 'bio3.inheritance.mendel',
  ),
  'bio3.inheritance.chromosomes': ScienceExtension(
    'Distinguish chromosome number from structural rearrangement',
    'A chromosome count misses a change',
    'A diagram labels a chromosome arm A–B–C–D–E. An arm reading A–D–C–B–E has one copy of every block but the middle interval is reversed: an inversion. A–B–D–E instead lacks C, a deletion. Both could occur in a cell with 46 chromosomes. By contrast, three whole copies of chromosome 21 in an otherwise typical human complement give 47 chromosomes and cause the common trisomy form of Down syndrome.',
    [
      ('Inversion', 'Same blocks, changed order'),
      ('Trisomy', 'An extra whole chromosome')
    ],
    [
      ExamProblem(
          'The usual block order is P–Q–R–S. A chromosome reads P–Q–R–Q–R–S. Which change does the diagram show?',
          'Duplication of Q–R',
          'Inversion of Q–R',
          'Trisomy of the whole chromosome',
          'Q and R occur twice on the same arm while P and S occur once.',
          'Repeating part of one chromosome does not add a whole chromosome.'),
      ExamProblem(
          'Two people have 46 chromosomes each. One has only one copy of a region normally present on both homologues. Which explanation fits the count and the missing copy?',
          'A deletion on one homologue',
          'Loss of an entire chromosome with no other change',
          'A simple inversion preserving every region',
          'A segment can be lost while the chromosome carrying the remaining material is still counted.',
          'A normal chromosome count does not establish normal dosage of every region.'),
    ],
    prerequisite: 'bio3.inheritance.mendel',
  ),
  'bio3.inheritance.dna': ScienceExtension(
    'Relate the structures of four biomolecule classes to their roles',
    'A seed carries more than a blueprint',
    'A seed stores starch, a carbohydrate chain of glucose units, and oils, lipids rich in fatty acid chains. Both can supply fuel. Proteins are folded amino acid chains whose shapes support jobs such as catalysis. DNA and RNA are nucleotide chains that carry information. A seed with 6 mg starch, 3 mg oil and 1 mg protein has 9 mg in the two listed fuel stores; this mass says nothing about the order of its DNA bases.',
    [
      ('Starch and oil', '6 + 3 = 9 mg of stores'),
      ('DNA and RNA', 'Information in nucleotide order')
    ],
    [
      ExamProblem(
          'A seed contains 8 mg starch, 4 mg oil and 2 mg protein. Which mass belongs to molecules built from amino acid chains?',
          '2 mg',
          '6 mg',
          '8 mg',
          'The protein portion is made of amino acids. Starch contains glucose units and oil contains fatty acid components.',
          'Energy-rich molecules do not all have the same building blocks.'),
      ExamProblem(
          'Two double-stranded DNA molecules have equal length and the same percentages of all four bases. Why could their stored information differ?',
          'The bases can occur in different orders',
          'Only one can contain a sugar–phosphate backbone',
          'One must use amino acids in place of bases',
          'Matching totals do not fix the sequence along a strand. Different orders can encode different messages.',
          'A composition chart is not a record of nucleotide order.'),
    ],
    prerequisite: 'bio1.cells.organelles',
  ),
  'bio3.genes.expression': ScienceExtension(
    'Interpret different RNA messages produced from one gene',
    'One gene, two mature messages',
    'In a model human gene, three coding exons contribute 90, 60 and 120 bases, including a single final stop. One mature message retains all three; another omits the middle exon through alternative splicing. Both retain the start and stop. Their initial chains contain 270 ÷ 3 − 1 = 89 and 210 ÷ 3 − 1 = 69 amino acids. Different messages need not mean different inherited DNA.',
    [
      ('All three exons', '270 coding-region bases'),
      ('Outer exons only', '210 coding-region bases')
    ],
    [
      ExamProblem(
          'Two mature messages share their start and final stop. One has an extra internal coding exon of 75 bases with no stop. How many extra amino acids does it specify?',
          '25',
          '24',
          '75',
          'The extra region contains 75 ÷ 3 = 25 amino acid codons. The same final stop applies to both messages.',
          'Do not subtract a stop from an internal exon that has none.'),
      ExamProblem(
          'A neuron and a muscle cell have identical DNA at a gene and the same initial transcript. Only the neuronal mature RNA lacks one internal exon. Which stage accounts for this?',
          'RNA splicing',
          'DNA replication',
          'Protein folding',
          'The difference appears between the initial transcript and mature RNA, when exon combinations can differ.',
          'Folding changes a protein’s shape, not the exon list of a message.'),
    ],
    prerequisite: 'bio3.inheritance.dna',
  ),
  'bio3.genes.regulation': ScienceExtension(
    'Relate inherited protein differences to symptoms and variable expression',
    'Why the amount and shape of haemoglobin matter',
    'In sickle cell disease, a naturally occurring amino acid substitution in beta-globin can make haemoglobin S molecules stick together when oxygen is low. Red cells can stiffen, obstruct small vessels and break down early. Fetal haemoglobin interferes with this sticking. If 30 of 100 haemoglobin units are fetal rather than 10 of 100, the protective fraction is three times as large, not proof that symptoms will be three times milder.',
    [
      ('Lower fetal fraction', '10 of 100 units'),
      ('Higher fetal fraction', '30 of 100 units')
    ],
    [
      ExamProblem(
          'Two people have the same sickle beta-globin variant but produce different amounts of fetal haemoglobin. What can this help explain?',
          'Different severity despite the shared variant',
          'Different genetic codes for every amino acid',
          'Loss of the variant when fetal haemoglobin rises',
          'Fetal haemoglobin reduces sticking of haemoglobin S, so its abundance can modify the effect.',
          'A change in the amount of another protein does not erase an inherited variant.'),
      ExamProblem(
          'An inherited condition leaves a protein’s amino acid order unchanged but its messenger RNA level is one quarter of usual. Which explanation is consistent?',
          'The message breaks down more rapidly',
          'A missense change necessarily altered the protein',
          'Every transcript must have gained a premature stop',
          'Faster loss can lower steady message abundance while leaving the encoded sequence intact.',
          'Protein quantity and amino acid identity are separate questions.'),
    ],
    prerequisite: 'bio3.genes.expression',
  ),
  'bio3.genes.ethics': ScienceExtension(
    'Evaluate medical biotechnology, AI predictions and consent for data use',
    'Who benefits from a clinic alert?',
    'A clinic provides recombinant human insulin, a biotechnology product that replaces a hormone. A separate AI service flags possible need for follow-up from health records; a flag is not a diagnosis. Of 80 flagged records, 20 correspond to confirmed cases, so only 20 ÷ 80 = 25% of flags are confirmed. A decision about sharing records must also consider permission, privacy law and unequal access to follow-up.',
    [
      ('Confirmed among alerts', '20 of 80'),
      ('Unconfirmed alerts', '60 of 80')
    ],
    [
      ExamProblem(
          'An AI service flags 50 of 500 records. Review confirms 15 of the flagged cases. What fraction of alerts are confirmed?',
          '30%',
          '3%',
          '10%',
          'The question concerns the 50 flags, so 15 ÷ 50 = 0.30.',
          'Dividing by all 500 records answers a different question and does not measure alert reliability.'),
      ExamProblem(
          'Farmers agreed to share harvest totals for a food-security report on a modified crop. A company now wants identifiable records for credit scoring. What is the strongest concern?',
          'The new purpose and its fairness require separate review',
          'The original agreement automatically covers all scoring',
          'Better crop yields would resolve privacy concerns',
          'A lending decision can affect livelihoods and differs from aggregate reporting. Authority to reuse the records must be established.',
          'A public benefit from one use does not authorize unrelated decisions about individuals.'),
    ],
    prerequisite: 'bio3.genes.regulation',
  ),
  'bio4.evolution.frequencies': ScienceExtension(
    'Connect natural selection with inheritance and measured population change',
    'An old explanation meets an allele count',
    'Darwin and Wallace proposed natural selection before inheritance was well understood. The modern synthesis linked selection to Mendelian genetics. In a model bird population, 40 pale and 60 dark birds contribute 40 and 120 surviving offspring respectively, each counted once by maternal colour. Dark mothers average twice as many surviving young. This could favour an inherited dark trait, but offspring colour cannot be read directly from maternal counts.',
    [
      ('Pale mothers', '40 ÷ 40 = 1 surviving young each'),
      ('Dark mothers', '120 ÷ 60 = 2 surviving young each')
    ],
    [
      ExamProblem(
          'In an island population, 30 striped mothers produce 90 surviving young and 60 plain mothers produce 120. Which group has higher average reproductive success?',
          'Striped, 3 versus 2 per mother',
          'Plain, 120 versus 90 total',
          'Both, because both groups reproduce',
          'Compare offspring per mother: 90 ÷ 30 = 3 and 120 ÷ 60 = 2.',
          'A larger starting group can produce more total offspring even with lower success per individual.'),
      ExamProblem(
          'A drought darkens every bird’s feathers temporarily through dust. After rain the colour disappears and inherited allele frequencies are unchanged. What does this show?',
          'An environmental appearance change, not evidence of inherited evolution',
          'A new dark allele fixed by selection',
          'Dust created a heritable need for darker feathers',
          'The appearance reverses and there is no measured change in inherited variation.',
          'A useful or widespread appearance is not necessarily passed to offspring.'),
      ExamProblem(
          'At a diploid locus with two alleles, A has frequency 0.30. Under Hardy–Weinberg assumptions, how many Aa individuals are expected among 500?',
          '210',
          '105',
          '45',
          'The other allele has frequency 1 − 0.30 = 0.70. Either parent can contribute A. Add both orders: 2 × 0.30 × 0.70 = 0.42. Multiply by 500 to predict 210 heterozygotes.',
          'An expectation need not equal the observed count.',
          feedback: (
            '105 counts just one parental order.',
            '45 is the expected number of AA individuals, not Aa.'
          )),
    ],
    prerequisite: 'bio3.inheritance.mendel',
  ),
  'bio4.evolution.speciation': ScienceExtension(
    'Compare geographic patterns of divergence and limits of fossil evidence',
    'Three maps of one mountain',
    'In one model, a canyon separates two populations completely: allopatric divergence. On a second map, adjacent lowland and highland populations exchange genes along a narrow boundary: a parapatric setting. On a third, groups throughout the same valley mate in different seasons: a possible sympatric route. If 4 of 200 pairings cross a boundary, the observed share is 2%. This alone cannot establish separate species or successful gene flow.',
    [
      ('Adjacent ranges', '4 of 200 pairings cross the boundary'),
      ('Shared range', 'Different mating seasons')
    ],
    [
      ExamProblem(
          'Two grass populations occupy adjoining soil types with a narrow contact zone and limited interbreeding. Which spatial model best describes their divergence?',
          'Parapatric',
          'Allopatric with complete separation',
          'Sympatric throughout the same range',
          'Adjacent ranges with partial contact fit parapatric divergence.',
          'Any contact at all does not mean the populations occupy identical ranges.'),
      ExamProblem(
          'A museum compares a Cambrian marine animal fossil about 510 million years old with a Jurassic fossil about 160 million years old. What can their ages alone establish?',
          'The Cambrian specimen is about 350 million years older',
          'The older organism is a direct ancestor of the younger',
          'The two populations produced sterile hybrids',
          'The age difference is 510 − 160 = 350 million years. Dating establishes sequence, not parentage.',
          'Fossils separated in time cannot by age alone demonstrate a reproductive barrier.'),
    ],
    prerequisite: 'bio4.evolution.frequencies',
  ),
  'bio4.ecology.phylogeny': ScienceExtension(
    'Use inherited structures and molecular evidence to classify mammals',
    'Why a whale is not grouped with a shark',
    'Linnaeus standardized two-part species names. Later, Woese and colleagues used ribosomal RNA comparisons to reveal deep branches of life. At a smaller scale, whales share milk production and three middle-ear bones with other mammals. A simplified evidence table counts 6 differences between whale and hippo and 37 between whale and shark across 100 comparable molecular positions. The smaller difference agrees with anatomy despite similar swimming shapes.',
    [
      ('Whale and hippo', '6 of 100 positions differ'),
      ('Whale and shark', '37 of 100 positions differ')
    ],
    [
      ExamProblem(
          'A marine animal has mammary glands, three middle-ear bones and a streamlined body. Which classification is best supported?',
          'Mammal, based on the glands and ear bones',
          'Shark, based on the streamlined body',
          'A separate class for all swimmers',
          'Milk production and the middle-ear arrangement identify the mammalian lineage.',
          'Similar environments can favour similar outlines in distantly related groups.'),
      ExamProblem(
          'Across comparable sites, A and B differ at 8 of 200 positions and A and C at 6 of 100. Which pair has the smaller fraction of differences?',
          'A and B, 4%',
          'A and C, 6%',
          'Both pairs, 8%',
          'Eight divided by 200 gives 4%, below 6 divided by 100. This is one line of evidence for relatedness.',
          'Comparing raw difference counts ignores unequal totals; one comparison alone cannot settle the whole tree.'),
    ],
    prerequisite: 'bio4.evolution.speciation',
  ),
  'bio4.ecology.populations': ScienceExtension(
    'Interpret climate stress, competition and population limits',
    'Fewer cool refuges on a reef',
    'A reef fish shelters in cool crevices during warm afternoons. In a model bay, 120 fish share 60 refuges. After warming, only 40 refuges remain cool. Average demand rises from 2 to 3 fish per refuge, a 50% increase without births or arrivals. Temperature is an abiotic constraint; competition among fish is a biological interaction. Seeking shade today is not by itself inherited adaptation across generations.',
    [
      ('Before warming', '120 ÷ 60 = 2 fish per refuge'),
      ('After warming', '120 ÷ 40 = 3 fish per refuge')
    ],
    [
      ExamProblem(
          'A reef falls from 180 fish and 90 refuges to 150 fish and 50 refuges. How does average demand per refuge change?',
          'It rises from 2 to 3 fish',
          'It falls from 3 to 2 fish',
          'It stays at 2 fish',
          'Divide fish by refuges at each time: 180 ÷ 90 = 2 and 150 ÷ 50 = 3.',
          'A smaller population may face greater crowding if available habitat declines faster.'),
      ExamProblem(
          'An introduced vine spreads over native shrubs. Both lose growth when they share scarce light. Which interaction and limiting factor fit?',
          'Competition for an abiotic resource',
          'Mutualism over a living resource',
          'Predation because one species is introduced',
          'Both plants incur a cost from sharing light, a nonliving resource.',
          'Introduced status describes origin, not the type of ecological interaction.'),
      ExamProblem(
          'A survey records 360 trees on 12 ha before a storm and 300 on 8 ha afterward. How did density within the surveyed area change?',
          'It increased by 25%',
          'It decreased by about 17%',
          'It increased by 7.5%',
          'First divide counts by area: 360 / 12 = 30 and 300 / 8 = 37.5 trees per hectare. The increase is 7.5 trees per hectare. Relative to 30, that is 7.5 / 30 × 100 = 25%.',
          'A change in the area surveyed limits conclusions about the whole forest.',
          feedback: (
            'That is the decline in raw count, before accounting for area.',
            '7.5 is a change in trees per hectare, not a percentage.'
          )),
    ],
    prerequisite: 'bio4.evolution.frequencies',
  ),
  'bio4.ecology.cycles': ScienceExtension(
    'Trace phosphorus from forest soils to coastal food webs',
    'A river carries more than water',
    'Weathering releases phosphate from rock. Plants absorb it, animals obtain it in food and decomposition returns it to soil or water. Unlike nitrogen, phosphorus has no major atmospheric reservoir in its usual cycle. After forest clearance, eroded soil can carry phosphorus to a river. If 50 kg reaches a mangrove and 18 kg stays in its sediments, 32 kg continues seaward. Excess nutrients can fuel algal growth, shading seagrass and increasing oxygen demand during decay.',
    [
      ('River input', '50 kg phosphorus'),
      ('Coastal export', '50 − 18 = 32 kg')
    ],
    [
      ExamProblem(
          'Of 80 kg of phosphorus entering a wetland, 25% remains in sediment and the rest leaves in the river. How much travels downstream?',
          '60 kg',
          '20 kg',
          '75 kg',
          'Sediment retains 0.25 × 80 = 20 kg. The other 60 kg leaves.',
          'Retention moves phosphorus into a different reservoir; it does not destroy phosphorus.'),
      ExamProblem(
          'After a nutrient pulse, many algae die and dissolved oxygen falls overnight. Which link best explains the decline?',
          'Decomposers consume oxygen during aerobic respiration',
          'Phosphorus atoms turn directly into oxygen gas',
          'Sunlight drives faster photosynthesis overnight',
          'Dead algae supply organic matter for decomposers. Respiration uses oxygen while photosynthetic oxygen production stops in darkness.',
          'A nutrient can lower oxygen indirectly without reacting directly with the oxygen supply.'),
    ],
    prerequisite: 'bio1.energy.photosynthesis',
  ),
  'bio4.ecology.philippines': ScienceExtension(
    'Compare coastal development alternatives using environmental impact evidence',
    'A harbour choice for a Philippine bay',
    'An environmental impact assessment compares alternatives against a no-build baseline of 40 ha of mangroves. A straight road removes 12 ha; a reroute removes 3 ha and keeps a tidal channel open. Juvenile fish can move between mangroves, seagrass and reefs. Protecting that route alongside fishing livelihoods supports a Blue Economy. Reusing old paving supports a Circular Economy but cannot replace nursery habitat. An assessment must also consider affected households and uncertainty.',
    [
      ('Straight road', '28 ha remain; channel blocked'),
      ('Reroute', '37 ha remain; channel open')
    ],
    [
      ExamProblem(
          'A bay has 60 ha of mangroves. Two plans remove 15 ha or 6 ha. Relative to the original area, how much additional habitat does the second plan retain?',
          '15% of the original area',
          '9% of the original area',
          '60% of the original area',
          'The second retains 9 ha more. Nine divided by the 60 ha baseline is 15%.',
          'The reduction in planned loss is 60% of 15 ha, not 60% of the original habitat.'),
      ExamProblem(
          'An AI camera report suggests a threatened island bird declined from 100 to 60 sightings, but camera coverage also halved. What should a conservation assessment conclude?',
          'A decline is uncertain because observation effort changed',
          'The bird population certainly fell by 40%',
          'The bird population certainly doubled',
          'Fewer cameras can reduce detections. Sightings may also repeat individuals, so comparable effort and detection evidence are needed.',
          'Automated sightings are not a census, even when the software labels every image correctly.'),
      ExamProblem(
          'A seed disperser disappears from one island but still lives elsewhere. Adult trees remain abundant while distant seedlings decline. Which explanation fits the evidence?',
          'Local loss may have reduced seed transport',
          'The disperser is globally extinct',
          'The adult trees can no longer produce seeds',
          'The disperser survives elsewhere, so the loss is local. Fewer seeds may reach distant sites. Long-lived adults can remain while recruitment declines.',
          'The pattern suggests a mechanism but does not exclude changes in seedling survival.'),
    ],
    investigation: (
      question: 'Could a local extinction affect the next generation of trees?',
      steps: [
        'A fruit-eating bird disappears from one forest but survives elsewhere. This is local extinction, also called extirpation. The bird used to carry seeds away from parent trees.',
        'In the same set of distant survey plots, seedling counts fall from 80 to 32. Divide the loss of 48 by the original 80: a 60% decline.',
        'Compare with a similar forest where the bird remains. Check rainfall and plot disturbance too. A decline only at the first site would support, but not prove, a dispersal effect.'
      ],
      caution:
          'No sightings in a single survey do not establish extinction. Consider search effort and detectability.'
    ),
    prerequisite: 'bio4.ecology.cycles',
  ),
};
