import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import 'package:care_companion/core/localization/app_localizations.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/buttons/primary_gradient_button.dart';
import '../../widgets/cards/support_card.dart';
import '../../widgets/common/custom_text_field.dart';

class WaterIntakeScreen extends StatefulWidget {
  const WaterIntakeScreen({super.key});

  @override
  State<WaterIntakeScreen> createState() => _WaterIntakeScreenState();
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

    final storedEntries = preferences.getStringList(_historyKey) ?? [];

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

    final storedEntries = preferences.getStringList(_historyKey) ?? [];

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

    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.waterLoggedSuccess(amount)),
      ),
    );
  }

  Future<void> _addCustomAmount() async {
    final controller = TextEditingController();
    final l10n = AppLocalizations.of(context);

    final amount = await showDialog<int>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(l10n.addWaterTitle),
          content: CustomTextField(
            controller: controller,
            keyboardType: TextInputType.number,
            labelText: l10n.amountInMlLabel,
            hintText: l10n.amountHint,
            textInputAction: TextInputAction.done,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: Text(l10n.cancelButton),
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
              child: Text(l10n.addBtn),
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

        return total + (int.tryParse(entry['amount'] ?? '') ?? 0);
      },
    );
  }

  List<Map<String, String>> get _todayEntries {
    return _entries
        .where(
          (entry) => _isToday(entry['timestamp'] ?? ''),
        )
        .toList();
  }

  String _formatDateTime(String timestamp) {
    final date = DateTime.tryParse(timestamp);

    if (date == null) {
      return AppLocalizations.of(context).dateNotAvailable;
    }

    final localDate = date.toLocal();

    final day = localDate.day.toString().padLeft(2, '0');

    final month = localDate.month.toString().padLeft(2, '0');

    final year = localDate.year.toString();

    final hour = localDate.hour == 0
        ? 12
        : localDate.hour > 12
            ? localDate.hour - 12
            : localDate.hour;

    final minute = localDate.minute.toString().padLeft(2, '0');

    final period = localDate.hour >= 12 ? 'PM' : 'AM';

    return '$day/$month/$year ÃƒÂ¢Ã¢â€šÂ¬Ã‚Â¢ $hour:$minute $period';
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppConstants.cardRadius),
      border: Border.all(
        color: AppColors.border,
      ),
    );
  }

  Widget _buildSummary(AppLocalizations l10n) {
    return SupportCard(
      icon: Icons.water_drop_outlined,
      iconColor: AppColors.primary,
      title: l10n.todayWaterTotal(_todayTotal),
      description: l10n.todayWaterEntriesCount(_todayEntries.length),
    );
  }

  Widget _buildQuickAmounts(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.logWaterTitle,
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
            text: l10n.enterCustomAmountBtn,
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
        crossAxisAlignment: CrossAxisAlignment.start,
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
              crossAxisAlignment: CrossAxisAlignment.start,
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

  Widget _buildHistory(AppLocalizations l10n) {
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
              l10n.noWaterEntriesTitle,
              textAlign: TextAlign.center,
              style: AppTextStyles.cardTitle,
            ),
            const SizedBox(
              height: AppSpacing.xs,
            ),
            Text(
              l10n.noWaterEntriesDesc,
              textAlign: TextAlign.center,
              style: AppTextStyles.body,
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.historySectionTitle,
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
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: l10n.waterIntakeTitle,
        showBackButton: true,
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : RefreshIndicator(
              onRefresh: _loadEntries,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(
                  AppSpacing.screenPadding,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSummary(l10n),
                    const SizedBox(
                      height: AppSpacing.xl,
                    ),
                    _buildQuickAmounts(l10n),
                    const SizedBox(
                      height: AppSpacing.xl,
                    ),
                    _buildHistory(l10n),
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