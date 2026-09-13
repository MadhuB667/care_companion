import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/cards/support_card.dart';
import '../settings/settings_screen.dart';

class EveningAnxietyScreen extends StatelessWidget {
  const EveningAnxietyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: "Wellbeing Article",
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
            // --------------------------------------------------
            // ARTICLE TAG
            // --------------------------------------------------
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.xs,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: AppColors.success.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                "ARTICLE",
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: AppColors.success,
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.sm),

            // --------------------------------------------------
            // TITLE
            // --------------------------------------------------
            const Text(
              "Managing Evening Anxiety",
              style: AppTextStyles.pageTitle,
            ),

            const SizedBox(height: AppSpacing.xs),

            const Text(
              "Simple routines for a calmer evening and a better night's rest.",
              style: AppTextStyles.body,
            ),

            const SizedBox(height: AppSpacing.md),

            // --------------------------------------------------
            // ARTICLE INFO
            // --------------------------------------------------
            Row(
              children: [
                const Icon(
                  Icons.access_time_outlined,
                  size: 16,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(width: AppSpacing.xs),
                Text(
                  "5 min read",
                  style: AppTextStyles.body.copyWith(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                const Icon(
                  Icons.favorite_outline,
                  size: 16,
                  color: AppColors.primary,
                ),
                const SizedBox(width: AppSpacing.xs),
                Text(
                  "Mental wellbeing",
                  style: AppTextStyles.body.copyWith(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.lg),

            // --------------------------------------------------
            // INTRO CARD
            // --------------------------------------------------
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.06),
                borderRadius:
                    BorderRadius.circular(AppConstants.cardRadius),
                border: Border.all(
                  color: AppColors.border,
                ),
              ),
              child: const Text(
                "Evenings can sometimes feel harder when the day becomes "
                "quiet and worries have more room to surface. A gentle "
                "routine can help your mind transition from a busy day "
                "toward rest.",
                style: AppTextStyles.body,
              ),
            ),

            const SizedBox(height: AppSpacing.sectionSpacing),

            // --------------------------------------------------
            // SECTION 1
            // --------------------------------------------------
            const Text(
              "1. Create a gentle transition",
              style: AppTextStyles.sectionTitle,
            ),

            const SizedBox(height: AppSpacing.xs),

            const Text(
              "Give yourself some time between finishing your day's "
              "responsibilities and going to bed. Lower the lights, "
              "put away work-related tasks, and choose something "
              "calming to focus on.",
              style: AppTextStyles.body,
            ),

            const SizedBox(height: AppSpacing.lg),

            // --------------------------------------------------
            // SECTION 2
            // --------------------------------------------------
            const Text(
              "2. Try a breathing exercise",
              style: AppTextStyles.sectionTitle,
            ),

            const SizedBox(height: AppSpacing.xs),

            const Text(
              "Slow, comfortable breathing can help you shift your "
              "attention away from racing thoughts. Try the one-minute "
              "breathing exercise available in CareCompanion.",
              style: AppTextStyles.body,
            ),

            const SizedBox(height: AppSpacing.sm),

            // Breathing tip
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius:
                    BorderRadius.circular(AppConstants.cardRadius),
                border: Border.all(
                  color: AppColors.border,
                ),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.air,
                    color: AppColors.secondary,
                    size: 22,
                  ),
                  SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: Text(
                      "Focus on making each breath slow and comfortable. "
                      "There is no need to force your breathing.",
                      style: AppTextStyles.body,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            // --------------------------------------------------
            // SECTION 3
            // --------------------------------------------------
            const Text(
              "3. Write down your worries",
              style: AppTextStyles.sectionTitle,
            ),

            const SizedBox(height: AppSpacing.xs),

            const Text(
              "If your thoughts keep circling, write them down. You can "
              "also write one small action you can take tomorrow. "
              "This can help separate tonight's rest from tomorrow's tasks.",
              style: AppTextStyles.body,
            ),

            const SizedBox(height: AppSpacing.lg),

            // --------------------------------------------------
            // SECTION 4
            // --------------------------------------------------
            const Text(
              "4. Keep your routine simple",
              style: AppTextStyles.sectionTitle,
            ),

            const SizedBox(height: AppSpacing.xs),

            const Text(
              "You don't need a perfect nighttime routine. Pick a few "
              "things that feel calming and realistic for you, and try "
              "to keep them consistent.",
              style: AppTextStyles.body,
            ),

            const SizedBox(height: AppSpacing.sectionSpacing),

            // --------------------------------------------------
            // EVENING CHECKLIST
            // --------------------------------------------------
            const Text(
              "A simple evening checklist",
              style: AppTextStyles.sectionTitle,
            ),

            const SizedBox(height: AppSpacing.sm),

            const _ChecklistItem(
              icon: Icons.light_mode_outlined,
              text: "Dim bright lights",
            ),

            const _ChecklistItem(
              icon: Icons.phone_android_outlined,
              text: "Take a break from screens",
            ),

            const _ChecklistItem(
              icon: Icons.air,
              text: "Take a few slow breaths",
            ),

            const _ChecklistItem(
              icon: Icons.edit_note_outlined,
              text: "Write down tomorrow's priorities",
            ),

            const _ChecklistItem(
              icon: Icons.bedtime_outlined,
              text: "Give yourself time to wind down",
            ),

            const SizedBox(height: AppSpacing.sectionSpacing),

            // --------------------------------------------------
            // SUPPORT NOTE
            // --------------------------------------------------
            const SupportCard(
              icon: Icons.favorite_outline,
              iconColor: AppColors.secondary,
              title: "Professional Support",
              description:
                  "If anxiety is persistent, severe, or interfering "
                  "with your daily life, consider speaking with a "
                  "qualified mental health professional.",
            ),

            const SizedBox(height: AppSpacing.lg),

            // --------------------------------------------------
            // DISCLAIMER
            // --------------------------------------------------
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

            const SizedBox(height: AppSpacing.xs),

            Center(
              child: Text(
                "Privacy Policy    Emergency Help",
                style: AppTextStyles.body.copyWith(
                  fontSize: 11,
                  decoration: TextDecoration.underline,
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// CHECKLIST ITEM
// ============================================================

class _ChecklistItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _ChecklistItem({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppConstants.cardRadius),
          border: Border.all(
            color: AppColors.border,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 20,
              color: AppColors.primary,
            ),
            const SizedBox(width: AppSpacing.xs),
            Expanded(
              child: Text(
                text,
                style: AppTextStyles.body.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            const Icon(
              Icons.check_circle_outline,
              size: 18,
              color: AppColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}