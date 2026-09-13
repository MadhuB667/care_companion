import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/buttons/primary_gradient_button.dart';

class WaterIntakeScreen extends StatefulWidget {
  const WaterIntakeScreen({super.key});

  @override
  State<WaterIntakeScreen> createState() =>
      _WaterIntakeScreenState();
}

class _WaterIntakeScreenState extends State<WaterIntakeScreen> {
  static const String _historyKey = 'water_intake_history';

  final List<int> _quickAmounts = [150, 250, 350, 500];

  List<Map<String, String>> _entries = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadEntries();
  }

  Future<void> _loadEntries() async {
    final preferences = await SharedPreferences.getInstance();

    final storedEntries =
        preferences.getStringList(_historyKey) ?? [];

    final entries = <Map<String, String>>[];

    for (final entry in storedEntries) {
      final parts = entry.split('|');

      if (parts.length < 2) {
        continue;
      }

      entries.add({
        'timestamp': parts[0],
        'amount': parts[1],
      });
    }

    entries.sort((a, b) {
      final first = DateTime.tryParse(a['timestamp'] ?? '');
      final second = DateTime.tryParse(b['timestamp'] ?? '');

      if (first == null || second == null) {
        return 0;
      }

      return second.compareTo(first);
    });

    if (!mounted) return;

    setState(() {
      _entries = entries;
      _isLoading = false;
    });
  }

  Future<void> _saveEntry(int amount) async {
    final preferences = await SharedPreferences.getInstance();

    final timestamp = DateTime.now().toIso8601String();

    final storedEntries =
        preferences.getStringList(_historyKey) ?? [];

    storedEntries.add('$timestamp|$amount');

    await preferences.setStringList(
      _historyKey,
      storedEntries,
    );

    if (!mounted) return;

    setState(() {
      _entries.insert(0, {
        'timestamp': timestamp,
        'amount': amount.toString(),
      });
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$amount ml of water logged.'),
      ),
    );
  }

  Future<void> _addCustomAmount() async {
    final controller = TextEditingController();

    final amount = await showDialog<int>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Add Water'),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Amount in ml',
              hintText: 'e.g. 300',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final value = int.tryParse(
                  controller.text.trim(),
                );

                if (value == null || value <= 0) {
                  return;
                }

                Navigator.pop(dialogContext, value);
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );

    controller.dispose();

    if (amount == null) {
      return;
    }

    await _saveEntry(amount);
  }

  bool _isToday(String timestamp) {
    final date = DateTime.tryParse(timestamp);

    if (date == null) {
      return false;
    }

    final localDate = date.toLocal();
    final now = DateTime.now();

    return localDate.year == now.year &&
        localDate.month == now.month &&
        localDate.day == now.day;
  }

  int get _todayTotal {
    return _entries.fold<int>(
      0,
      (total, entry) {
        final timestamp = entry['timestamp'];

        if (timestamp == null || !_isToday(timestamp)) {
          return total;
        }

        return total +
            (int.tryParse(entry['amount'] ?? '') ?? 0);
      },
    );
  }

  List<Map<String, String>> get _todayEntries {
    return _entries
        .where(
          (entry) =>
              _isToday(entry['timestamp'] ?? ''),
        )
        .toList();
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

    final year = localDate.year.toString();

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

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(
        color: AppColors.border,
      ),
    );
  }

  Widget _buildSummary() {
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
            padding: const EdgeInsets.all(
              AppSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: AppColors.secondary.withValues(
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
                  style: AppTextStyles.cardTitle,
                ),
                const SizedBox(
                  height: AppSpacing.xs,
                ),
                Text(
                  '$_todayTotal ml',
                  style: AppTextStyles.sectionTitle,
                ),
                Text(
                  '${_todayEntries.length} '
                  '${_todayEntries.length == 1 ? 'entry' : 'entries'}',
                  style: AppTextStyles.body,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAmounts() {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Text(
          'Log Water',
          style: AppTextStyles.sectionTitle,
        ),
        const SizedBox(
          height: AppSpacing.sm,
        ),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: _quickAmounts.map(
            (amount) {
              return OutlinedButton(
                onPressed: () => _saveEntry(amount),
                child: Text('$amount ml'),
              );
            },
          ).toList(),
        ),
        const SizedBox(
          height: AppSpacing.md,
        ),
        SizedBox(
          width: double.infinity,
          child: PrimaryGradientButton(
            text: 'Enter Custom Amount',
            onPressed: _addCustomAmount,
          ),
        ),
      ],
    );
  }

  Widget _buildEntryCard(
    Map<String, String> entry,
  ) {
    final amount = entry['amount'] ?? '0';
    final timestamp = entry['timestamp'] ?? '';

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

  Widget _buildHistory() {
    if (_entries.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(
          AppSpacing.lg,
        ),
        decoration: _cardDecoration(),
        child: Column(
          children: [
            const Icon(
              Icons.water_drop_outlined,
              color: AppColors.textSecondary,
            ),
            const SizedBox(
              height: AppSpacing.md,
            ),
            Text(
              'No water entries yet',
              textAlign: TextAlign.center,
              style: AppTextStyles.cardTitle,
            ),
            const SizedBox(
              height: AppSpacing.xs,
            ),
            Text(
              'Your water intake records will appear here.',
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
        Text(
          'History',
          style: AppTextStyles.sectionTitle,
        ),
        const SizedBox(
          height: AppSpacing.sm,
        ),
        ..._entries.map(_buildEntryCard),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(
        title: 'Water Intake',
        showBackButton: true,
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : RefreshIndicator(
              onRefresh: _loadEntries,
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
                    _buildSummary(),
                    const SizedBox(
                      height: AppSpacing.xl,
                    ),
                    _buildQuickAmounts(),
                    const SizedBox(
                      height: AppSpacing.xl,
                    ),
                    _buildHistory(),
                    const SizedBox(
                      height: AppSpacing.xl,
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}