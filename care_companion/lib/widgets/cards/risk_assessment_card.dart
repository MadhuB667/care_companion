import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../buttons/primary_gradient_button.dart';

class RiskAssessmentCard extends StatelessWidget {
  final VoidCallback onPressed;

  const RiskAssessmentCard({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7FA),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.15),
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -10,
            bottom: -10,
            child: Icon(
              Icons.analytics_outlined,
              size: 120,
              color: AppColors.primary.withValues(alpha: 0.08),
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: .1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  "NEW ANALYSIS TOOL",
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.md),

              const Text(
                "Understand Your Risk,\nSecure Your Future",
                style: AppTextStyles.pageTitle,
              ),

              const SizedBox(height: AppSpacing.sm),

              const Text(
                "Our advanced Breast Cancer Risk Analysis tool uses clinical guidelines to help you understand your personal health profile.",
                style: AppTextStyles.body,
              ),

              const SizedBox(height: AppSpacing.lg),

              SizedBox(
                width: 190,
                child: PrimaryGradientButton(
                  text: "Take Risk Assessment",
                  onPressed: onPressed,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}