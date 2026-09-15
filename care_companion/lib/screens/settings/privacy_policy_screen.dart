import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import 'package:care_companion/core/localization/app_localizations.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/cards/support_card.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: l10n.privacyPolicyTitle,
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildIntro(l10n),

            const SizedBox(height: AppSpacing.lg),

            _buildSection(
              number: '1',
              title: l10n.privacySection1Title,
              content: l10n.privacySection1Content,
            ),

            _buildSection(
              number: '2',
              title: l10n.privacySection2Title,
              content: l10n.privacySection2Content,
            ),

            _buildSection(
              number: '3',
              title: l10n.privacySection3Title,
              content: l10n.privacySection3Content,
            ),

            _buildSection(
              number: '4',
              title: l10n.privacySection4Title,
              content: l10n.privacySection4Content,
            ),

            _buildSection(
              number: '5',
              title: l10n.privacySection5Title,
              content: l10n.privacySection5Content,
            ),

            _buildSection(
              number: '6',
              title: l10n.privacySection6Title,
              content: l10n.privacySection6Content,
            ),

            _buildSection(
              number: '7',
              title: l10n.privacySection7Title,
              content: l10n.privacySection7Content,
            ),

            _buildSection(
              number: '8',
              title: l10n.privacySection8Title,
              content: l10n.privacySection8Content,
            ),

            _buildSection(
              number: '9',
              title: l10n.privacySection9Title,
              content: l10n.privacySection9Content,
            ),

            _buildSection(
              number: '10',
              title: l10n.privacySection10Title,
              content: l10n.privacySection10Content,
            ),

            _buildSection(
              number: '11',
              title: l10n.privacySection11Title,
              content: l10n.privacySection11Content,
            ),

            _buildSection(
              number: '12',
              title: l10n.contactUsTitle,
              content: l10n.privacySection12Content,
            ),

            const SizedBox(height: AppSpacing.lg),

            SupportCard(
              icon: Icons.privacy_tip_outlined,
              iconColor: AppColors.primary,
              title: l10n.privacyMattersTitle,
              description: l10n.privacyMattersDesc,
            ),

            const SizedBox(height: AppSpacing.xl),

            Center(
              child: Text(
                l10n.lastUpdatedSeptember2026,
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

  Widget _buildIntro(AppLocalizations l10n) {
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
          Text(
            l10n.privacyPolicyTitle,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            l10n.privacyIntroSubtitle,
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