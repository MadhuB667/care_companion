import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(
        title: 'Help Center',
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWelcomeCard(),

            const SizedBox(height: 28),

            const Text(
              'Frequently Asked Questions',
              style: AppTextStyles.sectionTitle,
            ),

            const SizedBox(height: 12),

            _buildFaq(
              question: 'What is CareCompanion?',
              answer:
                  'CareCompanion is a supportive health and wellbeing platform designed to provide breast health awareness, educational resources, mental wellbeing support, and access to relevant support services.',
            ),

            _buildFaq(
              question: 'Does CareCompanion diagnose breast cancer?',
              answer:
                  'No. CareCompanion does not diagnose breast cancer or any other medical condition. The breast health questionnaire is an educational tool and should not be used as a medical diagnosis. If you notice a new or persistent breast change, consult a qualified healthcare professional.',
            ),

            _buildFaq(
              question: 'How does the breast health questionnaire work?',
              answer:
                  'The questionnaire asks a series of questions about your age, symptoms, previous breast conditions, family history, pregnancy history, menopause, hormone replacement therapy, and screening history. Some questions appear based on your previous answers.',
            ),

            _buildFaq(
              question: 'What should I do if I have a concerning symptom?',
              answer:
                  'CareCompanion cannot determine the cause of a symptom. If you have a new, unusual, or persistent breast change, arrange an evaluation with a qualified healthcare professional. For a medical emergency, contact your local emergency service immediately.',
            ),

            _buildFaq(
              question: 'What is the Mental Wellbeing section?',
              answer:
                  'The Mental Wellbeing section provides supportive activities and educational resources, including mood check-ins, breathing exercises, stress guidance, anxiety resources, and information about professional support.',
            ),

            _buildFaq(
              question: 'How do I contact a support service?',
              answer:
                  'Open the Hotline section from the bottom navigation. Depending on the service, you can use the Call, Visit, or Navigate buttons to access the relevant service.',
            ),

            _buildFaq(
              question: 'Can I change my profile information?',
              answer:
                  'Yes. Open your profile from the top-right profile icon, go to Settings, and select Edit Profile. You can update your name, age, blood group, and email address.',
            ),

            _buildFaq(
              question: 'Can I change my notification preferences?',
              answer:
                  'Yes. Go to Settings → Notification Preferences. You can control the notification categories available in the app.',
            ),

            _buildFaq(
              question: 'How do I change the language?',
              answer:
                  'Go to Settings → Language and select your preferred language. Your selection is saved on the device.',
            ),

            _buildFaq(
              question: 'Is location permission required?',
              answer:
                  'No. Location access is optional. If enabled, it can help with finding nearby healthcare facilities and relevant services. You can manage location permissions through your device settings.',
            ),

            _buildFaq(
              question: 'How do I log out?',
              answer:
                  'Open Settings from your profile icon and select Logout. You will be asked to confirm before your session is ended.',
            ),

            const SizedBox(height: 28),

            _buildEmergencyCard(),

            const SizedBox(height: 28),

            _buildContactCard(context),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeCard() {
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
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.support_agent_rounded,
            color: Colors.white,
            size: 38,
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'How can we help?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Find answers to common questions about CareCompanion and its features.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFaq({
    required String question,
    required String answer,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Theme(
        data: ThemeData(
          dividerColor: Colors.transparent,
        ),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 4,
          ),
          childrenPadding: const EdgeInsets.fromLTRB(
            18,
            0,
            18,
            18,
          ),
          iconColor: AppColors.primary,
          collapsedIconColor: AppColors.textSecondary,
          title: Text(
            question,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                answer,
                style: AppTextStyles.body.copyWith(
                  height: 1.55,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmergencyCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF0F2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFF4B6C2),
        ),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.warning_amber_rounded,
            color: AppColors.error,
            size: 28,
          ),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Need emergency help?',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'CareCompanion is not an emergency medical service. Contact your local emergency service or go to the nearest emergency department when immediate medical attention is required.',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.chat_bubble_outline_rounded,
            color: AppColors.primary,
            size: 30,
          ),

          const SizedBox(height: 12),

          const Text(
            'Still need help?',
            style: AppTextStyles.cardTitle,
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 6),

          const Text(
            'Visit Contact Us in Settings if you have questions or need additional support.',
            textAlign: TextAlign.center,
            style: AppTextStyles.body,
          ),

          const SizedBox(height: 16),

          OutlinedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.primary,
              side: const BorderSide(
                color: AppColors.primary,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 12,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: const Text(
              'Back to Settings',
              style: TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}