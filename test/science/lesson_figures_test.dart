import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:norie_learning/core/theme/norie_theme.dart';
import 'package:norie_learning/features/learning/presentation/science_tracks.dart';
import 'package:norie_learning/features/science/data/chemistry1_measurement.dart';
import 'package:norie_learning/features/science/domain/science_lesson.dart';
import 'package:norie_learning/features/science/presentation/science_figure.dart';

const _reusable = {
  'Public domain',
  'CC0',
  'CC BY 2.0',
  'CC BY 3.0',
  'CC BY 4.0',
  'CC BY-SA 2.5',
  'CC BY-SA 3.0',
  'CC BY-SA 4.0',
};

Iterable<(ScienceLesson, LearnCard, LessonFigure)> _figures() sync* {
  for (final lesson in Chemistry1Measurement.lessons) {
    for (final card in lesson.cards) {
      if (card.figure case final figure?) yield (lesson, card, figure);
    }
  }
}

void main() {
  test('every Chemistry 1 lesson has real figures', () {
    for (final lesson in Chemistry1Measurement.lessons) {
      final count = lesson.cards.where((c) => c.figure != null).length;
      expect(count, greaterThanOrEqualTo(2), reason: lesson.title);
    }
  });

  test('figures are bundled, credited, reusable and listed in the attribution',
      () {
    final attribution =
        File('assets/science/figures/ATTRIBUTION.md').readAsStringSync();
    final assets = <String>{};
    for (final (lesson, card, figure) in _figures()) {
      final where = '${lesson.title} / ${card.title}';
      final file = File('assets/science/figures/${figure.asset}');
      expect(file.existsSync(), isTrue, reason: where);
      // Small enough for a phone download: no figure over 250 KB.
      expect(file.lengthSync(), lessThan(250 * 1024), reason: where);
      expect(assets.add(figure.asset), isTrue, reason: 'reused: $where');
      expect(_reusable, contains(figure.license), reason: where);
      expect(Uri.parse(figure.source).scheme, 'https', reason: where);
      expect(figure.author.trim(), isNotEmpty, reason: where);
      expect(figure.caption.length, greaterThan(60), reason: where);
      expect(figure.alt.length, greaterThan(20), reason: where);
      expect(attribution, contains(figure.asset), reason: where);
      expect(attribution, contains(figure.source), reason: where);
      expect(attribution, contains(figure.license), reason: where);
    }
    final bundled = Directory('assets/science/figures')
        .listSync()
        .whereType<File>()
        .map((f) => f.uri.pathSegments.last)
        .where((name) => name != 'ATTRIBUTION.md')
        .toSet();
    expect(bundled, assets, reason: 'unused or missing figure files');
  });

  testWidgets('a figure shows what to notice, its credit and zooms',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final (_, _, figure) = _figures().first;
    await tester.pumpWidget(MaterialApp(
        theme: NorieTheme.dark,
        home: Scaffold(
            body: SingleChildScrollView(
                child: ScienceFigure(figure,
                    accent: ScienceTrack.chemistry.accent)))));
    expect(find.text(figure.caption), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('Image source: ${figure.author}')),
        findsOneWidget);
    expect(find.bySemanticsLabel(figure.alt), findsOneWidget);
    await tester.tap(find.bySemanticsLabel(figure.alt));
    await tester.pumpAndSettle();
    expect(find.text('Look closer'), findsOneWidget);
    expect(find.text(figure.caption), findsOneWidget);
  });

  testWidgets('figures fit a 320px phone at 160 percent text', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    for (final (_, _, figure) in _figures()) {
      await tester.pumpWidget(MaterialApp(
          theme: NorieTheme.dark,
          builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: const TextScaler.linear(1.6)),
              child: child!),
          home: Scaffold(
              body: SingleChildScrollView(
                  child: ScienceFigure(figure,
                      accent: ScienceTrack.chemistry.accent)))));
      await tester.pump();
      expect(tester.takeException(), isNull, reason: figure.asset);
    }
  });
}
