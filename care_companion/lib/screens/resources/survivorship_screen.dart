import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/cards/support_card.dart';
import '../settings/settings_screen.dart';

class SurvivorshipScreen extends StatelessWidget {
  final ValueChanged<int>? onNavigate;

  const SurvivorshipScreen({
    super.key,
    this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: 'Survivorship',
        showBackButton: true,
        showProfile: true,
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
            const Text(
              'Life After Treatment',
              style: AppTextStyles.pageTitle,
            ),
            const SizedBox(height: AppSpacing.sm),
            const Text(
              'Survivorship is part of the cancer journey from '
              'diagnosis onward. After treatment, ongoing medical '
              'care and emotional support can remain important.',
              style: AppTextStyles.body,
            ),
            const SizedBox(height: AppSpacing.xl),

            const SupportCard(
              icon: Icons.event_note_outlined,
              iconColor: AppColors.primary,
              title: 'Follow-Up Care',
              description:
                  'Regular follow-up visits help your healthcare '
                  'team monitor your health and address new or '
                  'persistent concerns. Ask your team about a '
                  'follow-up or survivorship care plan.',
            ),

            const SizedBox(height: AppSpacing.lg),

            const SupportCard(
              icon: Icons.favorite_border,
              iconColor: AppColors.primary,
              title: 'Physical Wellbeing',
              description:
                  'Your body may continue to adjust after treatment. '
                  'Talk with your healthcare team about physical '
                  'activity, nutrition, sleep, and other healthy '
                  'habits that are appropriate for you.',
            ),

            const SizedBox(height: AppSpacing.lg),

            const SupportCard(
              icon: Icons.monitor_heart_outlined,
              iconColor: AppColors.primary,
              title: 'Long-Term Effects',
              description:
                  'Some effects of cancer treatment can appear '
                  'months or years later. Ask your healthcare team '
                  'which late effects may be relevant to your '
                  'treatment history and when to seek help.',
            ),

            const SizedBox(height: AppSpacing.lg),

            const SupportCard(
              icon: Icons.psychology_outlined,
              iconColor: AppColors.primary,
              title: 'Emotional Health',
              description:
                  'Finishing treatment can bring relief as well '
                  'as worry about the future or recurrence. Support '
                  'from loved ones, counselors, support groups, and '
                  'your healthcare team can help.',
            ),

            const SizedBox(height: AppSpacing.lg),

            const SupportCard(
              icon: Icons.people_outline,
              iconColor: AppColors.primary,
              title: 'Support & Relationships',
              description:
                  'You do not have to manage survivorship alone. '
                  'Family, friends, caregivers, healthcare '
                  'professionals, and cancer support groups can '
                  'provide different kinds of support.',
            ),

            const SizedBox(height: AppSpacing.xl),

            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(AppConstants.cardRadius),
                border: Border.all(color: AppColors.border),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline,
                    color: AppColors.primary,
                  ),
                  SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Text(
                      'New, persistent, or concerning symptoms should '
                      'be discussed with your healthcare team. A new '
                      'symptom does not necessarily mean cancer has '
                      'returned, but it is important to have concerns '
                      'evaluated.',
                      style: AppTextStyles.body,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.lg),
          ],
        ),
      ),
    );
  }
}