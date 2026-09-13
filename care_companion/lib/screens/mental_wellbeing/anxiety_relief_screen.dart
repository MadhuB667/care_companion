import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/buttons/primary_gradient_button.dart';
import '../settings/settings_screen.dart';

class AnxietyReliefScreen extends StatelessWidget {
  const AnxietyReliefScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      // --------------------------------------------------
      // APP BAR
      // --------------------------------------------------

      appBar: CustomAppBar(
        title: "Anxiety Relief",
        showBackButton: true,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.account_circle_outlined,
              color: AppColors.textPrimary,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const SettingsScreen(),
                ),
              );
            },
          ),
        ],
      ),

      // --------------------------------------------------
      // BODY
      // --------------------------------------------------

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
            // PAGE TITLE
            // --------------------------------------------------

            const Text(
              "Anxiety Relief",
              style: AppTextStyles.pageTitle,
            ),

            const SizedBox(height: AppSpacing.xs),

            const Text(
              "Simple tools to help you calm your mind and manage anxious moments.",
              style: AppTextStyles.body,
            ),

            const SizedBox(height: AppSpacing.sectionSpacing),

            // --------------------------------------------------
            // BREATHE & RESET
            // --------------------------------------------------

            const Text(
              "Breathe & Reset",
              style: AppTextStyles.sectionTitle,
            ),

            const SizedBox(height: AppSpacing.itemSpacing),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: AppColors.border,
                ),
              ),
              child: Column(
                children: [
                  // Breathing circle
                  Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.primary,
                        width: 2,
                      ),
                    ),
                    child: Container(
                      margin: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [
                            AppColors.gradientStart
                                .withValues(alpha: 0.65),
                            AppColors.gradientEnd
                                .withValues(alpha: 0.65),
                          ],
                        ),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.air,
                          size: 30,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: AppSpacing.md),

                  const Text(
                    "4-7-8 Technique",
                    style: AppTextStyles.cardTitle,
                  ),

                  const SizedBox(height: AppSpacing.xs),

                  const Text(
                    "Find a comfortable position and follow the rhythm to calm your nervous system.",
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body,
                  ),

                  const SizedBox(height: AppSpacing.md),

                  PrimaryGradientButton(
                    text: "Start Session",
                    onPressed: () {
                      // Breathing session will be connected later.
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.sectionSpacing),

            // --------------------------------------------------
            // GROUNDING TECHNIQUE
            // --------------------------------------------------

            const Text(
              "Grounding Technique",
              style: AppTextStyles.sectionTitle,
            ),

            const SizedBox(height: AppSpacing.itemSpacing),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.border),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "5-4-3-2-1 Method",
                    style: AppTextStyles.cardTitle,
                  ),

                  SizedBox(height: AppSpacing.xs),

                  Text(
                    "Anchor yourself in the present using your five senses.",
                    style: AppTextStyles.body,
                  ),

                  SizedBox(height: AppSpacing.md),

                  _GroundingRow(
                    number: "5",
                    text: "Things you can see",
                  ),

                  _GroundingRow(
                    number: "4",
                    text: "Things you can touch",
                  ),

                  _GroundingRow(
                    number: "3",
                    text: "Things you can hear",
                  ),

                  _GroundingRow(
                    number: "2",
                    text: "Things you can smell",
                  ),

                  _GroundingRow(
                    number: "1",
                    text: "Thing you can taste",
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.sectionSpacing),

            // --------------------------------------------------
            // JOURNALING PROMPTS
            // --------------------------------------------------

            const Text(
              "Journaling Prompts",
              style: AppTextStyles.sectionTitle,
            ),

            const SizedBox(height: AppSpacing.itemSpacing),

            const _JournalCard(
              icon: Icons.edit_note_outlined,
              text: "What is one thing making me feel safe right now?",
            ),

            const SizedBox(height: AppSpacing.xs),

            const _JournalCard(
              icon: Icons.favorite_outline,
              text: "What would I tell a friend who felt this way?",
            ),

            const SizedBox(height: AppSpacing.sectionSpacing),

            // --------------------------------------------------
            // SOOTHING SOUNDS
            // --------------------------------------------------

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Soothing Sounds",
                  style: AppTextStyles.sectionTitle,
                ),

                TextButton(
                  onPressed: () {},
                  child: const Text(
                    "View All",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.xs),

            const _SoundCard(
              icon: Icons.water_drop_outlined,
              title: "Ocean Waves",
              subtitle: "12:00 • Nature Therapy",
            ),

            const SizedBox(height: AppSpacing.xs),

            const _SoundCard(
              icon: Icons.forest_outlined,
              title: "Forest Rain",
              subtitle: "25:30 • Deep Sleep",
            ),

            const SizedBox(height: AppSpacing.sectionSpacing),

            // --------------------------------------------------
            // DISCLAIMER
            // --------------------------------------------------

            const Center(
              child: Text(
                "This platform does not provide medical\ndiagnosis.",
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
                "Privacy Policy    Emergency Help",
                style: TextStyle(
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
// GROUNDING ROW
// ============================================================

class _GroundingRow extends StatelessWidget {
  final String number;
  final String text;

  const _GroundingRow({
    required this.number,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Row(
        children: [
          Container(
            width: 27,
            height: 27,
            decoration: BoxDecoration(
              color: AppColors.secondary.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),

          const SizedBox(width: AppSpacing.sm),

          Text(
            text,
            style: AppTextStyles.body,
          ),
        ],
      ),
    );
  }
}


// ============================================================
// JOURNAL CARD
// ============================================================

class _JournalCard extends StatelessWidget {
  final IconData icon;
  final String text;

  const _JournalCard({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppColors.secondary,
            size: 24,
          ),

          const SizedBox(width: AppSpacing.sm),

          Expanded(
            child: Text(
              text,
              style: AppTextStyles.body,
            ),
          ),

          TextButton(
            onPressed: () {},
            child: const Text(
              "Write",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}


// ============================================================
// SOUND CARD
// ============================================================

class _SoundCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _SoundCard({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: AppColors.secondary.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: AppColors.primary,
              size: 22,
            ),
          ),

          const SizedBox(width: AppSpacing.sm),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.cardTitle.copyWith(fontSize: 14),
                ),

                const SizedBox(height: 3),

                Text(
                  subtitle,
                  style: AppTextStyles.body.copyWith(fontSize: 12),
                ),
              ],
            ),
          ),

          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.play_arrow_rounded,
              color: AppColors.primary,
              size: 18,
            ),
          ),
        ],
      ),
    );
  }
}