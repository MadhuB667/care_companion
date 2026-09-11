import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/buttons/primary_gradient_button.dart';
import '../../widgets/cards/support_card.dart';
import '../../widgets/cards/treatment_card.dart';
import 'risk_intro_screen.dart';
import 'prevention_awareness_screen.dart';
import '../settings/settings_screen.dart';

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
      appBar: CustomAppBar(
        title: "Resources",
        showBackButton: true,
        onBackPressed: onBackToHome,
        showProfile: true,

        // --------------------------------------------------
        // PROFILE → SETTINGS
        // --------------------------------------------------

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
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ============================================================
            // PAGE TITLE
            // ============================================================

            const Text(
              "Awareness & Care",
              style: AppTextStyles.pageTitle,
            ),

            const SizedBox(height: AppSpacing.sm),

            const Text(
              "Early detection, prevention, treatment guidance, "
              "survivorship resources, and emotional support for "
              "breast cancer patients and caregivers.",
              style: AppTextStyles.body,
            ),

            const SizedBox(height: AppSpacing.xl),

            // ============================================================
            // RISK ASSESSMENT CARD
            // ============================================================

            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF7FA),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.15),
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    right: -10,
                    bottom: -10,
                    child: Icon(
                      Icons.analytics_outlined,
                      size: 120,
                      color: AppColors.primary.withValues(alpha: 0.08),
                    ),
                  ),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          "PERSONALIZED RISK ANALYSIS",
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ),

                      const SizedBox(height: AppSpacing.md),

                      const Text(
                        "Understand Your Risk,\nSecure Your Future",
                        style: AppTextStyles.pageTitle,
                      ),

                      const SizedBox(height: AppSpacing.sm),

                      const Text(
                        "Our advanced Breast Cancer Risk Analysis tool "
                        "uses clinical guidelines to help you understand "
                        "your personal health profile.",
                        style: AppTextStyles.body,
                      ),

                      const SizedBox(height: AppSpacing.lg),

                      SizedBox(
                        width: 220,
                        child: PrimaryGradientButton(
                          text: "Take Risk Assessment",
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const RiskIntroScreen(),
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

            // ============================================================
            // PREVENTION & AWARENESS
            // ============================================================

            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const PreventionAwarenessScreen(),
                  ),
                );
              },
              child: const SupportCard(
                icon: Icons.shield,
                iconColor: AppColors.primary,
                title: "Prevention & Awareness",
                description:
                    "Educational tools for screening schedules, "
                    "self-exam techniques, and lifestyle wellness tips.",
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            // ============================================================
            // DURING TREATMENT
            // ============================================================

            TreatmentCard(
              imagePath: 'assets/images/treatment.jpg',
              category: 'Support',
              title: 'During Treatment',
              description:
                  'Guidance for chemotherapy, recovery care, medication '
                  'reminders, nutrition, and emotional wellness.',
              onPressed: () {},
            ),

            const SizedBox(height: AppSpacing.lg),

            // ============================================================
            // SURVIVORSHIP
            // ============================================================

            const SupportCard(
              icon: Icons.favorite,
              iconColor: AppColors.primary,
              title: "Survivorship",
              description:
                  "Support for rebuilding confidence, lifestyle recovery, "
                  "long-term monitoring, and emotional care.",
            ),

            const SizedBox(height: AppSpacing.lg),

            // ============================================================
            // MENTAL WELLBEING
            // ============================================================

            const SupportCard(
              icon: Icons.psychology,
              iconColor: AppColors.primary,
              title: "Mental Wellbeing",
              description:
                  "Emotional support resources, stress management tools, "
                  "guided breathing exercises, and mental wellbeing "
                  "guidance throughout recovery.",
            ),

            const SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
    );
  }
}