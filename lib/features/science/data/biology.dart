import '../domain/science_lesson.dart';

part 'biology_cells.dart';
part 'biology_systems.dart';
part 'biology_genetics.dart';
part 'biology_ecology.dart';

final List<ScienceCourse> biologyCourses = [
  ScienceCourse('Biology 1', 'Cells and energy', [
    ..._units('Q1', [_theory, _organelles, _tissues, _division, _transport]),
    ..._units('Q2', [_enzymes, _photosynthesis, _respiration]),
    const ScienceUnit('Cellular Energetics',
        'Follow the energy that powers a working muscle cell.',
        period: 'Q2', lessons: [_atp]),
  ]),
  ScienceCourse('Biology 2', 'Organ systems and development', [
    ..._units('Q3', [_plants, _digestion, _circulation]),
    ..._units('Q4', [_kidney, _immunity, _control, _development]),
    const ScienceUnit(
      'Movement: Bones, Joints & Muscles',
      'Supplemental: map the elbow, distinguish joint actions and explain how muscles move a load.',
      period: 'Q4',
      lessons: [_bones, _joints, _muscles, _levers],
    ),
  ]),
  ScienceCourse('Biology 3', 'Inheritance and molecular biology', [
    ..._units('Term 1', [_mendel, _patterns, _chromosomes, _dna]),
    ..._units('Term 2', [_expression, _regulation, _ethics]),
  ]),
  ScienceCourse('Biology 4', 'Evolution and ecology', [
    ..._units('Term 2', [_evolution, _speciation]),
    ..._units('Term 3', [_phylogeny, _populations, _cycles, _biodiversity]),
  ]),
];

Iterable<ScienceUnit> _units(String period, List<ScienceLesson> lessons) =>
    lessons.map((lesson) => ScienceUnit(lesson.title, lesson.goals.first,
        period: period, lessons: [lesson]));

ChoiceItem _q(String prompt, String answer, String b, String c, String why) =>
    ChoiceItem(prompt, [answer, b, c], why);

ScienceLesson _topic(
  String id,
  String title,
  String hook, {
  required ChoiceItem guess,
  required List<String> goals,
  required (String, String) concept,
  required (String, String) application,
  required List<(String, String)> diagram,
  required (String, String) check,
  required (String, String, String, String) example,
  required (String, String, ChoiceItem) guided,
  required List<(String, String)> traps,
  required String recap,
  required List<ChoiceItem> practice,
  required List<ChoiceItem> mastery,
  required List<ChoiceItem> daily,
  required List<ChoiceItem> speed,
}) =>
    ScienceLesson(
      id: id,
      title: title,
      minutes: 11,
      hook: hook,
      guess: HookGuess(guess.prompt, guess.options, guess.explanation),
      goals: goals,
      cards: [
        LearnCard(concept.$1, concept.$2,
            quickCheck: QuickCheck(check.$1, check.$2)),
        LearnCard(application.$1, application.$2, diagram: diagram),
      ],
      worked: WorkedExample(
          problem: example.$1,
          steps: [example.$2, example.$3],
          answer: example.$4),
      yourTurn: GuidedProblem(hints: [guided.$1, guided.$2], item: guided.$3),
      mistakes: [
        for (final (wrong, right) in traps) CommonMistake(wrong, right)
      ],
      recap: recap,
      cheatSheet: CheatSheet(
          formulas: diagram, tips: [for (final trap in traps) trap.$2]),
      practice: practice,
      mastery: mastery,
      daily: daily,
      speed: speed,
    );

