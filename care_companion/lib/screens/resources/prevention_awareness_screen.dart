import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/buttons/primary_gradient_button.dart';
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
      backgroundColor: const Color(0xFFFDF9FA),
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
            _ResourceCard(
              icon: Icons.info_outline,
              iconColor: AppColors.primary,
              title: 'Understanding Risks',
              description:
                  'Learn about factors that may influence breast '
                  'cancer risk, including age, family history, '
                  'genetics, and lifestyle.',
              actionText: 'LEARN MORE',
              onPressed: () {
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
            _ResourceCard(
              icon: Icons.accessibility_new,
              iconColor: const Color(0xFF55CFC7),
              title: 'Breast Self-Awareness',
              description:
                  'Learn how to become familiar with the normal '
                  'look and feel of your breasts and recognise '
                  'changes that should be checked.',
              actionText: 'START GUIDE',
              onPressed: () {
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
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '3 CARDS REMAINING',
                  style: TextStyle(
                    fontSize: 9,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.md),

            _MythFactCard(
              label: 'MYTH',
              text: 'Deodorants cause breast cancer.',
              isFact: false,
            ),

            const SizedBox(height: AppSpacing.sm),

            _MythFactCard(
              label: 'MYTH',
              text: 'Only family history matters.',
              isFact: false,
            ),

            const SizedBox(height: AppSpacing.sm),

            _MythFactCard(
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
                  fontSize: 9,
                  fontStyle: FontStyle.italic,
                  color: Color(0xFF9B707D),
                  height: 1.4,
                ),
              ),
            ),

            const SizedBox(height: 10),

            const Center(
              child: Text(
                'Privacy Policy    Terms of Service    Emergency Help',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 9,
                  decoration: TextDecoration.underline,
                  color: Color(0xFF9B6575),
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
// RESOURCE CARD
// ============================================================

class _ResourceCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String description;
  final String actionText;
  final VoidCallback onPressed;

  const _ResourceCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.description,
    required this.actionText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 21,
            ),
          ),

          const SizedBox(height: AppSpacing.md),

          Text(
            title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: Color(0xFFAA4866),
            ),
          ),

          const SizedBox(height: AppSpacing.sm),

          Text(
            description,
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF806F75),
              height: 1.5,
            ),
          ),

          const SizedBox(height: AppSpacing.md),

          GestureDetector(
            onTap: onPressed,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  actionText,
                  style: const TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFAA4866),
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(
                  Icons.arrow_forward,
                  size: 13,
                  color: Color(0xFFAA4866),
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
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: isFact ? const Color(0xFFF0FAF8) : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: isFact
            ? Border.all(
                color: const Color(0xFF56CFC7),
              )
            : null,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            isFact
                ? Icons.check_circle
                : Icons.visibility_outlined,
            size: 17,
            color: isFact
                ? const Color(0xFF00877D)
                : const Color(0xFFAA4866),
          ),

          const SizedBox(width: 9),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 8,
                    fontWeight: FontWeight.bold,
                    color: isFact
                        ? const Color(0xFF00877D)
                        : const Color(0xFFAA4866),
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  text,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF665A5F),
                    height: 1.4,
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