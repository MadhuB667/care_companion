import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../services/firestore_service.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../resources/medication_manager_screen.dart';
import '../resources/symptom_log_screen.dart';
import 'water_intake_screen.dart';

enum HealthHistoryType {
  assessments,
  mood,
  symptoms,
  water,
  medications,
  wellbeing,
}

class HealthHistoryScreen extends StatefulWidget {
  final HealthHistoryType type;

  const HealthHistoryScreen({
    super.key,
    required this.type,
  });

  @override
  State<HealthHistoryScreen> createState() =>
      _HealthHistoryScreenState();
}

class _HealthHistoryScreenState
    extends State<HealthHistoryScreen> {
  final FirestoreService _firestoreService =
      FirestoreService();

  static const String _symptomHistoryKey =
      'symptom_history';

  static const String _waterHistoryKey =
      'water_intake_history';

  static const String _medicationsKey =
      'care_companion_medications';

  static const String _intakeHistoryKey =
      'care_companion_medication_intake_history';

  static const String _breathingHistoryKey =
      'breathing_activity_history';

  static const String _soothingSoundHistoryKey =
      'soothing_sound_activity_history';

  bool _isLoading = true;
  String? _errorMessage;

  List<Map<String, dynamic>> _assessments = [];
  List<Map<String, dynamic>> _moodEntries = [];
  List<Map<String, String>> _symptomEntries = [];
  List<Map<String, String>> _waterEntries = [];

  List<_MedicationHistory> _medications = [];
  List<_MedicationIntakeHistory> _medicationIntakes = [];

  List<_WellbeingActivityHistory> _wellbeingActivities = [];

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  String get _title {
    switch (widget.type) {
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
    switch (widget.type) {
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
    switch (widget.type) {
      case HealthHistoryType.assessments:
        return 'Review your previous breast health assessments and the information recorded at each assessment.';
      case HealthHistoryType.mood:
        return 'Review your previous mood check-ins over time.';
      case HealthHistoryType.symptoms:
        return 'Review symptoms you have recorded and the dates they were logged.';
      case HealthHistoryType.water:
        return 'Review your water intake records over time.';
      case HealthHistoryType.medications:
        return 'Review your medicines and medication intake history over time.';
      case HealthHistoryType.wellbeing:
        return 'Review breathing exercises and soothing activities you have used.';
    }
  }

  String get _emptyTitle {
    switch (widget.type) {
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
    switch (widget.type) {
      case HealthHistoryType.assessments:
        return 'Your completed assessments will appear here so you can review them later.';
      case HealthHistoryType.mood:
        return 'Your mood check-ins will appear here after you start logging them.';
      case HealthHistoryType.symptoms:
        return 'Symptoms you record in CareCompanion will appear here.';
      case HealthHistoryType.water:
        return 'Your water intake records will appear here.';
      case HealthHistoryType.medications:
        return 'Your medicines and intake records will appear here.';
      case HealthHistoryType.wellbeing:
        return 'Breathing exercises and soothing activities you use will appear here.';
    }
  }

  Future<void> _loadHistory() async {
    if (mounted) {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });
    }

    try {
      switch (widget.type) {
        case HealthHistoryType.assessments:
          await _loadAssessments();
          break;

        case HealthHistoryType.mood:
          await _loadMood();
          break;

        case HealthHistoryType.symptoms:
          await _loadSymptoms();
          break;

        case HealthHistoryType.water:
          await _loadWater();
          break;

        case HealthHistoryType.medications:
          await _loadMedications();
          break;

        case HealthHistoryType.wellbeing:
          await _loadWellbeingActivities();
          break;
      }
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
        _errorMessage =
            'Unable to load your health history right now.';
      });
    }
  }

  Future<void> _loadAssessments() async {
    final user =
        Supabase.instance.client.auth.currentUser;

    if (user == null) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
        _errorMessage =
            'Please sign in to view your assessment history.';
      });

      return;
    }

    final assessments =
        await _firestoreService.getRiskAssessments(
      user.id,
    );

    if (!mounted) return;

    setState(() {
      _assessments = assessments;
      _isLoading = false;
    });
  }

  Future<void> _loadMood() async {
    final user =
        Supabase.instance.client.auth.currentUser;

    if (user == null) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
        _errorMessage =
            'Please sign in to view your mood history.';
      });

      return;
    }

    final moodEntries =
        await _firestoreService.getMoodCheckIns(
      user.id,
    );

    if (!mounted) return;

    setState(() {
      _moodEntries = moodEntries;
      _isLoading = false;
    });
  }

  Future<void> _loadSymptoms() async {
    final preferences =
        await SharedPreferences.getInstance();

    final entries =
        preferences.getStringList(
              _symptomHistoryKey,
            ) ??
            [];

    final history =
        <Map<String, String>>[];

    for (final entry in entries) {
      final parts = entry.split('|');

      if (parts.length < 3) {
        continue;
      }

      history.add({
        'timestamp': parts[0],
        'symptoms': parts[1],
        'notes': parts.sublist(2).join('|'),
      });
    }

    history.sort((a, b) {
      final first =
          DateTime.tryParse(a['timestamp'] ?? '');
      final second =
          DateTime.tryParse(b['timestamp'] ?? '');

      if (first == null || second == null) {
        return 0;
      }

      return second.compareTo(first);
    });

    if (!mounted) return;

    setState(() {
      _symptomEntries = history;
      _isLoading = false;
    });
  }

  Future<void> _loadWater() async {
    final preferences =
        await SharedPreferences.getInstance();

    final entries =
        preferences.getStringList(
              _waterHistoryKey,
            ) ??
            [];

    final history =
        <Map<String, String>>[];

    for (final entry in entries) {
      final parts = entry.split('|');

      if (parts.length < 2) {
        continue;
      }

      history.add({
        'timestamp': parts[0],
        'amount': parts[1],
      });
    }

    history.sort((a, b) {
      final first =
          DateTime.tryParse(a['timestamp'] ?? '');
      final second =
          DateTime.tryParse(b['timestamp'] ?? '');

      if (first == null || second == null) {
        return 0;
      }

      return second.compareTo(first);
    });

    if (!mounted) return;

    setState(() {
      _waterEntries = history;
      _isLoading = false;
    });
  }

  Future<void> _loadMedications() async {
    final preferences =
        await SharedPreferences.getInstance();

    final medicationData =
        preferences.getStringList(
              _medicationsKey,
            ) ??
            [];

    final intakeData =
        preferences.getStringList(
              _intakeHistoryKey,
            ) ??
            [];

    final medications =
        <_MedicationHistory>[];

    for (final entry in medicationData) {
      final medication =
          _MedicationHistory.fromStorage(entry);

      if (medication != null) {
        medications.add(medication);
      }
    }

    final intakes =
        <_MedicationIntakeHistory>[];

    for (final entry in intakeData) {
      final intake =
          _MedicationIntakeHistory.fromStorage(entry);

      if (intake != null) {
        intakes.add(intake);
      }
    }

    intakes.sort(
      (a, b) =>
          b.recordedAt.compareTo(
        a.recordedAt,
      ),
    );

    if (!mounted) return;

    setState(() {
      _medications = medications;
      _medicationIntakes = intakes;
      _isLoading = false;
    });
  }

  Future<void> _loadWellbeingActivities() async {
    final preferences =
        await SharedPreferences.getInstance();

    final breathingEntries =
        preferences.getStringList(
              _breathingHistoryKey,
            ) ??
            [];

    final soothingEntries =
        preferences.getStringList(
              _soothingSoundHistoryKey,
            ) ??
            [];

    final activities =
        <_WellbeingActivityHistory>[];

    for (final entry in breathingEntries) {
      final activity =
          _WellbeingActivityHistory.fromStorage(
        entry,
      );

      if (activity != null) {
        activities.add(activity);
      }
    }

    for (final entry in soothingEntries) {
      final activity =
          _WellbeingActivityHistory.fromStorage(
        entry,
      );

      if (activity != null) {
        activities.add(activity);
      }
    }

    activities.sort(
      (a, b) =>
          b.startedAt.compareTo(a.startedAt),
    );

    if (!mounted) return;

    setState(() {
      _wellbeingActivities = activities;
      _isLoading = false;
    });
  }

  String _formatDateTime(dynamic value) {
    if (value == null) {
      return 'Date not available';
    }

    final date = DateTime.tryParse(
      value.toString(),
    );

    if (date == null) {
      return value.toString();
    }

    final localDate = date.toLocal();

    final day =
        localDate.day.toString().padLeft(2, '0');

    final month =
        localDate.month.toString().padLeft(2, '0');

    final year =
        localDate.year.toString();

    final hour = localDate.hour == 0
        ? 12
        : localDate.hour > 12
            ? localDate.hour - 12
            : localDate.hour;

    final minute =
        localDate.minute.toString().padLeft(2, '0');

    final period =
        localDate.hour >= 12 ? 'PM' : 'AM';

    return '$day/$month/$year • '
        '$hour:$minute $period';
  }

  String _formatDuration(int seconds) {
    if (seconds < 60) {
      return '$seconds sec';
    }

    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;

    if (remainingSeconds == 0) {
      return '$minutes min';
    }

    return '$minutes min '
        '$remainingSeconds sec';
  }

  IconData _moodIcon(String mood) {
    switch (mood.toLowerCase()) {
      case 'low':
        return Icons.sentiment_dissatisfied_outlined;
      case 'okay':
        return Icons.sentiment_neutral_outlined;
      case 'good':
        return Icons.sentiment_satisfied_outlined;
      case 'great':
        return Icons.sentiment_very_satisfied_outlined;
      case 'tired':
        return Icons.bedtime_outlined;
      default:
        return Icons.mood_outlined;
    }
  }

  IconData _wellbeingIcon(
    String activityType,
  ) {
    switch (activityType) {
      case 'breathing':
        return Icons.air_outlined;
      case 'soothing_sound':
        return Icons.graphic_eq_rounded;
      default:
        return Icons.self_improvement_outlined;
    }
  }

  String _wellbeingTypeLabel(
    String activityType,
  ) {
    switch (activityType) {
      case 'breathing':
        return 'Breathing Exercise';
      case 'soothing_sound':
        return 'Soothing Sound';
      default:
        return 'Wellbeing Activity';
    }
  }

  void _openSymptomLogger() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const SymptomLogScreen(),
      ),
    );

    await _loadHistory();
  }

  void _openWaterIntake() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const WaterIntakeScreen(),
      ),
    );

    await _loadHistory();
  }

  void _openMedicationManager() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const MedicationManagerScreen(),
      ),
    );

    await _loadHistory();
  }

  void _showAssessmentDetails(
    Map<String, dynamic> assessment,
  ) {
    final answers = assessment['answers'];

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.background,
      builder: (sheetContext) {
        return SafeArea(
          child: DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.75,
            minChildSize: 0.45,
            maxChildSize: 0.95,
            builder: (
              context,
              scrollController,
            ) {
              return Material(
                color: AppColors.background,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(
                        AppSpacing.md,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Assessment Details',
                              style:
                                  AppTextStyles.sectionTitle,
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              Navigator.pop(
                                sheetContext,
                              );
                            },
                            icon: const Icon(
                              Icons.close,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: ListView(
                        controller:
                            scrollController,
                        padding:
                            const EdgeInsets.fromLTRB(
                          AppSpacing.md,
                          0,
                          AppSpacing.md,
                          AppSpacing.xl,
                        ),
                        children: [
                          _buildAssessmentSummary(
                            assessment,
                          ),
                          const SizedBox(
                            height: AppSpacing.lg,
                          ),
                          Text(
                            'Recorded Answers',
                            style:
                                AppTextStyles.sectionTitle,
                          ),
                          const SizedBox(
                            height: AppSpacing.sm,
                          ),
                          if (answers is Map &&
                              answers.isNotEmpty)
                            ...answers.entries.map(
                              (entry) =>
                                  _buildAnswerTile(
                                entry.key.toString(),
                                _answerValue(
                                  entry.value,
                                ),
                              ),
                            )
                          else
                            _buildNoAnswersMessage(),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  String _answerValue(dynamic value) {
    if (value == null) {
      return 'Not recorded';
    }

    if (value is List) {
      if (value.isEmpty) {
        return 'None selected';
      }

      return value.join(', ');
    }

    if (value is Map) {
      return value.entries
          .map(
            (entry) =>
                '${entry.key}: ${entry.value}',
          )
          .join('\n');
    }

    return value.toString();
  }

  Widget _buildAssessmentSummary(
    Map<String, dynamic> assessment,
  ) {
    final category =
        assessment['result_category'];

    final recommendation =
        assessment['recommendation'];

    final score =
        assessment['score'];

    final createdAt =
        assessment['created_at'];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(
        AppSpacing.lg,
      ),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.assignment_outlined,
                color: AppColors.primary,
              ),
              const SizedBox(
                width: AppSpacing.sm,
              ),
              Expanded(
                child: Text(
                  _formatDateTime(createdAt),
                  style: AppTextStyles.cardTitle,
                ),
              ),
            ],
          ),
          if (category != null &&
              category.toString().isNotEmpty) ...[
            const SizedBox(
              height: AppSpacing.md,
            ),
            Text(
              'Result',
              style: AppTextStyles.cardTitle,
            ),
            const SizedBox(
              height: AppSpacing.xs,
            ),
            Text(
              category.toString(),
              style: AppTextStyles.body,
            ),
          ],
          if (score != null) ...[
            const SizedBox(
              height: AppSpacing.md,
            ),
            Text(
              'Recorded Score',
              style: AppTextStyles.cardTitle,
            ),
            const SizedBox(
              height: AppSpacing.xs,
            ),
            Text(
              score.toString(),
              style: AppTextStyles.body,
            ),
          ],
          if (recommendation != null &&
              recommendation.toString().isNotEmpty) ...[
            const SizedBox(
              height: AppSpacing.md,
            ),
            Text(
              'Information',
              style: AppTextStyles.cardTitle,
            ),
            const SizedBox(
              height: AppSpacing.xs,
            ),
            Text(
              recommendation.toString(),
              style: AppTextStyles.body,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildAnswerTile(
    String question,
    String answer,
  ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        bottom: AppSpacing.sm,
      ),
      padding: const EdgeInsets.all(
        AppSpacing.md,
      ),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(
            question,
            style: AppTextStyles.cardTitle,
          ),
          const SizedBox(
            height: AppSpacing.xs,
          ),
          Text(
            answer,
            style: AppTextStyles.body,
          ),
        ],
      ),
    );
  }

  Widget _buildNoAnswersMessage() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(
        AppSpacing.lg,
      ),
      decoration: _cardDecoration(),
      child: Text(
        'No individual answers were recorded for this assessment.',
        textAlign: TextAlign.center,
        style: AppTextStyles.body,
      ),
    );
  }

  Widget _buildMoodHistory() {
    if (_moodEntries.isEmpty) {
      return _buildEmptyState();
    }

    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Mood Check-ins',
              style: AppTextStyles.sectionTitle,
            ),
            Text(
              '${_moodEntries.length}',
              style: AppTextStyles.body.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(
          height: AppSpacing.sm,
        ),
        ..._moodEntries.map(
          _buildMoodCard,
        ),
      ],
    );
  }

  Widget _buildMoodCard(
    Map<String, dynamic> entry,
  ) {
    final mood =
        entry['mood']?.toString() ??
            'Mood not recorded';

    final createdAt =
        entry['created_at'];

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        bottom: AppSpacing.sm,
      ),
      padding: const EdgeInsets.all(
        AppSpacing.md,
      ),
      decoration: _cardDecoration(),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(
              AppSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(
                alpha: 0.08,
              ),
              borderRadius:
                  BorderRadius.circular(14),
            ),
            child: Icon(
              _moodIcon(mood),
              color: AppColors.primary,
            ),
          ),
          const SizedBox(
            width: AppSpacing.sm,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  mood,
                  style: AppTextStyles.cardTitle,
                ),
                const SizedBox(
                  height: AppSpacing.xs,
                ),
                Text(
                  _formatDateTime(createdAt),
                  style: AppTextStyles.body,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSymptomHistory() {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: _openSymptomLogger,
            icon: const Icon(
              Icons.add,
            ),
            label: const Text(
              'Log Symptoms',
            ),
          ),
        ),
        const SizedBox(
          height: AppSpacing.lg,
        ),
        if (_symptomEntries.isEmpty)
          _buildEmptyState()
        else ...[
          Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Symptom Entries',
                style: AppTextStyles.sectionTitle,
              ),
              Text(
                '${_symptomEntries.length}',
                style: AppTextStyles.body.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(
            height: AppSpacing.sm,
          ),
          ..._symptomEntries.map(
            _buildSymptomCard,
          ),
        ],
      ],
    );
  }

  Widget _buildSymptomCard(
    Map<String, String> entry,
  ) {
    final timestamp =
        entry['timestamp'] ?? '';

    final symptoms =
        entry['symptoms'] ?? 'Not recorded';

    final notes =
        entry['notes'] ?? '';

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        bottom: AppSpacing.sm,
      ),
      padding: const EdgeInsets.all(
        AppSpacing.md,
      ),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.medical_information_outlined,
                color: AppColors.primary,
              ),
              const SizedBox(
                width: AppSpacing.sm,
              ),
              Expanded(
                child: Text(
                  _formatDateTime(timestamp),
                  style: AppTextStyles.cardTitle,
                ),
              ),
            ],
          ),
          const SizedBox(
            height: AppSpacing.sm,
          ),
          Text(
            symptoms,
            style: AppTextStyles.body.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (notes.isNotEmpty) ...[
            const SizedBox(
              height: AppSpacing.xs,
            ),
            Text(
              notes,
              style: AppTextStyles.body,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildWaterHistory() {
    if (_waterEntries.isEmpty) {
      return Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _openWaterIntake,
              icon: const Icon(
                Icons.add,
              ),
              label: const Text(
                'Log Water',
              ),
            ),
          ),
          const SizedBox(
            height: AppSpacing.lg,
          ),
          _buildEmptyState(),
        ],
      );
    }

    final todayTotal =
        _waterEntries.fold<int>(
      0,
      (total, entry) {
        final timestamp =
            entry['timestamp'] ?? '';

        final date =
            DateTime.tryParse(timestamp);

        if (date == null) {
          return total;
        }

        final localDate = date.toLocal();
        final now = DateTime.now();

        final isToday =
            localDate.year == now.year &&
            localDate.month == now.month &&
            localDate.day == now.day;

        if (!isToday) {
          return total;
        }

        return total +
            (int.tryParse(
                  entry['amount'] ?? '',
                ) ??
                0);
      },
    );

    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: _openWaterIntake,
            icon: const Icon(
              Icons.add,
            ),
            label: const Text(
              'Log Water',
            ),
          ),
        ),
        const SizedBox(
          height: AppSpacing.lg,
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(
            AppSpacing.lg,
          ),
          decoration: _cardDecoration(),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(
                  AppSpacing.sm,
                ),
                decoration: BoxDecoration(
                  color:
                      AppColors.secondary.withValues(
                    alpha: 0.15,
                  ),
                  borderRadius:
                      BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.water_drop_outlined,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(
                width: AppSpacing.md,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Today',
                      style:
                          AppTextStyles.cardTitle,
                    ),
                    const SizedBox(
                      height: AppSpacing.xs,
                    ),
                    Text(
                      '$todayTotal ml',
                      style:
                          AppTextStyles.sectionTitle,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(
          height: AppSpacing.lg,
        ),
        Row(
          mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Water Entries',
              style: AppTextStyles.sectionTitle,
            ),
            Text(
              '${_waterEntries.length}',
              style: AppTextStyles.body.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(
          height: AppSpacing.sm,
        ),
        ..._waterEntries.map(
          _buildWaterCard,
        ),
      ],
    );
  }

  Widget _buildWaterCard(
    Map<String, String> entry,
  ) {
    final amount =
        entry['amount'] ?? '0';

    final timestamp =
        entry['timestamp'] ?? '';

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        bottom: AppSpacing.sm,
      ),
      padding: const EdgeInsets.all(
        AppSpacing.md,
      ),
      decoration: _cardDecoration(),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.water_drop_outlined,
            color: AppColors.primary,
          ),
          const SizedBox(
            width: AppSpacing.sm,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  '$amount ml',
                  style: AppTextStyles.cardTitle,
                ),
                const SizedBox(
                  height: AppSpacing.xs,
                ),
                Text(
                  _formatDateTime(timestamp),
                  style: AppTextStyles.body,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMedicationHistory() {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: _openMedicationManager,
            icon: const Icon(
              Icons.medication_outlined,
            ),
            label: const Text(
              'Manage My Medicines',
            ),
          ),
        ),
        const SizedBox(
          height: AppSpacing.lg,
        ),
        if (_medications.isNotEmpty)
          _buildMedicationList()
        else
          _buildEmptyState(),
        const SizedBox(
          height: AppSpacing.xl,
        ),
        _buildMedicationIntakeHistory(),
      ],
    );
  }

  Widget _buildMedicationList() {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'My Medicines',
              style: AppTextStyles.sectionTitle,
            ),
            Text(
              '${_medications.length}',
              style: AppTextStyles.body.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(
          height: AppSpacing.sm,
        ),
        ..._medications.map(
          _buildMedicationCard,
        ),
      ],
    );
  }

  Widget _buildMedicationCard(
    _MedicationHistory medication,
  ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        bottom: AppSpacing.sm,
      ),
      padding: const EdgeInsets.all(
        AppSpacing.md,
      ),
      decoration: _cardDecoration(),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(
              AppSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(
                alpha: 0.08,
              ),
              borderRadius:
                  BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.medication_outlined,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(
            width: AppSpacing.sm,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  medication.name,
                  style: AppTextStyles.cardTitle,
                ),
                const SizedBox(
                  height: AppSpacing.xs,
                ),
                Text(
                  '${medication.dose} ${medication.unit}',
                  style: AppTextStyles.body,
                ),
                const SizedBox(
                  height: AppSpacing.xs,
                ),
                Text(
                  'Scheduled: '
                  '${_formatMedicationTime(medication.time)}',
                  style: AppTextStyles.body,
                ),
                if (medication.notes.isNotEmpty) ...[
                  const SizedBox(
                    height: AppSpacing.xs,
                  ),
                  Text(
                    medication.notes,
                    style: AppTextStyles.body,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMedicationIntakeHistory() {
    if (_medicationIntakes.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(
          AppSpacing.lg,
        ),
        decoration: _cardDecoration(),
        child: Column(
          children: [
            const Icon(
              Icons.history_outlined,
              color: AppColors.textSecondary,
            ),
            const SizedBox(
              height: AppSpacing.md,
            ),
            Text(
              'No intake records yet',
              textAlign: TextAlign.center,
              style: AppTextStyles.cardTitle,
            ),
            const SizedBox(
              height: AppSpacing.xs,
            ),
            Text(
              'Taken and missed medication events will appear here with their date and time.',
              textAlign: TextAlign.center,
              style: AppTextStyles.body,
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Medication Intake',
              style: AppTextStyles.sectionTitle,
            ),
            Text(
              '${_medicationIntakes.length}',
              style: AppTextStyles.body.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(
          height: AppSpacing.sm,
        ),
        ..._medicationIntakes.map(
          _buildMedicationIntakeCard,
        ),
      ],
    );
  }

  Widget _buildMedicationIntakeCard(
    _MedicationIntakeHistory intake,
  ) {
    final isTaken =
        intake.status.toLowerCase() == 'taken';

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        bottom: AppSpacing.sm,
      ),
      padding: const EdgeInsets.all(
        AppSpacing.md,
      ),
      decoration: _cardDecoration(),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Icon(
            isTaken
                ? Icons.check_circle_outline
                : Icons.cancel_outlined,
            color: isTaken
                ? AppColors.success
                : AppColors.error,
          ),
          const SizedBox(
            width: AppSpacing.sm,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  intake.medicationName,
                  style: AppTextStyles.cardTitle,
                ),
                const SizedBox(
                  height: AppSpacing.xs,
                ),
                Text(
                  isTaken ? 'Taken' : 'Missed',
                  style: AppTextStyles.body.copyWith(
                    color: isTaken
                        ? AppColors.success
                        : AppColors.error,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(
                  height: AppSpacing.xs,
                ),
                Text(
                  _formatDateTime(
                    intake.recordedAt,
                  ),
                  style: AppTextStyles.body,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatMedicationTime(String time) {
    final parts = time.split(':');

    if (parts.length != 2) {
      return time;
    }

    final hour = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);

    if (hour == null || minute == null) {
      return time;
    }

    final period = hour >= 12 ? 'PM' : 'AM';

    final displayHour =
        hour % 12 == 0 ? 12 : hour % 12;

    return '$displayHour:'
        '${minute.toString().padLeft(2, '0')} '
        '$period';
  }

  Widget _buildWellbeingHistory() {
    if (_wellbeingActivities.isEmpty) {
      return _buildEmptyState();
    }

    final breathingActivities =
        _wellbeingActivities
            .where(
              (activity) =>
                  activity.activityType ==
                  'breathing',
            )
            .toList();

    final soothingActivities =
        _wellbeingActivities
            .where(
              (activity) =>
                  activity.activityType ==
                  'soothing_sound',
            )
            .toList();

    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Wellbeing Activities',
              style: AppTextStyles.sectionTitle,
            ),
            Text(
              '${_wellbeingActivities.length}',
              style: AppTextStyles.body.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(
          height: AppSpacing.sm,
        ),
        if (breathingActivities.isNotEmpty) ...[
          Text(
            'Breathing Exercises',
            style: AppTextStyles.cardTitle,
          ),
          const SizedBox(
            height: AppSpacing.sm,
          ),
          ...breathingActivities.map(
            _buildWellbeingActivityCard,
          ),
        ],
        if (soothingActivities.isNotEmpty) ...[
          const SizedBox(
            height: AppSpacing.md,
          ),
          Text(
            'Soothing Sounds',
            style: AppTextStyles.cardTitle,
          ),
          const SizedBox(
            height: AppSpacing.sm,
          ),
          ...soothingActivities.map(
            _buildWellbeingActivityCard,
          ),
        ],
      ],
    );
  }

  Widget _buildWellbeingActivityCard(
    _WellbeingActivityHistory activity,
  ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        bottom: AppSpacing.sm,
      ),
      padding: const EdgeInsets.all(
        AppSpacing.md,
      ),
      decoration: _cardDecoration(),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(
              AppSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: AppColors.secondary.withValues(
                alpha: 0.12,
              ),
              borderRadius:
                  BorderRadius.circular(14),
            ),
            child: Icon(
              _wellbeingIcon(
                activity.activityType,
              ),
              color: AppColors.gradientEnd,
            ),
          ),
          const SizedBox(
            width: AppSpacing.sm,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  activity.activityName,
                  style: AppTextStyles.cardTitle,
                ),
                const SizedBox(
                  height: AppSpacing.xs,
                ),
                Text(
                  _wellbeingTypeLabel(
                    activity.activityType,
                  ),
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(
                  height: AppSpacing.xs,
                ),
                Text(
                  _formatDateTime(
                    activity.startedAt,
                  ),
                  style: AppTextStyles.body,
                ),
                const SizedBox(
                  height: AppSpacing.xs,
                ),
                Row(
                  children: [
                    Text(
                      _formatDuration(
                        activity.durationSeconds,
                      ),
                      style: AppTextStyles.body,
                    ),
                    const SizedBox(
                      width: AppSpacing.sm,
                    ),
                    Container(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.xs,
                      ),
                      decoration: BoxDecoration(
                        color: activity.completed
                            ? AppColors.success
                                .withValues(
                                alpha: 0.10,
                              )
                            : AppColors.warning
                                .withValues(
                                alpha: 0.12,
                              ),
                        borderRadius:
                            BorderRadius.circular(20),
                      ),
                      child: Text(
                        activity.completed
                            ? 'Completed'
                            : 'Stopped early',
                        style:
                            AppTextStyles.body.copyWith(
                          color: activity.completed
                              ? AppColors.success
                              : AppColors.warning,
                          fontWeight:
                              FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(
        AppSpacing.lg,
      ),
      decoration: _cardDecoration(),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(
                alpha: 0.08,
              ),
              borderRadius:
                  BorderRadius.circular(16),
            ),
            child: Icon(
              _icon,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(
            width: AppSpacing.sm,
          ),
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
      padding: const EdgeInsets.all(
        AppSpacing.lg,
      ),
      decoration: _cardDecoration(),
      child: Column(
        children: [
          Icon(
            _icon,
            color: AppColors.textSecondary,
          ),
          const SizedBox(
            height: AppSpacing.md,
          ),
          Text(
            _emptyTitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.cardTitle,
          ),
          const SizedBox(
            height: AppSpacing.xs,
          ),
          Text(
            _emptyDescription,
            textAlign: TextAlign.center,
            style: AppTextStyles.body,
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(
        AppSpacing.xl,
      ),
      decoration: _cardDecoration(),
      child: const Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  Widget _buildErrorState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(
        AppSpacing.lg,
      ),
      decoration: _cardDecoration(),
      child: Column(
        children: [
          const Icon(
            Icons.error_outline,
            color: AppColors.error,
          ),
          const SizedBox(
            height: AppSpacing.sm,
          ),
          Text(
            _errorMessage ??
                'Something went wrong.',
            textAlign: TextAlign.center,
            style: AppTextStyles.body,
          ),
          const SizedBox(
            height: AppSpacing.md,
          ),
          OutlinedButton.icon(
            onPressed: _loadHistory,
            icon: const Icon(
              Icons.refresh,
            ),
            label: const Text(
              'Try Again',
            ),
          ),
        ],
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(
        color: AppColors.border,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: _title,
        showBackButton: true,
      ),
      body: RefreshIndicator(
        onRefresh: _loadHistory,
        child: SingleChildScrollView(
          physics:
              const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(
            AppSpacing.screenPadding,
          ),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(
                height: AppSpacing.xl,
              ),
              _buildContent(),
              const SizedBox(
                height: AppSpacing.lg,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    if (_isLoading) {
      return _buildLoadingState();
    }

    if (_errorMessage != null) {
      return _buildErrorState();
    }

    switch (widget.type) {
      case HealthHistoryType.assessments:
        return _buildAssessmentHistory();

      case HealthHistoryType.mood:
        return _buildMoodHistory();

      case HealthHistoryType.symptoms:
        return _buildSymptomHistory();

      case HealthHistoryType.water:
        return _buildWaterHistory();

      case HealthHistoryType.medications:
        return _buildMedicationHistory();

      case HealthHistoryType.wellbeing:
        return _buildWellbeingHistory();
    }
  }

  Widget _buildAssessmentHistory() {
    if (_assessments.isEmpty) {
      return _buildEmptyState();
    }

    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Previous Assessments',
              style: AppTextStyles.sectionTitle,
            ),
            Text(
              '${_assessments.length}',
              style: AppTextStyles.body.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(
          height: AppSpacing.sm,
        ),
        ..._assessments.map(
          _buildAssessmentCard,
        ),
      ],
    );
  }

  Widget _buildAssessmentCard(
    Map<String, dynamic> assessment,
  ) {
    final category =
        assessment['result_category'];

    final recommendation =
        assessment['recommendation'];

    final createdAt =
        assessment['created_at'];

    String subtitle;

    if (category?.toString().isNotEmpty ==
        true) {
      subtitle = category.toString();
    } else if (recommendation
            ?.toString()
            .isNotEmpty ==
        true) {
      subtitle = recommendation.toString();
    } else {
      subtitle = 'Assessment completed';
    }

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        bottom: AppSpacing.sm,
      ),
      decoration: _cardDecoration(),
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
        leading: const Icon(
          Icons.assignment_outlined,
          color: AppColors.primary,
        ),
        title: Text(
          _formatDateTime(createdAt),
          style: AppTextStyles.cardTitle,
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(
            top: AppSpacing.xs,
          ),
          child: Text(
            subtitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.body,
          ),
        ),
        trailing: const Icon(
          Icons.chevron_right,
        ),
        onTap: () {
          _showAssessmentDetails(
            assessment,
          );
        },
      ),
    );
  }
}

class _MedicationHistory {
  final String id;
  final String name;
  final String dose;
  final String unit;
  final String time;
  final String notes;

  const _MedicationHistory({
    required this.id,
    required this.name,
    required this.dose,
    required this.unit,
    required this.time,
    required this.notes,
  });

  static _MedicationHistory? fromStorage(
    String value,
  ) {
    final parts = value.split('|');

    if (parts.length < 6) {
      return null;
    }

    return _MedicationHistory(
      id: _decode(parts[0]),
      name: _decode(parts[1]),
      dose: _decode(parts[2]),
      unit: _decode(parts[3]),
      time: _decode(parts[4]),
      notes: _decode(parts[5]),
    );
  }

  static String _decode(String value) {
    return value
        .replaceAll('%7C', '|')
        .replaceAll('%25', '%');
  }
}

class _MedicationIntakeHistory {
  final String id;
  final String medicationId;
  final String medicationName;
  final String status;
  final DateTime recordedAt;

  const _MedicationIntakeHistory({
    required this.id,
    required this.medicationId,
    required this.medicationName,
    required this.status,
    required this.recordedAt,
  });

  static _MedicationIntakeHistory? fromStorage(
    String value,
  ) {
    final parts = value.split('|');

    if (parts.length < 5) {
      return null;
    }

    final date = DateTime.tryParse(
      _decode(parts[4]),
    );

    if (date == null) {
      return null;
    }

    return _MedicationIntakeHistory(
      id: _decode(parts[0]),
      medicationId: _decode(parts[1]),
      medicationName: _decode(parts[2]),
      status: _decode(parts[3]),
      recordedAt: date,
    );
  }

  static String _decode(String value) {
    return value
        .replaceAll('%7C', '|')
        .replaceAll('%25', '%');
  }
}

class _WellbeingActivityHistory {
  final String activityType;
  final String activityName;
  final DateTime startedAt;
  final DateTime endedAt;
  final int durationSeconds;
  final bool completed;

  const _WellbeingActivityHistory({
    required this.activityType,
    required this.activityName,
    required this.startedAt,
    required this.endedAt,
    required this.durationSeconds,
    required this.completed,
  });

  static _WellbeingActivityHistory? fromStorage(
    String value,
  ) {
    final parts = value.split('|');

    if (parts.length < 6) {
      return null;
    }

    final startedAt =
        DateTime.tryParse(parts[2]);

    final endedAt =
        DateTime.tryParse(parts[3]);

    final durationSeconds =
        int.tryParse(parts[4]);

    final completed =
        bool.tryParse(parts[5]);

    if (startedAt == null ||
        endedAt == null ||
        durationSeconds == null ||
        completed == null) {
      return null;
    }

    return _WellbeingActivityHistory(
      activityType: parts[0],
      activityName: parts[1],
      startedAt: startedAt,
      endedAt: endedAt,
      durationSeconds: durationSeconds,
      completed: completed,
    );
  }
}