import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../settings/settings_screen.dart';

class UnderstandingRisksScreen extends StatelessWidget {
  const UnderstandingRisksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF9FA),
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

            _InfoCard(
              icon: Icons.accessibility_new,
              title: 'Age',
              text:
                  'Breast cancer risk generally increases as people '
                  'get older. Age is one of several factors considered '
                  'when discussing breast health and screening.',
            ),

            _InfoCard(
              icon: Icons.family_restroom,
              title: 'Family History',
              text:
                  'Having a close relative with breast or ovarian '
                  'cancer can affect risk. Tell your healthcare '
                  'professional about relevant family history.',
            ),

            _InfoCard(
              icon: Icons.biotech_outlined,
              title: 'Genetics',
              text:
                  'Some inherited gene changes, including changes '
                  'in BRCA1 or BRCA2, can increase breast cancer risk. '
                  'Genetic counselling may be appropriate for some people.',
            ),

            _InfoCard(
              icon: Icons.favorite_outline,
              title: 'Lifestyle',
              text:
                  'Factors such as physical activity, alcohol use, '
                  'body weight, and other health behaviours can '
                  'influence breast cancer risk.',
            ),

            const SizedBox(height: AppSpacing.md),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: const Color(0xFFF0FAF8),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFF56CFC7),
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Reducing Risk',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF00877D),
                    ),
                  ),
                  SizedBox(height: 12),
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
                color: const Color(0xFFFFF1F4),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Risk factors cannot predict whether an individual '
                'will develop breast cancer. If you have concerns '
                'about your personal or family history, speak with '
                'a qualified healthcare professional.',
                style: TextStyle(
                  fontSize: 11,
                  height: 1.5,
                  color: Color(0xFF806F75),
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            const Center(
              child: Text(
                'This information is for education and awareness only. '
                'It does not provide a personal diagnosis or risk calculation.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 9,
                  fontStyle: FontStyle.italic,
                  color: Color(0xFF9B707D),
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
// INFO CARD
// ============================================================

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String text;

  const _InfoCard({
    required this.icon,
    required this.title,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        bottom: AppSpacing.md,
      ),
      padding: const EdgeInsets.all(
        AppSpacing.lg,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(
                alpha: 0.10,
              ),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: AppColors.primary,
              size: 20,
            ),
          ),

          const SizedBox(width: AppSpacing.md),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFAA4866),
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  text,
                  style: const TextStyle(
                    fontSize: 11,
                    height: 1.5,
                    color: Color(0xFF806F75),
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
        bottom: 8,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 5),
            child: Icon(
              Icons.check_circle,
              size: 13,
              color: Color(0xFF00877D),
            ),
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 11,
                height: 1.4,
                color: Color(0xFF665A5F),
              ),
            ),
          ),
        ],
      ),
    );
  }
}