const _bones = ScienceLesson(
  id: 'bio1.movement.bones',
  title: 'The Three Bones of the Elbow',
  minutes: 10,
  hook:
      'The hard point at the back of a bent elbow feels like the end of the upper arm. But it follows the forearm as the elbow bends. Which bone owns that point?',
  guess: HookGuess(
      'Which bone forms the elbow tip?',
      ['Ulna', 'Radius', 'Humerus'],
      'The tip is the olecranon, a projection of the ulna. It belongs to the forearm.'),
  goals: [
    'Identify the humerus, radius and ulna using body landmarks.',
    'Use the shape of the ulna to explain how it fits the humerus.',
    'Relate the materials and layout of a long bone to its role in support.',
  ],
  cards: [
    LearnCard('A map that works on either arm',
        'In anatomical position the arms hang at the sides, palms forward. Trace the humerus from shoulder to elbow. Below the elbow, follow the thumb to the radius and the little finger to the ulna. In the Atlas, find these bones on the skeleton and compare the two arms.',
        openAtlas: true,
        diagram: [
          ('Shoulder → elbow', 'Humerus'),
          ('Elbow → thumb side of wrist', 'Radius'),
          ('Elbow → little-finger side of wrist', 'Ulna'),
        ],
        quickCheck: QuickCheck(
            'Does a mirror image change which bone is on the thumb side?',
            'No. The thumb moves to the other side of the image with the radius.')),
    LearnCard('A notch and a spool',
        'At the elbow, a deep notch in the ulna curves around a spool-shaped part of the humerus called the trochlea. This fit guides bending. The olecranon forms the upper lip of the notch. Beside it, the round head of the radius meets a different surface of the humerus.',
        quickCheck: QuickCheck('Does the radius touch the upper arm bone?',
            'Yes. Both forearm bones meet the humerus at the elbow.')),
    LearnCard('A stiff but lightweight shaft',
        'Bone is living tissue. Mineral crystals resist compression, while collagen fibres help resist tension. A long bone has a dense outer wall of compact bone around a marrow cavity. During bending, one side is stretched and the other compressed. Material far from the centre is especially useful for resisting bending.',
        diagram: [
          ('Shaft wall', 'Dense compact bone → resists bending'),
          ('Shaft centre', 'Marrow cavity → less mass than solid bone'),
          ('Near ends', 'Spongy bone → a lattice that distributes loads'),
        ]),
  ],
  worked: WorkedExample(
    problem:
        'An unlabelled skeleton faces you, palms forward. A marker sits on the forearm bone with a deep notch at the elbow. Which bone is it, and how can you check?',
    steps: [
      'The forearm location rules out the humerus.',
      'The notch wraps around the trochlea, unlike the round head of the radius.',
      'Follow the marked bone towards the wrist. It should run to the little-finger side.',
    ],
    answer: 'Ulna: the notch and the wrist landmark agree.',
  ),
  yourTurn: GuidedProblem(
    hints: [
      'Start at the wrist, not the edge of the picture.',
      'Match the thumb to its forearm bone, then trace that bone back to the elbow.'
    ],
    item: ChoiceItem(
        'In an image with palms forward, a line follows the thumb-side forearm bone to its round head. What does it label?',
        ['Radius', 'Humerus', 'Ulna'],
        'The radius runs from the thumb side of the wrist to a round head at the elbow.'),
  ),
  mistakes: [
    CommonMistake('The radius is always on the right of the picture.',
        'Use the thumb side of the wrist. Screen direction depends on the view and arm.'),
    CommonMistake('Spongy bone is soft padding.',
        'It is a lattice of hard bone with spaces between its struts.'),
  ],
  recap:
      'The humerus meets both forearm bones. The ulna cups the trochlea and forms the elbow tip. The radius runs to the thumb side. A mineral–collagen composite makes the bones strong in different ways.',
  cheatSheet: CheatSheet(
    formulas: [
      ('Olecranon', 'Elbow tip → ulna'),
      ('Trochlea', 'Spool → humerus'),
      ('Round head at elbow', 'Radius')
    ],
    tips: [
      'Identify the arm segment first, then use a wrist landmark or the shape of the joint surface.'
    ],
  ),
  practice: [
    ChoiceItem('Which bone spans the upper arm?', ['Humerus', 'Radius', 'Ulna'],
        'The humerus links the shoulder and elbow.'),
    ChoiceItem(
        'Which feature cups the trochlea?',
        ['Notch of the ulna', 'Head of the radius', 'Marrow cavity'],
        'The curved notch guides the hinge motion.'),
    ChoiceItem(
        'Which component helps bone resist a pulling force?',
        ['Collagen fibres', 'Marrow fat', 'Joint fluid'],
        'Tension stretches the collagen network, which resists the pull.'),
    ChoiceItem(
        'Where is the dense wall of a long bone most obvious?',
        [
          'Around the shaft',
          'Inside the joint space',
          'At the centre of the marrow cavity'
        ],
        'Compact bone surrounds the cavity along the shaft.'),
    ChoiceItem(
        'Why can spongy bone support a load despite its gaps?',
        [
          'Hard struts carry forces',
          'The gaps are solid mineral',
          'The gaps produce muscle tension'
        ],
        'The interconnected struts provide paths for forces through the bone.'),
  ],
  mastery: [
    ChoiceItem(
        'A line starts at the elbow tip and follows the same bone to the wrist. Where does it end?',
        ['Little-finger side', 'Thumb side', 'Middle of the palm'],
        'The olecranon belongs to the ulna, which ends by the little-finger side of the wrist.'),
    ChoiceItem(
        'A model shows only the humerus and ulna. Which contact is missing at the elbow?',
        [
          'Humerus with radius',
          'Trochlea with ulnar notch',
          'Humerus with wrist'
        ],
        'The radial head also meets the humerus; the model lacks that bone.'),
    ChoiceItem(
        'A bone model has fibres but lacks its usual mineral crystals. Which property is most directly reduced?',
        ['Resistance to compression', 'Fibre length', 'Joint lubrication'],
        'The hard mineral phase helps resist crushing.'),
    ChoiceItem(
        'Why put dense bone around a shaft rather than concentrating it along the centre line?',
        [
          'Outer regions take more strain in bending',
          'Only the centre experiences bending strain',
          'Marrow must cover the outside'
        ],
        'The outer sides stretch or compress more than the centre during bending.'),
    ChoiceItem(
        'A loose bone has the spool that fits into the ulnar notch. Which other joint does this bone reach?',
        ['Shoulder', 'Wrist', 'A knuckle'],
        'The spool is the trochlea of the humerus. Its other end reaches the shoulder.'),
  ],
  daily: [
    ChoiceItem(
        'A caption calls the pointed elbow projection part of the humerus. Which observation most directly contradicts it?',
        [
          'The projection is continuous with the ulna',
          'The humerus is a long bone',
          'The elbow bends'
        ],
        'Continuous bone from the tip into the forearm identifies the olecranon as part of the ulna.'),
    ChoiceItem(
        'Two model shafts use equal amounts of bone material. One is a narrow solid rod, the other a wider tube. Why might the tube resist bending better?',
        [
          'More material lies far from its central axis',
          'It contains more mineral overall',
          'Its hollow centre takes all the tension'
        ],
        'For equal material, moving it away from the centre improves bending resistance.'),
  ],
  speed: [
    ChoiceItem('Thumb-side forearm bone?', ['Radius', 'Ulna', 'Humerus'],
        'The radius ends beside the thumb.'),
    ChoiceItem('Which bone bears the olecranon?', ['Ulna', 'Radius', 'Humerus'],
        'The olecranon is the projecting tip of the ulna.'),
    ChoiceItem(
        'Bone fibres that resist tension?',
        ['Collagen', 'Marrow', 'Mineral crystals'],
        'Collagen fibres help resist stretching.'),
  ],
);

