import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/buttons/primary_gradient_button.dart';
import '../../widgets/cards/support_card.dart';
import '../../widgets/common/custom_text_field.dart';
import '../settings/settings_screen.dart';

class MedicationManagerScreen extends StatefulWidget {
  const MedicationManagerScreen({super.key});

  @override
  State<MedicationManagerScreen> createState() =>
      _MedicationManagerScreenState();
}

class _MedicationManagerScreenState
    extends State<MedicationManagerScreen> {
  static const String _medicationsKey =
      'care_companion_medications';

  static const String _intakeHistoryKey =
      'care_companion_medication_intake_history';

  List<_Medication> _medications = [];
  List<_MedicationIntake> _intakeHistory = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final preferences =
        await SharedPreferences.getInstance();

    final medicationData =
        preferences.getStringList(_medicationsKey) ?? [];

    final intakeData =
        preferences.getStringList(_intakeHistoryKey) ?? [];

    final medications = <_Medication>[];

    for (final entry in medicationData) {
      final medication = _Medication.fromStorage(entry);

      if (medication != null) {
        medications.add(medication);
      }
    }

    final intakeHistory = <_MedicationIntake>[];

    for (final entry in intakeData) {
      final intake = _MedicationIntake.fromStorage(entry);

      if (intake != null) {
        intakeHistory.add(intake);
      }
    }

    if (!mounted) return;

    setState(() {
      _medications = medications;
      _intakeHistory = intakeHistory;
    });
  }

  Future<void> _saveMedications() async {
    final preferences =
        await SharedPreferences.getInstance();

    await preferences.setStringList(
      _medicationsKey,
      _medications
          .map((medication) => medication.toStorage())
          .toList(),
    );
  }

  Future<void> _saveIntakeHistory() async {
    final preferences =
        await SharedPreferences.getInstance();

    await preferences.setStringList(
      _intakeHistoryKey,
      _intakeHistory
          .map((intake) => intake.toStorage())
          .toList(),
    );
  }

  Future<void> _addMedication() async {
    final medication = await showDialog<_Medication>(
      context: context,
      builder: (_) => const _MedicationDialog(),
    );

    if (medication == null) return;

    setState(() {
      _medications.add(medication);
    });

    await _saveMedications();
  }

  Future<void> _editMedication(
    _Medication medication,
  ) async {
    final updated = await showDialog<_Medication>(
      context: context,
      builder: (_) => _MedicationDialog(
        existingMedication: medication,
      ),
    );

    if (updated == null) return;

    final index = _medications.indexWhere(
      (item) => item.id == medication.id,
    );

    if (index == -1) return;

    setState(() {
      _medications[index] = updated;
    });

    await _saveMedications();
  }

  Future<void> _deleteMedication(
    _Medication medication,
  ) async {
    final shouldDelete =
        await showDialog<bool>(
          context: context,
          builder: (dialogContext) {
            return AlertDialog(
              backgroundColor: AppColors.surface,
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(AppConstants.cardRadius),
              ),
              title: const Text('Delete medication?'),
              content: Text(
                'Remove ${medication.name} from your medication list?',
                style: AppTextStyles.body,
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(
                      dialogContext,
                      false,
                    );
                  },
                  child: Text(
                    'Cancel',
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(
                      dialogContext,
                      true,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.error,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        AppConstants.buttonRadius,
                      ),
                    ),
                  ),
                  child: const Text('Delete'),
                ),
              ],
            );
          },
        ) ??
        false;

    if (!shouldDelete) return;

    setState(() {
      _medications.removeWhere(
        (item) => item.id == medication.id,
      );
    });

    await _saveMedications();
  }

  Future<void> _recordIntake(
    _Medication medication,
    String status,
  ) async {
    final intake = _MedicationIntake(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      medicationId: medication.id,
      medicationName: medication.name,
      status: status,
      recordedAt: DateTime.now(),
    );

    setState(() {
      _intakeHistory.add(intake);
    });

    await _saveIntakeHistory();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          status == 'taken'
              ? '${medication.name} marked as taken.'
              : '${medication.name} marked as missed.',
        ),
      ),
    );
  }

  bool _hasTodayStatus(
    String medicationId,
    String status,
  ) {
    final today = _todayKey();

    return _intakeHistory.any(
      (intake) =>
          intake.medicationId == medicationId &&
          intake.status == status &&
          _dateKey(intake.recordedAt) == today,
    );
  }

  String _todayKey() {
    return _dateKey(DateTime.now());
  }

  String _dateKey(DateTime date) {
    return '${date.year.toString().padLeft(4, '0')}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
  }

  List<_MedicationIntake> _todayHistory() {
    final today = _todayKey();

    return _intakeHistory
        .where(
          (intake) =>
              _dateKey(intake.recordedAt) == today,
        )
        .toList()
      ..sort(
        (a, b) =>
            b.recordedAt.compareTo(a.recordedAt),
      );
  }

  String _formatTime(String time) {
    final parts = time.split(':');

    if (parts.length != 2) return time;

    final hour = int.tryParse(parts[0]);

    final minute = int.tryParse(parts[1]);

    if (hour == null || minute == null) {
      return time;
    }

    final period = hour >= 12 ? 'PM' : 'AM';

    final displayHour =
        hour % 12 == 0 ? 12 : hour % 12;

    return '$displayHour:${minute.toString().padLeft(2, '0')} $period';
  }

  @override
  Widget build(BuildContext context) {
    final todayHistory = _todayHistory();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: 'Medication',
        showBackButton: true,
        showProfile: true,
        onProfilePressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const SettingsScreen(),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addMedication,
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Add Medicine'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenPadding,
            AppSpacing.sm,
            AppSpacing.screenPadding,
            AppSpacing.xl,
          ),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                'My Medicines',
                style: AppTextStyles.sectionTitle,
              ),

              const SizedBox(
                height: AppSpacing.xs,
              ),

              Text(
                'Keep medicines prescribed by your healthcare '
                'team in one place and record your intake.',
                style: AppTextStyles.body,
              ),

              const SizedBox(
                height: AppSpacing.xl,
              ),

              if (_medications.isEmpty)
                _EmptyMedicationCard(
                  onAdd: _addMedication,
                )
              else
                ..._medications.map(
                  (medication) => Padding(
                    padding: const EdgeInsets.only(
                      bottom: AppSpacing.md,
                    ),
                    child: _MedicationCard(
                      medication: medication,
                      formattedTime:
                          _formatTime(
                        medication.time,
                      ),
                      takenToday: _hasTodayStatus(
                        medication.id,
                        'taken',
                      ),
                      missedToday: _hasTodayStatus(
                        medication.id,
                        'missed',
                      ),
                      onTaken: () {
                        _recordIntake(
                          medication,
                          'taken',
                        );
                      },
                      onMissed: () {
                        _recordIntake(
                          medication,
                          'missed',
                        );
                      },
                      onEdit: () {
                        _editMedication(
                          medication,
                        );
                      },
                      onDelete: () {
                        _deleteMedication(
                          medication,
                        );
                      },
                    ),
                  ),
                ),

              if (_medications.isNotEmpty) ...[
                const SizedBox(
                  height: AppSpacing.lg,
                ),

                Text(
                  'Todayâ€™s Intake',
                  style: AppTextStyles.sectionTitle,
                ),

                const SizedBox(
                  height: AppSpacing.sm,
                ),

                if (todayHistory.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(
                      AppSpacing.lg,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(
                        AppConstants.cardRadius,
                      ),
                      border: Border.all(
                        color: AppColors.border,
                      ),
                    ),
                    child: Text(
                      'No medication intake has been recorded today.',
                      style: AppTextStyles.body,
                    ),
                  )
                else
                  ...todayHistory.map(
                    (intake) => Padding(
                      padding: const EdgeInsets.only(
                        bottom: AppSpacing.sm,
                      ),
                      child: _IntakeHistoryCard(
                        intake: intake,
                      ),
                    ),
                  ),
              ],

              const SizedBox(
                height: AppSpacing.xl,
              ),

              const SupportCard(
                icon: Icons.info_outline,
                iconColor: AppColors.primary,
                title: 'Prescription Notice',
                description:
                    'Only add medicines and schedules provided '
                    'by your healthcare team. CareCompanion does '
                    'not prescribe, recommend, or change medication.',
              ),

              const SizedBox(
                height: 90,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Medication {
  final String id;
  final String name;
  final String dose;
  final String unit;
  final String time;
  final String notes;

  const _Medication({
    required this.id,
    required this.name,
    required this.dose,
    required this.unit,
    required this.time,
    required this.notes,
  });

  String toStorage() {
    return [
      id,
      name,
      dose,
      unit,
      time,
      notes,
    ].map(_encode).join('|');
  }

  static _Medication? fromStorage(
    String value,
  ) {
    final parts = value.split('|');

    if (parts.length < 6) return null;

    return _Medication(
      id: _decode(parts[0]),
      name: _decode(parts[1]),
      dose: _decode(parts[2]),
      unit: _decode(parts[3]),
      time: _decode(parts[4]),
      notes: _decode(parts[5]),
    );
  }

  static String _encode(String value) {
    return value
        .replaceAll('%', '%25')
        .replaceAll('|', '%7C');
  }

  static String _decode(String value) {
    return value
        .replaceAll('%7C', '|')
        .replaceAll('%25', '%');
  }
}

class _MedicationIntake {
  final String id;
  final String medicationId;
  final String medicationName;
  final String status;
  final DateTime recordedAt;

  const _MedicationIntake({
    required this.id,
    required this.medicationId,
    required this.medicationName,
    required this.status,
    required this.recordedAt,
  });

  String toStorage() {
    return [
      id,
      medicationId,
      medicationName,
      status,
      recordedAt.toIso8601String(),
    ].map(_encode).join('|');
  }

  static _MedicationIntake? fromStorage(
    String value,
  ) {
    final parts = value.split('|');

    if (parts.length < 5) return null;

    final date = DateTime.tryParse(
      _decode(parts[4]),
    );

    if (date == null) return null;

    return _MedicationIntake(
      id: _decode(parts[0]),
      medicationId: _decode(parts[1]),
      medicationName: _decode(parts[2]),
      status: _decode(parts[3]),
      recordedAt: date,
    );
  }

  static String _encode(String value) {
    return value
        .replaceAll('%', '%25')
        .replaceAll('|', '%7C');
  }

  static String _decode(String value) {
    return value
        .replaceAll('%7C', '|')
        .replaceAll('%25', '%');
  }
}

class _MedicationDialog extends StatefulWidget {
  final _Medication? existingMedication;

  const _MedicationDialog({
    this.existingMedication,
  });

  @override
  State<_MedicationDialog> createState() =>
      _MedicationDialogState();
}

class _MedicationDialogState
    extends State<_MedicationDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _doseController;
  late final TextEditingController _unitController;
  late final TextEditingController _notesController;

  TimeOfDay _selectedTime = TimeOfDay.now();

  @override
  void initState() {
    super.initState();

    final medication =
        widget.existingMedication;

    _nameController = TextEditingController(
      text: medication?.name ?? '',
    );

    _doseController = TextEditingController(
      text: medication?.dose ?? '',
    );

    _unitController = TextEditingController(
      text: medication?.unit ?? '',
    );

    _notesController = TextEditingController(
      text: medication?.notes ?? '',
    );

    if (medication != null) {
      final parts = medication.time.split(':');

      if (parts.length == 2) {
        final hour = int.tryParse(parts[0]);
        final minute = int.tryParse(parts[1]);

        if (hour != null && minute != null) {
          _selectedTime = TimeOfDay(
            hour: hour,
            minute: minute,
          );
        }
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _doseController.dispose();
    _unitController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _selectTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );

    if (time == null) return;

    setState(() {
      _selectedTime = time;
    });
  }

  void _save() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final medication =
        widget.existingMedication;

    final result = _Medication(
      id: medication?.id ??
          DateTime.now()
              .microsecondsSinceEpoch
              .toString(),
      name: _nameController.text.trim(),
      dose: _doseController.text.trim(),
      unit: _unitController.text.trim(),
      time: '${_selectedTime.hour.toString().padLeft(2, '0')}:'
          '${_selectedTime.minute.toString().padLeft(2, '0')}',
      notes: _notesController.text.trim(),
    );

    Navigator.pop(context, result);
  }

  @override
  Widget build(BuildContext context) {
    final editing =
        widget.existingMedication != null;

    return AlertDialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(AppConstants.cardRadius),
      ),
      title: Text(
        editing
            ? 'Edit Medicine'
            : 'Add Medicine',
        style: AppTextStyles.cardTitle.copyWith(
          color: AppColors.textPrimary,
        ),
      ),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomTextField(
                controller: _nameController,
                labelText: 'Medicine name',
                hintText: 'Enter prescribed medicine',
                textInputAction: TextInputAction.next,
                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty) {
                    return 'Enter the medicine name';
                  }

                  return null;
                },
              ),

              const SizedBox(
                height: AppSpacing.sm,
              ),

              CustomTextField(
                controller: _doseController,
                labelText: 'Dose',
                hintText: 'For example, 1 or 500',
                keyboardType:
                    const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                textInputAction: TextInputAction.next,
                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty) {
                    return 'Enter the dose';
                  }

                  return null;
                },
              ),

              const SizedBox(
                height: AppSpacing.sm,
              ),

              CustomTextField(
                controller: _unitController,
                labelText: 'Unit',
                hintText: 'For example, tablet or mg',
                textInputAction: TextInputAction.next,
                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty) {
                    return 'Enter the unit';
                  }

                  return null;
                },
              ),

              const SizedBox(
                height: AppSpacing.sm,
              ),

              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(
                  Icons.schedule_outlined,
                  color: AppColors.primary,
                ),
                title: Text(
                  'When to take',
                  style: AppTextStyles.body.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Text(
                  _selectedTime.format(context),
                  style: AppTextStyles.body,
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                ),
                onTap: _selectTime,
              ),

              const SizedBox(
                height: AppSpacing.xs,
              ),

              CustomTextField(
                controller: _notesController,
                labelText: 'Notes (optional)',
                hintText: 'Add your own notes',
                maxLines: 3,
                textInputAction: TextInputAction.done,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text(
            'Cancel',
            style: AppTextStyles.body.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        ElevatedButton(
          onPressed: _save,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                AppConstants.buttonRadius,
              ),
            ),
          ),
          child: Text(
            editing ? 'Save Changes' : 'Add',
            style: AppTextStyles.body.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class _MedicationCard extends StatelessWidget {
  final _Medication medication;
  final String formattedTime;
  final bool takenToday;
  final bool missedToday;
  final VoidCallback onTaken;
  final VoidCallback onMissed;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _MedicationCard({
    required this.medication,
    required this.formattedTime,
    required this.takenToday,
    required this.missedToday,
    required this.onTaken,
    required this.onMissed,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(
        AppSpacing.lg,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.cardRadius),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(
                    alpha: 0.08,
                  ),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.medication_outlined,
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

                    Row(
                      children: [
                        const Icon(
                          Icons.schedule_outlined,
                          size: 18,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(
                          width: AppSpacing.xs,
                        ),
                        Text(
                          formattedTime,
                          style: AppTextStyles.body,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'edit') {
                    onEdit();
                  } else if (value == 'delete') {
                    onDelete();
                  }
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(
                    value: 'edit',
                    child: Text('Edit'),
                  ),
                  PopupMenuItem(
                    value: 'delete',
                    child: Text('Delete'),
                  ),
                ],
              ),
            ],
          ),

          if (medication.notes.isNotEmpty) ...[
            const SizedBox(
              height: AppSpacing.md,
            ),
            Text(
              medication.notes,
              style: AppTextStyles.body,
            ),
          ],

          const SizedBox(
            height: AppSpacing.md,
          ),

          if (takenToday)
            const _StatusMessage(
              icon: Icons.check_circle_outline,
              message: 'Recorded as taken today.',
            )
          else if (missedToday)
            const _StatusMessage(
              icon: Icons.info_outline,
              message: 'Recorded as missed today.',
            )
          else
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onMissed,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.error,
                      side: const BorderSide(color: AppColors.error),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppConstants.buttonRadius,
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                      ),
                    ),
                    icon: const Icon(
                      Icons.close,
                    ),
                    label: const Text(
                      'Missed',
                    ),
                  ),
                ),

                const SizedBox(
                  width: AppSpacing.sm,
                ),

                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: onTaken,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppConstants.buttonRadius,
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                      ),
                    ),
                    icon: const Icon(
                      Icons.check,
                    ),
                    label: const Text(
                      'Taken',
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _StatusMessage extends StatelessWidget {
  final IconData icon;
  final String message;

  const _StatusMessage({
    required this.icon,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(
        AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(
          alpha: 0.06,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppColors.primary,
          ),
          const SizedBox(
            width: AppSpacing.sm,
          ),
          Expanded(
            child: Text(
              message,
              style: AppTextStyles.body.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _IntakeHistoryCard extends StatelessWidget {
  final _MedicationIntake intake;

  const _IntakeHistoryCard({
    required this.intake,
  });

  @override
  Widget build(BuildContext context) {
    final taken = intake.status == 'taken';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(
        AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Row(
        children: [
          Icon(
            taken
                ? Icons.check_circle_outline
                : Icons.cancel_outlined,
            color: taken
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
                  taken ? 'Taken' : 'Missed',
                  style: AppTextStyles.body,
                ),
              ],
            ),
          ),

          Text(
            TimeOfDay.fromDateTime(
              intake.recordedAt,
            ).format(context),
            style: AppTextStyles.body,
          ),
        ],
      ),
    );
  }
}

class _EmptyMedicationCard extends StatelessWidget {
  final VoidCallback onAdd;

  const _EmptyMedicationCard({
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(
        AppSpacing.xl,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.cardRadius),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.medication_outlined,
            color: AppColors.primary,
            size: 42,
          ),

          const SizedBox(
            height: AppSpacing.md,
          ),

          Text(
            'No medicines added yet',
            style: AppTextStyles.cardTitle,
            textAlign: TextAlign.center,
          ),

          const SizedBox(
            height: AppSpacing.xs,
          ),

          Text(
            'Add medicines prescribed by your healthcare team '
            'to keep your schedule and intake records together.',
            style: AppTextStyles.body,
            textAlign: TextAlign.center,
          ),

          const SizedBox(
            height: AppSpacing.lg,
          ),

          PrimaryGradientButton(
            text: 'Add Medicine',
            icon: Icons.add,
            onPressed: onAdd,
          ),
        ],
      ),
    );
  }
}