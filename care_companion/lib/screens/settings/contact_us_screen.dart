import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import 'package:care_companion/core/localization/app_localizations.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/buttons/primary_gradient_button.dart';

class ContactUsScreen extends StatelessWidget {
  final VoidCallback? onGoToHotline;

  const ContactUsScreen({
    super.key,
    this.onGoToHotline,
  });

  // ============================================================
  // OPEN EMAIL
  // ============================================================

  Future<void> _sendEmail(
    BuildContext context, {
    required String subject,
  }) async {
    final l10n = AppLocalizations.of(context);
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'support@carecompanion.app',
      queryParameters: {
        'subject': subject,
      },
    );

    try {
      final bool launched = await launchUrl(emailUri);

      if (!launched && context.mounted) {
        _showMessage(
          context,
          l10n.unableToOpenEmailApp,
        );
      }
    } catch (_) {
      if (context.mounted) {
        _showMessage(
          context,
          l10n.unableToOpenEmailApp,
        );
      }
    }
  }

  // ============================================================
  // COPY EMAIL
  // ============================================================

  Future<void> _copyEmail(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    await Clipboard.setData(
      const ClipboardData(
        text: 'support@carecompanion.app',
      ),
    );

    if (context.mounted) {
      _showMessage(
        context,
        l10n.supportEmailCopied,
      );
    }
  }

  // ============================================================
  // SHOW MESSAGE
  // ============================================================

  void _showMessage(
    BuildContext context,
    String message,
  ) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: l10n.contactUsTitle,
        showBackButton: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ========================================================
              // HEADER
              // ========================================================

              Container(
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
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.support_agent_rounded,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      l10n.wereHereToHelp,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      l10n.contactUsHeaderDesc,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.92),
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              // ========================================================
              // GENERAL SUPPORT
              // ========================================================

              Text(
                l10n.generalSupportTitle,
                style: AppTextStyles.sectionTitle,
              ),

              const SizedBox(height: AppSpacing.sm),

              _ContactCard(
                icon: Icons.email_outlined,
                title: l10n.generalSupportTitle,
                description: l10n.generalSupportDesc,
                actionText: l10n.emailSupportBtn,
                onTap: () {
                  _sendEmail(
                    context,
                    subject: 'CareCompanion Support',
                  );
                },
              ),

              const SizedBox(height: AppSpacing.md),

              // ========================================================
              // FEEDBACK
              // ========================================================

              _ContactCard(
                icon: Icons.feedback_outlined,
                title: l10n.feedbackTitle,
                description: l10n.feedbackDesc,
                actionText: l10n.sendFeedbackBtn,
                onTap: () {
                  _sendEmail(
                    context,
                    subject: 'CareCompanion Feedback',
                  );
                },
              ),

              const SizedBox(height: AppSpacing.md),

              // ========================================================
              // PRIVACY
              // ========================================================

              _ContactCard(
                icon: Icons.privacy_tip_outlined,
                title: l10n.privacyQuestionsTitle,
                description: l10n.privacyQuestionsDesc,
                actionText: l10n.contactPrivacySupportBtn,
                onTap: () {
                  _sendEmail(
                    context,
                    subject: 'CareCompanion Privacy Question',
                  );
                },
              ),

              const SizedBox(height: AppSpacing.xl),

              // ========================================================
              // SUPPORT EMAIL
              // ========================================================

              Text(
                l10n.supportEmailSectionTitle,
                style: AppTextStyles.sectionTitle,
              ),

              const SizedBox(height: AppSpacing.sm),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppConstants.cardRadius),
                  border: Border.all(
                    color: AppColors.border,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(
                          alpha: 0.10,
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.mail_outline_rounded,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.emailUsTitle,
                            style: AppTextStyles.body.copyWith(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            'support@carecompanion.app',
                            style: AppTextStyles.body.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: l10n.copyEmailTooltip,
                      onPressed: () {
                        _copyEmail(context);
                      },
                      icon: const Icon(
                        Icons.copy_rounded,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              // ========================================================
              // EMERGENCY NOTICE
              // ========================================================

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.error.withValues(
                    alpha: 0.08,
                  ),
                  borderRadius: BorderRadius.circular(AppConstants.cardRadius),
                  border: Border.all(
                    color: AppColors.error.withValues(
                      alpha: 0.20,
                    ),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.warning_amber_rounded,
                      color: AppColors.error,
                      size: 26,
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.needImmediateHelpTitle,
                            style: AppTextStyles.cardTitle.copyWith(
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            l10n.emergencyDisclaimerDesc,
                            style: AppTextStyles.body,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              // ========================================================
              // GO TO HOTLINE
              // ========================================================

              PrimaryGradientButton(
                text: l10n.goToHotlineBtn,
                icon: Icons.call_rounded,
                onPressed: () {
                  onGoToHotline?.call();
                },
              ),

              const SizedBox(height: AppSpacing.lg),

              // ========================================================
              // DISCLAIMER
              // ========================================================

              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                  ),
                  child: Text(
                    l10n.contactUsDisclaimer,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body.copyWith(
                      fontSize: 12,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.xxl),
            ],
          ),
        ),
      ),
    );
  }
}

// ======================================================================
// CONTACT CARD
// ======================================================================

class _ContactCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final String actionText;
  final VoidCallback onTap;

  const _ContactCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.actionText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.cardRadius),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: AppColors.secondary.withValues(
                    alpha: 0.15,
                  ),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: AppColors.primary,
                  size: 24,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  title,
                  style: AppTextStyles.cardTitle,
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.sm),

          Text(
            description,
            style: AppTextStyles.body,
          ),

          const SizedBox(height: AppSpacing.md),

          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: onTap,
              icon: const Icon(
                Icons.email_outlined,
                size: 18,
              ),
              label: Text(actionText),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: const BorderSide(
                  color: AppColors.primary,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}