const _joints = ScienceLesson(
  id: 'bio1.movement.joints',
  title: 'Bending the Elbow vs Turning the Palm',
  minutes: 11,
  hook:
      'A server holds a tray palm up, then turns the empty hand palm down. The elbow stays bent at a right angle. What moved?',
  guess: HookGuess(
      'Can the palm turn without straightening the elbow?',
      ['Yes', 'No'],
      'The radius can rotate around the ulna while the elbow hinge stays at the same angle.'),
  goals: [
    'Distinguish flexion and extension from pronation and supination.',
    'Connect hinge and pivot shapes to the motions they permit.',
    'Explain how synovial joints reduce friction and limit unwanted motion.',
  ],
  cards: [
    LearnCard('Read the angle',
        'The humerus and ulna form a hinge. Here we measure the inside angle between the upper arm and forearm: straight is about 180°. Flexion closes this angle. Extension opens it. In the Atlas, trace the two bones that form the sides of this angle.',
        openAtlas: true,
        diagram: [
          ('Start', 'Straight arm → 180°'),
          ('Flex', '180° → 90° → 60°'),
          ('Extend', '60° → 90° → 180°'),
        ],
        quickCheck: QuickCheck(
            'Is a change from 75° to 105° flexion or extension?',
            'Extension. The inside angle increases by 30°.')),
    LearnCard('A pivot beside the hinge',
        'With the upper arm still at the side and elbow bent 90°, turning the palm up is supination. Turning it down is pronation. Near the elbow the radial head spins in a ring held by a ligament. Near the wrist the far end of the radius swings around the ulna. Both radioulnar joints contribute.',
        diagram: [
          ('Supination', 'Palm up → bones roughly parallel'),
          ('Pronation', 'Palm down → radius crosses over ulna'),
        ],
        quickCheck: QuickCheck(
            'What changes if the palm turns down but the inside angle stays 90°?',
            'The forearm pronates without elbow extension.')),
    LearnCard('Smooth movement with limits',
        'A synovial joint has a fluid-filled space enclosed by a capsule. Smooth articular cartilage covers the contacting bone ends and spreads pressure. Synovial fluid lubricates the moving surfaces. Ligaments connect bones and resist excessive movement, such as sideways opening at the elbow.',
        diagram: [
          ('Contact surface', 'Bone → cartilage'),
          ('Moving gap', 'Synovial fluid between cartilage surfaces'),
          ('Outer support', 'Capsule and reinforcing ligaments'),
        ]),
  ],
  worked: WorkedExample(
    problem:
        'A student brings a spoon closer to the mouth. The inside angle changes from 125° to 65°. The palm then turns up with the upper arm fixed. Name the two actions.',
    steps: [
      'Compare the angles: 125° − 65° = 60° of closing.',
      'Closing the hinge is flexion, regardless of hand orientation.',
      'Turning the palm up uses the radioulnar joints. This action is supination.',
    ],
    answer: '60° of elbow flexion followed by forearm supination.',
  ),
  yourTurn: GuidedProblem(
    hints: [
      'Compare the final inside angle with the initial one.',
      'Name the palm turn separately from the hinge motion.'
    ],
    item: ChoiceItem(
        'With the upper arm fixed at the side, the inside angle opens from 80° to 120° as the palm turns from up to down. Which actions occur?',
        [
          'Extension and pronation',
          'Flexion and pronation',
          'Extension and supination'
        ],
        'The angle opens 40° and the radius crosses over the ulna.'),
  ),
  mistakes: [
    CommonMistake('Any movement of the hand means elbow flexion.',
        'Check the inside angle. Rotation alone can move the hand without closing the hinge.'),
    CommonMistake('Ligaments make the surfaces slippery.',
        'Ligaments restrain movement. Synovial fluid lubricates the cartilage surfaces.'),
  ],
  recap:
      'A hinge changes the inside angle; the radioulnar joints turn the palm. Cartilage distributes pressure, fluid lubricates and ligaments keep motion within limits.',
  cheatSheet: CheatSheet(
    formulas: [
      ('Inside angle ↓', 'Flexion'),
      ('Inside angle ↑', 'Extension'),
      ('Palm up at 90°', 'Supination'),
      ('Palm down at 90°', 'Pronation')
    ],
    tips: [
      'Picture holding soup in a cupped hand for supination. Keep the upper arm still when comparing palm turns.'
    ],
  ),
  practice: [
    ChoiceItem(
        'The inside elbow angle changes from 110° to 85°. What happened?',
        ['25° of flexion', '25° of extension', '85° of flexion'],
        'The angle closes by 110° − 85° = 25°.'),
    ChoiceItem(
        'Which forearm position places the radius across the ulna?',
        ['Pronation', 'Supination', 'Elbow extension alone'],
        'The wrist end of the radius swings across in pronation.'),
    ChoiceItem(
        'At the pivot near the elbow, what spins inside a ligament ring?',
        ['Radial head', 'Olecranon', 'Humeral shaft'],
        'The ring holds the head of the radius near the ulna as it turns.'),
    ChoiceItem(
        'What coats the contacting bone ends?',
        ['Articular cartilage', 'Marrow', 'A ligament ring'],
        'Smooth cartilage covers the bearing surfaces and distributes pressure.'),
    ChoiceItem(
        'What normally reduces friction in the joint space?',
        ['Synovial fluid', 'Collagen in the shaft', 'The olecranon'],
        'Synovial fluid lubricates the surfaces as they slide.'),
  ],
  mastery: [
    ChoiceItem(
        'The forearm bones go from crossed to roughly parallel while the inside elbow angle stays fixed. Which motion fits?',
        ['Supination alone', 'Pronation alone', 'Extension alone'],
        'Supination uncrosses the bones without requiring a hinge movement.'),
    ChoiceItem(
        'A hinge model opens from 50° to 140°. How much movement occurred?',
        ['90° extension', '90° flexion', '140° extension'],
        'The opening is 140° − 50° = 90° of extension.'),
    ChoiceItem(
        'A model has a working elbow hinge but the radius is fixed to the ulna. What is lost?',
        ['Forearm rotation', 'Elbow bending', 'Elbow straightening'],
        'Pronation and supination require relative movement between the radius and ulna.'),
    ChoiceItem(
        'Which structure acts most like a strap that checks sideways opening at the hinge?',
        ['A ligament', 'Synovial fluid', 'Articular cartilage'],
        'A ligament spans bones and becomes taut as they pull apart.'),
    ChoiceItem(
        'A model has lubricating fluid but no smooth pressure-spreading layer on the bone ends. What is missing?',
        ['Cartilage', 'Joint capsule', 'Marrow'],
        'Cartilage covers the ends so the load is spread over a contact area.'),
  ],
  daily: [
    ChoiceItem(
        'A motion tracker records only the inside elbow angle. Why can it miss a turn from palm up to palm down?',
        [
          'The radius can rotate at a fixed hinge angle',
          'Pronation must open the hinge',
          'The ulna must leave the hinge'
        ],
        'Forearm rotation and elbow flexion are separate motions. The tracker measures only one.'),
    ChoiceItem(
        'Two drawings show the same palm orientation. In A the inside elbow angle is 150°; in B it is 95°. What can you infer from A to B?',
        ['Net flexion of 55°', 'Net extension of 55°', 'Net pronation of 95°'],
        'The hinge closes by 150° − 95° = 55°. The angle does not measure rotation.'),
  ],
  speed: [
    ChoiceItem(
        'Closing the elbow hinge?',
        ['Flexion', 'Extension', 'Pronation'],
        'Flexion decreases the inside angle.'),
    ChoiceItem(
        'Forearm turn to palm up at a bent elbow?',
        ['Supination', 'Pronation', 'Extension'],
        'Supination brings the forearm bones towards parallel.'),
    ChoiceItem(
        'What links bone to bone at a joint?',
        ['Ligament', 'Muscle fibre', 'Joint fluid'],
        'Ligaments reinforce the joint by connecting bones.'),
  ],
);

