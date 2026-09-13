import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/localization/app_localizations.dart';
import '../../services/firestore_service.dart';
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
      'Hindi': 'हिन्दी',
      'Telugu': 'తెలుగు',
      'Tamil': 'தமிழ்',
      'Kannada': 'ಕನ್ನಡ',
      'Malayalam': 'മലയാളം',
      'Bengali': 'বাংলা',
      'Marathi': 'मराठी',
      'Gujarati': 'ગુજરાતી',
      'Punjabi': 'ਪੰਜਾਬੀ',
      'Urdu': 'اردو',
      'Spanish': 'Español',
      'French': 'Français',
      'German': 'Deutsch',
      'Portuguese': 'Português',
      'Italian': 'Italiano',
      'Chinese': '中文',
      'Japanese': '日本語',
      'Korean': '한국어',
      'Arabic': 'العربية',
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
            'Language preference could not be saved.',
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
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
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
                  ),
                  const SizedBox(height: 24),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF0F2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: const Color(0xFFF4B6C2),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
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
                  if (_isSaving) ...[
                    const SizedBox(height: 20),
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
      onTap: _isSaving
          ? null
          : () => _selectLanguage(language),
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
                _nativeLanguageName(language),
                style: TextStyle(
                  fontSize: 16,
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