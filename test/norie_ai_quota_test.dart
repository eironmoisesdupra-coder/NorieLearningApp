import 'package:flutter_test/flutter_test.dart';
import 'package:norie_learning/features/study/domain/norie_study_models.dart';

void main() {
  test('AI quota parses server payload and exposes availability', () {
    final quota = NorieAiQuota.fromMap({
      'plan': 'free',
      'usage_date': '2026-09-28',
      'generation_used': 2,
      'generation_limit': 3,
      'generation_remaining': 1,
      'qa_used': 4,
      'qa_limit': 15,
      'qa_remaining': 11,
    });

    expect(quota.plan, 'free');
    expect(quota.generationRemaining, 1);
    expect(quota.canGenerate, isTrue);
    expect(quota.qaRemaining, 11);
    expect(quota.canAskNorie, isTrue);
  });

  test('AI quota reports exhausted generation allowance', () {
    final quota = NorieAiQuota.fromMap({
      'generation_used': 3,
      'generation_limit': 3,
      'generation_remaining': 0,
      'qa_used': 15,
      'qa_limit': 15,
      'qa_remaining': 0,
    });

    expect(quota.canGenerate, isFalse);
    expect(quota.canAskNorie, isFalse);
  });

  test('free plan reads a weekly allowance from the server', () {
    final quota = NorieAiQuota.fromMap({
      'plan': 'free',
      'generation_period': 'week',
      'generation_resets_on': '2026-12-07',
      'generation_used': 1,
      'generation_limit': 3,
      'generation_remaining': 2,
      'qa_limit': 15,
      'qa_remaining': 15,
      'file_sources_available': false,
      'image_sources_available': false,
    });

    expect(quota.isWeekly, isTrue);
    expect(quota.generationResetsOn, DateTime(2026, 12, 7));
    expect(quota.canGenerate, isTrue);
    expect(quota.generationSummary,
        '2 of 3 free AI study sets left this week. Resets Monday.');
    expect(quota.fileSourcesAvailable, isFalse);
    expect(quota.imageSourcesAvailable, isFalse);
  });

  test('used-up weekly allowance points learners to Monday and free quizzes',
      () {
    final quota = NorieAiQuota.fromMap({
      'generation_period': 'week',
      'generation_used': 3,
      'generation_limit': 3,
      'generation_remaining': 0,
    });

    expect(quota.canGenerate, isFalse);
    expect(quota.generationSummary, contains('this week'));
    expect(quota.generationSummary, contains('Monday'));
    expect(quota.generationSummary, contains('Built-in quizzes stay free'));
  });

  test('older servers without new fields keep daily wording and all sources',
      () {
    final quota = NorieAiQuota.fromMap({
      'generation_used': 0,
      'generation_limit': 3,
      'generation_remaining': 3,
    });

    expect(quota.isWeekly, isFalse);
    expect(quota.generationSummary, '3 of 3 AI study sets left today.');
    expect(quota.fileSourcesAvailable, isTrue);
    expect(quota.imageSourcesAvailable, isTrue);
  });
}
