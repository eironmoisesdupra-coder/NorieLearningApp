import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';
import 'package:norie_learning/core/progression/norie_progression.dart';
import 'package:norie_learning/core/sync/norie_economy_store.dart';

class FailableStore extends InMemorySharedPreferencesStore {
  FailableStore() : super.empty();
  bool failWrites = false;
  @override
  Future<bool> setValue(String type, String key, Object value) =>
      failWrites ? Future.value(false) : super.setValue(type, key, value);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('startup preserves offline account XP but expires guest XP on upgrade',
      () async {
    String? saved;
    final old = NorieEconomyStore(
        read: () async => null,
        write: (value) async {
          saved = value;
          return true;
        });
    await old.load({'total_xp': 95, 'credits': 12}, installedBuild: 1);
    await old.flush();
    final progress = NorieProgression.instance;
    for (final owned in [true, false]) {
      SharedPreferences.setMockInitialValues({
        if (owned) 'norie.cloudOwnerUserId': 'offline-learner',
        'norie.totalXp': 95,
        NorieEconomyStore.storageKey: saved!,
      });
      await progress.load();
      await progress.flushPendingSaves();
      expect(progress.totalXp, owned ? 95 : 0);
      expect(progress.credits, 12);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('norie.totalXp'), owned ? 95 : 0);
    }
  });

  test(
      'false preference writes do not claim success, and explicit retry persists the current award once',
      () async {
    SharedPreferences.setMockInitialValues({});
    final store = FailableStore();
    SharedPreferencesStorePlatform.instance = store;
    final progress = NorieProgression.instance;
    await progress.resetForNewAccount();
    store.failWrites = true;
    progress.addXp(50);
    await expectLater(progress.flushPendingSaves(), throwsStateError);
    expect(progress.totalXp, 50);
    expect((await store.getAll())['flutter.norie.totalXp'], 0);
    store.failWrites = false;
    await progress.flushPendingSaves(retry: true);
    await (await SharedPreferences.getInstance()).reload();
    await progress.load();
    expect(progress.totalXp, 50);
    expect((await store.getAll())['flutter.norie.totalXp'], 50);
  });
}
