import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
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
          'Unable to open your email app.',
        );
      }
    } catch (_) {
      if (context.mounted) {
        _showMessage(
          context,
          'Unable to open your email app.',
        );
      }
    }
  }

  // ============================================================
  // COPY EMAIL
  // ============================================================

  Future<void> _copyEmail(BuildContext context) async {
    await Clipboard.setData(
      const ClipboardData(
        text: 'support@carecompanion.app',
      ),
    );

    if (context.mounted) {
      _showMessage(
        context,
        'Support email copied.',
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
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: const CustomAppBar(
        title: 'Contact Us',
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
                  borderRadius: BorderRadius.circular(24),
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

                    const Text(
                      'We’re here to help',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    const SizedBox(height: AppSpacing.sm),

                    Text(
                      'Have a question, feedback, or privacy concern? '
                      'Reach out to the CareCompanion support team.',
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
                'General Support',
                style: AppTextStyles.sectionTitle,
              ),

              const SizedBox(height: AppSpacing.sm),

              _ContactCard(
                icon: Icons.email_outlined,
                title: 'General Support',
                description:
                    'For questions about using CareCompanion or its features.',
                actionText: 'Email Support',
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
                title: 'Feedback',
                description:
                    'Share suggestions or tell us how we can improve the app.',
                actionText: 'Send Feedback',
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
                title: 'Privacy Questions',
                description:
                    'Contact us if you have questions about your information '
                    'or privacy.',
                actionText: 'Contact Privacy Support',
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
                'Support Email',
                style: AppTextStyles.sectionTitle,
              ),

              const SizedBox(height: AppSpacing.sm),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(18),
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

                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Email us',
                            style: TextStyle(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'support@carecompanion.app',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),

                    IconButton(
                      tooltip: 'Copy email',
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
                  borderRadius: BorderRadius.circular(18),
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

                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Need immediate help?',
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),

                          SizedBox(height: 6),

                          Text(
                            'If you are experiencing a medical emergency '
                            'or are in immediate danger, contact local '
                            'emergency services or seek urgent medical care.',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 13,
                              height: 1.45,
                            ),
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
                text: 'Go to Hotline',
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
                    'CareCompanion provides educational information '
                    'and support resources. It does not replace '
                    'professional medical or mental health care.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                      height: 1.5,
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
        borderRadius: BorderRadius.circular(18),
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
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.sm),

          Text(
            description,
            style: const TextStyle(
              fontSize: 13,
              height: 1.45,
              color: AppColors.textSecondary,
            ),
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