const _muscles = ScienceLesson(
  id: 'bio1.movement.muscles',
  title: 'Muscles That Lift, Hold and Brake',
  minutes: 12,
  hook:
      'A book moves down slowly from chest height. Gravity is pulling it down already. What stops it from dropping faster?',
  guess: HookGuess(
      'Which muscles can brake the book as the elbow opens?',
      ['Elbow flexors', 'Only the elbow extensors', 'No active muscles'],
      'The flexors keep pulling against gravity even as they lengthen. A contracting muscle need not get shorter.'),
  goals: [
    'Trace tension from a skeletal muscle through a tendon to bone.',
    'Explain why opposing muscles can turn a joint in different directions.',
    'Classify active muscle action by the change in muscle length.',
  ],
  cards: [
    LearnCard('From a fibre to a pull',
        'A skeletal muscle contains bundles of long cells called fibres. Inside each fibre, repeating units called sarcomeres generate tension. Myosin heads pull on actin filaments. When the sarcomere shortens, the filaments slide past one another without getting shorter. Connective tissue carries the pull to a tendon attached to bone.',
        diagram: [
          ('Sarcomeres', 'Actin and myosin interact → tension'),
          ('Muscle fibres', 'Many fibres pull together'),
          ('Tendon', 'Transmits tension → bone'),
        ],
        quickCheck: QuickCheck('What changes as a sarcomere shortens?',
            'Overlap between actin and myosin increases. The filaments keep their lengths.')),
    LearnCard('Opposite sides of the hinge',
        'Muscles pull, so opposite turns need different lines of pull. The biceps pulls on the radius in front of the elbow to help flex it. The triceps pulls on the olecranon behind the elbow to extend it. These antagonists can also be active together to steady a joint. Find their two forearm attachment bones in the skeletal Atlas.',
        openAtlas: true,
        diagram: [
          ('Front', 'Biceps → tendon → radius → flexion'),
          ('Back', 'Triceps → tendon → ulna → extension'),
        ],
        quickCheck: QuickCheck(
            'Does the biceps push the radius away to straighten the elbow?',
            'No. The triceps can pull behind the hinge to produce extension.')),
    LearnCard('Three ways to produce tension',
        'Follow the active elbow flexors as a book moves, with the upper arm still by the side. The flexors pull in the direction of bending during all three phases. Gravity tends to open the elbow. What changes is whether the active muscles shorten, stay the same length or lengthen.',
        diagram: [
          ('Lift', 'Shorten under tension → concentric'),
          ('Hold still', 'Constant length under tension → isometric'),
          ('Lower slowly', 'Lengthen under tension → eccentric'),
        ]),
  ],
  worked: WorkedExample(
    problem:
        'A student slowly sets a cup on a lower shelf by opening the elbow. Gravity tends to open it. What action lets the flexors control the descent?',
    steps: [
      'The elbow opens, increasing the distance across its front.',
      'A flexor pull opposes the opening caused by gravity.',
      'The active flexors lengthen while still producing tension.',
    ],
    answer: 'Eccentric action of the elbow flexors.',
  ),
  yourTurn: GuidedProblem(
    hints: [
      'Identify the muscle that pulls behind the elbow.',
      'If that muscle drives extension, do its ends move closer or farther apart?'
    ],
    item: ChoiceItem(
        'A swimmer straightens the elbow against water resistance. What is the driving triceps action?',
        ['Concentric', 'Eccentric', 'Isometric'],
        'The triceps pulls the olecranon and shortens as it drives extension.'),
  ),
  mistakes: [
    CommonMistake('Every contraction shortens a muscle.',
        'Contraction means active tension. A muscle may also hold its length or lengthen.'),
    CommonMistake('An opening elbow proves the triceps is driving it.',
        'Gravity can open the elbow while the flexors brake the motion. Identify the external force first.'),
    CommonMistake('A ligament transmits the biceps pull.',
        'A tendon links muscle to bone. A ligament connects bones.'),
  ],
  recap:
      'Sliding filaments generate tension that tendons transmit to bones. Biceps and triceps exert opposite turns. An active muscle can shorten, hold or lengthen.',
  cheatSheet: CheatSheet(
    formulas: [
      ('Concentric', 'Active + shorter'),
      ('Isometric', 'Active + same length'),
      ('Eccentric', 'Active + longer')
    ],
    tips: [
      'Name the active muscle first. Compare its length at the start and end rather than just the direction of the hand.'
    ],
  ),
  practice: [
    ChoiceItem(
        'Which structure carries triceps tension to the ulna?',
        ['Tendon', 'Ligament', 'Cartilage'],
        'Tendons transmit a muscle’s pull to bone.'),
    ChoiceItem(
        'Which attachment lets the triceps pull behind the elbow?',
        ['Olecranon', 'Head of the radius', 'Thumb'],
        'The olecranon projects behind the hinge.'),
    ChoiceItem(
        'A muscle is active but its length stays constant. Which action is this?',
        ['Isometric', 'Eccentric', 'Concentric'],
        'Isometric action produces tension without a change in length.'),
    ChoiceItem(
        'What pulls on actin in an active sarcomere?',
        ['Myosin heads', 'Ligament fibres', 'Cartilage cells'],
        'Myosin heads interact with actin to develop tension.'),
    ChoiceItem(
        'Which pair can oppose one another at the elbow?',
        ['Biceps and triceps', 'Radius and ulna', 'Actin and a tendon'],
        'These muscles have lines of pull on opposite sides of the hinge.'),
  ],
  mastery: [
    ChoiceItem(
        'The elbow flexors raise a bag by closing the hinge, then pause under load. Which sequence fits?',
        [
          'Concentric → isometric',
          'Eccentric → concentric',
          'Isometric → eccentric'
        ],
        'The flexors first shorten, then sustain the bag at a fixed length.'),
    ChoiceItem(
        'An external force bends an elbow while the triceps actively resists. Classify the triceps action.',
        ['Eccentric', 'Concentric', 'Isometric'],
        'Flexion lengthens the active extensor behind the elbow.'),
    ChoiceItem(
        'A drawing shows shorter sarcomeres. Which detail supports the sliding filament model?',
        [
          'More overlap at unchanged filament lengths',
          'Shorter actin at unchanged overlap',
          'Disappearing myosin heads'
        ],
        'Sliding increases overlap without shrinking either filament.'),
    ChoiceItem(
        'A model has two cords that both pull in front of the hinge. Why can neither actively extend it?',
        [
          'Both pulls produce flexion',
          'Cords can only push',
          'Two pulls always cancel'
        ],
        'The lines of pull lie on the same side. An extensor needs the opposite turning effect.'),
    ChoiceItem(
        'Both biceps and triceps develop tension while the elbow stays still. Which interpretation fits?',
        [
          'Opposing pulls can steady the joint',
          'Both muscles must be shortening',
          'The elbow has no muscle tension'
        ],
        'Antagonists can act together with balanced turning effects.'),
  ],
  daily: [
    ChoiceItem(
        'Two clips show identical elbow extension. In one, gravity lowers a bag; in the other, the hand pushes a spring away. Why might the active muscles differ?',
        [
          'Gravity assists opening; the spring resists it',
          'All extension requires active flexor shortening',
          'A spring removes the need for muscle tension'
        ],
        'Flexors may brake a gravity-assisted descent, whereas extensors can drive the push against resistance.'),
    ChoiceItem(
        'A tendon pulls on a bone, yet the joint angle does not change under a steady load. What makes this possible?',
        [
          'The load balances the muscle’s turning effect',
          'Tension is impossible without movement',
          'The tendon changes into a ligament'
        ],
        'A muscle can exert isometric tension while a load provides the opposite turn.'),
  ],
  speed: [
    ChoiceItem('Muscle-to-bone connector?', ['Tendon', 'Ligament', 'Cartilage'],
        'A tendon transmits muscle tension to bone.'),
    ChoiceItem(
        'Active muscle gets longer?',
        ['Eccentric', 'Isometric', 'Concentric'],
        'Eccentric action is lengthening under active tension.'),
    ChoiceItem(
        'Which muscle extends the elbow?',
        ['Triceps', 'Biceps', 'Neither'],
        'The triceps pulls behind the hinge.'),
  ],
);

