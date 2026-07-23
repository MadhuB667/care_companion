class AssessmentQuestion {
  final int id;
  final String question;
  final List<String> options;
  final int weight;

  const AssessmentQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.weight,
  });
}