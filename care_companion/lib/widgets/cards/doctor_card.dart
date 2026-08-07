import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';

class DoctorCard extends StatelessWidget {
  final bool hasDoctor;

  const DoctorCard({
    super.key,
    this.hasDoctor = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.15),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: hasDoctor ? _doctorDetails() : _emptyState(),
    );
  }

  Widget _doctorDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(Icons.person, color: AppColors.primary),
            SizedBox(width: AppSpacing.sm),
            Text(
              "My Doctor",
              style: AppTextStyles.cardTitle,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        const Text(
          "Dr. Sarah Thomas",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        const Text(
          "Medical Oncologist",
          style: AppTextStyles.body,
        ),
        const SizedBox(height: AppSpacing.lg),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.call),
            label: const Text("Call Doctor"),
          ),
        ),
      ],
    );
  }

  Widget _emptyState() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(Icons.person_outline, color: AppColors.primary),
            SizedBox(width: AppSpacing.sm),
            Text(
              "My Doctor",
              style: AppTextStyles.cardTitle,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        const Text(
          "No doctor added yet.",
          style: AppTextStyles.body,
        ),
        const SizedBox(height: AppSpacing.lg),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () {
              // TODO: Navigate to Add Doctor screen
            },
            icon: const Icon(Icons.add),
            label: const Text("Add Doctor"),
          ),
        ),
      ],
    );
  }
}