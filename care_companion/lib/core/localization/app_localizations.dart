import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  const AppLocalizations(this.locale);

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [
    Locale('en'),
    Locale('hi'),
    Locale('te'),
  ];

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(
          context,
          AppLocalizations,
        ) ??
        const AppLocalizations(Locale('en'));
  }

  String get languageName {
    switch (locale.languageCode) {
      case 'hi':
        return 'हिन्दी';

      case 'te':
        return 'తెలుగు';

      default:
        return 'English (US)';
    }
  }

  String get languageTitle {
    switch (locale.languageCode) {
      case 'hi':
        return 'भाषा';

      case 'te':
        return 'భాష';

      default:
        return 'Language';
    }
  }

  String get chooseYourLanguage {
    switch (locale.languageCode) {
      case 'hi':
        return 'अपनी भाषा चुनें';

      case 'te':
        return 'మీ భాషను ఎంచుకోండి';

      default:
        return 'Choose Your Language';
    }
  }

  String get languageDescription {
    switch (locale.languageCode) {
      case 'hi':
        return 'CareCompanion के लिए अपनी पसंदीदा भाषा चुनें।';

      case 'te':
        return 'CareCompanion కోసం మీకు ఇష్టమైన భాషను ఎంచుకోండి.';

      default:
        return 'Select your preferred language for the CareCompanion experience.';
    }
  }

  String languageSelected(String language) {
    switch (locale.languageCode) {
      case 'hi':
        return '$language चुनी गई है।';

      case 'te':
        return '$language ఎంచుకోబడింది.';

      default:
        return '$language selected.';
    }
  }

  String get english {
    return 'English (US)';
  }

  String get hindi {
    return 'Hindi';
  }

  String get telugu {
    return 'Telugu';
  }

  String get languageSavedInfo {
    switch (locale.languageCode) {
      case 'hi':
        return 'आपकी भाषा की पसंद इस डिवाइस पर सुरक्षित है। उपलब्ध ऐप टेक्स्ट आपकी चुनी हुई भाषा में दिखाया जाएगा।';

      case 'te':
        return 'మీ భాష ఎంపిక ఈ పరికరంలో సేవ్ చేయబడుతుంది. అందుబాటులో ఉన్న యాప్ టెక్స్ట్ మీరు ఎంచుకున్న భాషలో చూపబడుతుంది.';

      default:
        return 'Your language preference is saved on this device. Available app text will be shown in your selected language.';
    }
  }
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'hi', 'te'].contains(
      locale.languageCode,
    );
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(
    _AppLocalizationsDelegate old,
  ) {
    return false;
  }
}