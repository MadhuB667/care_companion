import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import 'package:care_companion/core/localization/app_localizations.dart';
import '../../services/firestore_service.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/buttons/primary_gradient_button.dart';
import '../settings/settings_screen.dart';

class WelcomeScreen extends StatefulWidget {
  final ValueChanged<int>? onNavigate;

  const WelcomeScreen({
    super.key,
    this.onNavigate,
  });

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final FirestoreService _firestoreService = FirestoreService();

  Map<String, dynamic>? _latestQuestionnaire;
  bool _isLoadingAssessment = true;

  @override
  void initState() {
    super.initState();
    _loadLatestAssessment();
  }

  Future<void> _loadLatestAssessment() async {
    try {
      final user = Supabase.instance.client.auth.currentUser;

      if (user == null) {
        if (mounted) {
          setState(() {
            _isLoadingAssessment = false;
          });
        }
        return;
      }

      final response =
          await _firestoreService.getLatestQuestionnaireResponse(user.id);

      if (mounted) {
        setState(() {
          _latestQuestionnaire = response;
          _isLoadingAssessment = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _isLoadingAssessment = false;
        });
      }
    }
  }

  String _formatDate(dynamic value) {
    if (value == null) return '';

    try {
      final date = DateTime.parse(value.toString()).toLocal();

      final monthNames = [
        'January',
        'February',
        'March',
        'April',
        'May',
        'June',
        'July',
        'August',
        'September',
        'October',
        'November',
        'December',
      ];

      return '${monthNames[date.month - 1]} ${date.day}, ${date.year}';
    } catch (_) {
      return '';
    }
  }

  int _answeredCount() {
    final answers = _latestQuestionnaire?['answers'];

    if (answers is Map) {
      return answers.length;
    }

    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: 'CareCompanion',
        showBackButton: false,
        showProfile: true,
        onProfilePressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => SettingsScreen(
                onNavigate: widget.onNavigate,
              ),
            ),
          );
        },
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppSpacing.md),

            Center(
              child: Column(
                children: [
                  Text(
                    l10n.welcomeToCareCompanion,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.pageTitle,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    l10n.breastHealthMentalWellbeing,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body,
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            if (!_isLoadingAssessment && _latestQuestionnaire != null)
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: AppSpacing.xl),
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(
                    AppConstants.cardRadius,
                  ),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.2),
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.check_circle_rounded,
                          color: AppColors.primary,
                          size: 28,
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Text(
                            l10n.latestAssessment,
                            style: AppTextStyles.cardTitle,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      l10n.questionnaireSavedSecurely,
                      style: AppTextStyles.body,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      l10n.responsesRecorded(_answeredCount()),
                      style: AppTextStyles.body,
                    ),
                    if (_latestQuestionnaire?['completed_at'] != null) ...[
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        l10n.completedOn(
                          _formatDate(
                            _latestQuestionnaire?['completed_at'],
                          ),
                        ),
                        style: AppTextStyles.body,
                      ),
                    ],
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      l10n.healthAwarenessDisclaimer,
                      style: AppTextStyles.body,
                    ),
                  ],
                ),
              ),

            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(
                  AppConstants.cardRadius,
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 220,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        AppConstants.cardRadius - 5,
                      ),
                      gradient: const LinearGradient(
                        colors: [
                          AppColors.gradientStart,
                          AppColors.gradientEnd,
                        ],
                      ),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.favorite_rounded,
                        color: Colors.white,
                        size: 80,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Row(
                    children: [
                      const Icon(
                        Icons.favorite_rounded,
                        color: AppColors.primary,
                        size: 30,
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Text(
                          l10n.breastCancerSupport,
                          style: AppTextStyles.cardTitle,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    l10n.breastCancerDescription,
                    style: AppTextStyles.body,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  PrimaryGradientButton(
                    text: l10n.getStarted,
                    onPressed: () {
                      widget.onNavigate?.call(1);
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(
                  AppConstants.cardRadius,
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 220,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        AppConstants.cardRadius - 5,
                      ),
                      gradient: const LinearGradient(
                        colors: [
                          AppColors.secondary,
                          AppColors.gradientEnd,
                        ],
                      ),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.psychology_rounded,
                        color: Colors.white,
                        size: 80,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Row(
                    children: [
                      const Icon(
                        Icons.psychology_rounded,
                        color: AppColors.secondary,
                        size: 30,
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Text(
                          l10n.mentalHealthSupport,
                          style: AppTextStyles.cardTitle.copyWith(
                            color: AppColors.secondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    l10n.mentalHealthDescription,
                    style: AppTextStyles.body,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  PrimaryGradientButton(
                    text: l10n.exploreResources,
                    onPressed: () {
                      widget.onNavigate?.call(2);
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xxl),
          ],
        ),
      ),
    );
  }
}