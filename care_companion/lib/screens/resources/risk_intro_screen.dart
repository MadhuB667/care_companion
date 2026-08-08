import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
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
                    Icons.analytics_outlined,
                    color: AppColors.primary,
                    size: 60,
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              const Text(
                "Personalized Risk Assessment",
                style: AppTextStyles.pageTitle,
              ),

              const SizedBox(height: AppSpacing.md),

              const Text(
                "Answer a few questions about your health and lifestyle. "
                "Based on your responses, CareCompanion will provide an educational risk summary and personalized wellness recommendations.",
                style: AppTextStyles.body,
              ),

              const SizedBox(height: AppSpacing.xl),

              Container(
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  children: [
                    ListTile(
                      leading: Icon(
                        Icons.schedule,
                        color: AppColors.primary,
                      ),
                      title: Text("Takes less than 5 minutes"),
                    ),
                    Divider(),
                    ListTile(
                      leading: Icon(
                        Icons.lock_outline,
                        color: AppColors.primary,
                      ),
                      title: Text("Your responses remain private"),
                    ),
                    Divider(),
                    ListTile(
                      leading: Icon(
                        Icons.medical_information_outlined,
                        color: AppColors.primary,
                      ),
                      title: Text(
                        "This assessment does not replace medical advice",
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              PrimaryGradientButton(
                text: "Start Assessment",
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