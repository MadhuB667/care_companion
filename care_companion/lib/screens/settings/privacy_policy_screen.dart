import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/cards/support_card.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(
        title: 'Privacy Policy',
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
              title: 'Information We Collect',
              content:
                  'CareCompanion may collect information that you provide when using the app, including your name, age, blood group, and optional email address. '
                  'The app may also store information that you choose to provide through features such as breast health assessments and mental wellbeing check-ins.',
            ),

            _buildSection(
              number: '2',
              title: 'How We Use Your Information',
              content:
                  'The information you provide is used to support and personalize your CareCompanion experience. '
                  'For example, profile information can be used to display your account details, while information you provide through wellbeing and breast health features can be used to provide educational guidance within the app.',
            ),

            _buildSection(
              number: '3',
              title: 'Health & Wellbeing Information',
              content:
                  'Some CareCompanion features allow you to enter information about your breast health, wellbeing, symptoms, or other personal experiences. '
                  'You choose whether to provide this information. CareCompanion is an educational and supportive platform and does not use this information to provide a medical diagnosis.',
            ),

            _buildSection(
              number: '4',
              title: 'How Your Data Is Stored',
              content:
                  'Account and application data may be stored using Supabase, the backend service used by CareCompanion. '
                  'Access to stored information is intended to be limited according to the application\'s authentication and database access controls.',
            ),

            _buildSection(
              number: '5',
              title: 'Information Sharing',
              content:
                  'CareCompanion does not intentionally make your personal information publicly visible through the app. '
                  'Information may be processed by the technical services required to operate the application, such as its backend infrastructure.',
            ),

            _buildSection(
              number: '6',
              title: 'Location Information',
              content:
                  'Location access is optional. If you choose to enable location permissions, location information may be used to help identify nearby healthcare facilities, emergency centers, or other relevant services. '
                  'You can manage location permissions through your device settings.',
            ),

            _buildSection(
              number: '7',
              title: 'Notifications',
              content:
                  'You can control your CareCompanion notification preferences from the Notification Preferences section in Settings. '
                  'Your device may also provide additional controls for notifications.',
            ),

            _buildSection(
              number: '8',
              title: 'Your Choices',
              content:
                  'You can choose what information to provide to CareCompanion and can change profile information through Edit Profile. '
                  'Optional features such as location access can be declined.',
            ),

            _buildSection(
              number: '9',
              title: 'Data Security',
              content:
                  'We take reasonable measures to protect information handled by the application. '
                  'However, no method of electronic storage or transmission can be guaranteed to be completely secure.',
            ),

            _buildSection(
              number: '10',
              title: 'Medical Disclaimer',
              content:
                  'CareCompanion does not diagnose, treat, cure, or prevent medical conditions. '
                  'Information and assessment results provided by the app are intended for educational and supportive purposes only. '
                  'If you have concerning or persistent symptoms, consult a qualified healthcare professional.',
            ),

            _buildSection(
              number: '11',
              title: 'Changes to This Policy',
              content:
                  'This Privacy Policy may be updated as CareCompanion develops and its features change. '
                  'Any updated version should be made available within the application.',
            ),

            _buildSection(
              number: '12',
              title: 'Contact Us',
              content:
                  'If you have questions or concerns about privacy or the information handled by CareCompanion, please use the Contact Us section available in Settings.',
            ),

            const SizedBox(height: AppSpacing.lg),

            const SupportCard(
              icon: Icons.privacy_tip_outlined,
              iconColor: AppColors.primary,
              title: 'Privacy matters',
              description:
                  'Please only provide information that you are comfortable storing in the application.',
            ),

            const SizedBox(height: AppSpacing.xl),

            Center(
              child: Text(
                'Last updated: September 2026',
                style: AppTextStyles.body.copyWith(
                  fontSize: 12,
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
        borderRadius: BorderRadius.circular(AppConstants.cardRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.shield_outlined,
            color: Colors.white,
            size: 34,
          ),
          const SizedBox(height: AppSpacing.sm),
          const Text(
            'Your Privacy',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'This policy explains what information CareCompanion handles and how it is used within the app.',
            style: AppTextStyles.body.copyWith(
              color: Colors.white,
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
          borderRadius: BorderRadius.circular(AppConstants.cardRadius),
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
                color: AppColors.primary.withValues(alpha: 0.1),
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

            const SizedBox(width: AppSpacing.sm),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.cardTitle,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    content,
                    style: AppTextStyles.body,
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