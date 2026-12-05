import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:norie_learning/core/progression/norie_progression.dart';
import 'package:norie_learning/core/widgets/norie_fun.dart';
import 'package:norie_learning/features/profile/data/norie_profile_appearance_store.dart';
import 'package:norie_learning/features/profile/data/norie_profile_photo_store.dart';
import 'package:norie_learning/features/profile/domain/norie_cosmetics.dart';
import 'package:norie_learning/features/profile/domain/norie_profile_appearance.dart';
import 'package:norie_learning/features/profile/presentation/norie_appearance_studio.dart';

void main() {
  late NorieProfileAppearanceStore store;
  final progression = NorieProgression.instance;

  Future<void> setUpWorld(WidgetTester tester, {int xpLevel = 1}) =>
      tester.runAsync(() async {
        SharedPreferences.setMockInitialValues({});
        progression.resetAsyncQueuesForTesting();
        await progression.load();
        await progression.resetForNewAccount();
        if (xpLevel > 1) {
          progression.addXp(NorieLevelSystem.totalXpRequiredForLevel(xpLevel));
        }
        store = NorieProfileAppearanceStore();
        await store.load();
      });

  Future<void> open(WidgetTester tester, {int level = 1}) async {
    await tester.pumpWidget(MaterialApp(
        builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(
                disableAnimations: true,
                textScaler: const TextScaler.linear(1.6)),
            child: child!),
        home: Builder(
            builder: (context) => Scaffold(
                body: TextButton(
                    onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                            builder: (_) => NorieAppearanceStudio(
                                store: store, level: level))),
                    child: const Text('Open studio'))))));
    await tester.tap(find.text('Open studio'));
    await tester.pumpAndSettle();
  }

  Finder tile(String title) => find.widgetWithText(NorieChunkyCard, title);

  Future<void> tapTile(WidgetTester tester, String title) async {
    await tester.scrollUntilVisible(tile(title), 160,
        scrollable: find.byType(Scrollable).first);
    // Collection rows also scroll sideways; ensureVisible handles both.
    await tester.ensureVisible(tile(title));
    await tester.pumpAndSettle();
    await tester.tap(tile(title));
    await tester.pumpAndSettle();
  }

  testWidgets('320px large text: collection rows fit and Cancel discards',
      (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await setUpWorld(tester);
    await open(tester);
    for (final title in [
      'Profile picture',
      'Frames',
      'Backgrounds',
      'Nameplates',
      'Effects'
    ]) {
      await tester.scrollUntilVisible(find.text(title), 160,
          scrollable: find.byType(Scrollable).first);
      expect(tester.takeException(), isNull, reason: title);
    }
    await tester.drag(find.byType(Scrollable).first, const Offset(0, 4000));
    await tester.pumpAndSettle();
    await tapTile(tester, 'Study Norie');
    expect(store.value.avatarId, 'norie', reason: 'still a draft');
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(store.value.avatarId, 'norie');
    expect(tester.takeException(), isNull);
  });

  testWidgets('a free picture is equipped and saved', (tester) async {
    await setUpWorld(tester);
    await open(tester);
    await tapTile(tester, 'Study Norie');
    await tester.tap(find.text('Save look'));
    await tester.pumpAndSettle();
    expect(store.value.avatarId, 'norie-study');
  });

  testWidgets('a locked item explains its level and cannot be equipped',
      (tester) async {
    await setUpWorld(tester);
    await open(tester);
    await tapTile(tester, 'Comet');
    expect(find.text('Reach Level 5 first'), findsOneWidget);
    final button = tester.widget<FilledButton>(find.ancestor(
        of: find.text('Reach Level 5 first'),
        matching: find.byType(FilledButton)));
    expect(button.onPressed, isNull);
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save look'));
    await tester.pumpAndSettle();
    expect(store.value.avatarId, 'norie');
  });

  testWidgets('credits unlock an item once the level is reached',
      (tester) async {
    await setUpWorld(tester, xpLevel: 5);
    progression.addCredits(150, claimKey: 'test:credits');
    await open(tester, level: 5);
    await tapTile(tester, 'Comet');
    expect(find.text('Unlock for 100 credits'), findsOneWidget);
    await tester.tap(find.text('Unlock for 100 credits'));
    await tester.pumpAndSettle();
    expect(progression.credits, 50);
    expect(
        progression.ownedShopItems,
        contains(
            NorieCosmetics.find(NorieCosmeticKind.picture, 'comet')!.unlockId));
    await tester.tap(find.text('Save look'));
    await tester.pumpAndSettle();
    expect(store.value.avatarId, 'comet');
  });

  testWidgets('not enough credits keeps the item locked', (tester) async {
    await setUpWorld(tester, xpLevel: 5);
    await open(tester, level: 5);
    await tapTile(tester, 'Comet');
    expect(find.text('Need 100 more credits'), findsOneWidget);
    expect(progression.credits, 0);
  });

  test('saving checks ownership but keeps the learner\'s current look',
      () async {
    SharedPreferences.setMockInitialValues({});
    final s = NorieProfileAppearanceStore();
    await s.load();
    const comet = NorieProfileAppearance(avatarId: 'comet');
    expect(
        await s.save(comet,
            expectedRevision: s.revision, level: 5, unlocked: const {}),
        isFalse);
    expect(
        await s.save(comet,
            expectedRevision: s.revision,
            level: 5,
            unlocked: const {'cosmetic:picture:comet'}),
        isTrue);
    // Already wearing it: still allowed without a fresh unlock record.
    expect(
        await s.save(comet.copyWith(frameId: 'explorer'),
            expectedRevision: s.revision, level: 5, unlocked: const {}),
        isTrue);
    s.dispose();
  });

  test('prices and levels rise with rarity', () {
    for (final kind in NorieCosmeticKind.values) {
      final items = NorieCosmetics.of(kind);
      expect(items.first.free, isTrue, reason: '$kind has a free starter');
      for (final item in items) {
        expect(item.level, inInclusiveRange(1, 50));
        if (!item.free) {
          final range = switch (item.rarity) {
            NorieRarity.common => (1, 50),
            NorieRarity.rare => (100, 200),
            NorieRarity.epic => (300, 500),
            NorieRarity.legendary => (600, 1000),
            NorieRarity.mythic => (1200, 1500),
          };
          expect(item.price, inInclusiveRange(range.$1, range.$2),
              reason: item.id);
        }
      }
    }
    expect(NorieAppearanceCatalog.avatars.keys,
        containsAll(['norie', 'comet', 'leaf', 'orbit', 'prism']),
        reason: 'old saved pictures still load');
  });

  testWidgets('a chosen photo becomes a small square kept per learner',
      (tester) async {
    final png = (await tester.runAsync(() async {
      final recorder = ui.PictureRecorder();
      ui.Canvas(recorder).drawRect(const Rect.fromLTWH(0, 0, 600, 400),
          Paint()..color = const Color(0xFF22D3EE));
      final image = await recorder.endRecording().toImage(600, 400);
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      return data!.buffer.asUint8List();
    }))!;
    final square =
        (await tester.runAsync(() => NorieProfilePhotoStore.squarePng(png)))!;
    final decoded = (await tester.runAsync(() async {
      final codec = await ui.instantiateImageCodec(square);
      return (await codec.getNextFrame()).image;
    }))!;
    expect(decoded.width, NorieProfilePhotoStore.side);
    expect(decoded.height, NorieProfilePhotoStore.side);
    expect(() => NorieProfilePhotoStore.squarePng(Uint8List(0)),
        throwsFormatException);
    await tester.runAsync(() async {
      SharedPreferences.setMockInitialValues({});
      final photos = NorieProfilePhotoStore.instance..resetForTesting();
      await photos.save('learner-a', png);
      expect(photos.photoFor('learner-a'), isNotNull);
      expect(photos.photoFor('learner-b'), isNull);
      await photos.clear();
      expect(photos.photoFor('learner-a'), isNull);
    });
  });

  testWidgets('Norie pictures are drawn by the 2D Norie, not PNG art',
      (tester) async {
    for (final id in ['norie', 'norie-study', 'norie-cheer']) {
      await tester.pumpWidget(MaterialApp(
          home: Center(
              child: SizedBox.square(
                  dimension: 96,
                  child: NoriePictureArt(avatarId: id, color: Colors.cyan)))));
      expect(find.byKey(ValueKey('norie-2d-portrait-$id')), findsOneWidget,
          reason: id);
      expect(find.byType(Image), findsNothing, reason: id);
    }
  });
}
