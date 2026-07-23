import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_constants.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import '../widgets/primary_gradient_button.dart';

import 'breast_cancer_screen.dart';
import 'wellbeing_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,

        title: Row(
          children: [
            const Icon(
              Icons.favorite,
              color: AppColors.primary,
            ),

            const SizedBox(width: AppSpacing.sm),

            Text(
              "CareCompanion",
              style: AppTextStyles.sectionTitle,
            ),
          ],
        ),

        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.menu,
              color: AppColors.primary,
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppSpacing.lg),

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

            // ----------------------------
            // Breast Cancer Card
            // ----------------------------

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
                  ClipRRect(
                    borderRadius: BorderRadius.circular(
                      AppConstants.cardRadius - 5,
                    ),

                    child: Image.network(
                      "https://images.unsplash.com/photo-1515377905703-c4788e51af15",
                      height: 220,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  Row(
                    children: [
                      const Icon(
                        Icons.favorite,
                        color: AppColors.primary,
                        size: 34,
                      ),

                      const SizedBox(width: AppSpacing.md),

                      Expanded(
                        child: Text(
                          "Breast Cancer Support",
                          style: AppTextStyles.cardTitle.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.md),

                  Text(
                    "Access expert health information, screening trackers, and specialized care paths for your wellness.",
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  PrimaryGradientButton(
                    text: "Get Started",
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              const BreastCancerScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // ----------------------------
            // Mental Wellbeing Card
            // ----------------------------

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
                  Row(
                    children: [
                      const Icon(
                        Icons.psychology,
                        color: AppColors.secondary,
                        size: 34,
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
                    "Find emotional guidance, stress management tools, and support resources for your journey.",
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  PrimaryGradientButton(
                    text: "Explore Resources",
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              const MentalWellbeingScreen(),
                        ),
                      );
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