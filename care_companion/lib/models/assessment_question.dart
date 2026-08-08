class AssessmentQuestion {
  final int id;
  final String question;
  final List<String> options;
  final int weight;

  /// Determines which question should appear next based on
  /// the selected answer.
  ///
  /// Example:
  /// {
  ///   "Yes": 2,
  ///   "No": 3,
  /// }
  ///
  /// If an answer isn't present in this map, the questionnaire
  /// follows the normal sequential order.
  final Map<String, int> nextQuestionByAnswer;

  const AssessmentQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.weight,
    this.nextQuestionByAnswer = const {},
  });
}