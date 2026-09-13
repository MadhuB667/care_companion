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
    Locale('ta'),
    Locale('kn'),
    Locale('ml'),
    Locale('bn'),
    Locale('mr'),
    Locale('gu'),
    Locale('pa'),
    Locale('ur'),
    Locale('es'),
    Locale('fr'),
    Locale('de'),
    Locale('pt'),
    Locale('it'),
    Locale('zh'),
    Locale('ja'),
    Locale('ko'),
    Locale('ar'),
  ];

  static const Map<String, String> languageNames = {
    'en': 'English (US)',
    'hi': 'Hindi',
    'te': 'Telugu',
    'ta': 'Tamil',
    'kn': 'Kannada',
    'ml': 'Malayalam',
    'bn': 'Bengali',
    'mr': 'Marathi',
    'gu': 'Gujarati',
    'pa': 'Punjabi',
    'ur': 'Urdu',
    'es': 'Spanish',
    'fr': 'French',
    'de': 'German',
    'pt': 'Portuguese',
    'it': 'Italian',
    'zh': 'Chinese',
    'ja': 'Japanese',
    'ko': 'Korean',
    'ar': 'Arabic',
  };

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(
          context,
          AppLocalizations,
        ) ??
        const AppLocalizations(Locale('en'));
  }

  String get languageName {
    return languageNames[locale.languageCode] ?? 'English (US)';
  }

  String get languageTitle {
    switch (locale.languageCode) {
      case 'hi':
        return 'भाषा';
      case 'te':
        return 'భాష';
      case 'ta':
        return 'மொழி';
      case 'kn':
        return 'ಭಾಷೆ';
      case 'ml':
        return 'ഭാഷ';
      case 'bn':
        return 'ভাষা';
      case 'mr':
        return 'भाषा';
      case 'gu':
        return 'ભાષા';
      case 'pa':
        return 'ਭਾਸ਼ਾ';
      case 'ur':
        return 'زبان';
      case 'es':
        return 'Idioma';
      case 'fr':
        return 'Langue';
      case 'de':
        return 'Sprache';
      case 'pt':
        return 'Idioma';
      case 'it':
        return 'Lingua';
      case 'zh':
        return '语言';
      case 'ja':
        return '言語';
      case 'ko':
        return '언어';
      case 'ar':
        return 'اللغة';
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
      case 'ta':
        return 'உங்கள் மொழியைத் தேர்ந்தெடுக்கவும்';
      case 'kn':
        return 'ನಿಮ್ಮ ಭಾಷೆಯನ್ನು ಆಯ್ಕೆಮಾಡಿ';
      case 'ml':
        return 'നിങ്ങളുടെ ഭാഷ തിരഞ്ഞെടുക്കുക';
      case 'bn':
        return 'আপনার ভাষা নির্বাচন করুন';
      case 'mr':
        return 'तुमची भाषा निवडा';
      case 'gu':
        return 'તમારી ભાષા પસંદ કરો';
      case 'pa':
        return 'ਆਪਣੀ ਭਾਸ਼ਾ ਚੁਣੋ';
      case 'ur':
        return 'اپنی زبان منتخب کریں';
      case 'es':
        return 'Elige tu idioma';
      case 'fr':
        return 'Choisissez votre langue';
      case 'de':
        return 'Wählen Sie Ihre Sprache';
      case 'pt':
        return 'Escolha seu idioma';
      case 'it':
        return 'Scegli la tua lingua';
      case 'zh':
        return '选择您的语言';
      case 'ja':
        return '言語を選択してください';
      case 'ko':
        return '언어를 선택하세요';
      case 'ar':
        return 'اختر لغتك';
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
      case 'ta':
        return 'CareCompanion க்கான உங்கள் விருப்பமான மொழியைத் தேர்ந்தெடுக்கவும்.';
      case 'kn':
        return 'CareCompanion ಗಾಗಿ ನಿಮ್ಮ ಆದ್ಯತೆಯ ಭಾಷೆಯನ್ನು ಆಯ್ಕೆಮಾಡಿ.';
      case 'ml':
        return 'CareCompanion-നായി നിങ്ങളുടെ ഇഷ്ടപ്പെട്ട ഭാഷ തിരഞ്ഞെടുക്കുക.';
      case 'bn':
        return 'CareCompanion-এর জন্য আপনার পছন্দের ভাষা নির্বাচন করুন।';
      case 'mr':
        return 'CareCompanion साठी तुमची पसंतीची भाषा निवडा.';
      case 'gu':
        return 'CareCompanion માટે તમારી પસંદગીની ભાષા પસંદ કરો.';
      case 'pa':
        return 'CareCompanion ਲਈ ਆਪਣੀ ਪਸੰਦੀਦਾ ਭਾਸ਼ਾ ਚੁਣੋ।';
      case 'ur':
        return 'CareCompanion کے لیے اپنی پسندیدہ زبان منتخب کریں۔';
      case 'es':
        return 'Selecciona tu idioma preferido para CareCompanion.';
      case 'fr':
        return 'Sélectionnez votre langue préférée pour CareCompanion.';
      case 'de':
        return 'Wählen Sie Ihre bevorzugte Sprache für CareCompanion.';
      case 'pt':
        return 'Selecione seu idioma preferido para o CareCompanion.';
      case 'it':
        return 'Seleziona la tua lingua preferita per CareCompanion.';
      case 'zh':
        return '选择您在 CareCompanion 中偏好的语言。';
      case 'ja':
        return 'CareCompanionで使用する言語を選択してください。';
      case 'ko':
        return 'CareCompanion에서 사용할 언어를 선택하세요.';
      case 'ar':
        return 'اختر لغتك المفضلة لاستخدام CareCompanion.';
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
      case 'ta':
        return '$language தேர்ந்தெடுக்கப்பட்டது.';
      case 'kn':
        return '$language ಆಯ್ಕೆಮಾಡಲಾಗಿದೆ.';
      case 'ml':
        return '$language തിരഞ്ഞെടുത്തു.';
      case 'bn':
        return '$language নির্বাচিত হয়েছে।';
      case 'mr':
        return '$language निवडली आहे.';
      case 'gu':
        return '$language પસંદ કરવામાં આવી છે.';
      case 'pa':
        return '$language ਚੁਣੀ ਗਈ ਹੈ।';
      case 'ur':
        return '$language منتخب کی گئی ہے۔';
      case 'es':
        return '$language seleccionado.';
      case 'fr':
        return '$language sélectionné.';
      case 'de':
        return '$language ausgewählt.';
      case 'pt':
        return '$language selecionado.';
      case 'it':
        return '$language selezionato.';
      case 'zh':
        return '已选择 $language。';
      case 'ja':
        return '$languageを選択しました。';
      case 'ko':
        return '$language이(가) 선택되었습니다.';
      case 'ar':
        return 'تم اختيار $language.';
      default:
        return '$language selected.';
    }
  }

  String get english => 'English (US)';
  String get hindi => 'Hindi';
  String get telugu => 'Telugu';

  String get languageSavedInfo {
    switch (locale.languageCode) {
      case 'hi':
        return 'आपकी भाषा की पसंद इस डिवाइस पर सुरक्षित है। उपलब्ध ऐप टेक्स्ट आपकी चुनी हुई भाषा में दिखाया जाएगा।';
      case 'te':
        return 'మీ భాష ఎంపిక ఈ పరికరంలో సేవ్ చేయబడుతుంది. అందుబాటులో ఉన్న యాప్ టెక్స్ట్ మీరు ఎంచుకున్న భాషలో చూపించబడుతుంది.';
      case 'ta':
        return 'உங்கள் மொழித் தேர்வு இந்த சாதனத்தில் சேமிக்கப்படும்.';
      case 'kn':
        return 'ನಿಮ್ಮ ಭಾಷೆಯ ಆಯ್ಕೆ ಈ ಸಾಧನದಲ್ಲಿ ಉಳಿಸಲಾಗುತ್ತದೆ.';
      case 'ml':
        return 'നിങ്ങളുടെ ഭാഷാ തിരഞ്ഞെടുപ്പ് ഈ ഉപകരണത്തിൽ സംരക്ഷിക്കും.';
      case 'bn':
        return 'আপনার ভাষার পছন্দ এই ডিভাইসে সংরক্ষণ করা হবে।';
      case 'mr':
        return 'तुमची भाषा निवड या डिव्हाइसवर जतन केली जाईल.';
      case 'gu':
        return 'તમારી ભાષાની પસંદગી આ ઉપકરણ પર સાચવવામાં આવશે.';
      case 'pa':
        return 'ਤੁਹਾਡੀ ਭਾਸ਼ਾ ਦੀ ਚੋਣ ਇਸ ਡਿਵਾਈਸ ਤੇ ਸੁਰੱਖਿਅਤ ਕੀਤੀ ਜਾਵੇਗੀ।';
      case 'ur':
        return 'آپ کی زبان کی ترجیح اس ڈیوائس پر محفوظ کی جائے گی۔';
      case 'es':
        return 'Tu preferencia de idioma se guardará en este dispositivo.';
      case 'fr':
        return 'Votre préférence linguistique sera enregistrée sur cet appareil.';
      case 'de':
        return 'Ihre Spracheinstellung wird auf diesem Gerät gespeichert.';
      case 'pt':
        return 'Sua preferência de idioma será salva neste dispositivo.';
      case 'it':
        return 'La tua preferenza linguistica verrà salvata su questo dispositivo.';
      case 'zh':
        return '您的语言偏好将保存在此设备上。';
      case 'ja':
        return '言語設定はこのデバイスに保存されます。';
      case 'ko':
        return '언어 설정은 이 기기에 저장됩니다.';
      case 'ar':
        return 'سيتم حفظ تفضيل اللغة على هذا الجهاز.';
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
    return AppLocalizations.supportedLocales.any(
      (supported) => supported.languageCode == locale.languageCode,
    );
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) {
    return false;
  }
}