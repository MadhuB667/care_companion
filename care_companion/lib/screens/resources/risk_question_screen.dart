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
  int _currentQuestionIndex = 0;

  final Map<int, String> _answers = {};

  AssessmentQuestion get _currentQuestion =>
      assessmentQuestions[_currentQuestionIndex];

  bool get _isLastQuestion =>
      _currentQuestionIndex == assessmentQuestions.length - 1;

  String? get _selectedAnswer => _answers[_currentQuestion.id];

  double get _progress =>
      (_currentQuestionIndex + 1) / assessmentQuestions.length;

  void _selectAnswer(String answer) {
    setState(() {
      _answers[_currentQuestion.id] = answer;
    });
  }

  void _nextQuestion() {
    if (_selectedAnswer == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select an answer before continuing."),
        ),
      );
      return;
    }

    if (_isLastQuestion) {
      _showCompletionMessage();
      return;
    }

    setState(() {
      _currentQuestionIndex++;
    });
  }

  void _previousQuestion() {
    if (_currentQuestionIndex == 0) {
      Navigator.pop(context);
      return;
    }

    setState(() {
      _currentQuestionIndex--;
    });
  }

  void _showCompletionMessage() {
    int score = 0;

    for (final question in assessmentQuestions) {
      final answer = _answers[question.id];

      if (answer == "Yes") {
        score += question.weight;
      }
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Assessment Complete"),
          content: Text(
            "Your responses have been recorded.\n\n"
            "Current educational score: $score\n\n"
            "This score is for educational purposes only and does not "
            "provide a medical diagnosis.",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text("Done"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final question = _currentQuestion;

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: CustomAppBar(
        title: "Risk Assessment",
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
              // --------------------------------
              // PROGRESS
              // --------------------------------

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Step ${_currentQuestionIndex + 1} of "
                    "${assessmentQuestions.length}",
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  Text(
                    "${(_progress * 100).round()}% Complete",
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

              // --------------------------------
              // QUESTION
              // --------------------------------

              Text(
                question.question,
                style: AppTextStyles.pageTitle,
              ),

              const SizedBox(height: AppSpacing.xl),

              // --------------------------------
              // ANSWER OPTIONS
              // --------------------------------

              ...question.options.map(
                (option) => _AnswerOption(
                  text: option,
                  isSelected: _selectedAnswer == option,
                  onTap: () => _selectAnswer(option),
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              // --------------------------------
              // PRIVACY MESSAGE
              // --------------------------------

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
                    Icon(
                      Icons.lock_outline,
                      size: 20,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        "Your responses are private and are used "
                        "only to generate an educational risk summary.",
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

              // --------------------------------
              // NEXT BUTTON
              // --------------------------------

              PrimaryGradientButton(
                text: _isLastQuestion
                    ? "Complete Assessment"
                    : "Next Question",
                onPressed: _nextQuestion,
              ),

              const SizedBox(height: AppSpacing.md),

              // --------------------------------
              // BACK BUTTON
              // --------------------------------

              if (_currentQuestionIndex > 0)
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
                      "Previous Question",
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

              const SizedBox(height: AppSpacing.xl),

              // --------------------------------
              // DISCLAIMER
              // --------------------------------

              Center(
                child: Text(
                  "This assessment does not provide a medical diagnosis.",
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
  final VoidCallback onTap;

  const _AnswerOption({
    required this.text,
    required this.isSelected,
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
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.border,
                      width: 1.5,
                    ),
                  ),
                  child: isSelected
                      ? Center(
                          child: Container(
                            width: 12,
                            height: 12,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.primary,
                            ),
                          ),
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