import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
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

            _buildInfoCard(
              icon: Icons.event_note_outlined,
              title: 'Follow-Up Care',
              description:
                  'Regular follow-up visits help your healthcare '
                  'team monitor your health and address new or '
                  'persistent concerns. Ask your team about a '
                  'follow-up or survivorship care plan.',
            ),

            const SizedBox(height: AppSpacing.lg),

            _buildInfoCard(
              icon: Icons.favorite_border,
              title: 'Physical Wellbeing',
              description:
                  'Your body may continue to adjust after treatment. '
                  'Talk with your healthcare team about physical '
                  'activity, nutrition, sleep, and other healthy '
                  'habits that are appropriate for you.',
            ),

            const SizedBox(height: AppSpacing.lg),

            _buildInfoCard(
              icon: Icons.monitor_heart_outlined,
              title: 'Long-Term Effects',
              description:
                  'Some effects of cancer treatment can appear '
                  'months or years later. Ask your healthcare team '
                  'which late effects may be relevant to your '
                  'treatment history and when to seek help.',
            ),

            const SizedBox(height: AppSpacing.lg),

            _buildInfoCard(
              icon: Icons.psychology_outlined,
              title: 'Emotional Health',
              description:
                  'Finishing treatment can bring relief as well '
                  'as worry about the future or recurrence. Support '
                  'from loved ones, counselors, support groups, and '
                  'your healthcare team can help.',
            ),

            const SizedBox(height: AppSpacing.lg),

            _buildInfoCard(
              icon: Icons.people_outline,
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
                color: const Color(0xFFFFF0F2),
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline,
                    color: AppColors.primary,
                  ),
                  SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      'New, persistent, or concerning symptoms should '
                      'be discussed with your healthcare team. A new '
                      'symptom does not necessarily mean cancer has '
                      'returned, but it is important to have concerns '
                      'evaluated.',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                        height: 1.5,
                      ),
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

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              icon,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.cardTitle,
                ),
                const SizedBox(height: 6),
                Text(
                  description,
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