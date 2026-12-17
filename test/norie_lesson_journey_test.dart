import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:norie_learning/core/progression/norie_lesson_journey.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final journey = NorieLessonJourney.instance;
  // A reading-lesson ID from the retired curriculum: still stored and synced.
  const topicId = 'science.g2.retired-sample';
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await journey.reset();
  });
  test('last lesson and reading offset survive reload and export', () async {
    journey.openTopic(topicId);
    journey.recordOffset(topicId, 456);
    await journey.flush();
    final state = journey.exportState();
    await journey.load();
    expect(journey.lastTopicId, topicId);
    expect(journey.offsetFor(topicId), 456);
    expect(journey.exportState(), state);
  });
  test('retired reading bookmarks stay portable in backups', () async {
    await journey.replaceState({
      'last_topic_id': 'removed.lesson',
      'reading_offsets': {'removed.lesson': 72},
    });
    expect(journey.exportState()['last_topic_id'], 'removed.lesson');
    expect(journey.scienceLesson, isNull);
  });
  test('invalid replacement leaves existing state intact', () async {
    journey.openTopic(topicId);
    final before = journey.exportState();
    await expectLater(
        journey.replaceState({
          'last_topic_id': topicId,
          'reading_offsets': {topicId: -1},
        }),
        throwsFormatException);
    expect(journey.exportState(), before);
    await journey.flush();
  });
  test('non-finite offsets and malformed IDs are rejected', () {
    for (final offset in [double.nan, double.infinity, '300', null]) {
      expect(
          () => NorieLessonJourney.validateState({
                'last_topic_id': topicId,
                'reading_offsets': {topicId: offset},
              }),
          throwsFormatException);
    }
    expect(
        () => NorieLessonJourney.validateState({
              'last_topic_id': 12,
              'reading_offsets': {},
            }),
        throwsFormatException);
  });
  test('reset clears saved offsets and pending writes', () async {
    journey.openTopic(topicId);
    journey.recordOffset(topicId, 800);
    await journey.reset();
    await journey.load();
    expect(journey.lastTopicId, isNull);
    expect(journey.offsetFor(topicId), 0);
  });
  test('guarded replacement does not apply after account ownership changes',
      () async {
    var current = false;
    journey.openTopic(topicId);
    await journey.flush();
    final before = journey.exportState();
    await journey.replaceState(
      {
        'last_topic_id': 'science.g2.other',
        'reading_offsets': {'science.g2.other': 12.0},
      },
      stillCurrent: () => current,
    );
    expect(journey.exportState(), before);
  });

  test(
      'grade map offsets roundtrip, legacy import clears them, and reset isolates learners',
      () async {
    await journey.saveMapOffset('science.g6', 321);
    await journey.saveMapOffset('science.g7', 654);
    await journey.load();
    expect(journey.mapOffsetFor('science.g6'), 321);
    final state = journey.exportState();
    await journey.reset();
    expect(journey.mapOffsetFor('science.g6'), isNull);
    await journey.replaceState(state);
    expect(journey.mapOffsetFor('science.g7'), 654);
    await journey.replaceState({'last_topic_id': null, 'reading_offsets': {}});
    expect(journey.mapOffsetFor('science.g7'), isNull);
  });

  test('concurrent saves and reset cannot resurrect old bookmarks', () async {
    final save = journey.saveMapOffset('science.g6', 321);
    final reset = journey.reset();
    await Future.wait([save, reset]);
    await journey.load();
    expect(journey.mapOffsetFor('science.g6'), isNull);
  });

  test('guard cancellation during preparation cannot partially apply state',
      () async {
    journey.openTopic(topicId);
    var current = true;
    var committed = false;
    final operation = journey.replaceState(NorieLessonJourney.emptyState,
        stillCurrent: () => current, onApply: () => committed = true);
    current = false;
    expect(await operation, isFalse);
    expect(committed, isFalse);
    expect(journey.lastTopicId, topicId);
  });

  test('malformed map offsets and unknown journey fields are rejected', () {
    for (final offset in [-1, double.infinity, '20']) {
      expect(
          () => NorieLessonJourney.validateState({
                ...NorieLessonJourney.emptyState,
                'map_offsets': {'science.g6': offset},
              }),
          throwsFormatException);
    }
    expect(
        () => NorieLessonJourney.validateState({
              ...NorieLessonJourney.emptyState,
              'access_token': 'secret',
            }),
        throwsFormatException);
  });
}
