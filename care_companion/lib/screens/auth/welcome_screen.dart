import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/buttons/primary_gradient_button.dart';
import '../settings/settings_screen.dart';

class WelcomeScreen extends StatelessWidget {
  final ValueChanged<int>? onNavigate;

  const WelcomeScreen({
    super.key,
    this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: CustomAppBar(
        title: "CareCompanion",
        showBackButton: false,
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
            const SizedBox(height: AppSpacing.md),

            // ============================================================
            // WELCOME HEADER
            // ============================================================

            Center(
              child: Column(
                children: [
                  Text(
                    "Welcome to CareCompanion",
                    textAlign: TextAlign.center,
                    style: AppTextStyles.pageTitle,
                  ),

                  const SizedBox(height: AppSpacing.sm),

                  Text(
                    "Support for Breast Health & Mental Wellbeing",
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // ============================================================
            // BREAST CANCER CARD
            // ============================================================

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
                          "Breast Cancer Support",
                          style: AppTextStyles.cardTitle,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.md),

                  Text(
                    "Access expert health information, screening trackers, "
                    "specialized resources, and personalized guidance "
                    "for your wellness journey.",
                    style: AppTextStyles.body,
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  PrimaryGradientButton(
                    text: "Get Started",
                    onPressed: () {
                      onNavigate?.call(1);
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // ============================================================
            // MENTAL HEALTH CARD
            // ============================================================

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
                          "Mental Health Support",
                          style: AppTextStyles.cardTitle.copyWith(
                            color: AppColors.secondary,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.md),

                  Text(
                    "Find emotional support, guided breathing exercises, "
                    "mindfulness activities, and wellbeing resources "
                    "throughout your care journey.",
                    style: AppTextStyles.body,
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  PrimaryGradientButton(
                    text: "Explore Resources",
                    onPressed: () {
                      onNavigate?.call(2);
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