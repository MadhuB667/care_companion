import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../settings/settings_screen.dart';

class SelfExamGuideScreen extends StatelessWidget {
  const SelfExamGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF9FA),
      appBar: CustomAppBar(
        title: 'Breast Self-Awareness',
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
              'Know Your Normal',
              style: AppTextStyles.pageTitle,
            ),

            const SizedBox(height: AppSpacing.sm),

            const Text(
              'Breast self-awareness means knowing how your breasts '
              'normally look and feel so you can notice changes that '
              'are unusual for you.',
              style: AppTextStyles.body,
            ),

            const SizedBox(height: AppSpacing.xl),

            _GuideStep(
              number: '1',
              title: 'Look',
              description:
                  'Look at your breasts in a mirror with your arms '
                  'relaxed and raised. Notice any new changes in '
                  'size, shape, skin appearance, or nipple position.',
            ),

            _GuideStep(
              number: '2',
              title: 'Become Familiar',
              description:
                  'Become familiar with the normal look and feel '
                  'of your breasts and the area around your underarms. '
                  'There is no single normal breast appearance or texture.',
            ),

            _GuideStep(
              number: '3',
              title: 'Notice Changes',
              description:
                  'Pay attention to a new lump or thickening, skin '
                  'dimpling or pulling, nipple changes, unusual '
                  'discharge, redness, swelling, or another persistent '
                  'change that is unusual for you.',
            ),

            _GuideStep(
              number: '4',
              title: 'Get Medical Advice',
              description:
                  'If you notice a new or concerning change, speak '
                  'with a healthcare professional. Do not use breast '
                  'self-awareness to diagnose or rule out cancer.',
            ),

            const SizedBox(height: AppSpacing.md),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF1F4),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.15),
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Important',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Breast self-awareness is not a substitute for '
                    'recommended screening or clinical evaluation. '
                    'If you notice a new or unusual change, seek '
                    'medical advice.',
                    style: TextStyle(
                      fontSize: 11,
                      height: 1.5,
                      color: Color(0xFF806F75),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            const Center(
              child: Text(
                'This guide is for health awareness and education only. '
                'It does not provide a medical diagnosis.',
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

class _GuideStep extends StatelessWidget {
  final String number;
  final String title;
  final String description;

  const _GuideStep({
    required this.number,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      padding: const EdgeInsets.all(AppSpacing.lg),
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
            width: 38,
            height: 38,
            decoration: const BoxDecoration(
              color: Color(0xFF55CFC7),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              number,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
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
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFAA4866),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  description,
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