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
    if (_isSaving) return;

    final user = Supabase.instance.client.auth.currentUser;

    if (user == null) {
      if (!mounted) return;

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

      if (!mounted) return;

      _showAssessmentResult();
    } on PostgrestException catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Unable to save your assessment: ${e.message}',
          ),
        ),
      );
    } catch (_) {
      if (!mounted) return;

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

  void _showAssessmentResult() {
    final hasSymptoms = _answers['current_symptoms'] == 'Yes';
    final symptomsChecked = _answers['symptoms_checked'] == 'Yes';

    final hasPreviousCondition =
        _answers['previous_condition'] == 'Yes';

    final hasFamilyHistory =
        _answers['family_history'] == 'Yes';

    final screeningAnswer = _answers['screening'];
    final lastScreening = _answers['last_screening'];

    final List<_ResultSection> sections = [];

    if (hasSymptoms) {
      sections.add(
        _ResultSection(
          icon: Icons.medical_information_outlined,
          title: 'Your answers indicate',
          body: symptomsChecked
              ? 'You reported breast changes or symptoms and indicated '
                  'that they have been checked by a healthcare professional. '
                  'Continue following the advice and follow-up plan given '
                  'by your healthcare team.'
              : 'You reported current breast changes or symptoms that '
                  'have not yet been checked by a healthcare professional. '
                  'It is important to arrange a medical evaluation, '
                  'especially for a new or persistent change.',
          isImportant: true,
        ),
      );
    } else {
      sections.add(
        const _ResultSection(
          icon: Icons.check_circle_outline,
          title: 'Your answers indicate',
          body: 'You did not report current breast changes or symptoms '
              'in this assessment. Continue being aware of changes in '
              'your breasts and follow screening recommendations that '
              'apply to you.',
        ),
      );
    }

    if (hasFamilyHistory || hasPreviousCondition) {
      String historyText = '';

      if (hasPreviousCondition && hasFamilyHistory) {
        historyText =
            'You reported both a previous breast condition and a close '
            'family history of breast or ovarian cancer. These are factors '
            'worth discussing with a healthcare professional, who can '
            'consider your complete personal and family history.';
      } else if (hasPreviousCondition) {
        historyText =
            'You reported a previous breast condition. Keep your medical '
            'records available and discuss your history with your healthcare '
            'professional when planning future care or screening.';
      } else {
        historyText =
            'You reported a close family history of breast or ovarian '
            'cancer. Share this information with a healthcare professional, '
            'particularly if more than one close relative has been affected '
            'or if cancer occurred at a younger age.';
      }

      sections.add(
        _ResultSection(
          icon: Icons.family_restroom_outlined,
          title: 'Personal and family history',
          body: historyText,
        ),
      );
    }

    if (screeningAnswer == 'No' ||
        screeningAnswer == 'Not sure') {
      sections.add(
        const _ResultSection(
          icon: Icons.calendar_month_outlined,
          title: 'Screening reminder',
          body: 'You reported that you have not had breast cancer '
              'screening or are not sure whether you have. Talk with a '
              'qualified healthcare professional about whether screening '
              'is appropriate for you and when it should be done. '
              'Screening recommendations can vary based on age, personal '
              'history, family history and the guideline being followed.',
        ),
      );
    } else if (lastScreening == 'More than 2 years ago' ||
        lastScreening == 'I don’t remember') {
      sections.add(
        const _ResultSection(
          icon: Icons.calendar_month_outlined,
          title: 'Screening reminder',
          body: 'Your most recent screening was more than two years ago '
              'or you do not remember when it was. Consider discussing '
              'your screening history with a healthcare professional to '
              'determine whether you are due for screening.',
        ),
      );
    } else {
      sections.add(
        const _ResultSection(
          icon: Icons.event_available_outlined,
          title: 'Screening',
          body: 'You reported having breast screening within the past '
              'two years. Continue following the screening schedule '
              'recommended for you by your healthcare professional.',
        ),
      );
    }

    sections.add(
      const _ResultSection(
        icon: Icons.arrow_forward_rounded,
        title: 'What you can do next',
        body: 'Keep a record of your breast health history and screening. '
            'If you notice a new or persistent change, seek medical advice '
            'rather than relying on this assessment alone. You can also '
            'explore the Breast Health resources in CareCompanion for '
            'general education.',
      ),
    );

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: AppColors.surface,
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 24,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxHeight: 680,
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    24,
                    24,
                    18,
                    12,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(
                            alpha: 0.10,
                          ),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.health_and_safety_outlined,
                          color: AppColors.primary,
                          size: 26,
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Expanded(
                        child: Text(
                          'Your Breast Health Summary',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const Divider(
                  height: 1,
                  color: AppColors.border,
                ),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        ...sections.map(
                          (section) => _ResultSectionCard(
                            section: section,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF5F6),
                            borderRadius:
                                BorderRadius.circular(18),
                            border: Border.all(
                              color: const Color(0xFFF4B6C2),
                            ),
                          ),
                          child: const Row(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.info_outline_rounded,
                                size: 20,
                                color: AppColors.primary,
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  'This summary is for education and health '
                                  'awareness. It does not diagnose breast '
                                  'cancer or calculate your personal cancer '
                                  'risk. A healthcare professional can assess '
                                  'your individual situation.',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color:
                                        AppColors.textSecondary,
                                    height: 1.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    20,
                    12,
                    20,
                    20,
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(dialogContext);
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        minimumSize:
                            const Size(double.infinity, 54),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(18),
                        ),
                      ),
                      child: const Text(
                        'Done',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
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
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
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
                  valueColor:
                      const AlwaysStoppedAnimation<Color>(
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
                padding: const EdgeInsets.all(
                  AppSpacing.md,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.border,
                  ),
                ),
                child: Row(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.lock_outline,
                      size: 20,
                      color: AppColors.primary,
                    ),
                    const SizedBox(
                      width: AppSpacing.sm,
                    ),
                    Expanded(
                      child: Text(
                        'Your responses are private and are used to '
                        'provide educational health guidance.',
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
                      minimumSize:
                          const Size(double.infinity, 52),
                      side: const BorderSide(
                        color: AppColors.border,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(16),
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

class _ResultSection {
  final IconData icon;
  final String title;
  final String body;
  final bool isImportant;

  const _ResultSection({
    required this.icon,
    required this.title,
    required this.body,
    this.isImportant = false,
  });
}

class _ResultSectionCard extends StatelessWidget {
  final _ResultSection section;

  const _ResultSectionCard({
    required this.section,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: section.isImportant
            ? const Color(0xFFFFF5F6)
            : AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: section.isImportant
              ? const Color(0xFFF4B6C2)
              : AppColors.border,
        ),
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(
                alpha: 0.09,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              section.icon,
              color: AppColors.primary,
              size: 21,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  section.title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  section.body,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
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
            duration:
                const Duration(milliseconds: 200),
            width: double.infinity,
            padding:
                const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.md,
            ),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primary.withValues(
                      alpha: 0.08,
                    )
                  : AppColors.surface,
              borderRadius:
                  BorderRadius.circular(18),
              border: Border.all(
                color: isSelected
                    ? AppColors.primary
                    : AppColors.border,
                width: isSelected ? 1.5 : 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(
                    alpha: 0.03,
                  ),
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
                    style:
                        AppTextStyles.body.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.normal,
                    ),
                  ),
                ),
                const SizedBox(
                  width: AppSpacing.md,
                ),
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
                                  color:
                                      AppColors.primary,
                                )
                              : Container(
                                  width: 12,
                                  height: 12,
                                  decoration:
                                      const BoxDecoration(
                                    shape:
                                        BoxShape.circle,
                                    color:
                                        AppColors.primary,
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