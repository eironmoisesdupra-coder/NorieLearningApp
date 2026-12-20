import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:norie_learning/features/science/data/chemistry_catalog.dart';
import 'package:norie_learning/features/science/presentation/science_visuals.dart';

void main() {
  testWidgets('enlarging and closing a diagram keeps the lesson visible',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(
        home: Scaffold(
            body: SingleChildScrollView(
      child: ScienceDiagram(lessonId: 'physics1.forces.newton'),
    ))));
    await tester.tap(find.byTooltip('Enlarge diagram'));
    await tester.pumpAndSettle();
    expect(find.byType(InteractiveViewer), findsOneWidget);
    await tester.tap(find.byType(CloseButton));
    await tester.pumpAndSettle();
    expect(find.textContaining('Static friction'), findsOneWidget);
  });

  testWidgets('lessons without a diagram reserve no vertical space',
      (tester) async {
    await tester.pumpWidget(const Center(
        child: ScienceDiagram(lessonId: 'physics1.motion.journey')));
    expect(tester.getSize(find.byType(ScienceDiagram)), Size.zero);
  });

  testWidgets(
      'catalog figures paint with readable text alternatives on a narrow card',
      (tester) async {
    const lessons = {
      'chem1.bonding.polarity': 'linear carbon dioxide',
      'chem2.gases.laws': 'kelvin temperature',
      'bio1.cells.transport': 'only water can cross',
      'physics2.thermal.gases': 'absolute pressure',
      'earth1.resources.water': 'still inside the basin',
      'physics1.forces.newton': 'Static friction',
      'physics3.electric.circuits': '3 Ω branch',
      'physics4.optics.rays': 'inverted image',
      'physics2.waves.standing': 'opposite waves',
      'chem1.electronic.configuration': 'opposite spins',
      'chem3.acidbase.buffers': 'equivalence is above pH 7',
      'chem2.kinetics.collisions': 'energy barrier',
      'chem4.carbon.geometry': 'tetrahedron',
      'bio1.cells.organelles': 'Ribosomes',
      'bio1.cells.division': 'four haploid products',
      'bio3.inheritance.mendel': '50% Aa',
      'bio4.ecology.cycles': '500 kJ',
      'earth1.tectonics.slab': 'beneath the island',
      'earth1.materials.rocks': 'igneous rock',
      'earth3.air.layers': 'stratosphere',
      'earth4.stars.hr': 'White dwarfs',
    };
    for (final entry in lessons.entries) {
      expect(ScienceCatalog.locate(entry.key), isNotNull, reason: entry.key);
      await tester.pumpWidget(Directionality(
        textDirection: TextDirection.ltr,
        child: MediaQuery(
          data: const MediaQueryData(textScaler: TextScaler.linear(1.6)),
          child: Center(
            child: SizedBox(
              width: 244,
              child: SingleChildScrollView(
                child: ScienceDiagram(lessonId: entry.key),
              ),
            ),
          ),
        ),
      ));
      final drawing = find.descendant(
          of: find.byType(ScienceDiagram), matching: find.byType(CustomPaint));
      expect(tester.getSize(drawing).height, greaterThan(100));
      expect(find.textContaining(entry.value), findsOneWidget);
      expect(find.bySemanticsLabel(RegExp(RegExp.escape(entry.value))),
          findsOneWidget);
      expect(tester.takeException(), isNull, reason: entry.key);
    }
  });
}
