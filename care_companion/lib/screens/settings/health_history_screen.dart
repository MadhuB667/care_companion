import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';

enum HealthHistoryType {
  assessments,
  mood,
  symptoms,
  water,
  medications,
  wellbeing,
}

class HealthHistoryScreen extends StatelessWidget {
  final HealthHistoryType type;

  const HealthHistoryScreen({
    super.key,
    required this.type,
  });

  String get _title {
    switch (type) {
      case HealthHistoryType.assessments:
        return 'Assessment History';
      case HealthHistoryType.mood:
        return 'Mood History';
      case HealthHistoryType.symptoms:
        return 'Symptom History';
      case HealthHistoryType.water:
        return 'Water Intake';
      case HealthHistoryType.medications:
        return 'Medication History';
      case HealthHistoryType.wellbeing:
        return 'Wellbeing History';
    }
  }

  IconData get _icon {
    switch (type) {
      case HealthHistoryType.assessments:
        return Icons.assignment_outlined;
      case HealthHistoryType.mood:
        return Icons.mood_outlined;
      case HealthHistoryType.symptoms:
        return Icons.medical_information_outlined;
      case HealthHistoryType.water:
        return Icons.water_drop_outlined;
      case HealthHistoryType.medications:
        return Icons.medication_outlined;
      case HealthHistoryType.wellbeing:
        return Icons.self_improvement_outlined;
    }
  }

  String get _description {
    switch (type) {
      case HealthHistoryType.assessments:
        return 'Review your previous breast health assessments and the information recorded at each assessment.';
      case HealthHistoryType.mood:
        return 'Review your previous mood check-ins over time.';
      case HealthHistoryType.symptoms:
        return 'Review symptoms you have recorded and the dates they were logged.';
      case HealthHistoryType.water:
        return 'Review your water intake records over time.';
      case HealthHistoryType.medications:
        return 'Review your medication records and medication intake history.';
      case HealthHistoryType.wellbeing:
        return 'Review breathing exercises and soothing activities you have used.';
    }
  }

  String get _emptyTitle {
    switch (type) {
      case HealthHistoryType.assessments:
        return 'No assessments yet';
      case HealthHistoryType.mood:
        return 'No mood entries yet';
      case HealthHistoryType.symptoms:
        return 'No symptoms logged yet';
      case HealthHistoryType.water:
        return 'No water entries yet';
      case HealthHistoryType.medications:
        return 'No medication history yet';
      case HealthHistoryType.wellbeing:
        return 'No wellbeing activities yet';
    }
  }

  String get _emptyDescription {
    switch (type) {
      case HealthHistoryType.assessments:
        return 'Your completed assessments will appear here so you can review them later.';
      case HealthHistoryType.mood:
        return 'Your mood check-ins will appear here after you start logging them.';
      case HealthHistoryType.symptoms:
        return 'Symptoms you record in CareCompanion will appear here.';
      case HealthHistoryType.water:
        return 'Your water intake records will appear here.';
      case HealthHistoryType.medications:
        return 'Your medication records and intake logs will appear here.';
      case HealthHistoryType.wellbeing:
        return 'Breathing exercises and soothing activities you use will appear here.';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: _title,
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: AppSpacing.xl),
            _buildEmptyState(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: const Color(0xFFFDF1F4),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              _icon,
              color: AppColors.primary,
              size: 27,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              _description,
              style: AppTextStyles.body,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: 36,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Column(
        children: [
          Icon(
            _icon,
            size: 46,
            color: AppColors.textSecondary,
          ),
          const SizedBox(height: 16),
          Text(
            _emptyTitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.cardTitle,
          ),
          const SizedBox(height: 8),
          Text(
            _emptyDescription,
            textAlign: TextAlign.center,
            style: AppTextStyles.body,
          ),
        ],
      ),
    );
  }
}