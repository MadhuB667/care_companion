import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/cards/support_card.dart';
import '../settings/settings_screen.dart';

class UnderstandingRisksScreen extends StatelessWidget {
  const UnderstandingRisksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: 'Risk Factors',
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
              'Understanding Risk Factors',
              style: AppTextStyles.pageTitle,
            ),

            const SizedBox(height: AppSpacing.sm),

            const Text(
              'Breast cancer risk is influenced by a combination '
              'of factors. Having a risk factor does not mean that '
              'someone will develop breast cancer.',
              style: AppTextStyles.body,
            ),

            const SizedBox(height: AppSpacing.xl),

            const SupportCard(
              icon: Icons.accessibility_new,
              iconColor: AppColors.primary,
              title: 'Age',
              description:
                  'Breast cancer risk generally increases as people '
                  'get older. Age is one of several factors considered '
                  'when discussing breast health and screening.',
            ),

            const SizedBox(height: AppSpacing.md),

            const SupportCard(
              icon: Icons.family_restroom,
              iconColor: AppColors.primary,
              title: 'Family History',
              description:
                  'Having a close relative with breast or ovarian '
                  'cancer can affect risk. Tell your healthcare '
                  'professional about relevant family history.',
            ),

            const SizedBox(height: AppSpacing.md),

            const SupportCard(
              icon: Icons.biotech_outlined,
              iconColor: AppColors.primary,
              title: 'Genetics',
              description:
                  'Some inherited gene changes, including changes '
                  'in BRCA1 or BRCA2, can increase breast cancer risk. '
                  'Genetic counselling may be appropriate for some people.',
            ),

            const SizedBox(height: AppSpacing.md),

            const SupportCard(
              icon: Icons.favorite_outline,
              iconColor: AppColors.primary,
              title: 'Lifestyle',
              description:
                  'Factors such as physical activity, alcohol use, '
                  'body weight, and other health behaviours can '
                  'influence breast cancer risk.',
            ),

            const SizedBox(height: AppSpacing.lg),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: AppColors.secondary.withValues(alpha: 0.1),
                borderRadius:
                    BorderRadius.circular(AppConstants.cardRadius),
                border: Border.all(
                  color: AppColors.border,
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Reducing Risk',
                    style: AppTextStyles.sectionTitle,
                  ),
                  SizedBox(height: AppSpacing.sm),
                  _Bullet(
                    text: 'Stay physically active.',
                  ),
                  _Bullet(
                    text: 'Maintain a healthy lifestyle.',
                  ),
                  _Bullet(
                    text: 'Avoid or limit alcohol.',
                  ),
                  _Bullet(
                    text:
                        'Follow screening recommendations appropriate '
                        'for your age and personal circumstances.',
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.06),
                borderRadius:
                    BorderRadius.circular(AppConstants.cardRadius),
                border: Border.all(color: AppColors.border),
              ),
              child: const Text(
                'Risk factors cannot predict whether an individual '
                'will develop breast cancer. If you have concerns '
                'about your personal or family history, speak with '
                'a qualified healthcare professional.',
                style: AppTextStyles.body,
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            const Center(
              child: Text(
                'This information is for education and awareness only. '
                'It does not provide a personal diagnosis or risk calculation.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  fontStyle: FontStyle.italic,
                  color: AppColors.textSecondary,
                  height: 1.4,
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
// BULLET
// ============================================================

class _Bullet extends StatelessWidget {
  final String text;

  const _Bullet({
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: AppSpacing.xs,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 4),
            child: Icon(
              Icons.check_circle,
              size: 16,
              color: AppColors.secondary,
            ),
          ),

          const SizedBox(width: AppSpacing.xs),

          Expanded(
            child: Text(
              text,
              style: AppTextStyles.body,
            ),
          ),
        ],
      ),
    );
  }
}