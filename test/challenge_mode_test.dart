import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:norie_learning/core/progression/norie_progression.dart';
import 'package:norie_learning/features/challenge/domain/challenge_question.dart';
import 'package:norie_learning/features/science/data/chemistry_catalog.dart';

void main() {
  group('Norie Challenge Mode', () {
    test('every field can fill a starter round without repetition or leakage',
        () {
      for (final field in [null, ...ScienceCatalog.branches.keys]) {
        for (final grade in [null, ...ScienceCatalog.levels]) {
          for (final mode in NorieChallengeMode.values) {
            final questions = NorieChallengeBank.round(mode,
                category: field,
                level: grade,
                completed: (_) => false,
                needsReview: (_) => false,
                random: Random(9));
            final size = mode == NorieChallengeMode.daily
                ? NorieChallengeRules.dailyQuestionCount
                : NorieChallengeRules.speedQuestionCount;
            expect(questions.map((q) => q.id).toSet(), hasLength(size));
            expect(questions.map((q) => q.prompt).toSet(), hasLength(size));
            expect(questions.every((q) => q.starter), isTrue);
            if (field != null) {
              expect(questions.every((q) => q.category == field), isTrue);
            }
            if (grade != null) {
              expect(questions.every((q) => q.place.level == grade), isTrue);
            }
          }
        }
      }
    });

    test('a completed isotope lesson feeds both modes before starter material',
        () {
      final isotope = ScienceCatalog.places.values.firstWhere((p) =>
          p.unit.title == 'Atomic Structure & Isotopes' &&
          p.lesson.title.toLowerCase().contains('isotop'));
      for (final mode in NorieChallengeMode.values) {
        final round = NorieChallengeBank.round(mode,
            completed: (id) => id == isotope.lesson.id,
            needsReview: (_) => false,
            random: Random(4));
        final pool = mode == NorieChallengeMode.speed
            ? isotope.lesson.speed
            : isotope.lesson.daily;
        expect(round.first.lessonId, isotope.lesson.id);
        expect(round.first.starter, isFalse);
        expect(pool.map((q) => q.prompt), contains(round.first.prompt));
        expect(round.skip(pool.length).every((q) => q.starter), isTrue);
        final studied = NorieChallengeBank.round(mode,
            completed: (_) => true,
            needsReview: (p) => p.lesson.id == isotope.lesson.id,
            random: Random(4));
        expect(studied.first.lessonId, isotope.lesson.id);
        expect(studied.any((q) => q.starter), isFalse);
      }
    });

    test(
        'every playable lesson has separate keyed challenge items; option shuffling preserves answers',
        () {
      final ids = <String>{};
      for (final place in ScienceCatalog.places.values) {
        final lesson = place.lesson;
        final authored = [...lesson.daily, ...lesson.speed];
        expect(lesson.daily, isNotEmpty, reason: lesson.id);
        expect(lesson.speed, isNotEmpty, reason: lesson.id);
        final checkPrompts = [
          ...lesson.practice,
          ...lesson.mastery,
          lesson.yourTurn.item
        ].map((i) => i.prompt.trim().toLowerCase()).toSet();
        final review =
            NorieChallengeBank.forTopic(place.category, lesson.title);
        expect(review, hasLength(authored.length), reason: lesson.id);
        for (final question in review) {
          expect(ids.add(question.id), isTrue, reason: question.id);
          expect(checkPrompts.add(question.prompt.trim().toLowerCase()), isTrue,
              reason: question.prompt);
          final item = authored.singleWhere((q) => q.prompt == question.prompt);
          expect(question.options.toSet(), hasLength(item.options.length),
              reason: question.prompt);
          expect(question.options[question.correctIndex],
              item.options[item.correct]);
          expect(question.explanation.trim(), isNotEmpty);
        }
      }
    });

    test('challenge base XP follows mode-specific rules', () {
      expect(
        NorieChallengeRules.baseXp(
          mode: NorieChallengeMode.daily,
          correct: 3,
        ),
        36,
      );
      expect(
        NorieChallengeRules.baseXp(
          mode: NorieChallengeMode.speed,
          correct: 7,
        ),
        70,
      );
    });

    test('challenge constants use the approved sprint values', () {
      expect(NorieChallengeRules.dailyCompletionBonus, 100);
      expect(NorieChallengeRules.weeklyGoalDays, 5);
      expect(NorieChallengeRules.weeklyGoalBonus, 250);
      expect(NorieChallengeRules.speedDurationSeconds, 60);
    });
  });
}
