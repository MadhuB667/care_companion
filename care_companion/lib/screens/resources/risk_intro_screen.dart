import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/buttons/primary_gradient_button.dart';
import '../settings/settings_screen.dart';
import 'risk_question_screen.dart';

class RiskIntroScreen extends StatelessWidget {
  const RiskIntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.health_and_safety_outlined,
                    color: AppColors.primary,
                    size: 60,
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              const Text(
                'Personalized Breast Health Assessment',
                style: AppTextStyles.pageTitle,
              ),

              const SizedBox(height: AppSpacing.md),

              const Text(
                'Answer a few important questions about your breast health '
                'and personal history. Your answers will help CareCompanion '
                'provide an educational health summary and relevant guidance.',
                style: AppTextStyles.body,
              ),

              const SizedBox(height: AppSpacing.xl),

              Container(
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius:
                      BorderRadius.circular(AppConstants.cardRadius),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Column(
                  children: [
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        Icons.schedule,
                        color: AppColors.primary,
                      ),
                      title: Text(
                        'Takes only a few minutes',
                      ),
                    ),

                    Divider(),

                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        Icons.filter_alt_outlined,
                        color: AppColors.primary,
                      ),
                      title: Text(
                        'Questions adapt to your answers',
                      ),
                    ),

                    Divider(),

                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        Icons.lock_outline,
                        color: AppColors.primary,
                      ),
                      title: Text(
                        'Your responses are kept private',
                      ),
                    ),

                    Divider(),

                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        Icons.medical_information_outlined,
                        color: AppColors.primary,
                      ),
                      title: Text(
                        'For awareness and education, not diagnosis',
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              PrimaryGradientButton(
                text: 'Start Assessment',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const RiskQuestionScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}