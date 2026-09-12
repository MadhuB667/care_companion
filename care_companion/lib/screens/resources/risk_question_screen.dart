import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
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

  final Map<String, dynamic> _answers = {};

  bool _isSaving = false;

  final List<_Question> _questions = [
    _Question(
      id: 'age',
      question: 'What is your age?',
      options: [
        'Under 30',
        '30–39',
        '40–49',
        '50–59',
        '60+',
      ],
    ),
    _Question(
      id: 'current_symptoms',
      question:
          'Are you currently experiencing any breast changes or symptoms?',
      options: ['Yes', 'No'],
    ),
    _Question(
      id: 'symptoms',
      question: 'Which breast changes or symptoms are you experiencing?',
      options: [
        'New lump or thickening',
        'Change in breast size or shape',
        'Skin dimpling or pulling',
        'Nipple inversion',
        'Unusual nipple discharge',
        'Persistent breast pain',
        'Redness or other skin changes',
        'Lump or swelling in the underarm',
        'Other',
      ],
      isMultiSelect: true,
    ),
    _Question(
      id: 'symptoms_checked',
      question:
          'Have these symptoms been checked by a healthcare professional?',
      options: ['Yes', 'No'],
    ),
    _Question(
      id: 'previous_condition',
      question:
          'Have you ever been diagnosed with breast cancer or another breast condition?',
      options: ['Yes', 'No', 'Not sure'],
    ),
    _Question(
      id: 'previous_condition_type',
      question: 'What type of breast condition were you diagnosed with?',
      options: [
        'Breast cancer',
        'Previous lump or cyst',
        'Abnormal biopsy',
        'Other',
        'Not sure',
      ],
    ),
    _Question(
      id: 'family_history',
      question: 'Has a close family member had breast or ovarian cancer?',
      options: ['Yes', 'No', 'Not sure'],
    ),
    _Question(
      id: 'family_members',
      question:
          'Which close family members have had breast or ovarian cancer?',
      options: [
        'Mother',
        'Sister',
        'Daughter',
        'Grandmother',
        'Aunt',
        'More than one close relative',
        'Not sure',
      ],
      isMultiSelect: true,
    ),
    _Question(
      id: 'ever_pregnant',
      question: 'Have you ever been pregnant?',
      options: ['Yes', 'No', 'Not sure'],
    ),
    _Question(
      id: 'first_full_term_pregnancy',
      question:
          'How old were you when you had your first full-term pregnancy?',
      options: [
        'Under 25',
        '25–29',
        '30+',
        'No full-term pregnancy',
        'Not sure',
      ],
    ),
    _Question(
      id: 'menopause',
      question: 'Have you gone through menopause?',
      options: ['Yes', 'No', 'Not sure'],
    ),
    _Question(
      id: 'hrt',
      question:
          'Have you used hormone replacement therapy (HRT) after menopause?',
      options: ['Yes', 'No', 'Not sure'],
    ),
    _Question(
      id: 'screening',
      question:
          'Have you ever had a mammogram or other breast cancer screening?',
      options: ['Yes', 'No', 'Not sure'],
    ),
    _Question(
      id: 'last_screening',
      question: 'When was your last breast screening?',
      options: [
        'Within the last year',
        '1–2 years ago',
        'More than 2 years ago',
        'I don’t remember',
      ],
    ),
  ];

  List<_Question> get _visibleQuestions {
    final List<_Question> visible = [];

    for (final question in _questions) {
      switch (question.id) {
        case 'symptoms':
        case 'symptoms_checked':
          if (_answers['current_symptoms'] == 'Yes') {
            visible.add(question);
          }
          break;

        case 'previous_condition_type':
          if (_answers['previous_condition'] == 'Yes') {
            visible.add(question);
          }
          break;

        case 'family_members':
          if (_answers['family_history'] == 'Yes') {
            visible.add(question);
          }
          break;

        case 'first_full_term_pregnancy':
          if (_answers['ever_pregnant'] == 'Yes') {
            visible.add(question);
          }
          break;

        case 'hrt':
          if (_answers['menopause'] == 'Yes') {
            visible.add(question);
          }
          break;

        case 'last_screening':
          if (_answers['screening'] == 'Yes') {
            visible.add(question);
          }
          break;

        default:
          visible.add(question);
      }
    }

    return visible;
  }

  _Question get _currentQuestion {
    final questions = _visibleQuestions;

    if (questions.isEmpty) {
      return _questions.first;
    }

    if (_currentQuestionIndex >= questions.length) {
      return questions.last;
    }

    return questions[_currentQuestionIndex];
  }

  double get _progress {
    final questions = _visibleQuestions;

    if (questions.isEmpty) {
      return 0;
    }

    return (_currentQuestionIndex + 1) / questions.length;
  }

  bool get _isLastQuestion =>
      _currentQuestionIndex == _visibleQuestions.length - 1;

  bool get _hasAnswer {
    final answer = _answers[_currentQuestion.id];

    if (_currentQuestion.isMultiSelect) {
      return answer is List && answer.isNotEmpty;
    }

    return answer != null;
  }

  bool _isSelected(String option) {
    final answer = _answers[_currentQuestion.id];

    if (_currentQuestion.isMultiSelect) {
      final selectedList = List<String>.from(
        answer ?? <String>[],
      );

      return selectedList.contains(option);
    }

    return answer == option;
  }

  void _selectAnswer(String answer) {
    final question = _currentQuestion;

    setState(() {
      if (question.isMultiSelect) {
        final currentAnswers = List<String>.from(
          _answers[question.id] ?? <String>[],
        );

        if (currentAnswers.contains(answer)) {
          currentAnswers.remove(answer);
        } else {
          currentAnswers.add(answer);
        }

        _answers[question.id] = currentAnswers;
      } else {
        _answers[question.id] = answer;
      }
    });
  }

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

    if (_isLastQuestion) {
      _saveAssessment();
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

  Future<void> _saveAssessment() async {
    if (_isSaving) {
      return;
    }

    final user = Supabase.instance.client.auth.currentUser;

    if (user == null) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please sign in before completing the assessment.',
          ),
        ),
      );

      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      final cleanedAnswers = <String, dynamic>{};

      _answers.forEach((key, value) {
        if (value is List) {
          cleanedAnswers[key] = List<String>.from(value);
        } else {
          cleanedAnswers[key] = value;
        }
      });

      await Supabase.instance.client
          .from('questionnaire_responses')
          .insert({
        'user_id': user.id,
        'answers': cleanedAnswers,
        'completed_at': DateTime.now().toIso8601String(),
      });

      if (!mounted) {
        return;
      }

      _showCompletionMessage();
    } on PostgrestException catch (e) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Unable to save your assessment: ${e.message}',
          ),
        ),
      );
    } catch (_) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Something went wrong while saving your assessment.',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  void _showCompletionMessage() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Assessment Complete'),
          content: const Text(
            'Thank you for completing your breast health assessment.\n\n'
            'Your responses have been securely saved. '
            'CareCompanion will use them to provide educational '
            'information and relevant guidance.\n\n'
            'This assessment does not diagnose breast cancer or '
            'replace advice from a qualified healthcare professional.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                Navigator.pop(context);
              },
              child: const Text('Done'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final question = _currentQuestion;
    final visibleQuestions = _visibleQuestions;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: 'Breast Health Assessment',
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Question ${_currentQuestionIndex + 1} of '
                    '${visibleQuestions.length}',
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

              Text(
                question.question,
                style: AppTextStyles.pageTitle,
              ),

              if (question.isMultiSelect) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Select all that apply.',
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
              ],

              const SizedBox(height: AppSpacing.xl),

              ...question.options.map(
                (option) => _AnswerOption(
                  text: option,
                  isSelected: _isSelected(option),
                  isMultiSelect: question.isMultiSelect,
                  onTap: () => _selectAnswer(option),
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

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
                        'Your responses are private and are used to provide '
                        'educational health guidance.',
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

              PrimaryGradientButton(
                text: _isSaving
                    ? 'Saving...'
                    : _isLastQuestion
                        ? 'Complete Assessment'
                        : 'Next Question',
                onPressed: _isSaving ? () {} : _nextQuestion,
              ),

              const SizedBox(height: AppSpacing.md),

              if (_currentQuestionIndex > 0)
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed:
                        _isSaving ? null : _previousQuestion,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 52),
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

              Center(
                child: Text(
                  'This assessment is for health awareness and education only. '
                  'It does not provide a medical diagnosis.',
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

class _Question {
  final String id;
  final String question;
  final List<String> options;
  final bool isMultiSelect;

  const _Question({
    required this.id,
    required this.question,
    required this.options,
    this.isMultiSelect = false,
  });
}

class _AnswerOption extends StatelessWidget {
  final String text;
  final bool isSelected;
  final bool isMultiSelect;
  final VoidCallback onTap;

  const _AnswerOption({
    required this.text,
    required this.isSelected,
    required this.isMultiSelect,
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
                    shape: isMultiSelect
                        ? BoxShape.rectangle
                        : BoxShape.circle,
                    borderRadius: isMultiSelect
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
                      ? Center(
                          child: isMultiSelect
                              ? const Icon(
                                  Icons.check,
                                  size: 16,
                                  color: AppColors.primary,
                                )
                              : Container(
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