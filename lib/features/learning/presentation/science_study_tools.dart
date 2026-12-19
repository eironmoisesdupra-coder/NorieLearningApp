import 'package:flutter/material.dart';

import '../../../core/account/curriculum_session_guard.dart';
import '../../../core/account/norie_account_service.dart';
import '../../../core/theme/norie_theme.dart';
import '../../science/data/chemistry_catalog.dart';
import '../../science/data/science_review.dart';
import '../../science/data/science_extensions.dart';
import '../../science/presentation/science_lesson_player.dart';
import 'learn_continue_card.dart';
import 'science_tracks.dart';

class ScienceStudyTools extends StatelessWidget {
  const ScienceStudyTools({super.key});

  @override
  Widget build(BuildContext context) {
    final review = ScienceReview.instance;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      OutlinedButton.icon(
        icon: const Icon(Icons.search),
        label: const Text('Search science lessons'),
        onPressed: () async {
          final guard = NorieAccountService.instance.captureLearnerGuard();
          final place =
              await showSearch(context: context, delegate: _LessonSearch());
          if (context.mounted && guard() && place != null) {
            openScienceLesson(context, place);
          }
        },
      ),
      ListenableBuilder(
        listenable: Listenable.merge([review, NorieAccountService.instance]),
        builder: (context, _) => Wrap(spacing: 8, children: [
          for (final mistakes in [false, true])
            TextButton.icon(
              icon: Icon(mistakes ? Icons.bookmark_border : Icons.history),
              label: Text(
                  '${mistakes ? 'Mistakes' : 'Due today'} (${review.due(mistakesOnly: mistakes).length})'),
              onPressed: () =>
                  Navigator.of(context).push(MaterialPageRoute<void>(
                builder: (_) => ScienceDrill(mistakesOnly: mistakes),
              )),
            ),
        ]),
      ),
    ]);
  }
}

String _normalize(String text) =>
    text.toLowerCase().replaceAll(RegExp("['’]"), '');

class _LessonSearch extends SearchDelegate<ScienceLessonPlace?> {
  _LessonSearch() : super(searchFieldLabel: 'Find a lesson');

  @override
  List<Widget> buildActions(BuildContext context) => [
        IconButton(
            tooltip: 'Clear',
            onPressed: () => query = '',
            icon: const Icon(Icons.clear)),
      ];
  @override
  Widget buildLeading(BuildContext context) =>
      BackButton(onPressed: () => close(context, null));
  @override
  Widget buildSuggestions(BuildContext context) => buildResults(context);

  static final _index = {
    for (final p in ScienceCatalog.places.values)
      p: _normalize([
        p.category,
        p.course.title,
        p.level,
        p.unit.period,
        p.unit.title,
        p.lesson.title,
        scienceExtensions[p.lesson.id]!.skill,
        scienceExtensions[p.lesson.id]!.title,
        ...p.lesson.goals,
        for (final c in p.lesson.cards) '${c.title} ${c.body}'
      ].join(' ')),
  };

  @override
  Widget buildResults(BuildContext context) {
    final phrase = _normalize(query.trim());
    final words = phrase.split(RegExp(r'\s+'));
    final matches = _index.keys.where((p) => words.every(_index[p]!.contains));
    bool inTitle(ScienceLessonPlace p) =>
        _normalize(p.lesson.title).contains(phrase);
    final results = [
      ...matches.where(inTitle),
      ...matches.where((p) => !inTitle(p))
    ];
    if (results.isEmpty) {
      return const Center(
          child: Text('No lessons found. Try a shorter topic.'));
    }
    return ListView.builder(
      key: ValueKey(phrase),
      itemCount: results.length,
      itemBuilder: (context, index) {
        final p = results[index];
        return ListTile(
          leading: Icon(Icons.menu_book,
              color: ScienceTrack.forCategory(p.category).accent),
          title: Text(p.lesson.title),
          subtitle: Text('${p.course.title} · ${p.level} · ${p.unit.period}'),
          onTap: () => close(context, p),
        );
      },
    );
  }
}

class ScienceDrill extends StatefulWidget {
  const ScienceDrill({required this.mistakesOnly, this.selection, super.key});
  final bool mistakesOnly;
  final List<ReviewCard>? selection;

  @override
  State<ScienceDrill> createState() => _ScienceDrillState();
}

class _ScienceDrillState extends State<ScienceDrill>
    with CurriculumSessionGuard {
  late final _cards = (widget.selection ??
          ScienceReview.instance.due(mistakesOnly: widget.mistakesOnly))
      .take(10)
      .toList();
  int _index = 0;
  int _correct = 0;
  bool _answered = false;

  @override
  Widget build(BuildContext context) {
    if (!curriculumSessionCurrent) return changedCurriculumSession;
    final card = _index < _cards.length ? _cards[_index] : null;
    return Scaffold(
      appBar: AppBar(
          title: Text(
              widget.mistakesOnly ? 'Mistake notebook' : 'Scheduled review')),
      body: SafeArea(
          child: Center(
              child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 680),
        child: ListView(
            key: ValueKey(_index),
            padding: const EdgeInsets.all(18),
            children: [
              if (card == null) ...[
                Text(
                    _cards.isEmpty
                        ? 'Nothing to review here yet.'
                        : '$_correct of $_index correct',
                    style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 12),
                const Text(
                    'Missed questions stay in Mistakes until you answer correctly. Correct answers return after 1, 3, 7, 14 and then 30 days. Review does not award XP.'),
                const SizedBox(height: 16),
                FilledButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Back to Learn')),
              ] else ...[
                Text(
                    '${_index + 1}/${_cards.length} · ${card.place.course.title}',
                    style: const TextStyle(color: NorieColors.cyan)),
                TextButton(
                    onPressed: () => openScienceLesson(context, card.place),
                    child: Text('Review lesson: ${card.place.lesson.title}')),
                ScienceQuestionView(
                    item: card.item,
                    accent:
                        ScienceTrack.forCategory(card.place.category).accent,
                    seed: card.id.hashCode,
                    onGraded: (correct) {
                      if (_answered || !curriculumSessionCurrent) return;
                      ScienceReview.instance.record(card.id, correct);
                      setState(() {
                        _answered = true;
                        if (correct) _correct++;
                      });
                    }),
                if (_answered) ...[
                  const SizedBox(height: 16),
                  FilledButton(
                      onPressed: () => setState(() {
                            _answered = false;
                            _index++;
                          }),
                      child: Text(_index + 1 == _cards.length
                          ? 'Finish review'
                          : 'Next question')),
                ],
              ],
            ]),
      ))),
    );
  }
}
