import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/buttons/primary_gradient_button.dart';
import '../../widgets/cards/info_card.dart';
import '../settings/settings_screen.dart';
import 'self_exam_guide_screen.dart';
import 'understanding_risks_screen.dart';

class PreventionAwarenessScreen extends StatelessWidget {
  const PreventionAwarenessScreen({super.key});

  Future<void> _findOncologist(BuildContext context) async {
    final uri = Uri.parse(
      'https://www.google.com/maps/search/oncologist+near+me',
    );

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Unable to open Maps. Please search for an oncology specialist nearby.',
            ),
          ),
        );
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Unable to open Maps. Please search for an oncology specialist nearby.',
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: 'Resources',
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
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Awareness & Care',
              style: AppTextStyles.pageTitle,
            ),

            const SizedBox(height: AppSpacing.sm),

            const Text(
              'Early detection is one of the most powerful tools '
              'for protecting your health. Learn about risk factors, '
              'self-awareness, and screening.',
              style: AppTextStyles.body,
            ),

            const SizedBox(height: AppSpacing.xl),

            // UNDERSTANDING RISKS
            InfoCard(
              icon: Icons.info_outline,
              title: 'Understanding Risks',
              subtitle:
                  'Learn about factors that may influence breast '
                  'cancer risk, including age, family history, '
                  'genetics, and lifestyle.',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const UnderstandingRisksScreen(),
                  ),
                );
              },
            ),

            const SizedBox(height: AppSpacing.lg),

            // BREAST SELF-AWARENESS
            InfoCard(
              icon: Icons.accessibility_new,
              iconBackgroundColor: AppColors.secondary,
              title: 'Breast Self-Awareness',
              subtitle:
                  'Learn how to become familiar with the normal '
                  'look and feel of your breasts and recognise '
                  'changes that should be checked.',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const SelfExamGuideScreen(),
                  ),
                );
              },
            ),

            const SizedBox(height: AppSpacing.xl),

            // MYTH VS FACT
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Myth vs. Fact',
                  style: AppTextStyles.sectionTitle,
                ),
                const Text(
                  '3 CARDS REMAINING',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.md),

            const _MythFactCard(
              label: 'MYTH',
              text: 'Deodorants cause breast cancer.',
              isFact: false,
            ),

            const SizedBox(height: AppSpacing.sm),

            const _MythFactCard(
              label: 'MYTH',
              text: 'Only family history matters.',
              isFact: false,
            ),

            const SizedBox(height: AppSpacing.sm),

            const _MythFactCard(
              label: 'THE FACT',
              text:
                  'Family history is one factor among many. '
                  'Breast cancer can also occur in people without '
                  'a known family history.',
              isFact: true,
            ),

            const SizedBox(height: AppSpacing.xl),

            // FIND ONCOLOGIST
            PrimaryGradientButton(
              text: 'Find Oncologist',
              onPressed: () => _findOncologist(context),
            ),

            const SizedBox(height: AppSpacing.xl),

            const Center(
              child: Text(
                'This platform does not provide medical\ndiagnosis.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  fontStyle: FontStyle.italic,
                  color: AppColors.textSecondary,
                  height: 1.4,
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.xs),

            const Center(
              child: Text(
                'Privacy Policy    Terms of Service    Emergency Help',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  decoration: TextDecoration.underline,
                  color: AppColors.primary,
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


// ============================================================
// MYTH / FACT CARD
// ============================================================

class _MythFactCard extends StatelessWidget {
  final String label;
  final String text;
  final bool isFact;

  const _MythFactCard({
    required this.label,
    required this.text,
    required this.isFact,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: isFact
            ? AppColors.secondary.withValues(alpha: 0.1)
            : AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.cardRadius),
        border: Border.all(
          color: isFact ? AppColors.secondary : AppColors.border,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            isFact
                ? Icons.check_circle
                : Icons.visibility_outlined,
            size: 20,
            color: isFact
                ? AppColors.secondary
                : AppColors.primary,
          ),

          const SizedBox(width: AppSpacing.sm),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: isFact
                        ? AppColors.secondary
                        : AppColors.primary,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  text,
                  style: AppTextStyles.body,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}