const _levers = ScienceLesson(
  id: 'bio1.movement.levers',
  title: 'Why a Book Feels Heavier at Arm’s Length',
  minutes: 13,
  hook:
      'A student slides a textbook from the wrist towards the elbow while keeping the forearm horizontal. The book weighs the same, yet the flexors need less force. Why?',
  guess: HookGuess(
      'Which matters for the turning effect of the book?',
      ['Weight and distance from the pivot', 'Only weight', 'Only distance'],
      'The turning effect depends on the force and the perpendicular distance to its line of action.'),
  goals: [
    'Locate the pivot, effort and load in a forearm lever.',
    'Calculate torque from force and perpendicular distance.',
    'Balance opposing torques and explain the trade-off of a short muscle moment arm.',
  ],
  cards: [
    LearnCard('A lever inside the arm',
        'Model a horizontal forearm held still, palm up. The elbow is the pivot. The biceps tendon applies effort to the radius between the pivot and a load in the hand. This order makes a third-class lever. For the calculations, ignore the weight of the forearm and forces from other muscles.',
        diagram: [
          ('0 cm', 'Elbow pivot'),
          ('4 cm', '↑ Tendon effort'),
          ('32 cm', '↓ Book weight'),
        ],
        quickCheck: QuickCheck(
            'What lies in the middle of a third-class lever?',
            'The effort, here the tendon pull.')),
    LearnCard('Measure the right distance',
        'Torque is the turning effect of a force. The moment arm is the shortest distance from the pivot to the line along which the force acts. For a vertical weight, use horizontal distance, not the sloping length of the arm. Convert centimetres to metres by dividing by 100.',
        diagram: [
          ('Torque', 'Force (N) × moment arm (m)'),
          ('10 N at 0.30 m', '3 N·m'),
          ('10 N at 0.15 m', '1.5 N·m'),
          ('Line through pivot', '0 m → 0 N·m'),
        ],
        quickCheck: QuickCheck(
            'A 6 N weight acts 20 cm horizontally from the elbow. What is its torque?',
            '6 × 0.20 = 1.2 N·m.')),
    LearnCard('Balance turns, not just forces',
        'For a steady hold the flexion torque balances the extension torque. A short tendon moment arm means the muscle needs a larger force than the load. The advantage is motion: for the same elbow rotation, the distant hand travels a longer arc than the nearby attachment. The elbow joint also supplies a force, so muscle and load forces need not be equal.',
        diagram: [
          ('Load', '8 N × 0.32 m = 2.56 N·m'),
          ('Effort', '64 N × 0.04 m = 2.56 N·m'),
          ('Net turn', '2.56 − 2.56 = 0 N·m'),
        ]),
  ],
  worked: WorkedExample(
    problem:
        'A 12 N bag acts 30 cm horizontally from the elbow. The flexor moment arm is 5 cm. What flexor force holds the bag still in our model?',
    steps: [
      'Convert the distances: 30 cm = 0.30 m and 5 cm = 0.05 m.',
      'Find the extension torque: 12 N × 0.30 m = 3.6 N·m.',
      'For balance, flexor force × 0.05 m = 3.6 N·m.',
      'Divide by the flexor moment arm: 3.6 ÷ 0.05 = 72 N.',
    ],
    answer:
        '72 N. The flexor arm is one sixth as long, so the force is six times as large.',
  ),
  yourTurn: GuidedProblem(
    hints: [
      'Compute the load torque: 10 × 0.24 N·m.',
      'Divide that torque by 0.04 m, the muscle moment arm.'
    ],
    item: ChoiceItem(
        'A 10 N load has a 24 cm moment arm. The flexor moment arm is 4 cm. In the two-torque model, what force balances the load?',
        ['60 N', '10 N', '2.4 N'],
        '10 × 0.24 = 2.4 N·m. Then 2.4 ÷ 0.04 = 60 N.'),
  ),
  mistakes: [
    CommonMistake('Use the elbow-to-hand length for every pose.',
        'Use the perpendicular distance to the force line. For gravity this is the horizontal separation.'),
    CommonMistake('A 10 N load always needs 10 N of muscle force.',
        'Balance torques. Equal forces only balance one another as opposite turns when their moment arms match.'),
  ],
  recap:
      'In the forearm lever the effort lies between pivot and load. Torque = force × moment arm. A small muscle moment arm requires a large pull, but the hand sweeps a wide arc.',
  cheatSheet: CheatSheet(
    formulas: [
      ('Torque (N·m)', 'Force (N) × perpendicular distance (m)'),
      ('Steady hold', 'Flexion torque = extension torque'),
      ('Flexor force', 'Load torque ÷ flexor moment arm')
    ],
    tips: [
      'Sketch the force line first. Measure to it at right angles from the elbow.'
    ],
  ),
  practice: [
    ChoiceItem('What serves as the pivot in the forearm model?',
        ['Elbow', 'Wrist', 'Book'], 'The forearm rotates about the elbow.'),
    ChoiceItem(
        'What is a 6 cm moment arm in metres?',
        ['0.06 m', '0.6 m', '6 m'],
        'Divide by 100 to convert centimetres to metres.'),
    ChoiceItem(
        'A 15 N load acts 0.20 m horizontally from the elbow. Find the torque magnitude.',
        ['3 N·m', '75 N·m', '0.3 N·m'],
        '15 × 0.20 = 3 N·m.'),
    ChoiceItem(
        'A force acts through the pivot. What torque does it exert about that pivot?',
        ['Zero', 'Its full force in N·m', 'The largest possible torque'],
        'The perpendicular distance to the force line is zero.'),
    ChoiceItem('What pull at a 0.05 m moment arm gives 2 N·m of torque?',
        ['40 N', '0.1 N', '10 N'], 'Force = 2 ÷ 0.05 = 40 N.'),
  ],
  mastery: [
    ChoiceItem(
        'Which order from the elbow towards the hand identifies a third-class lever?',
        [
          'Pivot → effort → load',
          'Pivot → load → effort',
          'Effort → pivot → load'
        ],
        'In this lever the tendon applies effort between the elbow and the load.'),
    ChoiceItem(
        'A hand is 35 cm from the elbow but only 20 cm horizontally away. Find the torque of a 10 N vertical load.',
        ['2 N·m', '3.5 N·m', '20 N·m'],
        'The perpendicular distance to a vertical force is horizontal: 10 × 0.20 = 2 N·m.'),
    ChoiceItem(
        'In the two-torque model, an 8 N load acts at 25 cm. What muscle force at 4 cm maintains balance?',
        ['50 N', '32 N', '8 N'],
        'The load torque is 8 × 0.25 = 2 N·m. The muscle force is 2 ÷ 0.04 = 50 N.'),
    ChoiceItem(
        'The muscle moment arm doubles while load torque stays fixed. What happens to the required balancing force?',
        ['It halves', 'It doubles', 'It stays constant'],
        'The product of force and moment arm must stay fixed.'),
    ChoiceItem(
        'What motion advantage comes with the hand being farther from the elbow than the tendon attachment?',
        [
          'The hand travels a longer arc',
          'The hand turns through a larger angle than the forearm',
          'The hand has no turning effect'
        ],
        'All points on a rigid lever turn through the same angle, but more distant points travel farther.'),
  ],
  daily: [
    ChoiceItem(
        'A 6 N book acts at 30 cm and a 9 N book at 20 cm, one at a time. Which needs more flexor torque in the same pose?',
        ['They need equal torque', 'The 9 N book', 'The 6 N book'],
        '6 × 0.30 and 9 × 0.20 both give 1.8 N·m.'),
    ChoiceItem(
        'A model originally ignores forearm weight. Adding it creates 0.8 N·m more extension torque. With a 4 cm flexor moment arm, how much extra pull is needed?',
        ['20 N', '0.2 N', '3.2 N'],
        'The extra balancing force is 0.8 ÷ 0.04 = 20 N.'),
  ],
  speed: [
    ChoiceItem('Unit of the turning effect about the elbow?',
        ['N·m', 'N/m', 'm/s'], 'Torque is a force times a distance.'),
    ChoiceItem('5 N at a 0.4 m moment arm?', ['2 N·m', '20 N·m', '12.5 N·m'],
        '5 × 0.4 = 2 N·m.'),
    ChoiceItem(
        'Moment arm for a vertical force?',
        ['Horizontal distance', 'Vertical distance', 'Full bone length'],
        'The shortest distance to a vertical line is horizontal.'),
  ],
);

