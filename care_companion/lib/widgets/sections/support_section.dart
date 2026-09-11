import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';

class SupportItem {
  final String title;
  final String subtitle;
  final String actionText;
  final IconData actionIcon;
  final VoidCallback? onPressed;

  const SupportItem({
    required this.title,
    required this.subtitle,
    required this.actionText,
    required this.actionIcon,
    this.onPressed,
  });
}

class SupportSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<SupportItem> items;

  const SupportSection({
    super.key,
    required this.title,
    required this.icon,
    required this.items,
  });

  Future<void> _handleAction(
    BuildContext context,
    SupportItem item,
  ) async {
    // If a custom action was provided, use it.
    if (item.onPressed != null) {
      item.onPressed!();
      return;
    }

    // Handle phone numbers.
    if (item.actionText.toLowerCase() == 'call') {
      final phoneNumber = item.subtitle.replaceAll(
        RegExp(r'[^0-9+]'),
        '',
      );

      final uri = Uri.parse('tel:$phoneNumber');

      try {
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri);
        } else {
          if (!context.mounted) return;

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Unable to open the phone dialer.'),
            ),
          );
        }
      } catch (_) {
        if (!context.mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Unable to make the call.'),
          ),
        );
      }

      return;
    }

    // Handle website actions.
    if (item.actionText.toLowerCase() == 'visit') {
      Uri? uri;

      if (item.title == 'Friends2Support') {
        uri = Uri.parse('https://friends2support.org/');
      }

      if (uri == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Website link is not available yet.'),
          ),
        );
        return;
      }

      try {
        if (await canLaunchUrl(uri)) {
          await launchUrl(
            uri,
            mode: LaunchMode.externalApplication,
          );
        } else {
          if (!context.mounted) return;

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Unable to open the website.'),
            ),
          );
        }
      } catch (_) {
        if (!context.mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Unable to open the website.'),
          ),
        );
      }

      return;
    }

    // Handle navigation actions.
    if (item.actionText.toLowerCase() == 'navigate') {
      final encodedPlace = Uri.encodeComponent(
        '${item.title}, ${item.subtitle}, India',
      );

      final uri = Uri.parse(
        'https://www.google.com/maps/search/?api=1&query=$encodedPlace',
      );

      try {
        if (await canLaunchUrl(uri)) {
          await launchUrl(
            uri,
            mode: LaunchMode.externalApplication,
          );
        } else {
          if (!context.mounted) return;

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Unable to open maps.'),
            ),
          );
        }
      } catch (_) {
        if (!context.mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Unable to open maps.'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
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
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: AppColors.primary,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  title,
                  style: AppTextStyles.cardTitle,
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.md),

          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            separatorBuilder: (_, _) => Divider(
              color: AppColors.border,
            ),
            itemBuilder: (context, index) {
              final item = items[index];

              return Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: AppSpacing.sm,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.subtitle,
                            style: AppTextStyles.body,
                          ),
                        ],
                      ),
                    ),

                    TextButton.icon(
                      onPressed: () {
                        _handleAction(context, item);
                      },
                      icon: Icon(
                        item.actionIcon,
                        color: AppColors.primary,
                        size: 18,
                      ),
                      label: Text(
                        item.actionText,
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}