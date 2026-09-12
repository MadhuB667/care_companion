import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/localization/app_localizations.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../main.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  static const String _languageKey = 'selected_language';

  String _selectedLanguage = 'English (US)';
  bool _isLoading = true;

  final List<String> _languages = const [
    'English (US)',
    'Hindi',
    'Telugu',
  ];

  @override
  void initState() {
    super.initState();
    _loadLanguage();
  }

  Future<void> _loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();

    if (!mounted) return;

    setState(() {
      _selectedLanguage =
          prefs.getString(_languageKey) ?? 'English (US)';
      _isLoading = false;
    });
  }

  Locale _localeFromLanguage(String language) {
    switch (language) {
      case 'Hindi':
        return const Locale('hi');

      case 'Telugu':
        return const Locale('te');

      default:
        return const Locale('en');
    }
  }

  Future<void> _selectLanguage(String language) async {
    setState(() {
      _selectedLanguage = language;
    });

    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      _languageKey,
      language,
    );

    // Change the application language immediately.
    appLocale.value = _localeFromLanguage(language);

    if (!mounted) return;

    final localizations = AppLocalizations.of(context);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          localizations.languageSelected(language),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  String _displayLanguageName(
    BuildContext context,
    String language,
  ) {
    final localizations = AppLocalizations.of(context);

    switch (language) {
      case 'Hindi':
        return localizations.locale.languageCode == 'hi'
            ? 'हिन्दी'
            : 'Hindi';

      case 'Telugu':
        return localizations.locale.languageCode == 'te'
            ? 'తెలుగు'
            : 'Telugu';

      default:
        return 'English (US)';
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: CustomAppBar(
        title: localizations.languageTitle,
        showBackButton: true,
      ),

      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: AppColors.primary,
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.lg),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    localizations.chooseYourLanguage,
                    style: AppTextStyles.sectionTitle,
                  ),

                  const SizedBox(height: 8),

                  Text(
                    localizations.languageDescription,
                    style: AppTextStyles.body,
                  ),

                  const SizedBox(height: 24),

                  Container(
                    width: double.infinity,

                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppColors.border,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(
                            alpha: 0.04,
                          ),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),

                    child: Column(
                      children: [
                        for (
                          int i = 0;
                          i < _languages.length;
                          i++
                        ) ...[
                          _buildLanguageTile(
                            context,
                            _languages[i],
                          ),

                          if (i != _languages.length - 1)
                            Divider(
                              height: 1,
                              color: AppColors.border,
                              indent: 20,
                              endIndent: 20,
                            ),
                        ],
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  Container(
                    width: double.infinity,

                    padding: const EdgeInsets.all(
                      AppSpacing.lg,
                    ),

                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF0F2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: const Color(0xFFF4B6C2),
                      ),
                    ),

                    child: Row(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [
                        const Icon(
                          Icons.translate_rounded,
                          color: AppColors.primary,
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Text(
                            localizations.languageSavedInfo,
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildLanguageTile(
    BuildContext context,
    String language,
  ) {
    final bool isSelected =
        _selectedLanguage == language;

    return InkWell(
      onTap: () => _selectLanguage(language),
      borderRadius: BorderRadius.circular(20),

      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),

        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,

              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFFFDF1F4)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(14),
              ),

              child: Icon(
                Icons.language_rounded,
                color: isSelected
                    ? AppColors.primary
                    : AppColors.textSecondary,
              ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Text(
                _displayLanguageName(
                  context,
                  language,
                ),

                style: TextStyle(
                  fontSize: 16,
                  fontWeight: isSelected
                      ? FontWeight.w600
                      : FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
            ),

            if (isSelected)
              const Icon(
                Icons.check_circle_rounded,
                color: AppColors.primary,
              ),
          ],
        ),
      ),
    );
  }
}