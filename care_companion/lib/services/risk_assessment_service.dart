//import '../data/assessment_questions.dart';

enum RiskLevel {
  low,
  moderate,
  high,
}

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
  /// Generates an educational summary from questionnaire responses.
  ///
  /// This does NOT calculate or claim to calculate medical breast
  /// cancer risk. The previous weighted scoring system has been removed.
  RiskAssessmentResult calculateRisk(
    Map<int, String> answers, {
    Map<int, List<String>> multipleAnswers = const {},
  }) {
    final bool hasSymptoms = answers[2] == 'Yes';
    final bool symptomsChecked = answers[4] == 'Yes';
    final bool hasPreviousCondition = answers[5] == 'Yes';
    final bool hasFamilyHistory = answers[7] == 'Yes';

    final List<String> recommendations = [];

    String summary;

    if (hasSymptoms && !symptomsChecked) {
      summary =
          'You reported breast changes or symptoms that have not yet been checked by a healthcare professional. New or persistent breast changes should be evaluated by a healthcare professional.';
      
      recommendations.add(
        'Arrange an appointment with a healthcare professional to discuss your symptoms.',
      );
      recommendations.add(
        'Seek medical advice promptly if a new or persistent breast change concerns you.',
      );
    } else if (hasSymptoms) {
      summary =
          'You reported breast changes or symptoms and indicated that they have been checked by a healthcare professional. Continue following the advice and follow-up recommended by your healthcare team.';

      recommendations.add(
        'Continue any follow-up recommended by your healthcare professional.',
      );
      recommendations.add(
        'Keep track of any new or persistent changes and report them when appropriate.',
      );
    } else {
      summary =
          'Your questionnaire did not identify any current breast symptoms. Continue being aware of changes in your breast health and discuss appropriate screening with a healthcare professional.';

      recommendations.add(
        'Stay aware of any new or persistent breast changes.',
      );
      recommendations.add(
        'Discuss appropriate breast screening with your healthcare professional.',
      );
    }

    if (hasPreviousCondition) {
      recommendations.add(
        'Tell your healthcare professional about your previous breast condition during relevant appointments.',
      );
    }

    if (hasFamilyHistory) {
      recommendations.add(
        'Discuss your family history of breast or ovarian cancer with a healthcare professional.',
      );
    }

    recommendations.add(
      'Use this questionnaire as an educational tool, not as a diagnosis.',
    );

    return RiskAssessmentResult(
      // The old numerical scoring system has intentionally been removed.
      score: 0,
      maxScore: 0,
      riskLevel: RiskLevel.low,
      summary: summary,
      recommendations: recommendations,
    );
  }

  String riskLevelLabel(RiskLevel level) {
    switch (level) {
      case RiskLevel.low:
        return 'Educational Guidance';
      case RiskLevel.moderate:
        return 'Educational Guidance';
      case RiskLevel.high:
        return 'Educational Guidance';
    }
  }
}