import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:norie_learning/core/mascot/norie2d/norie_2d.dart';
import 'package:norie_learning/core/mascot/norie_mascot_controller.dart';
import 'package:norie_learning/core/mascot/norie_mascot_motion.dart';
import 'package:norie_learning/core/mascot/norie_mascot_state.dart';
import 'package:norie_learning/core/mascot/norie_mascot_view.dart';

void main() {
  test('reduced motion keeps mascot translation within four pixels', () {
    for (final state in NorieMascotState.values) {
      final spec = NorieMascotMotionSpec.forState(state, reduceMotion: true);
      expect(spec.translationY.abs(), lessThanOrEqualTo(4), reason: state.name);
      expect(spec.translationX.abs(), lessThanOrEqualTo(4), reason: state.name);
    }
  });

  test('every mascot state has a 2D action', () {
    expect(NorieMascotView.actionFor(NorieMascotState.correct),
        Norie2DAction.cheer);
    expect(NorieMascotView.actionFor(NorieMascotState.nervous),
        Norie2DAction.oops);
    expect(NorieMascotView.actionFor(NorieMascotState.thinking),
        Norie2DAction.think);
    expect(NorieMascotView.actionFor(NorieMascotState.celebrating),
        Norie2DAction.celebrate);
    for (final state in NorieMascotState.values) {
      NorieMascotView.actionFor(state);
    }
  });

  test('poses are pure functions of time', () {
    for (final action in Norie2DAction.values) {
      for (final t in [0.0, 0.37, 1.2, 2.9]) {
        final a = Norie2DMotion.pose(action, t),
            b = Norie2DMotion.pose(action, t);
        expect(a.dy, b.dy, reason: action.name);
        expect(a.armL, b.armL, reason: action.name);
        expect(a.eyes, b.eyes, reason: action.name);
        expect(a.dy.isFinite && a.sx > 0 && a.sy > 0, isTrue,
            reason: '${action.name} at $t');
      }
    }
  });

  test('reactions read clearly at their key moments', () {
    final cheer = Norie2DMotion.pose(Norie2DAction.cheer, .35);
    expect(cheer.eyes, Norie2DEyes.happy);
    expect(cheer.dy, lessThan(-40), reason: 'Norie is in the air');
    expect(cheer.armL, greaterThan(120), reason: 'arms up');

    final oops = Norie2DMotion.pose(Norie2DAction.oops, .4);
    expect(oops.eyes, Norie2DEyes.oops);
    expect(oops.mouth, Norie2DMouth.wobble);
    expect(oops.earL, lessThan(-50), reason: 'ears droop');

    final settled = Norie2DMotion.pose(Norie2DAction.oops, 2.1);
    expect(settled.eyes, Norie2DEyes.open);
    expect(settled.mouth, Norie2DMouth.smile);
  });

  test('reduced motion gives one still pose per action', () {
    for (final action in Norie2DAction.values) {
      final a = Norie2DMotion.pose(action, 0, reduceMotion: true);
      final b = Norie2DMotion.pose(action, 3, reduceMotion: true);
      expect(a.dy, 0, reason: action.name);
      expect(a.armL, b.armL, reason: action.name);
    }
  });

  testWidgets('mascot view paints the 2D Norie and follows state changes',
      (tester) async {
    final controller = NorieMascotController();
    await tester.pumpWidget(MaterialApp(
        home: Scaffold(
            body: Center(
                child: NorieMascotView(
                    controller: controller, reduceMotion: false)))));
    expect(find.byKey(const ValueKey('norie-2d-idle')), findsOneWidget);
    expect(find.byType(Image), findsNothing,
        reason: 'Norie is drawn, not a bitmap');

    controller.correct();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.byKey(const ValueKey('norie-2d-cheer')), findsOneWidget);
    final state = tester.state<Norie2DState>(find.byType(Norie2D));
    expect(state.actionSeconds, greaterThan(0));

    controller.think();
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.takeException(), isNull);
    controller.dispose();
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('reduced motion does not tick', (tester) async {
    final controller = NorieMascotController()..celebrate();
    await tester.pumpWidget(MaterialApp(
        home: NorieMascotView(controller: controller, reduceMotion: true)));
    await tester.pump(const Duration(milliseconds: 500));
    final state = tester.state<Norie2DState>(find.byType(Norie2D));
    expect(state.actionSeconds, 0, reason: 'no ticker runs');
    expect(state.pose.dy, 0);
    expect(find.byKey(const ValueKey('norie-2d-celebrate')), findsOneWidget);
    controller.dispose();
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets(
      'Norie settles and stops after a while, then wakes for a new action',
      (tester) async {
    Widget app(Norie2DAction a) =>
        MaterialApp(home: Norie2D(action: a, liveSeconds: 2));
    await tester.pumpWidget(app(Norie2DAction.wave));
    await tester.pumpAndSettle();
    final state = tester.state<Norie2DState>(find.byType(Norie2D));
    expect(state.pose.dy, 0, reason: 'rests on the still pose');
    expect(tester.binding.hasScheduledFrame, isFalse);
    await tester.pumpWidget(app(Norie2DAction.oops));
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.state<Norie2DState>(find.byType(Norie2D)).pose.eyes,
        Norie2DEyes.oops);
    await tester.pumpAndSettle();
  });
}
