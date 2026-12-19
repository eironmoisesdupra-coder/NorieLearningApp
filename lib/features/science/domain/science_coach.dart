import 'dart:convert';

import 'science_lesson.dart';

class ScienceCoach {
  ScienceCoach(this.lesson);

  final ScienceLesson lesson;

  ({LearnCard card, String quote})? verify(String response) {
    final result = jsonDecode(response);
    if (result case {'index': int index, 'quote': String quote}) {
      if (index == -1 && quote.isEmpty) return null;
      if (index >= 0 &&
          index < lesson.cards.length &&
          quote.trim().isNotEmpty &&
          lesson.cards[index].body.contains(quote)) {
        return (card: lesson.cards[index], quote: quote);
      }
    }
    throw const FormatException('Unsupported lesson response');
  }

  static final _words = RegExp(r'[a-z0-9]+');
  static const _ignore = {
    'what',
    'why',
    'how',
    'does',
    'can',
    'you',
    'the',
    'and',
    'for',
    'this',
    'that',
    'explain',
    'please',
    'are',
    'about',
    'from',
    'with',
    'when',
    'where',
    'which',
    'help',
    'understand',
    'more',
    'tell',
  };

  Set<String> _terms(String text) => _words
      .allMatches(text.toLowerCase())
      .map((match) => match.group(0)!)
      .where((word) => word.length > 2 && !_ignore.contains(word))
      .toSet();

  LearnCard? match(String question) {
    final terms = _terms(question);
    if (terms.isEmpty) return null;
    LearnCard? best;
    var highest = 0;
    for (final card in lesson.cards) {
      final title = _terms(card.title);
      final hits = terms.intersection({...title, ..._terms(card.body)});
      final score = hits.length * 2 + hits.intersection(title).length;
      if (score > highest && hits.length * 2 >= terms.length) {
        highest = score;
        best = card;
      }
    }
    return best;
  }
}
