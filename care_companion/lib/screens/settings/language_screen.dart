import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import 'package:care_companion/core/localization/app_localizations.dart';
import '../../main.dart';
import '../../services/firestore_service.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/cards/support_card.dart';
import '../../widgets/settings/settings_group.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  static const String _languageKey = 'selected_language';

  String _selectedLanguage = 'English (US)';
  bool _isLoading = true;
  bool _isSaving = false;

  static const List<String> _languages = [
    'English (US)',
    'Hindi',
    'Telugu',
    'Tamil',
    'Kannada',
    'Malayalam',
    'Bengali',
    'Marathi',
    'Gujarati',
    'Punjabi',
    'Urdu',
    'Spanish',
    'French',
    'German',
    'Portuguese',
    'Italian',
    'Chinese',
    'Japanese',
    'Korean',
    'Arabic',
  ];

  @override
  void initState() {
    super.initState();
    _loadLanguage();
  }

  Future<void> _loadLanguage() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      String? savedLanguage = prefs.getString(_languageKey);

      final uid = Supabase.instance.client.auth.currentUser?.id;

      if (uid != null) {
        try {
          final profile = await FirestoreService().getUserProfile(uid);
          final databaseLanguage = profile?['language'];

          if (databaseLanguage is String &&
              _languages.contains(databaseLanguage)) {
            savedLanguage = databaseLanguage;

            await prefs.setString(
              _languageKey,
              databaseLanguage,
            );
          }
        } catch (_) {
          // Fall back to local preference if Supabase is unavailable.
        }
      }

      savedLanguage ??= 'English (US)';

      if (!mounted) return;

      setState(() {
        _selectedLanguage = savedLanguage!;
        _isLoading = false;
      });

      appLocale.value = _localeFromLanguage(_selectedLanguage);
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _selectedLanguage = 'English (US)';
        _isLoading = false;
      });

      appLocale.value = const Locale('en');
    }
  }

  Locale _localeFromLanguage(String language) {
    const languageCodes = {
      'English (US)': 'en',
      'Hindi': 'hi',
      'Telugu': 'te',
      'Tamil': 'ta',
      'Kannada': 'kn',
      'Malayalam': 'ml',
      'Bengali': 'bn',
      'Marathi': 'mr',
      'Gujarati': 'gu',
      'Punjabi': 'pa',
      'Urdu': 'ur',
      'Spanish': 'es',
      'French': 'fr',
      'German': 'de',
      'Portuguese': 'pt',
      'Italian': 'it',
      'Chinese': 'zh',
      'Japanese': 'ja',
      'Korean': 'ko',
      'Arabic': 'ar',
    };

    return Locale(languageCodes[language] ?? 'en');
  }

  String _nativeLanguageName(String language) {
    const nativeNames = {
      'English (US)': 'English (US)',
      'Hindi': 'ÃƒÂ Ã‚Â¤Ã‚Â¹ÃƒÂ Ã‚Â¤Ã‚Â¿ÃƒÂ Ã‚Â¤Ã‚Â¨ÃƒÂ Ã‚Â¥Ã‚ÂÃƒÂ Ã‚Â¤Ã‚Â¦ÃƒÂ Ã‚Â¥Ã¢â€šÂ¬',
      'Telugu': 'ÃƒÂ Ã‚Â°Ã‚Â¤ÃƒÂ Ã‚Â±Ã¢â‚¬Â ÃƒÂ Ã‚Â°Ã‚Â²ÃƒÂ Ã‚Â±Ã‚ÂÃƒÂ Ã‚Â°Ã¢â‚¬â€ÃƒÂ Ã‚Â±Ã‚Â',
      'Tamil': 'ÃƒÂ Ã‚Â®Ã‚Â¤ÃƒÂ Ã‚Â®Ã‚Â®ÃƒÂ Ã‚Â®Ã‚Â¿ÃƒÂ Ã‚Â®Ã‚Â´ÃƒÂ Ã‚Â¯Ã‚Â',
      'Kannada': 'ÃƒÂ Ã‚Â²Ã¢â‚¬Â¢ÃƒÂ Ã‚Â²Ã‚Â¨ÃƒÂ Ã‚Â³Ã‚ÂÃƒÂ Ã‚Â²Ã‚Â¨ÃƒÂ Ã‚Â²Ã‚Â¡',
      'Malayalam': 'ÃƒÂ Ã‚Â´Ã‚Â®ÃƒÂ Ã‚Â´Ã‚Â²ÃƒÂ Ã‚Â´Ã‚Â¯ÃƒÂ Ã‚Â´Ã‚Â¾ÃƒÂ Ã‚Â´Ã‚Â³ÃƒÂ Ã‚Â´Ã¢â‚¬Å¡',
      'Bengali': 'ÃƒÂ Ã‚Â¦Ã‚Â¬ÃƒÂ Ã‚Â¦Ã‚Â¾ÃƒÂ Ã‚Â¦Ã¢â‚¬Å¡ÃƒÂ Ã‚Â¦Ã‚Â²ÃƒÂ Ã‚Â¦Ã‚Â¾',
      'Marathi': 'ÃƒÂ Ã‚Â°Ã‚Â®ÃƒÂ Ã‚Â°Ã‚Â°ÃƒÂ Ã‚Â°Ã‚Â¾ÃƒÂ Ã‚Â¤Ã‚Â ÃƒÂ Ã‚Â¥Ã¢â€šÂ¬',
      'Gujarati': 'ÃƒÂ Ã‚ÂªÃ¢â‚¬â€ÃƒÂ Ã‚Â«Ã‚ÂÃƒÂ Ã‚ÂªÃ…â€œÃƒÂ Ã‚ÂªÃ‚Â°ÃƒÂ Ã‚ÂªÃ‚Â¾ÃƒÂ Ã‚ÂªÃ‚Â¤ÃƒÂ Ã‚Â«Ã¢â€šÂ¬',
      'Punjabi': 'ÃƒÂ Ã‚Â¨Ã‚ÂªÃƒÂ Ã‚Â©Ã‚Â°ÃƒÂ Ã‚Â¨Ã…â€œÃƒÂ Ã‚Â¨Ã‚Â¾ÃƒÂ Ã‚Â¨Ã‚Â¬ÃƒÂ Ã‚Â©Ã¢â€šÂ¬',
      'Urdu': 'ÃƒËœÃ‚Â§ÃƒËœÃ‚Â±ÃƒËœÃ‚Â¯Ãƒâ„¢Ã‹â€ ',
      'Spanish': 'EspaÃƒÆ’Ã‚Â±ol',
      'French': 'FranÃƒÆ’Ã‚Â§ais',
      'German': 'Deutsch',
      'Portuguese': 'PortuguÃƒÆ’Ã‚Âªs',
      'Italian': 'Italiano',
      'Chinese': 'ÃƒÂ¤Ã‚Â¸Ã‚Â­ÃƒÂ¦Ã¢â‚¬â€œÃ¢â‚¬Â¡',
      'Japanese': 'ÃƒÂ¦Ã¢â‚¬â€Ã‚Â¥ÃƒÂ¦Ã…â€œÃ‚Â¬ÃƒÂ¨Ã‚ÂªÃ…Â¾',
      'Korean': 'ÃƒÂ­Ã¢â‚¬Â¢Ã…â€œÃƒÂªÃ‚ÂµÃ‚Â­ÃƒÂ¬Ã¢â‚¬â€œÃ‚Â´',
      'Arabic': 'ÃƒËœÃ‚Â§Ãƒâ„¢Ã¢â‚¬Å¾ÃƒËœÃ‚Â¹ÃƒËœÃ‚Â±ÃƒËœÃ‚Â¨Ãƒâ„¢Ã…Â ÃƒËœÃ‚Â©',
    };

    return nativeNames[language] ?? language;
  }

  Future<void> _selectLanguage(String language) async {
    if (_isSaving || language == _selectedLanguage) {
      return;
    }

    setState(() {
      _selectedLanguage = language;
      _isSaving = true;
    });

    try {
      final prefs = await SharedPreferences.getInstance();

      await prefs.setString(
        _languageKey,
        language,
      );

      appLocale.value = _localeFromLanguage(language);

      final uid = Supabase.instance.client.auth.currentUser?.id;

      if (uid != null) {
        await FirestoreService().saveUserPreferences(
          uid: uid,
          language: language,
        );
      }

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
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context).failedToSaveLanguagePreference,
          ),
          backgroundColor: AppColors.error,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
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
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    localizations.languageDescription,
                    style: AppTextStyles.body,
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  SettingsGroup(
                    children: [
                      for (int i = 0; i < _languages.length; i++) ...[
                        _buildLanguageTile(
                          context,
                          _languages[i],
                        ),
                        if (i != _languages.length - 1)
                          const Divider(
                            height: 1,
                            color: AppColors.border,
                            indent: 20,
                            endIndent: 20,
                          ),
                      ],
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  SupportCard(
                    icon: Icons.translate_rounded,
                    iconColor: AppColors.primary,
                    title: localizations.languagePreferenceHeader,
                    description: localizations.languageSavedInfo,
                  ),
                  if (_isSaving) ...[
                    const SizedBox(height: AppSpacing.lg),
                    const Center(
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
    );
  }

  Widget _buildLanguageTile(
    BuildContext context,
    String language,
  ) {
    final isSelected = _selectedLanguage == language;

    return InkWell(
      onTap: _isSaving ? null : () => _selectLanguage(language),
      borderRadius: BorderRadius.circular(AppConstants.cardRadius),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary.withValues(alpha: 0.1)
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
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                _nativeLanguageName(language),
                style: AppTextStyles.body.copyWith(
                  fontWeight:
                      isSelected ? FontWeight.w600 : FontWeight.w500,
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