import 'dart:math';

import 'norie_study_models.dart';

class ScienceLesson {
  const ScienceLesson({
    required this.id,
    required this.title,
    required this.aliases,
    required this.explanation,
    required this.example,
    required this.mixUp,
  });

  final String id, title, explanation, example, mixUp;
  final List<String> aliases;
}

const scienceLessons = <ScienceLesson>[
  ScienceLesson(
    id: 'density',
    title: 'Density',
    aliases: [
      'mass density',
      'mass per unit volume',
      'density formula',
      'density from mass and volume'
    ],
    explanation:
        'Density is mass per unit volume. Divide mass by volume to find how much mass fits in each unit of space.',
    example: 'A 30 g stone occupies 10 cm³. Its density is 30 ÷ 10 = 3 g/cm³.',
    mixUp:
        'More mass does not always mean greater density. Doubling both mass and volume leaves their ratio unchanged.',
  ),
  ScienceLesson(
    id: 'ice',
    title: 'Why ice floats',
    aliases: [
      'ice floating',
      'floating ice',
      'ice float',
      'ice cubes float',
      'ice floats',
      'ice less dense than water',
      'ice less dense than liquid water',
      'water expand when it freezes'
    ],
    explanation:
        'As water freezes, hydrogen bonds hold molecules in an open crystal structure. The same mass takes up more space, making ice less dense than liquid water.',
    example:
        'An ice cube floats with its top exposed because it displaces its own weight of water before it is fully submerged.',
    mixUp: 'Trapped air is not required. Even bubble-free ice floats in water.',
  ),
  ScienceLesson(
    id: 'diffusion',
    title: 'Diffusion',
    aliases: [
      'simple diffusion',
      'particles spread out',
      'perfume spread through a room'
    ],
    explanation:
        'Particles move randomly. Where there are more particles of a substance, more can leave, so the net movement is from higher to lower concentration.',
    example:
        'In still water, dye spreads from a concentrated drop into the surrounding water.',
    mixUp:
        'At equal concentrations particles still move, but on average equal numbers cross each way.',
  ),
  ScienceLesson(
    id: 'osmosis',
    title: 'Osmosis',
    aliases: [
      'water move across a membrane',
      'water move through a selectively permeable membrane'
    ],
    explanation:
        'Osmosis is the net movement of water through a selectively permeable membrane. At equal pressure, water moves overall toward the side with more dissolved particles that cannot cross.',
    example:
        'A potato strip loses water and softens in a strong salt solution because the solution outside is more concentrated than the cell contents.',
    mixUp:
        'Osmosis describes water crossing the membrane, not salt moving through it.',
  ),
  ScienceLesson(
    id: 'photosynthesis',
    title: 'Photosynthesis',
    aliases: [
      'plants make food',
      'plants make their own food',
      'plants make glucose',
      'plants need sunlight',
      'plants make sugar'
    ],
    explanation:
        'In chloroplasts, chlorophyll absorbs light. Plants use that energy to make sugars from carbon dioxide and water, releasing oxygen.',
    example:
        'A leaf takes in carbon dioxide through tiny openings. Carbon from that gas becomes part of the sugar the plant makes.',
    mixUp:
        'Sunlight supplies energy, not carbon. Roots absorb water and minerals, not the plant’s main supply of sugar.',
  ),
  ScienceLesson(
    id: 'mitosis',
    title: 'Mitosis',
    aliases: [
      'mitotic cell division',
      'mitosis used for',
      'purpose of mitosis'
    ],
    explanation:
        'After DNA is copied, mitosis separates the copied chromosomes into two nuclei, normally giving each the same genetic information and chromosome number as the original nucleus.',
    example:
        'As a root grows, cells near its tip go through mitosis and then finish splitting into two cells.',
    mixUp:
        'DNA is copied before mitosis. Cytokinesis divides the cytoplasm; mitosis divides the nucleus.',
  ),
  ScienceLesson(
    id: 'evaporation',
    title: 'Evaporation',
    aliases: [
      'water evaporate',
      'evaporate',
      'puddles dry up',
      'sweating cool us down',
      'evaporation cools',
      'evaporation cause cooling'
    ],
    explanation:
        'Evaporation happens when molecules at a liquid’s surface escape as gas. The more energetic molecules tend to escape, so the remaining liquid can cool.',
    example:
        'Sweat takes energy from your skin as it evaporates, helping you cool down.',
    mixUp:
        'A puddle can evaporate below boiling point. Boiling forms vapor bubbles throughout a liquid.',
  ),
  ScienceLesson(
    id: 'speed',
    title: 'Average speed',
    aliases: [
      'mean speed',
      'average speed formula',
      'speed from distance and time',
      'average speed from distance and time'
    ],
    explanation:
        'Average speed is total distance divided by total elapsed time, including stops. Use consistent units throughout the trip.',
    example:
        'Ride 60 m in 10 s and rest for 5 s. The trip takes 15 s, so average speed is 60 ÷ 15 = 4 m/s.',
    mixUp:
        'Simply averaging two speeds works for equal time intervals, not necessarily for equal distances.',
  ),
];