const _atp = ScienceLesson(
  id: 'bio1.energetics.atp',
  title: 'ATP: Why Holding Still Costs Energy',
  minutes: 12,
  hook:
      'A student holds a stack of books perfectly still. The books gain no height, yet the arm grows tired. Where is energy being used?',
  guess: HookGuess(
      'What happens to ATP use during an active, steady hold?',
      [
        'It continues',
        'It stops until the books rise',
        'It stops until the books fall'
      ],
      'Inside the fibres, myosin heads still cycle and cells still pump ions even when the books do not move.'),
  goals: [
    'Distinguish ATP hydrolysis from ATP regeneration.',
    'Explain how ATP supports both muscle tension and relaxation.',
    'Predict changes in an ATP supply from rates of use and regeneration.',
  ],
  cards: [
    LearnCard('A reusable energy carrier',
        'ATP (adenosine triphosphate) carries three phosphate groups. In hydrolysis, ATP reacts with water to form ADP and inorganic phosphate (Pi). The reaction as a whole releases usable free energy. Cells couple this reaction to work, such as moving ions against a gradient.',
        diagram: [
          ('Before', 'ATP + water'),
          ('After', 'ADP + Pi'),
          ('Energy transfer', 'Chemical change → cell work and heat'),
        ],
        quickCheck: QuickCheck('How many phosphate groups remain on ADP?',
            'Two. The third is released as inorganic phosphate.')),
    LearnCard('How a fibre spends ATP',
        'Calcium ions expose sites on actin where myosin can bind. ATP binding lets a myosin head detach from actin. Hydrolysis prepares the head for another pull. Many heads repeat this cycle during a steady hold. To relax, the fibre also spends ATP pumping calcium back into an internal store.',
        diagram: [
          ('ATP binds', 'Myosin releases actin'),
          ('ATP is hydrolysed', 'Head resets, carrying ADP and Pi'),
          ('Actin site available', 'Head binds → pulls as products leave'),
          ('Calcium pumped away', 'Fewer sites available → tension falls'),
        ],
        quickCheck: QuickCheck('Why can relaxation cost energy?',
            'Calcium pumps use ATP to move calcium back into storage against its gradient.')),
    LearnCard('How a fibre replaces ATP',
        'The ready supply of ATP is small. Cells use energy from nutrient breakdown to join ADP and Pi again. Glycolysis in the cytosol yields some ATP. When oxygen is available, mitochondria can make much more through aerobic respiration. Oxygen accepts electrons at the end of the respiratory chain; it is not itself the fuel.',
        diagram: [
          ('Fuel', 'Glucose → energy transferred during breakdown'),
          ('Regeneration', 'ADP + Pi → ATP using energy'),
          ('Use', 'ATP + water → ADP + Pi, powering work'),
        ]),
    LearnCard('Supply is not the same as turnover',
        'Turnover describes how rapidly ATP is spent and replaced. A nearly constant amount can hide rapid turnover. Compare rates over the same interval. In this model each number is a count of ATP units per second.',
        diagram: [
          ('Rest', '4 made − 4 used = 0 net'),
          ('Steady hold', '15 made − 15 used = 0 net'),
          ('Demand rises', '15 made − 18 used = −3 per second'),
        ],
        quickCheck: QuickCheck('Which balanced state has faster turnover?',
            'The steady hold replaces 15 units each second rather than 4.')),
  ],
  worked: WorkedExample(
    problem:
        'A model fibre starts with 80 ATP units. It regenerates 16 and uses 20 each second for 5 seconds. How many remain?',
    steps: [
      'Net rate = regeneration − use = 16 − 20 = −4 units per second.',
      'Over 5 seconds the supply changes by −4 × 5 = −20 units.',
      'Add the change to the start: 80 + (−20) = 60 units.',
    ],
    answer:
        '60 ATP units remain. Regeneration replaces most, but not all, of the ATP used.',
  ),
  yourTurn: GuidedProblem(
    hints: [
      'Subtract use from regeneration to find the gain each second.',
      'Multiply the gain by 3 seconds, then add it to 40.'
    ],
    item: ChoiceItem(
        'A recovering fibre starts with 40 ATP units. It makes 12 and spends 9 per second for 3 seconds. What is the final supply?',
        ['49 units', '43 units', '31 units'],
        'The gain is 12 − 9 = 3 per second, so 40 + 3 × 3 = 49.'),
  ),
  mistakes: [
    CommonMistake('Breaking a phosphate bond by itself releases energy.',
        'Breaking bonds requires energy. The overall hydrolysis reaction releases free energy because its products are more stable under cellular conditions.'),
    CommonMistake('Same ATP level means the muscle is resting.',
        'Use and regeneration can balance at high rates during activity.'),
    CommonMistake('Oxygen is turned directly into ATP.',
        'Oxygen accepts electrons. Energy from nutrient oxidation helps drive ATP regeneration from ADP and Pi.'),
  ],
  recap:
      'ATP hydrolysis powers cellular work. Nutrient breakdown supplies energy to regenerate ATP. Even stationary muscles use ATP for myosin cycling and ion transport. The supply changes by the difference between production and use.',
  cheatSheet: CheatSheet(
    formulas: [
      ('Hydrolysis', 'ATP + water → ADP + Pi'),
      ('Net rate', 'Regeneration rate − use rate'),
      ('Final supply', 'Start + net rate × time')
    ],
    tips: [
      'Check whether a question asks for an amount or a rate. A rate needs a time unit such as “per second”.'
    ],
  ),
  practice: [
    ChoiceItem(
        'Which products result from ATP hydrolysis in this cycle?',
        ['ADP and Pi', 'Glucose and oxygen', 'ATP and water'],
        'Water reacts with ATP to release one phosphate, leaving ADP.'),
    ChoiceItem(
        'What lets a myosin head detach from actin?',
        ['Binding ATP', 'Binding more actin', 'Releasing oxygen'],
        'ATP binding changes the head’s affinity for actin so it releases.'),
    ChoiceItem(
        'Where does glycolysis occur?',
        ['Cytosol', 'Inside the joint space', 'Within a tendon’s collagen'],
        'The first stages of glucose breakdown take place in the cell’s cytosol.'),
    ChoiceItem(
        'Which organelles produce much of the ATP during sustained aerobic activity?',
        ['Mitochondria', 'Ribosomes', 'Nuclei'],
        'Mitochondria use energy from nutrient oxidation to drive ATP production.'),
    ChoiceItem(
        'A cell makes 14 ATP units per second and uses 17. Find its net rate.',
        ['−3 units/s', '+3 units/s', '31 units/s'],
        'Production minus use gives 14 − 17 = −3 units/s.'),
  ],
  mastery: [
    ChoiceItem(
        'Why might a muscle consume ATP while supporting a motionless load?',
        [
          'Myosin heads still cycle under tension',
          'The load keeps gaining height',
          'ATP is spent only when fibres shorten'
        ],
        'Many heads can attach, pull and detach while the whole muscle maintains its length.'),
    ChoiceItem(
        'Calcium moves from the cytosol into a store with a higher calcium concentration. Why is ATP useful?',
        [
          'It powers transport against the gradient',
          'It converts calcium into phosphate',
          'It makes the gradient disappear before pumping'
        ],
        'This uphill transport requires energy supplied by ATP hydrolysis.'),
    ChoiceItem(
        'What connects glucose breakdown to the next round of muscle work?',
        [
          'Energy from breakdown regenerates ATP',
          'Glucose replaces actin',
          'ADP becomes oxygen'
        ],
        'Energy captured from glucose breakdown can drive the formation of ATP from ADP and Pi.'),
    ChoiceItem(
        'A model starts with 100 ATP units and uses 22 while making 18 each second. How many remain after 4 seconds?',
        ['84', '96', '116'],
        '100 + (18 − 22) × 4 = 84 units.'),
    ChoiceItem(
        'Two fibres maintain the same ATP supply. Fibre A uses 8 units/s; B uses 24 units/s. What follows?',
        [
          'B regenerates ATP three times as fast',
          'A regenerates ATP three times as fast',
          'Both regenerate ATP at the same rate'
        ],
        'Each stable supply requires replacement equal to use. The ratio is 24 ÷ 8 = 3.'),
  ],
  daily: [
    ChoiceItem(
        'A fibre has 60 ATP units both before and after a steady hold. It spent 90 units during the hold. How many did it regenerate?',
        ['90 units', '60 units', '30 units'],
        'No net change means the fibre replaced all 90 units used. The same pool can cycle repeatedly.'),
    ChoiceItem(
        'ATP supply drops from 75 to 65 units in 5 seconds while regeneration averages 12 units/s. What was average use?',
        ['14 units/s', '10 units/s', '22 units/s'],
        'The fall is 10 ÷ 5 = 2 units/s. Use exceeded regeneration by 2, so it averaged 14 units/s.'),
  ],
  speed: [
    ChoiceItem('How many phosphates in ATP?', ['Three', 'Two', 'One'],
        'Triphosphate means three phosphate groups.'),
    ChoiceItem(
        'Ion pumped into storage for muscle relaxation?',
        ['Calcium', 'Iron', 'Iodide'],
        'Removing calcium from the cytosol limits actin–myosin binding.'),
    ChoiceItem(
        'Final electron acceptor in aerobic respiration?',
        ['Oxygen', 'Glucose', 'ADP'],
        'Oxygen accepts electrons at the end of the respiratory chain.'),
  ],
);
