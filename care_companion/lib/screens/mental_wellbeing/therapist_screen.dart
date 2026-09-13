import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/buttons/primary_gradient_button.dart';
import '../../widgets/cards/support_card.dart';
import '../settings/settings_screen.dart';

class TherapistScreen extends StatelessWidget {
  const TherapistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: "Professional Care",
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
              "Find a Therapist",
              style: AppTextStyles.pageTitle,
            ),

            const SizedBox(height: AppSpacing.xs),

            const Text(
              "Connect with qualified mental health professionals "
              "who can provide support tailored to your needs.",
              style: AppTextStyles.body,
            ),

            const SizedBox(height: AppSpacing.lg),

            // SUPPORT NOTE
            const SupportCard(
              icon: Icons.verified_user_outlined,
              iconColor: AppColors.secondary,
              title: "Professional Support",
              description:
                  "Professional support can help when anxiety, "
                  "stress, or difficult emotions become hard to manage.",
            ),

            const SizedBox(height: AppSpacing.sectionSpacing),

            const Text(
              "What you can look for",
              style: AppTextStyles.sectionTitle,
            ),

            const SizedBox(height: AppSpacing.sm),

            const SupportCard(
              icon: Icons.psychology_outlined,
              iconColor: AppColors.primary,
              title: "Anxiety & Stress",
              description:
                  "Support for managing anxiety, stress, and overwhelming thoughts.",
            ),

            const SizedBox(height: AppSpacing.xs),

            const SupportCard(
              icon: Icons.favorite_outline,
              iconColor: AppColors.primary,
              title: "Emotional Support",
              description:
                  "A safe space to talk through difficult emotions and experiences.",
            ),

            const SizedBox(height: AppSpacing.xs),

            const SupportCard(
              icon: Icons.health_and_safety_outlined,
              iconColor: AppColors.primary,
              title: "Cancer-related Support",
              description:
                  "Emotional support for people and families affected by cancer.",
            ),

            const SizedBox(height: AppSpacing.sectionSpacing),

            PrimaryGradientButton(
              text: "Find a Therapist",
              icon: Icons.search,
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      "Therapist matching will be connected soon.",
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: AppSpacing.lg),

            Center(
              child: Text(
                "This platform does not provide medical\ndiagnosis.",
                textAlign: TextAlign.center,
                style: AppTextStyles.body.copyWith(
                  fontSize: 11,
                  fontStyle: FontStyle.italic,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}