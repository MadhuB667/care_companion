import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';

class SymptomLogScreen extends StatefulWidget {
  const SymptomLogScreen({super.key});

  @override
  State<SymptomLogScreen> createState() =>
      _SymptomLogScreenState();
}

class _SymptomLogScreenState
    extends State<SymptomLogScreen> {
  static const String _historyKey =
      'symptom_history';

  final TextEditingController _notesController =
      TextEditingController();

  final List<String> _symptoms = const [
    'New lump or thickening',
    'Breast pain',
    'Change in breast size or shape',
    'Skin changes',
    'Nipple changes',
    'Nipple discharge',
    'Underarm lump or swelling',
    'Redness or irritation',
    'Fatigue',
    'Nausea',
    'Mouth changes',
    'Hair changes',
    'Other',
  ];

  final Set<String> _selectedSymptoms = {};

  List<Map<String, String>> _history = [];

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _loadHistory() async {
    final preferences =
        await SharedPreferences.getInstance();

    final entries =
        preferences.getStringList(
          _historyKey,
        ) ??
        [];

    final history = <Map<String, String>>[];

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

    if (!mounted) return;

    setState(() {
      _history = history.reversed.toList();
    });
  }

  Future<void> _saveEntry() async {
    if (_selectedSymptoms.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please select at least one symptom.',
          ),
        ),
      );
      return;
    }

    final preferences =
        await SharedPreferences.getInstance();

    final history =
        preferences.getStringList(
          _historyKey,
        ) ??
        [];

    final timestamp =
        DateTime.now().toIso8601String();

    final symptoms =
        _selectedSymptoms.join(', ');

    final notes =
        _notesController.text.trim();

    history.add(
      [
        timestamp,
        symptoms,
        notes,
      ].join('|'),
    );

    await preferences.setStringList(
      _historyKey,
      history,
    );

    _notesController.clear();

    if (!mounted) return;

    setState(() {
      _selectedSymptoms.clear();
    });

    await _loadHistory();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Symptom entry saved.',
        ),
      ),
    );
  }

  String _formatDateTime(String timestamp) {
    final date = DateTime.tryParse(timestamp);

    if (date == null) {
      return 'Date not available';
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(
        title: 'Log Symptoms',
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(
          AppSpacing.screenPadding,
        ),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            _buildIntroCard(),
            const SizedBox(
              height: AppSpacing.xl,
            ),
            Text(
              'What are you experiencing?',
              style: AppTextStyles.sectionTitle,
            ),
            const SizedBox(
              height: AppSpacing.sm,
            ),
            _buildSymptomSelector(),
            const SizedBox(
              height: AppSpacing.lg,
            ),
            Text(
              'Notes',
              style: AppTextStyles.sectionTitle,
            ),
            const SizedBox(
              height: AppSpacing.sm,
            ),
            _buildNotesField(),
            const SizedBox(
              height: AppSpacing.lg,
            ),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _saveEntry,
                icon: const Icon(
                  Icons.save_outlined,
                ),
                label: const Text(
                  'Save Symptom Entry',
                ),
              ),
            ),
            const SizedBox(
              height: AppSpacing.xxl,
            ),
            if (_history.isNotEmpty) ...[
              Text(
                'Recent Entries',
                style: AppTextStyles.sectionTitle,
              ),
              const SizedBox(
                height: AppSpacing.sm,
              ),
              ..._history.map(
                _buildHistoryCard,
              ),
            ],
            const SizedBox(
              height: AppSpacing.lg,
            ),
            Text(
              'A symptom log is for tracking and discussion with your healthcare team. It does not diagnose a condition.',
              textAlign: TextAlign.center,
              style: AppTextStyles.body,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIntroCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(
        AppSpacing.lg,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Row(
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
              'Record symptoms when they occur. Each entry is saved with its date and time so you can review changes over time or discuss them with your healthcare team.',
              style: AppTextStyles.body,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSymptomSelector() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(
        AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Column(
        children: _symptoms.map(
          (symptom) {
            final selected =
                _selectedSymptoms.contains(
              symptom,
            );

            return CheckboxListTile(
              value: selected,
              onChanged: (value) {
                setState(() {
                  if (value == true) {
                    _selectedSymptoms.add(
                      symptom,
                    );
                  } else {
                    _selectedSymptoms.remove(
                      symptom,
                    );
                  }
                });
              },
              title: Text(
                symptom,
                style: AppTextStyles.body,
              ),
              activeColor: AppColors.primary,
              contentPadding: EdgeInsets.zero,
              controlAffinity:
                  ListTileControlAffinity.leading,
            );
          },
        ).toList(),
      ),
    );
  }

  Widget _buildNotesField() {
    return TextField(
      controller: _notesController,
      minLines: 3,
      maxLines: 6,
      textCapitalization:
          TextCapitalization.sentences,
      decoration: const InputDecoration(
        hintText:
            'Add anything else you would like to remember...',
        border: OutlineInputBorder(),
      ),
    );
  }

  Widget _buildHistoryCard(
    Map<String, String> entry,
  ) {
    final symptoms =
        entry['symptoms'] ?? 'Not recorded';

    final notes =
        entry['notes'] ?? '';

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
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.event_note_outlined,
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
}