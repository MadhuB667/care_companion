import '../data/assessment_questions.dart';

enum RiskLevel { low, moderate, high }

class RiskAssessmentResult {
  final int score;
  final int maxScore;
  final RiskLevel riskLevel;
  final String summary;
  final List<String> recommendations;

  const RiskAssessmentResult({
    required this.score,
    required this.maxScore,
    required this.riskLevel,
    required this.summary,
    required this.recommendations,
  });

  double get percentage => maxScore > 0 ? score / maxScore : 0;
}

class RiskAssessmentService {
  /// Calculate risk score from answers map {questionId: selectedOption}
  RiskAssessmentResult calculateRisk(Map<int, String> answers) {
    int score = 0;

    for (final question in assessmentQuestions) {
      final answer = answers[question.id];
      if (answer == 'Yes') {
        score += question.weight;
      }
    }

    final maxScore = assessmentQuestions.fold<int>(
      0,
      (sum, q) => sum + q.weight,
    );

    final RiskLevel level;
    final String summary;
    final List<String> recommendations;

    final double ratio = maxScore > 0 ? score / maxScore : 0;

    if (ratio < 0.33) {
      level = RiskLevel.low;
      summary =
          'Based on your responses, your current risk indicators appear to be in the lower range. Continue with regular screenings and healthy lifestyle practices.';
      recommendations = [
        'Schedule annual clinical breast exams',
        'Perform monthly self-examinations',
        'Maintain a healthy, balanced diet',
        'Stay physically active — aim for 30 min/day',
        'Limit alcohol consumption',
      ];
    } else if (ratio < 0.66) {
      level = RiskLevel.moderate;
      summary =
          'Your responses indicate some risk factors that warrant closer attention. We recommend consulting with a healthcare professional for a personalized screening plan.';
      recommendations = [
        'Consult your doctor about screening frequency',
        'Consider genetic counseling if family history exists',
        'Schedule a mammogram as advised by your doctor',
        'Monitor and manage hormonal factors',
        'Adopt stress management practices',
      ];
    } else {
      level = RiskLevel.high;
      summary =
          'Your responses indicate multiple risk factors. Please consult a healthcare professional promptly for a comprehensive evaluation and personalized care plan.';
      recommendations = [
        'Seek immediate consultation with an oncologist',
        'Discuss genetic testing options (BRCA1/BRCA2)',
        'Get a comprehensive mammogram / MRI',
        'Explore preventive medications with your doctor',
        'Connect with a breast cancer support group',
      ];
    }

    return RiskAssessmentResult(
      score: score,
      maxScore: maxScore,
      riskLevel: level,
      summary: summary,
      recommendations: recommendations,
    );
  }

  String riskLevelLabel(RiskLevel level) {
    switch (level) {
      case RiskLevel.low:
        return 'Lower Risk';
      case RiskLevel.moderate:
        return 'Moderate Risk';
      case RiskLevel.high:
        return 'Higher Risk';
    }
  }
}
