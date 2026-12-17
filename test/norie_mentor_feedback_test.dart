import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:norie_learning/core/mascot/norie_mentor_feedback.dart';
import 'package:norie_learning/core/progression/norie_lesson_journey.dart';
import 'package:norie_learning/core/progression/norie_progression.dart';
import 'package:norie_learning/features/science/data/chemistry1_measurement.dart';
import 'package:norie_learning/features/science/data/chemistry_catalog.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final progression = NorieProgression.instance;
  final journey = NorieLessonJourney.instance;
  const lessons = Chemistry1Measurement.lessons;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    progression.resetAsyncQueuesForTesting();
    journey.resetAsyncQueuesForTesting();
    await progression.resetForNewAccount();
    await journey.reset();
  });

  void complete(String id) => progression.recordLessonCompletion(
      quizScore: 8,
      challengeScore: 5,
      category: 'Chemistry',
      topic: 'x',
      topicId: id,
      quizAttempts: 8,
      challengeAttempts: 5);

  test('a new learner is invited to the first lesson', () {
    final message = NorieMentorFeedback.current();
    expect(message.kind, 'start');
    expect(message.title, 'Start a small discovery');
    expect(message.place?.lesson.id, lessons.first.id);
  });

  test('an unfinished lesson is resumed where the learner stopped', () {
    journey.openScienceLesson(lessons[1].id, step: 4, steps: 20);
    final message = NorieMentorFeedback.current();
    expect(message.kind, 'resume');
    expect(message.place?.lesson.id, lessons[1].id);
    expect(message.resume?.step, 4);
  });

  test('after finishing lessons the next one is suggested', () {
    complete(lessons[0].id);
    complete(lessons[1].id);
    final message = NorieMentorFeedback.current();
    expect(message.kind, 'next');
    expect(message.place?.lesson.id, lessons[2].id);
    expect(message.body, contains('2 lessons'));
  });

  test('a weak unit comes first and points at a lesson in it', () {
    complete(lessons[0].id);
    for (var i = 0; i < 4; i++) {
      progression.recordTopicAnswer(
          category: 'Chemistry',
          topic: Chemistry1Measurement.unitTitle,
          correct: i == 0);
    }
    final message = NorieMentorFeedback.current();
    expect(message.kind, 'priority');
    expect(message.place?.unit.title, Chemistry1Measurement.unitTitle);
    // The first lesson is done, so the review target is the next unfinished.
    expect(message.place?.lesson.id, lessons[1].id);
    expect(message.body, contains('25%'));
  });

  test('weak topics from the retired curriculum are ignored', () {
    for (var i = 0; i < 4; i++) {
      progression.recordTopicAnswer(
          category: 'Science', topic: 'Living and Non-living', correct: false);
    }
    expect(NorieMentorFeedback.current().kind, 'start');
  });

  test('finishing every lesson celebrates without a dead button', () {
    for (final lesson in ChemistryCatalog.allLessons) {
      complete(lesson.id);
    }
    final message = NorieMentorFeedback.current();
    expect(message.kind, 'strength');
    expect(message.place, isNull);
  });
}
