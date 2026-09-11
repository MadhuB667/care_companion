import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../data/assessment_questions.dart';
import '../../models/assessment_question.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/buttons/primary_gradient_button.dart';
import '../settings/settings_screen.dart';

class RiskQuestionScreen extends StatefulWidget {
  const RiskQuestionScreen({super.key});

  @override
  State<RiskQuestionScreen> createState() => _RiskQuestionScreenState();
}

class _RiskQuestionScreenState extends State<RiskQuestionScreen> {
  int _currentQuestionId = 1;

  /// Stores single-choice answers.
  final Map<int, String> _answers = {};

  /// Stores multi-select answers.
  final Map<int, List<String>> _multipleAnswers = {};

  AssessmentQuestion get _currentQuestion {
    return assessmentQuestions.firstWhere(
      (question) => question.id == _currentQuestionId,
    );
  }

  int get _currentQuestionPosition {
    return assessmentQuestions.indexWhere(
          (question) => question.id == _currentQuestionId,
        ) +
        1;
  }

  double get _progress {
    return _currentQuestionPosition / assessmentQuestions.length;
  }

  bool get _isMultipleChoice {
    return _currentQuestion.allowMultiple;
  }

  bool get _hasAnswer {
    if (_isMultipleChoice) {
      return (_multipleAnswers[_currentQuestion.id] ?? []).isNotEmpty;
    }

    return _answers[_currentQuestion.id] != null;
  }

  String? get _selectedAnswer {
    return _answers[_currentQuestion.id];
  }

  List<String> get _selectedMultipleAnswers {
    return _multipleAnswers[_currentQuestion.id] ?? [];
  }

  // ------------------------------------------------------------
  // SELECT SINGLE ANSWER
  // ------------------------------------------------------------

  void _selectAnswer(String answer) {
    setState(() {
      _answers[_currentQuestion.id] = answer;
    });
  }

  // ------------------------------------------------------------
  // SELECT MULTIPLE ANSWERS
  // ------------------------------------------------------------

  void _toggleMultipleAnswer(String answer) {
    setState(() {
      final selected = List<String>.from(
        _multipleAnswers[_currentQuestion.id] ?? [],
      );

      if (selected.contains(answer)) {
        selected.remove(answer);
      } else {
        selected.add(answer);
      }

      _multipleAnswers[_currentQuestion.id] = selected;
    });
  }

  // ------------------------------------------------------------
  // NEXT QUESTION
  // ------------------------------------------------------------

