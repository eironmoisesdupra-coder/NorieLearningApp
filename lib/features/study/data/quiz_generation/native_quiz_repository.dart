import 'package:uuid/uuid.dart';

import '../../domain/norie_study_models.dart';
import '../../domain/offline_science.dart';
import '../../domain/quiz_generation/quiz_generation.dart';
import '../norie_study_offline_store.dart';
import 'native_quiz_provider.dart';

class NativeQuizRepository {
  NativeQuizRepository({required this.store, required this.stillCurrent});
  final NorieStudyOfflineStore store;
  final bool Function() stillCurrent;
  void _checkOwner() {
    if (!stillCurrent()) {
      throw StateError('Account changed. Reopen the generator to continue.');
    }
  }

  Future<NorieStudySet> science(
      {required bool flashcards, String? topic}) async {
    _checkOwner();
    final lesson = topic == null ? null : findScienceLesson(topic);
    if (topic != null && lesson == null) {
      throw const QuizGenerationFailure(QuizFailureCode.unsupported);
    }
    final mode = flashcards
        ? NorieStudyGenerationMode.flashcards
        : NorieStudyGenerationMode.multipleChoice;
    const engine = 'offline-science-v1';
    final scope = lesson?.id ?? 'all';
    // Reopening must not replace a paused quiz or grant a new completion reward.
    final id = const Uuid()
        .v5(Namespace.url.value, '$engine:$scope:${mode.wireValue}');
    final existing = await store.getSet(id);
    _checkOwner();
    if (existing != null) return existing;
    final now = DateTime.now().toUtc();
    final seed = now.millisecondsSinceEpoch ~/ Duration.millisecondsPerDay;
    final questions =
        scienceQuestions(flashcards: flashcards, seed: seed, topic: lesson?.id);
    final set = NorieStudySet(
      id: id,
      title:
          '${lesson?.title ?? 'Science mix'} · ${flashcards ? 'Flashcards' : 'Quiz'}',
      sourceType: 'native',
      sourceName: 'Norie Science',
      mode: mode,
      requestedCount: questions.length,
      status: 'ready',
      createdAt: now,
      questions: questions,
      topicTag: lesson?.id ?? 'science',
      ownerId: store.userId,
      generationMetadata: {'engine': engine, 'seed': seed},
    );
    return _saveAndReopen(set);
  }

  Future<NorieStudySet> create(QuizGenerationRequest request,
      {String title = '', QuizGenerationCancellation? cancellation}) async {
    _checkOwner();
    if (request.mode == QuizGenerationMode.aiOnly) {
      throw const QuizGenerationFailure(QuizFailureCode.unsupported);
    }
    final result = await NativeQuizProvider()
        .generate(request, cancellation: cancellation);
    _checkOwner();
    final existing = await store.getSet(result.persistenceId);
    _checkOwner();
    if (existing != null) return existing;
    final set = NorieStudySet(
        id: result.persistenceId,
        title: title.trim().isEmpty
            ? NativeQuizProvider.topics[request.topic]!.$2
            : title.trim(),
        sourceType: 'native',
        sourceName: 'Norie Native · ${result.contentVersion}',
        mode: request.questionType,
        requestedCount: request.questionCount,
        status: 'ready',
        createdAt: result.generatedAt,
        questions: result.questions.map((q) => q.question).toList(),
        topicTag: request.topic,
        ownerId: store.userId,
        generationMetadata: result.provenance);
    cancellation?.check();
    return _saveAndReopen(set);
  }

  Future<NorieStudySet> _saveAndReopen(NorieStudySet set) async {
    await store.saveSet(set);
    _checkOwner();
    final saved = await store.getSet(set.id);
    _checkOwner();
    if (saved == null) throw StateError('Could not reopen the saved quiz.');
    return saved;
  }
}
