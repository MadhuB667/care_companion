class AssessmentQuestion {
  final int id;
  final String question;
  final List<String> options;

  /// Whether the user can select more than one option.
  final bool allowMultiple;

  /// Determines the next question based on the selected answer.
  ///
  /// For example:
  /// {
  ///   "Yes": 3,
  ///   "No": 5,
  /// }
  ///
  /// If an answer isn't present, the questionnaire continues
  /// to the next question in the list.
  final Map<String, int> nextQuestionByAnswer;

  const AssessmentQuestion({
    required this.id,
    required this.question,
    required this.options,
    this.allowMultiple = false,
    this.nextQuestionByAnswer = const {},
  });
}