  void _nextQuestion() {
    if (!_hasAnswer) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please select an answer before continuing.',
          ),
        ),
      );
      return;
    }

    final question = _currentQuestion;

    int? nextQuestionId;

    if (question.allowMultiple) {
      // Multi-select questions always continue sequentially.
      nextQuestionId = _getSequentialNextQuestionId();
    } else {
      final answer = _answers[question.id];

      if (answer != null) {
        nextQuestionId = question.nextQuestionByAnswer[answer];
      }

      // If no branching rule exists, continue normally.
      nextQuestionId ??= _getSequentialNextQuestionId();
    }

    // -1 means questionnaire is complete.
    if (nextQuestionId == -1 || nextQuestionId == null) {
      _showCompletionSummary();
      return;
    }

    setState(() {
      _currentQuestionId = nextQuestionId!;
    });
  }

  // ------------------------------------------------------------
  // FIND NEXT QUESTION SEQUENTIALLY
  // ------------------------------------------------------------

  int? _getSequentialNextQuestionId() {
    final currentIndex = assessmentQuestions.indexWhere(
      (question) => question.id == _currentQuestionId,
    );

    if (currentIndex == -1) {
      return null;
    }

    if (currentIndex >= assessmentQuestions.length - 1) {
      return -1;
    }

    return assessmentQuestions[currentIndex + 1].id;
  }

  // ------------------------------------------------------------
  // PREVIOUS QUESTION
  // ------------------------------------------------------------

  void _previousQuestion() {
    if (_currentQuestionId == 1) {
      Navigator.pop(context);
      return;
    }

    final previousQuestionId = _findPreviousQuestionId();

    if (previousQuestionId == null) {
      Navigator.pop(context);
      return;
    }

    setState(() {
      _currentQuestionId = previousQuestionId;
    });
  }

  // ------------------------------------------------------------
  // FIND PREVIOUS QUESTION
  // ------------------------------------------------------------

  int? _findPreviousQuestionId() {
    final currentIndex = assessmentQuestions.indexWhere(
      (question) => question.id == _currentQuestionId,
    );

    if (currentIndex <= 0) {
      return null;
    }

    /*
     * Because the questionnaire branches forward,
     * we walk backwards and find the most recent question
     * that could have led to the current question.
     */

    for (int index = currentIndex - 1; index >= 0; index--) {
      final candidate = assessmentQuestions[index];

      if (candidate.nextQuestionByAnswer.isEmpty) {
        return candidate.id;
      }

      if (candidate.allowMultiple) {
        return candidate.id;
      }

      final possibleNextQuestions =
          candidate.nextQuestionByAnswer.values.toSet();

      if (possibleNextQuestions.contains(_currentQuestionId)) {
        return candidate.id;
      }
    }

    return assessmentQuestions[currentIndex - 1].id;
  }

  // ------------------------------------------------------------
  // COMPLETION
  // ------------------------------------------------------------

  void _showCompletionSummary() {
    final hasSymptoms =
        _answers[2] == 'Yes';

    final symptomsChecked =
        _answers[4] == 'Yes';

    final hasPreviousCondition =
        _answers[5] == 'Yes';

    final hasFamilyHistory =
        _answers[7] == 'Yes';

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            'Assessment Complete',
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Thank you for completing the questionnaire.',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 16),

                if (hasSymptoms)
                  _SummaryMessage(
                    icon: Icons.warning_amber_rounded,
                    title: 'Symptoms reported',
                    message: symptomsChecked
                        ? 'You indicated that your symptoms have been checked by a healthcare professional.'
                        : 'You indicated that you have symptoms that have not yet been checked. Please consider speaking with a healthcare professional, especially if the change is new or persistent.',
                  ),

                if (hasPreviousCondition)
                  _SummaryMessage(
                    icon: Icons.medical_information_outlined,
                    title: 'Previous breast condition',
                    message:
                        'You indicated a previous breast condition. Discuss your personal history with your healthcare professional when appropriate.',
                  ),

                if (hasFamilyHistory)
                  _SummaryMessage(
                    icon: Icons.family_restroom_outlined,
                    title: 'Family history',
                    message:
                        'You indicated a family history of breast or ovarian cancer. Consider discussing this history with a healthcare professional.',
                  ),

                const SizedBox(height: 8),

                const Text(
                  'This questionnaire is educational and does not diagnose breast cancer or calculate a medical risk score.',
                  style: TextStyle(
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text('Done'),
            ),
          ],
        );
      },
    );
  }

  // ------------------------------------------------------------
  // BUILD
  // ------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final question = _currentQuestion;

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: CustomAppBar(
        title: 'Risk Assessment',
        showBackButton: true,
        showProfile: true,
        onProfilePressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const SettingsScreen(),
            ),
          );
        },
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ------------------------------------------------
              // PROGRESS
              // ------------------------------------------------

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Question $_currentQuestionPosition of '
                    '${assessmentQuestions.length}',
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  Text(
                    '${(_progress * 100).round()}% Complete',
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppSpacing.sm),

              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: LinearProgressIndicator(
                  value: _progress,
                  minHeight: 8,
                  backgroundColor:
                      AppColors.primary.withValues(alpha: 0.12),
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.primary,
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              // ------------------------------------------------
              // QUESTION
              // ------------------------------------------------

              Text(
                question.question,
                style: AppTextStyles.pageTitle,
              ),

              if (question.allowMultiple) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Select all that apply',
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],

              const SizedBox(height: AppSpacing.xl),

              // ------------------------------------------------
              // ANSWER OPTIONS
              // ------------------------------------------------

              ...question.options.map(
                (option) {
                  final isSelected = question.allowMultiple
                      ? _selectedMultipleAnswers.contains(option)
                      : _selectedAnswer == option;

                  return _AnswerOption(
                    text: option,
                    isSelected: isSelected,
                    allowMultiple: question.allowMultiple,
                    onTap: () {
                      if (question.allowMultiple) {
                        _toggleMultipleAnswer(option);
                      } else {
                        _selectAnswer(option);
                      }
                    },
                  );
                },
              ),

              const SizedBox(height: AppSpacing.xl),

              // ------------------------------------------------
              // PRIVACY MESSAGE
              // ------------------------------------------------

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.border,
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.lock_outline,
                      size: 20,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        'Your responses are private and are used only '
                        'to provide educational breast health guidance.',
                        style: AppTextStyles.body.copyWith(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              // ------------------------------------------------
              // NEXT BUTTON
              // ------------------------------------------------

              PrimaryGradientButton(
                text: 'Next Question',
                onPressed: _nextQuestion,
              ),

              const SizedBox(height: AppSpacing.md),

              // ------------------------------------------------
              // BACK BUTTON
              // ------------------------------------------------

              if (_currentQuestionId != 1)
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: _previousQuestion,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(
                        double.infinity,
                        52,
                      ),
                      side: const BorderSide(
                        color: AppColors.border,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(
                      'Previous Question',
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

              const SizedBox(height: AppSpacing.xl),

              // ------------------------------------------------
              // DISCLAIMER
              // ------------------------------------------------

              Center(
                child: Text(
                  'This questionnaire does not provide a medical diagnosis.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: 11,
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }
}


// ============================================================
// ANSWER OPTION
// ============================================================

class _AnswerOption extends StatelessWidget {
  final String text;
  final bool isSelected;
  final bool allowMultiple;
  final VoidCallback onTap;

  const _AnswerOption({
    required this.text,
    required this.isSelected,
    required this.allowMultiple,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: AppSpacing.md,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.md,
            ),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primary.withValues(alpha: 0.08)
                  : AppColors.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: isSelected
                    ? AppColors.primary
                    : AppColors.border,
                width: isSelected ? 1.5 : 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    text,
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.normal,
                    ),
                  ),
                ),

                const SizedBox(width: AppSpacing.md),

                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    shape: allowMultiple
                        ? BoxShape.rectangle
                        : BoxShape.circle,
                    borderRadius: allowMultiple
                        ? BorderRadius.circular(6)
                        : null,
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.border,
                      width: 1.5,
                    ),
                  ),
                  child: isSelected
                      ? Icon(
                          allowMultiple
                              ? Icons.check
                              : Icons.circle,
                          size: allowMultiple ? 16 : 10,
                          color: AppColors.primary,
                        )
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


// ============================================================
// SUMMARY MESSAGE
// ============================================================

class _SummaryMessage extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;

  const _SummaryMessage({
    required this.icon,
    required this.title,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.border,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              icon,
              color: AppColors.primary,
              size: 22,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    message,
                    style: const TextStyle(
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}