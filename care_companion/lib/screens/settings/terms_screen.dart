import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import 'package:care_companion/core/localization/app_localizations.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/cards/support_card.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: l10n.termsOfServiceTitle,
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
              title: l10n.termsSection1Title,
              content: l10n.termsSection1Content,
            ),

            _buildSection(
              number: '2',
              title: l10n.termsSection2Title,
              content: l10n.termsSection2Content,
            ),

            _buildSection(
              number: '3',
              title: l10n.termsSection3Title,
              content: l10n.termsSection3Content,
            ),

            _buildSection(
              number: '4',
              title: l10n.termsSection4Title,
              content: l10n.termsSection4Content,
            ),

            _buildSection(
              number: '5',
              title: l10n.termsSection5Title,
              content: l10n.termsSection5Content,
            ),

            _buildSection(
              number: '6',
              title: l10n.termsSection6Title,
              content: l10n.termsSection6Content,
            ),

            _buildSection(
              number: '7',
              title: l10n.termsSection7Title,
              content: l10n.termsSection7Content,
            ),

            _buildSection(
              number: '8',
              title: l10n.termsSection8Title,
              content: l10n.termsSection8Content,
            ),

            _buildSection(
              number: '9',
              title: l10n.termsSection9Title,
              content: l10n.termsSection9Content,
            ),

            _buildSection(
              number: '10',
              title: l10n.termsSection10Title,
              content: l10n.termsSection10Content,
            ),

            _buildSection(
              number: '11',
              title: l10n.termsSection11Title,
              content: l10n.termsSection11Content,
            ),

            _buildSection(
              number: '12',
              title: l10n.termsSection12Title,
              content: l10n.termsSection12Content,
            ),

            _buildSection(
              number: '13',
              title: l10n.contactUsTitle,
              content: l10n.termsSection13Content,
            ),

            const SizedBox(height: AppSpacing.lg),

            SupportCard(
              icon: Icons.gavel_rounded,
              iconColor: AppColors.primary,
              title: l10n.useCareCompanionResponsiblyTitle,
              description: l10n.useCareCompanionResponsiblyDesc,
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
            Icons.description_outlined,
            color: Colors.white,
            size: 34,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            l10n.termsOfServiceTitle,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            l10n.termsIntroSubtitle,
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