import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../settings/settings_screen.dart';

class StressGuideScreen extends StatelessWidget {
  const StressGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      // --------------------------------------------------
      // APP BAR
      // --------------------------------------------------

      appBar: CustomAppBar(
        title: "Stress Guide",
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
            // TITLE
            // --------------------------------------------------

            const Text(
              "Stress Guide",
              style: AppTextStyles.pageTitle,
            ),

            const SizedBox(height: AppSpacing.xs),

            const Text(
              "Simple techniques to help you understand, manage, "
              "and reduce everyday stress.",
              style: AppTextStyles.body,
            ),

            const SizedBox(height: AppSpacing.sectionSpacing),

            // --------------------------------------------------
            // QUICK RESET
            // --------------------------------------------------

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.self_improvement_outlined,
                      color: Colors.white,
                      size: 27,
                    ),
                  ),

                  const SizedBox(width: AppSpacing.md),

                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Need a quick reset?",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 4),

                        Text(
                          "Take one minute to slow down and focus on your breathing.",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.sectionSpacing),

            // --------------------------------------------------
            // UNDERSTAND STRESS
            // --------------------------------------------------

            const Text(
              "Understand Your Stress",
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
                    "What is stress?",
                    style: AppTextStyles.cardTitle,
                  ),

                  SizedBox(height: AppSpacing.xs),

                  Text(
                    "Stress is your body's natural response to challenging "
                    "situations. Small amounts can help you respond to "
                    "challenges, but ongoing stress can affect your "
                    "physical and emotional wellbeing.",
                    style: AppTextStyles.body,
                  ),

                  SizedBox(height: AppSpacing.md),

                  Text(
                    "Common signs",
                    style: AppTextStyles.cardTitle,
                  ),

                  SizedBox(height: AppSpacing.xs),

                  _StressSign(
                    icon: Icons.bedtime_outlined,
                    text: "Difficulty sleeping",
                  ),

                  _StressSign(
                    icon: Icons.psychology_outlined,
                    text: "Racing or worrying thoughts",
                  ),

                  _StressSign(
                    icon: Icons.battery_alert_outlined,
                    text: "Feeling tired or overwhelmed",
                  ),

                  _StressSign(
                    icon: Icons.mood_bad_outlined,
                    text: "Irritability or changes in mood",
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.sectionSpacing),

            // --------------------------------------------------
            // THREE TECHNIQUES
            // --------------------------------------------------

            const Text(
              "3 Simple Techniques",
              style: AppTextStyles.sectionTitle,
            ),

            const SizedBox(height: AppSpacing.itemSpacing),

            _TechniqueCard(
              number: "01",
              icon: Icons.air,
              title: "Slow Breathing",
              description:
                  "Take slow, comfortable breaths and focus your attention "
                  "on the movement of your breathing.",
              buttonText: "Try It",
              onPressed: () {},
            ),

            const SizedBox(height: AppSpacing.sm),

            _TechniqueCard(
              number: "02",
              icon: Icons.directions_walk_outlined,
              title: "Take a Short Break",
              description:
                  "Step away from what is causing stress and give yourself "
                  "a few quiet minutes to reset.",
              buttonText: "Read More",
              onPressed: () {},
            ),

            const SizedBox(height: AppSpacing.sm),

            _TechniqueCard(
              number: "03",
              icon: Icons.edit_note_outlined,
              title: "Write It Down",
              description:
                  "Writing down your thoughts can help you identify what "
                  "is worrying you and organize your next steps.",
              buttonText: "Journal",
              onPressed: () {},
            ),

            const SizedBox(height: AppSpacing.sectionSpacing),

            // --------------------------------------------------
            // DAILY HABITS
            // --------------------------------------------------

            const Text(
              "Healthy Stress Habits",
              style: AppTextStyles.sectionTitle,
            ),

            const SizedBox(height: AppSpacing.itemSpacing),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.secondary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.border),
              ),
              child: const Column(
                children: [
                  _HabitRow(
                    icon: Icons.nightlight_outlined,
                    title: "Prioritize sleep",
                    description:
                        "Keep a consistent sleep routine.",
                  ),

                  SizedBox(height: AppSpacing.sm),

                  _HabitRow(
                    icon: Icons.directions_run_outlined,
                    title: "Stay active",
                    description:
                        "Gentle movement can support wellbeing.",
                  ),

                  SizedBox(height: AppSpacing.sm),

                  _HabitRow(
                    icon: Icons.people_outline,
                    title: "Stay connected",
                    description:
                        "Talk to someone you trust when things feel difficult.",
                  ),

                  SizedBox(height: AppSpacing.sm),

                  _HabitRow(
                    icon: Icons.water_drop_outlined,
                    title: "Look after yourself",
                    description:
                        "Eat regularly, hydrate, and make time to rest.",
                  ),
                ],
              ),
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

            const SizedBox(height: AppSpacing.md),
          ],
        ),
      ),
    );
  }
}


// ============================================================
// STRESS SIGN
// ============================================================

class _StressSign extends StatelessWidget {
  final IconData icon;
  final String text;

  const _StressSign({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Row(
        children: [
          Icon(
            icon,
            size: 20,
            color: AppColors.primary,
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
// TECHNIQUE CARD
// ============================================================

class _TechniqueCard extends StatelessWidget {
  final String number;
  final IconData icon;
  final String title;
  final String description;
  final String buttonText;
  final VoidCallback onPressed;

  const _TechniqueCard({
    required this.number,
    required this.icon,
    required this.title,
    required this.description,
    required this.buttonText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.secondary.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(
                icon,
                size: 21,
                color: AppColors.primary,
              ),
            ),
          ),

          const SizedBox(width: AppSpacing.sm),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      number,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),

                    const SizedBox(width: AppSpacing.xs),

                    Text(
                      title,
                      style: AppTextStyles.cardTitle.copyWith(fontSize: 14),
                    ),
                  ],
                ),

                const SizedBox(height: AppSpacing.xs),

                Text(
                  description,
                  style: AppTextStyles.body.copyWith(fontSize: 12),
                ),

                const SizedBox(height: AppSpacing.xs),

                GestureDetector(
                  onTap: onPressed,
                  child: Text(
                    buttonText,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


// ============================================================
// HABIT ROW
// ============================================================

class _HabitRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _HabitRow({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: 18,
            color: AppColors.primary,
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

              const SizedBox(height: 2),

              Text(
                description,
                style: AppTextStyles.body.copyWith(fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }
}