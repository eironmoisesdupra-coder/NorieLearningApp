import 'science_lesson.dart';

class ScienceExtension {
  const ScienceExtension(
      this.skill, this.title, this.reasoning, this.evidence, this.problems,
      {this.prerequisite, this.investigation});

  final ({String question, List<String> steps, String caution})? investigation;

  final String skill, title, reasoning;
  final List<(String, String)> evidence;
  final List<ExamProblem> problems;
  final String? prerequisite;
}

class ExamProblem {
  const ExamProblem(this.prompt, this.answer, this.alternative, this.other,
      this.explanation, this.correction,
      {this.feedback});

  final (String, String)? feedback;

  final String prompt, answer, alternative, other, explanation, correction;

  ChoiceItem get item => ChoiceItem(prompt, [answer, alternative, other],
      '$explanation\n\nWatch out: $correction',
      corrections: {
        if (feedback case final pair?) ...{1: pair.$1, 2: pair.$2},
      });
}
