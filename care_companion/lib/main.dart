import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'core/constants/supabase_constants.dart';
import 'package:care_companion/core/localization/app_localizations.dart';
import 'package:care_companion/core/theme/app_theme.dart';
import 'screens/auth/login_screen.dart';

final ValueNotifier<Locale> appLocale = ValueNotifier<Locale>(
  const Locale('en'),
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: SupabaseConstants.url,
    publishableKey: SupabaseConstants.anonKey,
  );

  final prefs = await SharedPreferences.getInstance();

  final savedLanguage = prefs.getString('selected_language');

  appLocale.value = _localeFromLanguage(savedLanguage);

  runApp(const CareCompanionApp());
}

Locale _localeFromLanguage(String? language) {
  if (language == null || language.isEmpty) {
    return const Locale('en');
  }

  // New format: language code, e.g. "hi", "te", "ta".
  if (AppLocalizations.supportedLocales.any(
    (locale) => locale.languageCode == language,
  )) {
    return Locale(language);
  }

  // Backward compatibility with older saved language names.
  switch (language) {
    case 'English (US)':
    case 'English':
      return const Locale('en');

    case 'Hindi':
      return const Locale('hi');

    case 'Telugu':
      return const Locale('te');

    case 'Tamil':
      return const Locale('ta');

    case 'Kannada':
      return const Locale('kn');

    case 'Malayalam':
      return const Locale('ml');

    case 'Bengali':
      return const Locale('bn');

    case 'Marathi':
      return const Locale('mr');

    case 'Gujarati':
      return const Locale('gu');

    case 'Punjabi':
      return const Locale('pa');

    case 'Urdu':
      return const Locale('ur');

    case 'Spanish':
      return const Locale('es');

    case 'French':
      return const Locale('fr');

    case 'German':
      return const Locale('de');

    case 'Portuguese':
      return const Locale('pt');

    case 'Italian':
      return const Locale('it');

    case 'Chinese':
      return const Locale('zh');

    case 'Japanese':
      return const Locale('ja');

    case 'Korean':
      return const Locale('ko');

    case 'Arabic':
      return const Locale('ar');

    default:
      return const Locale('en');
  }
}

class CareCompanionApp extends StatelessWidget {
  const CareCompanionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: appLocale,
      builder: (context, locale, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'CareCompanion',
          theme: AppTheme.lightTheme,
          locale: locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: const LoginScreen(),
        );
      },
    );
  }
}