// Match a whole request, not incidental words such as “density” in population density.
final _prefix = RegExp(
  r'^(?:(?:can|could|would) you )?(?:please )?'
  r'(?:(?:explain|define|describe|tell me about|teach me about|what is|what s) '
  r'|why (?:does|do|is) '
  r'|how (?:does|do|is|can|to) (?:(?:i|we|you) )?(?:(?:calculate|find|work out|measure) )?)?'
  r'(?:the )?',
);
final _suffix = RegExp(
    r' (?:work|happen|occur|calculated|in simple terms|with an example|please)$');

ScienceLesson? findScienceLesson(String question) {
  final text =
      question.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), ' ').trim();
  final subject = text.replaceFirst(_prefix, '').replaceFirst(_suffix, '');
  for (final lesson in scienceLessons) {
    if (text == lesson.id ||
        subject == lesson.title.toLowerCase() ||
        lesson.aliases.contains(subject)) {
      return lesson;
    }
  }
  if (RegExp(
          r'^ice(?: cubes?)? float(?:s|ing)? (?:on|in|on top of) (?:liquid )?water$')
      .hasMatch(subject)) {
    return scienceLessons.firstWhere((lesson) => lesson.id == 'ice');
  }
  return null;
}

List<NorieStudyQuestion> scienceQuestions({
  required bool flashcards,
  required int seed,
  String? topic,
}) {
  final selected = topic == null
      ? scienceLessons
      : [if (findScienceLesson(topic) case final lesson?) lesson];
  final random = Random(seed);
  final result = <NorieStudyQuestion>[];
  for (final lesson in selected) {
    void add(String concept, String prompt, String answer,
        List<String> distractors, String reason) {
      final choices = [answer, ...distractors]..shuffle(random);
      result.add(NorieStudyQuestion(
        id: 'science.${lesson.id}.$concept',
        position: result.length,
        kind: flashcards
            ? NorieStudyQuestionKind.flashcard
            : NorieStudyQuestionKind.singleSelect,
        prompt: prompt,
        options: flashcards ? const [] : choices,
        correctValues: [answer],
        explanation: reason,
        sourceExcerpt: '${lesson.explanation} ${lesson.example}',
        difficulty: 'foundation',
        topicTag: lesson.id,
      ));
    }

    switch (lesson.id) {
      case 'density':
        final volume = 5 + seed % 16;
        final density = 2 + random.nextInt(6);
        final mass = density * volume;
        add(
            'calculate',
            'A block has mass $mass g and volume $volume cm³. What is its density?',
            '$density g/cm³',
            ['${mass + volume} g/cm³', '$mass g/cm³', '${mass * volume} g/cm³'],
            'Divide mass by volume: $mass g ÷ $volume cm³ = $density g/cm³.');
        add(
            'ratio',
            'A uniform bar is cut in half. How does the density of each half compare with the original?',
            'It stays the same',
            ['It doubles', 'It halves', 'It falls to zero'],
            'Both mass and volume halve, so mass divided by volume stays the same.');
      case 'ice':
        add(
            'structure',
            'Why does pure ice float in liquid water?',
            'Its open crystal structure makes it less dense',
            [
              'Freezing removes mass',
              'It needs trapped air bubbles',
              'Freezing packs molecules closer together'
            ],
            lesson.explanation);
        add(
            'displacement',
            'A 20 g ice cube floats freely in water. What mass of water does it displace?',
            '20 g',
            ['0 g', '10 g', '40 g'],
            'The displaced water weighs as much as the floating cube, so both have mass 20 g.');
      case 'diffusion':
        add(
            'direction',
            'Where does dye move overall just after a drop enters still water?',
            'From the drop toward the clearer water',
            [
              'From the clearer water toward the drop',
              'Only straight down',
              'Nowhere until stirred'
            ],
            lesson.explanation);
        add(
            'balance',
            'What happens to dye particles once the dye is evenly mixed?',
            'They move randomly with no net flow',
            [
              'They all stop',
              'They return to the drop',
              'They move only upward'
            ],
            lesson.mixUp);
      case 'osmosis':
        add(
            'direction',
            'A membrane passes water but not sugar. At equal pressure, which way does water move overall between pure water and sugar solution?',
            'Toward the sugar solution',
            [
              'Toward the pure water',
              'Neither way overall',
              'Only along the membrane'
            ],
            lesson.explanation);
        add(
            'cells',
            'Why does a potato strip soften in strong salt water?',
            'Its cells lose water',
            [
              'Its cells gain water',
              'Its cells make more water',
              'Its cell walls turn into salt'
            ],
            lesson.example);
      case 'photosynthesis':
        add(
            'carbon',
            'Where does the carbon in a leaf’s newly made sugar come from?',
            'Carbon dioxide',
            ['Water', 'Oxygen gas', 'Sunlight'],
            lesson.example);
        add(
            'light',
            'What does chlorophyll capture to power photosynthesis?',
            'Light energy',
            ['Minerals from soil', 'Heat from roots', 'Oxygen bubbles'],
            lesson.explanation);
      case 'mitosis':
        add(
            'number',
            'A root cell starts with 12 chromosomes before DNA copying. How many chromosomes are in each new nucleus after normal mitosis?',
            '12',
            ['6', '24', '48'],
            'Each nucleus gets one copy of every original chromosome, keeping the count at 12.');
        add(
            'timing',
            'When is DNA copied for a normal mitotic division?',
            'Before mitosis begins',
            [
              'As the copies separate',
              'Only during cytokinesis',
              'Only after both new cells form'
            ],
            lesson.mixUp);
      case 'evaporation':
        add(
            'surface',
            'Where do water molecules escape during evaporation from a puddle?',
            'At the surface',
            [
              'Only at the bottom',
              'In bubbles throughout the water',
              'Only at the deepest point'
            ],
            lesson.mixUp);
        add(
            'cooling',
            'Why can the water left in an open dish cool as it evaporates?',
            'More energetic molecules tend to escape',
            [
              'Only the slowest molecules escape',
              'The molecules stop moving',
              'Evaporation creates ice crystals'
            ],
            lesson.explanation);
      case 'speed':
        final time = 6 + seed % 15;
        final speed = 2 + random.nextInt(7);
        final distance = time * speed;
        add(
            'calculate',
            'A cyclist travels $distance m in $time s. What is the average speed?',
            '$speed m/s',
            [
              '$distance m/s',
              '${distance + time} m/s',
              '${distance * time} m/s'
            ],
            'Divide distance by time: $distance m ÷ $time s = $speed m/s.');
        add(
            'stops',
            'A bus travels 120 m in 20 s, then waits 10 s. What is its average speed over the whole trip?',
            '4 m/s',
            ['6 m/s', '12 m/s', '3 m/s'],
            'Include the stop: 20 + 10 = 30 s. Divide 120 m by 30 s to get 4 m/s.');
    }
  }
  return result;
}
