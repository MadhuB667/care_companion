import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/buttons/primary_gradient_button.dart';
import '../../widgets/cards/support_card.dart';
import '../../widgets/cards/treatment_card.dart';
import '../settings/settings_screen.dart';
import 'prevention_awareness_screen.dart';
import 'risk_intro_screen.dart';
import 'survivorship_screen.dart';
import 'treatment_support_screen.dart';

class BreastCancerScreen extends StatelessWidget {
  final VoidCallback? onBackToHome;
  final ValueChanged<int>? onNavigate;

  const BreastCancerScreen({
    super.key,
    this.onBackToHome,
    this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: 'Resources',
        showBackButton: true,
        onBackPressed: onBackToHome,
        showProfile: true,
        onProfilePressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => SettingsScreen(
                onNavigate: onNavigate,
              ),
            ),
          );
        },
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screenPadding,
          AppSpacing.sm,
          AppSpacing.screenPadding,
          AppSpacing.xl,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Awareness & Care',
              style: AppTextStyles.pageTitle,
            ),
            const SizedBox(height: AppSpacing.xs),
            const Text(
              'Early detection, prevention, treatment guidance, '
              'survivorship resources, and emotional support for '
              'people affected by breast cancer.',
              style: AppTextStyles.body,
            ),
            const SizedBox(height: AppSpacing.xl),

            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius:
                    BorderRadius.circular(AppConstants.cardRadius),
                border: Border.all(
                  color: AppColors.border,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Positioned(
                    right: -10,
                    bottom: -10,
                    child: Icon(
                      Icons.health_and_safety_outlined,
                      size: 120,
                      color: AppColors.primary.withValues(alpha: 0.08),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.xs,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'BREAST HEALTH ASSESSMENT',
                          style: AppTextStyles.body.copyWith(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      const Text(
                        'Understand Your Breast Health',
                        style: AppTextStyles.pageTitle,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      const Text(
                        'Answer a few questions about your breast health, '
                        'personal history, family history, and screening. '
                        'Your answers help CareCompanion provide relevant '
                        'educational information and guidance.',
                        style: AppTextStyles.body,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      SizedBox(
                        width: 220,
                        child: PrimaryGradientButton(
                          text: 'Start Assessment',
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    const RiskIntroScreen(),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            SupportCard(
              icon: Icons.shield,
              iconColor: AppColors.primary,
              title: 'Prevention & Awareness',
              description:
                  'Educational tools for breast health awareness, '
                  'screening, self-awareness, and healthy lifestyle habits.',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const PreventionAwarenessScreen(),
                  ),
                );
              },
            ),

            const SizedBox(height: AppSpacing.md),

            TreatmentCard(
              imagePath: 'assets/images/treatment.jpg',
              category: 'Support',
              title: 'During Treatment',
              description:
                  'Guidance for treatment journeys, recovery care, '
                  'medication reminders, nutrition, and emotional wellness.',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TreatmentSupportScreen(
                      onNavigate: onNavigate,
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: AppSpacing.md),

            SupportCard(
              icon: Icons.favorite,
              iconColor: AppColors.primary,
              title: 'Survivorship',
              description:
                  'Support for rebuilding confidence, lifestyle recovery, '
                  'long-term monitoring, and emotional care.',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SurvivorshipScreen(
                      onNavigate: onNavigate,
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: AppSpacing.md),

            SupportCard(
              icon: Icons.psychology,
              iconColor: AppColors.primary,
              title: 'Mental Wellbeing',
              description:
                  'Emotional support resources, stress management tools, '
                  'guided breathing exercises, and mental wellbeing guidance '
                  'throughout recovery.',
              onTap: () {
                onNavigate?.call(2);
              },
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
    );
  }
}