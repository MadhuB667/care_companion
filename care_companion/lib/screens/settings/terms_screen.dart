import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(
        title: 'Terms of Service',
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildIntro(),

            const SizedBox(height: AppSpacing.lg),

            _buildSection(
              number: '1',
              title: 'Acceptance of Terms',
              content:
                  'By using CareCompanion, you agree to use the application responsibly and in accordance with these Terms of Service. If you do not agree with these terms, please do not use the application.',
            ),

            _buildSection(
              number: '2',
              title: 'Purpose of CareCompanion',
              content:
                  'CareCompanion is designed to provide educational information, wellbeing support, health awareness resources, and access to support services. The application is not a replacement for professional medical care.',
            ),

            _buildSection(
              number: '3',
              title: 'No Medical Diagnosis',
              content:
                  'CareCompanion does not diagnose medical conditions and does not provide medical treatment. Information provided through breast health assessments, wellbeing features, articles, and other resources is intended for educational and supportive purposes.',
            ),

            _buildSection(
              number: '4',
              title: 'Emergency Situations',
              content:
                  'CareCompanion is not an emergency medical service. If you are experiencing a medical emergency, contact your local emergency service or seek immediate assistance from a qualified healthcare professional.',
            ),

            _buildSection(
              number: '5',
              title: 'Use of Health Information',
              content:
                  'Some features allow you to provide information about your health, symptoms, wellbeing, and personal circumstances. You are responsible for deciding what information you choose to enter into the application.',
            ),

            _buildSection(
              number: '6',
              title: 'Account Information',
              content:
                  'You are responsible for providing accurate information when setting up your profile and for keeping your account access secure. You should notify the appropriate support channel if you believe your account has been accessed without authorization.',
            ),

            _buildSection(
              number: '7',
              title: 'Acceptable Use',
              content:
                  'You agree not to misuse the application, interfere with its operation, attempt unauthorized access, or use the application for unlawful purposes.',
            ),

            _buildSection(
              number: '8',
              title: 'Third-Party Services',
              content:
                  'CareCompanion may rely on third-party services to provide certain functionality, such as backend storage, maps, websites, or communication services. Use of those services may also be subject to their respective terms and policies.',
            ),

            _buildSection(
              number: '9',
              title: 'External Resources',
              content:
                  'Links and information about healthcare providers, hotlines, hospitals, blood donation services, and other organizations are provided for convenience. Availability and information provided by external organizations may change, and users should verify details when necessary.',
            ),

            _buildSection(
              number: '10',
              title: 'Limitation of Responsibility',
              content:
                  'CareCompanion is provided as a supportive and educational platform. We do not guarantee that all information will always be complete, current, or suitable for every individual situation. Medical decisions should be made with an appropriately qualified healthcare professional.',
            ),

            _buildSection(
              number: '11',
              title: 'Changes to the Service',
              content:
                  'CareCompanion may be updated, modified, or expanded over time. Features and content may change as the application develops.',
            ),

            _buildSection(
              number: '12',
              title: 'Changes to These Terms',
              content:
                  'These Terms of Service may be updated when necessary. Continued use of CareCompanion after an updated version is made available indicates acceptance of the updated terms.',
            ),

            _buildSection(
              number: '13',
              title: 'Contact',
              content:
                  'If you have questions about these Terms of Service, please use the Contact Us section available in the CareCompanion Settings.',
            ),

            const SizedBox(height: AppSpacing.lg),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.border,
                ),
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.gavel_rounded,
                    color: AppColors.primary,
                    size: 30,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Use CareCompanion responsibly',
                    style: AppTextStyles.cardTitle,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 6),
                  Text(
                    'For medical concerns, always rely on advice from a qualified healthcare professional.',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            const Center(
              child: Text(
                'Last updated: September 2026',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.xxl),
          ],
        ),
      ),
    );
  }

  Widget _buildIntro() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            AppColors.gradientStart,
            AppColors.gradientEnd,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.description_outlined,
            color: Colors.white,
            size: 34,
          ),
          SizedBox(height: 14),
          Text(
            'Terms of Service',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Please read these terms before using CareCompanion.',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String number,
    required String title,
    required String content,
  }) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: AppSpacing.lg,
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.border,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 34,
              height: 34,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFFFDF1F4),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                number,
                style: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.cardTitle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    content,
                    style: AppTextStyles.body.copyWith(
                      height: 1.55,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}