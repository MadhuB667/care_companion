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
        return 'Choose your language';
    }
  }

  String get english {
    switch (locale.languageCode) {
      case 'hi':
        return 'अंग्रेज़ी';
      case 'te':
        return 'ఇంగ్లీష్';
      case 'ta':
        return 'ஆங்கிலம்';
      case 'kn':
        return 'ಇಂಗ್ಲಿಷ್';
      case 'ml':
        return 'ഇംഗ്ലീഷ്';
      case 'bn':
        return 'ইংরেজি';
      case 'mr':
        return 'इंग्रजी';
      case 'gu':
        return 'અંગ્રેજી';
      case 'pa':
        return 'ਅੰਗਰੇਜ਼ੀ';
      case 'ur':
        return 'انگریزی';
      case 'es':
        return 'Inglés';
      case 'fr':
        return 'Anglais';
      case 'de':
        return 'Englisch';
      case 'pt':
        return 'Inglês';
      case 'it':
        return 'Inglese';
      case 'zh':
        return '英语';
      case 'ja':
        return '英語';
      case 'ko':
        return '영어';
      case 'ar':
        return 'الإنجليزية';
      default:
        return 'English';
    }
  }

  String get hindi {
    switch (locale.languageCode) {
      case 'hi':
        return 'हिन्दी';
      case 'te':
        return 'హిందీ';
      case 'ta':
        return 'இந்தி';
      case 'kn':
        return 'ಹಿಂದಿ';
      case 'ml':
        return 'ഹിന്ദി';
      case 'bn':
        return 'হিন্দি';
      case 'mr':
        return 'हिंदी';
      case 'gu':
        return 'હિન્દી';
      case 'pa':
        return 'ਹਿੰਦੀ';
      case 'ur':
        return 'ہندی';
      case 'es':
        return 'Hindi';
      case 'fr':
        return 'Hindi';
      case 'de':
        return 'Hindi';
      case 'pt':
        return 'Hindi';
      case 'it':
        return 'Hindi';
      case 'zh':
        return '印地语';
      case 'ja':
        return 'ヒンディー語';
      case 'ko':
        return '힌디어';
      case 'ar':
        return 'الهندية';
      default:
        return 'Hindi';
    }
  }

  String get telugu {
    switch (locale.languageCode) {
      case 'hi':
        return 'तेलुगु';
      case 'te':
        return 'తెలుగు';
      case 'ta':
        return 'தெலுங்கு';
      case 'kn':
        return 'ತೆಲುಗು';
      case 'ml':
        return 'തെലുങ്ക്';
      case 'bn':
        return 'তেলুগু';
      case 'mr':
        return 'तेलगू';
      case 'gu':
        return 'તેલુગુ';
      case 'pa':
        return 'ਤੇਲਗੂ';
      case 'ur':
        return 'تیلگو';
      case 'es':
        return 'Telugu';
      case 'fr':
        return 'Télougou';
      case 'de':
        return 'Telugu';
      case 'pt':
        return 'Telugu';
      case 'it':
        return 'Telugu';
      case 'zh':
        return '泰卢固语';
      case 'ja':
        return 'テルグ語';
      case 'ko':
        return '텔루구어';
      case 'ar':
        return 'التيلجو';
      default:
        return 'Telugu';
    }
  }

  String get languageDescription {
    switch (locale.languageCode) {
      case 'hi':
        return 'ऐप में अपनी पसंदीदा भाषा चुनें।';
      case 'te':
        return 'యాప్‌లో మీ ప్రాధాన్యత గల భాషను ఎంచుకోండి.';
      case 'ta':
        return 'பயன்பாட்டில் உங்களுக்கு விருப்பமான மொழியைத் தேர்ந்தெடுக்கவும்.';
      case 'kn':
        return 'ಅಪ್ಲಿಕೇಶನ್‌ನಲ್ಲಿ ನಿಮ್ಮ ಆಯ್ಕೆಯ ಭಾಷೆಯನ್ನು ಆಯ್ಕೆಮಾಡಿ.';
      case 'ml':
        return 'ആപ്പിൽ നിങ്ങളുടെ മുൻഗണനയുള്ള ഭാഷ തിരഞ്ഞെടുക്കുക.';
      case 'bn':
        return 'অ্যাপে আপনার পছন্দের ভাষা বেছে নিন।';
      case 'mr':
        return 'ॲपमध्ये तुमची पसंतीची भाषा निवडा.';
      case 'gu':
        return 'એપ્લિકેશનમાં તમારી પસંદગીની ભાષા પસંદ કરો.';
      case 'pa':
        return 'ਐਪ ਵਿੱਚ ਆਪਣੀ ਪਸੰਦੀਦਾ ਭਾਸ਼ਾ ਚੁਣੋ।';
      case 'ur':
        return 'ایپ میں اپنی پسندیدہ زبان منتخب کریں۔';
      case 'es':
        return 'Selecciona tu idioma preferido en la aplicación.';
      case 'fr':
        return 'Sélectionnez votre langue préférée dans l\'application.';
      case 'de':
        return 'Wählen Sie Ihre bevorzugte Sprache in der App.';
      case 'pt':
        return 'Selecione seu idioma preferido no aplicativo.';
      case 'it':
        return 'Seleziona la tua lingua preferita nell\'app.';
      case 'zh':
        return '在应用程序中选择您的首选语言。';
      case 'ja':
        return 'アプリでお好みの言語を選択してください。';
      case 'ko':
        return '앱에서 선호하는 언어를 선택하세요.';
      case 'ar':
        return 'اختر لغتك المفضلة في التطبيق.';
      default:
        return 'Select your preferred language in the app.';
    }
  }

  String languageSelected(String language) {
    switch (locale.languageCode) {
      case 'hi':
        return 'भाषा चुनी गई: $language';
      case 'te':
        return 'భాష ఎంపిక చేయబడింది: $language';
      case 'ta':
        return 'மொழி தேர்ந்தெடுக்கப்பட்டது: $language';
      case 'kn':
        return 'ಭಾಷೆಯನ್ನು ಆಯ್ಕೆ ಮಾಡಲಾಗಿದೆ: $language';
      case 'ml':
        return 'ഭാഷ തിരഞ്ഞെടുത്തു: $language';
      case 'bn':
        return 'ভাষা নির্বাচিত হয়েছে: $language';
      case 'mr':
        return 'भाषा निवडली: $language';
      case 'gu':
        return 'ભાષા પસંદ કરી: $language';
      case 'pa':
        return 'ਭਾਸ਼ਾ ਚੁਣੀ ਗਈ: $language';
      case 'ur':
        return 'زبان منتخب کر لی گئی: $language';
      case 'es':
        return 'Idioma seleccionado: $language';
      case 'fr':
        return 'Langue sélectionnée : $language';
      case 'de':
        return 'Sprache ausgewählt: $language';
      case 'pt':
        return 'Idioma selecionado: $language';
      case 'it':
        return 'Lingua selezionata: $language';
      case 'zh':
        return '已选择语言：$language';
      case 'ja':
        return '言語が選択されました: $language';
      case 'ko':
        return '언어가 선택되었습니다: $language';
      case 'ar':
        return 'تم تحديد اللغة: $language';
      default:
        return 'Language selected: $language';
    }
  }

  String get languageSavedInfo {
    switch (locale.languageCode) {
      case 'hi':
        return 'आपकी भाषा वरीयता सहेजी गई है।';
      case 'te':
        return 'మీ భాషా ప్రాధాన్యత భద్రపరచబడింది.';
      case 'ta':
        return 'உங்கள் மொழி விருப்பம் சேமிக்கப்பட்டது.';
      case 'kn':
        return 'ನಿಮ್ಮ ಭಾಷೆಯ ಆಯ್ಕೆಯನ್ನು ಉಳಿಸಲಾಗಿದೆ.';
      case 'ml':
        return 'നിങ്ങളുടെ ഭാഷാ മുൻഗണന സൂക്ഷിച്ചിരിക്കുന്നു.';
      case 'bn':
        return 'আপনার ভাষার পছন্দ সংরক্ষিত হয়েছে।';
      case 'mr':
        return 'तुमची भाषा पसंती जतन केली आहे.';
      case 'gu':
        return 'તમારી ભાષા પસંદગી સાચવવામાં આવી છે.';
      case 'pa':
        return 'ਤੁਹਾਡੀ ਭਾਸ਼ਾ ਪਸੰਦ ਸੰਭਾਲੀ ਗਈ ਹੈ।';
      case 'ur':
        return 'آپ کی زبان کی ترجیح محفوظ کر لی گئی ہے۔';
      case 'es':
        return 'Tu preferencia de idioma se ha guardado.';
      case 'fr':
        return 'Votre préférence linguistique a été enregistrée.';
      case 'de':
        return 'Ihre Sprachbevorzugung wurde gespeichert.';
      case 'pt':
        return 'Sua preferência de idioma foi salva.';
      case 'it':
        return 'La tua preferenza di lingua è stata salvata.';
      case 'zh':
        return '您的语言偏好已保存。';
      case 'ja':
        return '言語の設定が保存されました。';
      case 'ko':
        return '언어 설정이 저장되었습니다.';
      case 'ar':
        return 'تم حفظ تفضيل اللغة الخاص بك.';
      default:
        return 'Your language preference has been saved.';
    }
  }

  String get getStarted {
    switch (locale.languageCode) {
      case 'hi':
        return 'शुरू करें';
      case 'te':
        return 'ప్రారంభించండి';
      case 'ta':
        return 'தொடங்கவும்';
      case 'kn':
        return 'ಪ್ರಾರಂಭಿಸಿ';
      case 'ml':
        return 'ആരംഭിക്കുക';
      case 'bn':
        return 'শুরু করুন';
      case 'mr':
        return 'शुरू करा';
      case 'gu':
        return 'શરૂ કરો';
      case 'pa':
        return 'ਸ਼ੁਰੂ ਕਰੋ';
      case 'ur':
        return 'شروع کریں';
      case 'es':
        return 'Comenzar';
      case 'fr':
        return 'Commencer';
      case 'de':
        return 'Loslegen';
      case 'pt':
        return 'Começar';
      case 'it':
        return 'Inizia';
      case 'zh':
        return '开始';
      case 'ja':
        return '始める';
      case 'ko':
        return '시작하기';
      case 'ar':
        return 'ابدأ';
      default:
        return 'Get Started';
    }
  }

  String get welcomeToCareCompanion {
    switch (locale.languageCode) {
      case 'hi':
        return 'CareCompanion में आपका स्वागत है';
      case 'te':
        return 'CareCompanion కి స్వాగతం';
      case 'ta':
        return 'CareCompanion -க்கு வரவேற்கிறோம்';
      case 'kn':
        return 'CareCompanion ಗೆ స్వాగత';
      case 'ml':
        return 'CareCompanion-ലേക്ക് സ്വാഗതം';
      case 'bn':
        return 'CareCompanion এ আপনাকে স্বাগতম';
      case 'mr':
        return 'CareCompanion मध्ये आपले स्वागत आहे';
      case 'gu':
        return 'CareCompanion માં તમારું સ્વાગત છે';
      case 'pa':
        return 'CareCompanion ਵਿੱਚ ਤੁਹਾਡਾ ਸੁਆਗਤ ਹੈ';
      case 'ur':
        return 'CareCompanion میں خوش آمدید';
      case 'es':
        return 'Bienvenido a CareCompanion';
      case 'fr':
        return 'Bienvenue sur CareCompanion';
      case 'de':
        return 'Willkommen bei CareCompanion';
      case 'pt':
        return 'Bem-vindo ao CareCompanion';
      case 'it':
        return 'Benvenuto in CareCompanion';
      case 'zh':
        return '欢迎使用 CareCompanion';
      case 'ja':
        return 'CareCompanionへようこそ';
      case 'ko':
        return 'CareCompanion에 오신 것을 환영합니다';
      case 'ar':
        return 'مرحباً بك في CareCompanion';
      default:
        return 'Welcome to CareCompanion';
    }
  }

  String get breastHealthMentalWellbeing {
    switch (locale.languageCode) {
      case 'hi':
        return 'स्तन स्वास्थ्य और मानसिक कल्याण';
      case 'te':
        return 'రొమ్ము ఆరోగ్యం & మానసిక శ్రేయస్సు';
      case 'ta':
        return 'மார்பக சுகாதாரம் & மன நலம்';
      case 'kn':
        return 'ಸ್ತನ ಆರೋಗ್ಯ ಮತ್ತು ಮಾನಸಿಕ ಯೋಗಕ್ಷೇಮ';
      case 'ml':
        return 'സ്തനാ രോഗവും മാനസിക ക്ഷേമവും';
      case 'bn':
        return 'স্তন স্বাস্থ্য ও মানসিক সুস্থতা';
      case 'mr':
        return 'स्तनांचे आरोग्य आणि मानसिक आरोग्य';
      case 'gu':
        return 'સ્તન સ્વાસ્થ્ય અને માનસિક સુખાકારી';
      case 'pa':
        return 'ਛਾਤੀ ਦੀ ਸਿਹਤ ਅਤੇ ਮਾਨਸਿਕ ਤੰਦਰੁਸਤੀ';
      case 'ur':
        return 'چھاتی کی صحت اور ذہنی بہبود';
      case 'es':
        return 'Salud mamaria y bienestar mental';
      case 'fr':
        return 'Santé mammaire et bien-être mental';
      case 'de':
        return 'Brustgesundheit & psychisches Wohlbefinden';
      case 'pt':
        return 'Saúde das mamas e bem-estar mental';
      case 'it':
        return 'Salute del seno e benessere mentale';
      case 'zh':
        return '乳房健康与心理健康';
      case 'ja':
        return 'ブレストヘルス＆メンタルウェルビーイング';
      case 'ko':
        return '유방 건강 및 정신 건강';
      case 'ar':
        return 'صحة الثدي والرفاهية النفسية';
      default:
        return 'Breast Health & Mental Wellbeing';
    }
  }

  String get breastCancerSupport {
    switch (locale.languageCode) {
      case 'hi':
        return 'स्तन कैंसर सहायता';
      case 'te':
        return 'రొమ్ము క్యాన్సర్ మద్దతు';
      case 'ta':
        return 'மார்பக புற்றுநோய் ஆதரவு';
      case 'kn':
        return 'ಸ್ತನ ಕ್ಯಾನ್ಸರ್ ಬೆಂಬಲ';
      case 'ml':
        return 'സ്തനാർബുദ പിന്തുണ';
      case 'bn':
        return 'স্তন ক্যান্সার সহায়তা';
      case 'mr':
        return 'स्तनाच्या कर्करोगास मदत';
      case 'gu':
        return 'સ્તન કેન્સર સહાય';
      case 'pa':
        return 'ਛਾਤੀ ਦੇ ਕੈਂਸਰ ਦੀ ਸਹਾਇਤਾ';
      case 'ur':
        return 'چھاتی کے کینسر میں مدد';
      case 'es':
        return 'Apoyo para el cáncer de mama';
      case 'fr':
        return 'Soutien contre le cancer du sein';
      case 'de':
        return 'Brustkrebs-Unterstützung';
      case 'pt':
        return 'Suporte ao câncer de mama';
      case 'it':
        return 'Supporto per il cancro al seno';
      case 'zh':
        return '乳腺癌支持';
      case 'ja':
        return '乳がんサポート';
      case 'ko':
        return '유방암 지원';
      case 'ar':
        return 'دعم سرطان الثدي';
      default:
        return 'Breast Cancer Support';
    }
  }

  String get breastCancerDescription {
    switch (locale.languageCode) {
      case 'hi':
        return 'निजीकृत जोखिम आकलन, स्व-परीक्षण मार्गदर्शन, शैक्षिक संसाधन और अपनी देखभाल यात्रा के लिए बहुभाषी सहायता प्राप्त करें।';
      case 'te':
        return 'వ్యక్తిగతీకరించిన ప్రమాద అంచనా, స్వీయ-పరీక్ష మార్గదర్శకత్వం, విద్యా వనరులు మరియు మీ సంరక్షణ ప్రయాణానికి బహుభాషా మద్దతును పొందండి.';
      case 'ta':
        return 'தனிப்பயனாக்கப்பட்ட இடர் மதிப்பீடு, சுய பரிசோதனை வழிகாட்டுதல், கல்வி வளங்கள் மற்றும் பலமொழி ஆதரவைப் பெறுங்கள்.';
      case 'kn':
        return 'ವೈಯಕ್ತಿಕಗೊಳಿಸಿದ ಅಪಾಯದ ಮೌಲ್ಯಮಾಪನ, ಸ್ವಯಂ-ಪರೀಕ್ಷೆಯ ಮಾರ್ಗದರ್ಶನ, ಶೈಕ್ಷಣಿಕ ಸಂಪನ್ಮೂಲಗಳು ಮತ್ತು ಬಹುಭಾಷಾ ಬೆಂಬಲವನ್ನು ಪಡೆಯಿರಿ.';
      case 'ml':
        return 'വ്യക്തിഗതമാക്കിയ അപകടസാധ്യത വിലയിരുത്തൽ, സ്വയം പരിശോധന മാർഗ്ഗനിർദ്ദേശം, വിദ്യാഭ്യാസ വിഭവങ്ങൾ എന്നിവ നേടുക.';
      case 'bn':
        return 'ব্যক্তিগতকৃত ঝুঁকি মূল্যায়ন, স্ব-পরীক্ষার নির্দেশিকা, শিক্ষামূলক সম্পদ এবং বহুভাষিক সহায়তা পান।';
      case 'mr':
        return 'वैयक्तिकृत जोखीम मूल्यांकन, स्वयं-तपासणी मार्गदर्शन, शैक्षणिक संसाधने आणि बहुभाषिक मदत मिळवा.';
      case 'gu':
        return 'વ્યક્તિગત જોખમ મૂલ્યાંકન, સ્વ-તપાસ માર્ગદર્શન, શૈક્ષણિક સંસાધનો અને બહુભાષી સહાય મેળવો.';
      case 'pa':
        return 'ਨਿੱਜੀ ਖਤਰੇ ਦਾ ਮੁਲਾਂਕਣ, ਸਵੈ-ਜਾਂਚ ਗਾਈਡੈਂਸ, ਵਿਦਿਅਕ ਸਰੋਤ ਅਤੇ ਬਹੁ-ਭਾਸ਼ਾਈ ਸਹਾਇਤਾ ਪ੍ਰਾਪਤ ਕਰੋ।';
      case 'ur':
        return 'ذاتی نوعیت کا خطرے کا جائزہ، خود جانچ کی رہنمائی، تعلیمی وسائل اور کثیر لسانی مدد حاصل کریں۔';
      case 'es':
        return 'Obtén evaluación de riesgo personalizada, guía de autoexamen, recursos educativos y soporte multilingüe para tu cuidado.';
      case 'fr':
        return 'Obtenez une évaluation personnalisée des risques, un guide d\'auto-examen, des ressources éducatives et un soutien multilingue.';
      case 'de':
        return 'Erhalten Sie eine personalisierte Risikobewertung, Anleitung zur Selbstuntersuchung, Bildungsressourcen und mehrsprachigen Support.';
      case 'pt':
        return 'Obtenha avaliação de risco personalizada, orientação para autoexame, recursos educacionais e suporte multilíngue.';
      case 'it':
        return 'Ottieni una valutazione del rischio personalizzata, guida all\'autoesame, risorse educative e supporto multilingue.';
      case 'zh':
        return '获取个性化风险评估、自我检查指导、教育资源和多语言支持。';
      case 'ja':
        return 'パーソナライズされたリスク評価、自己検診ガイド、教育リソース、多言語サポートを利用できます。';
      case 'ko':
        return '맞춤형 위험 평가, 자가 진단 가이드, 교육 자료 및 다국어 지원을 받아보세요.';
      case 'ar':
        return 'احصل على تقييم شخصي للمخاطر وإرشادات الفحص الذاتي والموارد التعليمية والدعم متعدد اللغات.';
      default:
        return 'Access personalized risk assessment, self-examination guidance, educational resources, and multilingual support throughout your care journey.';
    }
  }

  String get mentalHealthSupport {
    switch (locale.languageCode) {
      case 'hi':
        return 'मानसिक स्वास्थ्य सहायता';
      case 'te':
        return 'మానసిక ఆరోగ్య మద్దతు';
      case 'ta':
        return 'மன நல ஆதரவு';
      case 'kn':
        return 'ಮಾನಸಿಕ ಆರೋಗ್ಯ ಬೆಂಬಲ';
      case 'ml':
        return 'മാനസികാരോഗ്യ പിന്തുണ';
      case 'bn':
        return 'মানসিক স্বাস্থ্য সহায়তা';
      case 'mr':
        return 'मानसिक आरोग्य मदत';
      case 'gu':
        return 'માનસિક સ્વાસ્થ્ય સહાય';
      case 'pa':
        return 'ਮਾਨਸਿਕ ਸਿਹਤ ਸਹਾਇਤਾ';
      case 'ur':
        return 'ذہنی صحت کی معاونت';
      case 'es':
        return 'Apoyo para la salud mental';
      case 'fr':
        return 'Soutien en santé mentale';
      case 'de':
        return 'Unterstützung für psychische Gesundheit';
      case 'pt':
        return 'Suporte à saúde mental';
      case 'it':
        return 'Supporto per la salute mentale';
      case 'zh':
        return '心理健康支持';
      case 'ja':
        return 'メンタルヘルスサポート';
      case 'ko':
        return '정신 건강 지원';
      case 'ar':
        return 'دعم الصحة النفسية';
      default:
        return 'Mental Health Support';
    }
  }

  String get mentalHealthDescription {
    switch (locale.languageCode) {
      case 'hi':
        return 'भावनात्मक सहायता, निर्देशित श्वास अभ्यास, माइंडफुलनेस गतिविधियाँ और आपकी देखभाल यात्रा के दौरान कल्याण संसाधन खोजें।';
      case 'te':
        return 'మీ సంరక్షణ ప్రయాణంలో భావోద్వేగ మద్దతు, మార్గదర్శిత శ్వాస వ్యాయామాలు, మైండ్‌ఫుల్‌నెస్ కార్యకలాపాలు మరియు శ్రేయస్సు వనరులను కనుగొనండి.';
      case 'ta':
        return 'உங்கள் பராமரிப்பு பயணம் முழுவதும் உணர்ச்சி ஆதரவு, வழிகாட்டப்பட்ட சுவாசப் பயிற்சிகள், நினைவுணர்வு செயல்பாடுகள் மற்றும் நலவாழ்வு வளங்களைக் கண்டறியுங்கள்.';
      case 'kn':
        return 'ನಿಮ್ಮ ಆರೈಕೆ ಪ್ರಯಾಣದಾದ್ಯಂತ ಭಾವನಾತ್ಮಕ ಬೆಂಬಲ, ಮಾರ್ಗದರ್ಶಿತ ಉಸಿರಾಟ ವ್ಯಾಯಾಮಗಳು, ಮೈಂಡ್‌ಫುಲ್‌ನೆಸ್ ಚಟುವಟಿಕೆಗಳು ಮತ್ತು ಯೋಗಕ್ಷೇಮ ಸಂಪನ್ಮೂಲಗಳನ್ನು ಕಂಡುಕೊಳ್ಳಿ.';
      case 'ml':
        return 'നിങ്ങളുടെ പരിചരണ യാത്രയിൽ വൈകാരിക പിന്തുണ, മാർഗ്ഗനിർദ്ദേശമുള്ള ശ്വസന വ്യായാമങ്ങൾ, മൈൻഡ്‌ഫുൾനെസ് പ്രവർത്തനങ്ങൾ, ക്ഷേമ വിഭവങ്ങൾ എന്നിവ കണ്ടെത്തുക.';
      case 'bn':
        return 'আপনার যত্নের যাত্রায় মানসিক সহায়তা, নির্দেশিত শ্বাস-প্রশ্বাসের অনুশীলন, মাইন্ডফুলনেস কার্যক্রম এবং সুস্থতার সম্পদ খুঁজে পান।';
      case 'mr':
        return 'तुमच्या काळजीच्या प्रवासात भावनिक आधार, मार्गदर्शित श्वसन व्यायाम, माइंडफुलनेस उपक्रम आणि आरोग्यविषयक संसाधने शोधा.';
      case 'gu':
        return 'તમારી સંભાળની યાત્રા દરમિયાન ભાવનાત્મક સહાય, માર્ગદર્શિત શ્વાસ કસરતો, માઇન્ડફુલનેસ પ્રવૃત્તિઓ અને સુખાકારીના સંસાધનો શોધો.';
      case 'pa':
        return 'ਆਪਣੀ ਦੇਖਭਾਲ ਦੀ ਯਾਤਰਾ ਦੌਰਾਨ ਭਾਵਨਾਤਮਕ ਸਹਾਇਤਾ, ਗਾਈਡਡ ਸਾਹ ਲੈਣ ਦੀਆਂ ਕਸਰਤਾਂ, ਮਾਈਂਡਫੁਲਨੈੱਸ ਗਤੀਵਿਧੀਆਂ ਅਤੇ ਤੰਦਰੁਸਤੀ ਸਰੋਤ ਲੱਭੋ।';
      case 'ur':
        return 'اپنے نگہداشت کے سفر کے دوران جذباتی مدد، رہنمائی والی سانس کی مشقیں، ذہنی آگاہی کی سرگرمیاں اور بہبود کے وسائل حاصل کریں۔';
      case 'es':
        return 'Encuentra apoyo emocional, ejercicios de respiración guiada, actividades de atención plena y recursos de bienestar durante tu proceso de cuidado.';
      case 'fr':
        return 'Trouvez un soutien émotionnel, des exercices de respiration guidée, des activités de pleine conscience et des ressources de bien-être.';
      case 'de':
        return 'Finden Sie emotionale Unterstützung, geführte Atemübungen, Achtsamkeitsaktivitäten und Ressourcen für Ihr Wohlbefinden.';
      case 'pt':
        return 'Encontre apoio emocional, exercícios de respiração guiada, atividades de atenção plena e recursos de bem-estar durante sua jornada.';
      case 'it':
        return 'Trova supporto emotivo, esercizi di respirazione guidata, attività di consapevolezza e risorse per il benessere durante il tuo percorso.';
      case 'zh':
        return '在您的护理过程中获得情感支持、引导式呼吸练习、正念活动和身心健康资源。';
      case 'ja':
        return 'ケアの旅を通して、心のサポート、ガイド付き呼吸法、マインドフルネス活動、ウェルビーイングのリソースをご利用ください。';
      case 'ko':
        return '돌봄 과정에서 정서적 지원, 안내 호흡 운동, 마음챙김 활동과 웰빙 자료를 찾아보세요.';
      case 'ar':
        return 'اكتشف الدعم العاطفي وتمارين التنفس الموجهة وأنشطة اليقظة الذهنية وموارد الرفاه خلال رحلة الرعاية.';
      default:
        return 'Find emotional support, guided breathing exercises, mindfulness activities, and wellbeing resources throughout your care journey.';
    }
  }

  String get exploreResources {
    switch (locale.languageCode) {
      case 'hi':
        return 'संसाधन देखें';
      case 'te':
        return 'వనరులను అన్వేషించండి';
      case 'ta':
        return 'வளங்களைப் பார்க்கவும்';
      case 'kn':
        return 'ಸಂಪನ್ಮೂಲಗಳನ್ನು ಅನ್ವೇಷಿಸಿ';
      case 'ml':
        return 'വിഭവങ്ങൾ കാണുക';
      case 'bn':
        return 'সম্পদ দেখুন';
      case 'mr':
        return 'संसाधने पहा';
      case 'gu':
        return 'સંસાધનો જુઓ';
      case 'pa':
        return 'ਸਰੋਤ ਵੇਖੋ';
      case 'ur':
        return 'وسائل دیکھیں';
      case 'es':
        return 'Explorar recursos';
      case 'fr':
        return 'Explorer les ressources';
      case 'de':
        return 'Ressourcen entdecken';
      case 'pt':
        return 'Explorar recursos';
      case 'it':
        return 'Esplora le risorse';
      case 'zh':
        return '探索资源';
      case 'ja':
        return 'リソースを見る';
      case 'ko':
        return '리소스 살펴보기';
      case 'ar':
        return 'استكشف الموارد';
      default:
        return 'Explore Resources';
    }
  }

  String get latestAssessment {
    switch (locale.languageCode) {
      case 'hi':
        return 'नवीनतम मूल्यांकन';
      case 'te':
        return 'తాజా అంచనా';
      case 'ta':
        return 'சமீபத்திய மதிப்பீடு';
      case 'kn':
        return 'ಇತ್ತೀಚಿನ ಮೌಲ್ಯಮಾಪನ';
      case 'ml':
        return 'ഏറ്റവും പുതിയ വിലയിരുത്തൽ';
      case 'bn':
        return 'সর্বশেষ মূল্যায়ন';
      case 'mr':
        return 'नवीनतम मूल्यमापन';
      case 'gu':
        return 'તાજેતરનું મૂલ્યાંકન';
      case 'pa':
        return 'ਤਾਜ਼ਾ ਮੁਲਾਂਕਣ';
      case 'ur':
        return 'تازہ ترین جائزہ';
      case 'es':
        return 'Última evaluación';
      case 'fr':
        return 'Dernière évaluation';
      case 'de':
        return 'Neueste Bewertung';
      case 'pt':
        return 'Última avaliação';
      case 'it':
        return 'Ultima valutazione';
      case 'zh':
        return '最新评估';
      case 'ja':
        return '最新の評価';
      case 'ko':
        return '최근 평가';
      case 'ar':
        return 'أحدث تقييم';
      default:
        return 'Latest Assessment';
    }
  }

  String completedOn(String date) {
    switch (locale.languageCode) {
      case 'hi':
        return 'पूरा हुआ: $date';
      case 'te':
        return 'పూర్తయింది: $date';
      case 'ta':
        return 'முடிந்தது: $date';
      case 'kn':
        return 'ಪೂರ್ಣಗೊಂಡಿದೆ: $date';
      case 'ml':
        return 'പൂർത്തിയായി: $date';
      case 'bn':
        return 'সম্পন্ন হয়েছে: $date';
      case 'mr':
        return 'पूर्ण झाले: $date';
      case 'gu':
        return 'પૂર્ણ થયું: $date';
      case 'pa':
        return 'ਪੂਰਾ ਹੋਇਆ: $date';
      case 'ur':
        return 'مکمل ہوا: $date';
      case 'es':
        return 'Completado el: $date';
      case 'fr':
        return 'Terminé le : $date';
      case 'de':
        return 'Abgeschlossen am: $date';
      case 'pt':
        return 'Concluído em: $date';
      case 'it':
        return 'Completato il: $date';
      case 'zh':
        return '完成于：$date';
      case 'ja':
        return '完了日: $date';
      case 'ko':
        return '완료일: $date';
      case 'ar':
        return 'تم الاكتفاء في: $date';
      default:
        return 'Completed on: $date';
    }
  }

  String get date {
    switch (locale.languageCode) {
      case 'hi':
        return 'तिथि';
      case 'te':
        return 'తేదీ';
      case 'ta':
        return 'தேதி';
      case 'kn':
        return 'ದಿನಾಂಕ';
      case 'ml':
        return 'തീയതി';
      case 'bn':
        return 'তারিখ';
      case 'mr':
        return 'तारीख';
      case 'gu':
        return 'તારીખ';
      case 'pa':
        return 'ਮਿਤੀ';
      case 'ur':
        return 'تاریخ';
      case 'es':
        return 'Fecha';
      case 'fr':
        return 'Date';
      case 'de':
        return 'Datum';
      case 'pt':
        return 'Data';
      case 'it':
        return 'Data';
      case 'zh':
        return '日期';
      case 'ja':
        return '日付';
      case 'ko':
        return '날짜';
      case 'ar':
        return 'التاريخ';
      default:
        return 'Date';
    }
  }

  String responsesRecorded(Object count) {
    switch (locale.languageCode) {
      case 'hi':
        return 'उत्तर दर्ज किए गए: $count';
      case 'te':
        return 'సమాధానాలు రికార్డు చేయబడ్డాయి: $count';
      case 'ta':
        return 'பதில்கள் பதிவு செய்யப்பட்டன: $count';
      case 'kn':
        return 'ಉತ್ತರಗಳನ್ನು ದಾಖಲಿಸಲಾಗಿದೆ: $count';
      case 'ml':
        return 'മറുപടികൾ രേഖപ്പെടുത്തി: $count';
      case 'bn':
        return 'উত্তর রেকর্ড করা হয়েছে: $count';
      case 'mr':
        return 'प्रतिसाद नोंदवले: $count';
      case 'gu':
        return 'પ્રતિભાવો નોંધવામાં આવ્યા: $count';
      case 'pa':
        return 'ਜਵਾਬ ਦਰਜ ਕੀਤੇ ਗਏ: $count';
      case 'ur':
        return 'جوابات ریکارڈ کر لیے گئے: $count';
      case 'es':
        return 'Respuestas registradas: $count';
      case 'fr':
        return 'Réponses enregistrées : $count';
      case 'de':
        return 'Antworten erfasst: $count';
      case 'pt':
        return 'Respostas registradas: $count';
      case 'it':
        return 'Risposte registrate: $count';
      case 'zh':
        return '已记录回答：$count';
      case 'ja':
        return '回答が記録されました: $count';
      case 'ko':
        return '응답이 기록되었습니다: $count';
      case 'ar':
        return 'تم تسجيل الإجابات: $count';
      default:
        return 'Responses recorded: $count';
    }
  }

  String get questionnaireSavedSecurely {
    switch (locale.languageCode) {
      case 'hi':
        return 'प्रश्नावली सुरक्षित रूप से सहेजी गई है।';
      case 'te':
        return 'ప్రశ్నావళి సురక్షితంగా భద్రపరచబడింది.';
      case 'ta':
        return 'கேள்வித்தாள் பாதுகாப்பாக சேமிக்கப்பட்டது.';
      case 'kn':
        return 'ಪ್ರಶ್ನಾವಳಿಯನ್ನು ಸುರಕ್ಷಿತವಾಗಿ ಉಳಿಸಲಾಗಿದೆ.';
      case 'ml':
        return 'ചോദ്യാവലി സുരക്ഷിതമായി സൂക്ഷിച്ചു.';
      case 'bn':
        return 'প্রশ্নাবলী নিরাপদে সংরক্ষিত হয়েছে।';
      case 'mr':
        return 'प्रश्नावली सुरक्षितपणे जतन केली आहे.';
      case 'gu':
        return 'પ્રશ્નાવલી સુરક્ષિત રીતે સાચવવામાં આવી છે.';
      case 'pa':
        return 'ਪ੍ਰਸ਼ਨਾਂਵਲੀ ਸੁਰੱਖਿਅਤ ਢੰਗ ਨਾਲ ਸੰਭਾਲੀ ਗਈ ਹੈ।';
      case 'ur':
        return 'سوالنامہ محفوظ طریقے سے سنبھال لیا گیا ہے۔';
      case 'es':
        return 'Cuestionario guardado de forma segura.';
      case 'fr':
        return 'Questionnaire enregistré en toute sécurité.';
      case 'de':
        return 'Fragebogen sicher gespeichert.';
      case 'pt':
        return 'Questionário salvo com segurança.';
      case 'it':
        return 'Questionario salvato in modo sicuro.';
      case 'zh':
        return '问卷已妥善保存。';
      case 'ja':
        return '質問票は安全に保存されました。';
      case 'ko':
        return '설문지가 안전하게 저장되었습니다.';
      case 'ar':
        return 'تم حفظ الاستبيان بأمان.';
      default:
        return 'Questionnaire saved securely.';
    }
  }

  String get healthAwarenessDisclaimer {
    switch (locale.languageCode) {
      case 'hi':
        return 'स्वास्थ्य जागरूकता अस्वीकरण';
      case 'te':
        return 'ఆరోగ్య అవగాహన నిరాకరణ';
      case 'ta':
        return 'சுகாதார விழிப்புணர்வு மறுப்பு';
      case 'kn':
        return 'ಆರೋಗ್ಯ ಜಾಗೃತಿ ಹಕ್ಕುತ್ಯಾಗ';
      case 'ml':
        return 'ആരോഗ്യ ബോധവൽക്കരണ നിഷേധം';
      case 'bn':
        return 'স্বাস্থ্য সচেতনতা দাবিত্যাগ';
      case 'mr':
        return 'आरोग्य जागरूकता अस्वीकरण';
      case 'gu':
        return 'સ્વાસ્થ્ય જાગૃતિ અસ્વીકરણ';
      case 'pa':
        return 'ਸਿਹਤ ਜਾਗਰੂਕਤਾ ਦਾਅਵਾ ਰੱਦ';
      case 'ur':
        return 'صحت کی آگاہی کا ڈسکلیمر';
      case 'es':
        return 'Aviso de concientización sobre la salud';
      case 'fr':
        return 'Avertissement de sensibilisation à la santé';
      case 'de':
        return 'Gesundheitsaufklärungs-Haftungsausschluss';
      case 'pt':
        return 'Isenção de responsabilidade sobre saúde';
      case 'it':
        return 'Esclusione di responsabilità sulla salute';
      case 'zh':
        return '健康意识免责声明';
      case 'ja':
        return '健康意識に関する免責事項';
      case 'ko':
        return '건강 인식 면책 조항';
      case 'ar':
        return 'إخلاء مسؤولية للتوعية الصحية';
      default:
        return 'Health Awareness Disclaimer';
    }
  }

  // ---------------------------------------------------------------------------
  // AUTH - LOGIN SCREEN
  // ---------------------------------------------------------------------------

  String get invalidMobileNumber {
    switch (locale.languageCode) {
      case 'hi':
        return 'कृपया एक वैध 10-अंकीय मोबाइल नंबर दर्ज करें';
      case 'te':
        return 'దయచేసి సరైన 10 అంకెల మొబైల్ సంఖ్యను నమోదు చేయండి';
      case 'ta':
        return 'செல்லுபடியாகும் 10 இலக்க மொபைல் எண்ணை உள்ளிடவும்';
      case 'kn':
        return 'దయవిట్టు చెల్లుపడియాగువ 10 అలకియ మొబైలా సంఖ్యೆಯನ್ನು నమూదించి';
      case 'ml':
        return 'ദയവായി സാധുവായ 10 അക്ക മൊബൈൽ നമ്പർ നൽകുക';
      case 'bn':
        return 'একটি বৈধ ১০-সংখ্যার মোবাইল নম্বর লিখুন';
      case 'mr':
        return 'कृपया एक वैध १०-अंकी मोबाइल नंबर प्रविष्ट करा';
      case 'gu':
        return 'કૃપા કરીને માન્ય 10-આંકડાનો મોબાઇલ નંબર દાખલ કરો';
      case 'pa':
        return 'ਕਿਰਪਾ ਕਰਕੇ ਇੱਕ ਮਾਨਤਾ ਪ੍ਰਾਪਤ 10-ਅੰਕਾਂ ਦਾ ਮੋਬਾਈਲ ਨੰਬਰ ਦਰਜ ਕਰੋ';
      case 'ur':
        return 'براہ کرم ایک درست 10 ہندسوں کا موبائل نمبر درج کریں';
      case 'es':
        return 'Por favor ingrese un número de teléfono móvil válido de 10 dígitos';
      case 'fr':
        return 'Veuillez saisir un numéro de téléphone mobile valide à 10 chiffres';
      case 'de':
        return 'Bitte geben Sie eine gültige 10-stellige Handynummer ein';
      case 'pt':
        return 'Por favor, insira um número de celular válido com 10 dígitos';
      case 'it':
        return 'Inserisci un numero di cellulare valido di 10 cifre';
      case 'zh':
        return '请输入有效的10位手机号码';
      case 'ja':
        return '有効な10桁の携帯電話番号を入力してください';
      case 'ko':
        return '올바른 10자리 휴대폰 번호를 입력하세요';
      case 'ar':
        return 'يرجى إدخال رقم هاتف محمول صالح مكون من 10 أرقام';
      default:
        return 'Please enter a valid 10-digit mobile number';
    }
  }

  String unableToStartDemoModeWithReason(String reason) {
    switch (locale.languageCode) {
      case 'hi':
        return 'डेमो मोड शुरू करने में असमर्थ: $reason';
      case 'te':
        return 'డెమో మోడ్‌ను ప్రారంభించలేకపోయాము: $reason';
      case 'ta':
        return 'டெமோ பயன்முறையைத் தொடங்க முடியவில்லை: $reason';
      case 'kn':
        return 'ಡೆಮೊ ಮೋಡ್ ಪ್ರಾರಂಭಿಸಲು ಸಾಧ್ಯವಾಗಿಲ್ಲ: $reason';
      case 'ml':
        return 'ഡെമോ മോഡ് ആരംഭിക്കാൻ കഴിഞ്ഞില്ല: $reason';
      case 'bn':
        return 'ডেমো মোড শুরু করা যায়নি: $reason';
      case 'mr':
        return 'डेमो मोड सुरू करण्यात अक्षम: $reason';
      case 'gu':
        return 'ડેમો મોડ શરૂ કરવામાં અસમર્થ: $reason';
      case 'pa':
        return 'ਡੇਮੋ ਮੋਡ ਸ਼ੁਰੂ ਕਰਨ ਵਿੱਚ ਅਸਮਰੱਥ: $reason';
      case 'ur':
        return 'ڈیمو موڈ شروع کرنے میں ناکام: $reason';
      case 'es':
        return 'No se pudo iniciar el modo de demostración: $reason';
      case 'fr':
        return 'Impossible de démarrer le mode démo: $reason';
      case 'de':
        return 'Demomodus konnte nicht gestartet werden: $reason';
      case 'pt':
        return 'Não foi possível iniciar o modo de demonstração: $reason';
      case 'it':
        return 'Impossibile avviare la modalità demo: $reason';
      case 'zh':
        return '无法启动演示模式：$reason';
      case 'ja':
        return 'デモモードを開始できません: $reason';
      case 'ko':
        return '데모 모드를 시작할 수 없습니다: $reason';
      case 'ar':
        return 'تعذر بدء وضع العرض التوضيحي: $reason';
      default:
        return 'Unable to start demo mode: $reason';
    }
  }

  String get unableToStartDemoMode {
    switch (locale.languageCode) {
      case 'hi':
        return 'डेमो मोड शुरू करने में असमर्थ। कृपया पुनः प्रयास करें।';
      case 'te':
        return 'డెమో మోడ్‌ను ప్రారంభించలేకపోయాము. దయచేసి మళ్లీ ప్రయత్నించండి.';
      case 'ta':
        return 'டெமோ பயன்முறையைத் தொடங்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';
      case 'kn':
        return 'ಡೆಮೊ ಮೋಡ್ ಪ್ರಾರಂಭಿಸಲು ಸಾಧ್ಯವಾಗಿಲ್ಲ. దయవిట్టు మళ్లీ ప్రయత్నిసి.';
      case 'ml':
        return 'ഡെമോ മോഡ് ആരംഭിക്കാൻ കഴിഞ്ഞില്ല. ദയവായി വീണ്ടും ശ്രമിക്കുക.';
      case 'bn':
        return 'ডেমো মোড শুরু করা যায়নি। আবার চেষ্টা করুন।';
      case 'mr':
        return 'डेमो मोड सुरू करण्यात अक्षम. कृपया पुन्हा प्रयत्न करा.';
      case 'gu':
        return 'ડેમો મોડ શરૂ કરવામાં અસમર્થ. કૃપા કરીને ફરી પ્રયાસ કરો.';
      case 'pa':
        return 'ਡੇਮੋ ਮੋਡ ਸ਼ੁਰੂ ਕਰਨ ਵਿੱਚ ਅਸਮਰੱਥ। ਕਿਰਪਾ ਕਰਕੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';
      case 'ur':
        return 'ڈیمو موڈ شروع کرنے میں ناکام۔ دوبارہ کوشش کریں۔';
      case 'es':
        return 'No se pudo iniciar el modo de demostración. Inténtelo de nuevo.';
      case 'fr':
        return 'Impossible de démarrer le mode démo. Veuillez réessayer.';
      case 'de':
        return 'Demomodus konnte nicht gestartet werden. Bitte versuchen Sie es erneut.';
      case 'pt':
        return 'Não foi possível iniciar o modo de demonstração. Tente novamente.';
      case 'it':
        return 'Impossibile avviare la modalità demo. Riprova.';
      case 'zh':
        return '无法启动演示模式。请重试。';
      case 'ja':
        return 'デモモードを開始できません。もう一度お試しください。';
      case 'ko':
        return '데모 모드를 시작할 수 없습니다. 다시 시도해 주세요.';
      case 'ar':
        return 'تعذر بدء وضع العرض التوضيحي. يرجى المحاولة مرة أخرى.';
      default:
        return 'Unable to start demo mode. Please try again.';
    }
  }

  String get loginSubtitle {
    switch (locale.languageCode) {
      case 'hi':
        return 'शुरू करने के लिए अपना मोबाइल नंबर दर्ज करें';
      case 'te':
        return 'ప్రారంభించడానికి మీ మొబైల్ సంఖ్యను నమోదు చేయండి';
      case 'ta':
        return 'தொடங்க உங்கள் மொபைல் எண்ணை உள்ளிடவும்';
      case 'kn':
        return 'ప్రారంభిసలు నిమ్మ మొబైలా సంఖ్యೆಯನ್ನು నమూదించి';
      case 'ml':
        return 'ആരംഭിക്കുന്നതിന് നിങ്ങളുടെ മൊബൈൽ നമ്പർ നൽകുക';
      case 'bn':
        return 'শুরু করতে আপনার মোবাইল নম্বর লিখুন';
      case 'mr':
        return 'सुरू करण्यासाठी तुमचा मोबाइल नंबर प्रविष्ट करा';
      case 'gu':
        return 'શરૂ કરવા માટે તમારો મોબાઇલ નંબર દાખલ કરો';
      case 'pa':
        return 'ਸ਼ੁਰੂ ਕਰਨ ਲਈ ਆਪਣਾ ਮੋਬਾਈਲ ਨੰਬਰ ਦਰਜ ਕਰੋ';
      case 'ur':
        return 'شروع کرنے کے لیے اپنا موبائل نمبر درج کریں';
      case 'es':
        return 'Ingrese su número de móvil para comenzar';
      case 'fr':
        return 'Saisissez votre numéro de mobile pour commencer';
      case 'de':
        return 'Geben Sie Ihre Handynummer ein, um zu beginnen';
      case 'pt':
        return 'Insira seu número de celular para começar';
      case 'it':
        return 'Inserisci il tuo numero di cellulare per iniziare';
      case 'zh':
        return '输入您的手机号码以开始';
      case 'ja':
        return '携帯電話番号を入力して開始してください';
      case 'ko':
        return '시작하려면 휴대폰 번호를 입력하세요';
      case 'ar':
        return 'أدخل رقم هاتفك المحمول للبدء';
      default:
        return 'Enter your mobile number to get started';
    }
  }

  String get mobileNumber {
    switch (locale.languageCode) {
      case 'hi':
        return 'मोबाइल नंबर';
      case 'te':
        return 'మొబైల్ సంఖ్య';
      case 'ta':
        return 'மொபைல் எண்';
      case 'kn':
        return 'మొబైలా సంఖ్యె';
      case 'ml':
        return 'മൊബൈൽ നമ്പർ';
      case 'bn':
        return 'মোবাইল নম্বর';
      case 'mr':
        return 'मोबाइल नंबर';
      case 'gu':
        return 'મોબાઇલ નંબર';
      case 'pa':
        return 'ਮੋਬਾਈਲ ਨੰਬਰ';
      case 'ur':
        return 'موبائل نمبر';
      case 'es':
        return 'Número de móvil';
      case 'fr':
        return 'Numéro de mobile';
      case 'de':
        return 'Handynummer';
      case 'pt':
        return 'Número de celular';
      case 'it':
        return 'Numero di cellulare';
      case 'zh':
        return '手机号码';
      case 'ja':
        return '携帯電話番号';
      case 'ko':
        return '휴대폰 번호';
      case 'ar':
        return 'رقم الهاتف المحمول';
      default:
        return 'Mobile Number';
    }
  }

  String get enterMobileNumberHint {
    switch (locale.languageCode) {
      case 'hi':
        return '10 अंकों का नंबर दर्ज करें';
      case 'te':
        return '10 అంకెల సంఖ్యను నమోదు చేయండి';
      case 'ta':
        return '10 இலக்க எண்ணை உள்ளிடவும்';
      case 'kn':
        return '10 అలకియ సంఖ్యೆಯನ್ನು నమూదించి';
      case 'ml':
        return '10 അക്ക നമ്പർ നൽകുക';
      case 'bn':
        return '১০-সংখ্যার নম্বর লিখুন';
      case 'mr':
        return '१०-अंकी नंबर प्रविष्ट करा';
      case 'gu':
        return '10-આંકડાનો નંબર દાખલ કરો';
      case 'pa':
        return '10-ਅੰਕਾਂ ਦਾ ਨੰਬਰ ਦਰਜ ਕਰੋ';
      case 'ur':
        return '10 ہندسوں کا نمبر درج کریں';
      case 'es':
        return 'Ingrese el número de 10 dígitos';
      case 'fr':
        return 'Saisissez le numéro à 10 chiffres';
      case 'de':
        return 'Geben Sie die 10-stellige Nummer ein';
      case 'pt':
        return 'Insira o número de 10 dígitos';
      case 'it':
        return 'Inserisci il numero di 10 cifre';
      case 'zh':
        return '输入10位数字';
      case 'ja':
        return '10桁の番号を入力';
      case 'ko':
        return '10자리 번호 입력';
      case 'ar':
        return 'أدخل الرقم المكون من 10 أرقام';
      default:
        return 'Enter 10-digit number';
    }
  }

  String get sendOtp {
    switch (locale.languageCode) {
      case 'hi':
        return 'ओटीपी भेजें';
      case 'te':
        return 'OTP పంపండి';
      case 'ta':
        return 'OTP அனுப்பவும்';
      case 'kn':
        return 'OTP రవానిసి';
      case 'ml':
        return 'OTP അയക്കുക';
      case 'bn':
        return 'ওটিপি পাঠান';
      case 'mr':
        return 'OTP पाठवा';
      case 'gu':
        return 'OTP મોકલો';
      case 'pa':
        return 'OTP ਭੇਜੋ';
      case 'ur':
        return 'او ٹی پی بھیجیں';
      case 'es':
        return 'Enviar OTP';
      case 'fr':
        return 'Envoyer OTP';
      case 'de':
        return 'OTP senden';
      case 'pt':
        return 'Enviar OTP';
      case 'it':
        return 'Invia OTP';
      case 'zh':
        return '发送验证码';
      case 'ja':
        return 'OTPを送信';
      case 'ko':
        return 'OTP 전송';
      case 'ar':
        return 'إرسال رمز OTP';
      default:
        return 'Send OTP';
    }
  }

  String get byContinuingAgree {
    switch (locale.languageCode) {
      case 'hi':
        return 'आगे बढ़ने पर, आप हमारी शर्तों और गोपनीयता नीति से सहमत होते हैं';
      case 'te':
        return 'కొనసాగించడం ద్వారా, మీరు మా నిబంధనలు & గోప్యతా విధానానికి అంగీకరిస్తున్నారు';
      case 'ta':
        return 'தொடர்வதன் மூலம், எங்கள் விதிமுறைகள் & தனியுரிமைக் கொள்கையை ஏற்கிறீர்கள்';
      case 'kn':
        return 'ముందువరియువుదరింద, నియవు నమ్మ నియమగళు మత్తు నగోప్యతా నిలవరిగె ఒప్పిగుత్తిరి';
      case 'ml':
        return 'തുടരുന്നതിലൂടെ, ഞങ്ങളുടെ നിബന്ധനകളും സ്വകാര്യതാ നയവും നിങ്ങൾ അംഗീകരിക്കുന്നു';
      case 'bn':
        return 'এগিয়ে যাওয়ার মাধ্যমে, আপনি আমাদের শর্তাবলী এবং গোপনীয়তা নীতিতে সম্মতি দিচ্ছেন';
      case 'mr':
        return 'पुढे चालू ठेवून, तुम्ही आमच्या अटी व गोपनीयता धोरणास सहमती देता';
      case 'gu':
        return 'આગળ વધીને, તમે અમારી શરતો અને ગોપનીયતા નીતિ સાથે સહમત થાઓ છો';
      case 'pa':
        return 'ਜਾਰੀ ਰੱਖ ਕੇ, ਤੁਸੀਂ ਸਾਡੀਆਂ ਸ਼ਰਤਾਂ ਅਤੇ ਗੋਪਨੀਯਤਾ ਨੀਤੀ ਨਾਲ ਸਹਿਮਤ ਹੁੰਦੇ ਹੋ';
      case 'ur':
        return 'جاری رکھ کر، آپ ہماری شرائط اور پرائیویسی پالیسی سے اتفاق کرتے ہیں';
      case 'es':
        return 'Al continuar, acepta nuestros Términos y Política de privacidad';
      case 'fr':
        return 'En continuant, vous acceptez nos conditions et notre politique de confidentialité';
      case 'de':
        return 'Indem Sie fortfahren, stimmen Sie unseren Nutzungsbedingungen und Datenschutzbestimmungen zu';
      case 'pt':
        return 'Ao continuar, você concorda com nossos Termos e Política de Privacidade';
      case 'it':
        return 'Continuando, accetti i nostri Termini e la nostra Informativa sulla privacy';
      case 'zh':
        return '继续即表示您同意我们的条款和隐私政策';
      case 'ja':
        return '続行することにより、利用規約とプライバシーポリシーに同意したことになります';
      case 'ko':
        return '계속 진행하면 약관 및 개인정보 처리방침에 동의하게 됩니다';
      case 'ar':
        return 'بالمتابعة، فإنك توافق على الشروط وسياسة الخصوصية الخاصة بنا';
      default:
        return 'By continuing, you agree to our Terms & Privacy Policy';
    }
  }

  String get yourInfoHandledSecurely {
    switch (locale.languageCode) {
      case 'hi':
        return 'आपकी जानकारी सुरक्षित रूप से संभाली जाती है';
      case 'te':
        return 'మీ సమాచారం సురక్షితంగా నిర్వహించబడుతుంది';
      case 'ta':
        return 'உங்கள் தகவல் பாதுகாப்பாக கையாளப்படுகிறது';
      case 'kn':
        return 'నిమ్మ మాహితియు సురక్షితవాగి నిర్వహిసల్పడుత్తదె';
      case 'ml':
        return 'നിങ്ങളുടെ വിവരങ്ങൾ സുരക്ഷിതമായി കൈകാര്യം ചെയ്യുന്നു';
      case 'bn':
        return 'আপনার তথ্য নিরাপদে সংরক্ষণ করা হয়';
      case 'mr':
        return 'तुमची माहिती सुरक्षितपणे हाताळली जाते';
      case 'gu':
        return 'તમારી માહિતી સુરક્ષિત રીતે हाताળવામાં આવે છે';
      case 'pa':
        return 'ਤੁਹਾਡੀ ਜਾਣਕਾਰੀ ਸੁਰੱਖਿਅਤ ਢੰਗ ਨਾਲ ਸੰਭਾਲੀ ਜਾਂਦੀ ਹੈ';
      case 'ur':
        return 'آپ کی معلومات کو محفوظ طریقے سے سنبھالا جاتا ہے';
      case 'es':
        return 'Su información se gestiona de forma segura';
      case 'fr':
        return 'Vos informations sont traitées en toute sécurité';
      case 'de':
        return 'Ihre Informationen werden sicher behandelt';
      case 'pt':
        return 'Suas informações são tratadas com segurança';
      case 'it':
        return 'Le tue informazioni sono gestite in modo sicuro';
      case 'zh':
        return '您的信息得到妥善安全处理';
      case 'ja':
        return 'お客様の情報は安全に取り扱われます';
      case 'ko':
        return '귀하의 정보는 안전하게 처리됩니다';
      case 'ar':
        return 'تم التعامل مع معلوماتك بأمان';
      default:
        return 'Your information is handled securely';
    }
  }

  String get skipLoginDemo {
    switch (locale.languageCode) {
      case 'hi':
        return 'लॉगिन छोड़ें (डेमो मोड)';
      case 'te':
        return 'లాగిన్ తీసివేయండి (డెమో మోడ్)';
      case 'ta':
        return 'உள்நுழைவைத் தவிர்க்கவும் (டெமோ பயன்முறை)';
      case 'kn':
        return 'ల్యాగిన్ డిసెంబర్ (డెమో మోడ్)';
      case 'ml':
        return 'ലോഗിൻ ഒഴിവാക്കുക (ഡെമോ മോഡ്)';
      case 'bn':
        return 'লগইন এড়িয়ে যান (ডেমো মোড)';
      case 'mr':
        return 'लॉगिन वगळा (डेमो मोड)';
      case 'gu':
        return 'લૉગઇન છોડો (ડેમો મોડ)';
      case 'pa':
        return 'ਲੌਗਇਨ ਛੱਡੋ (ਡੇਮੋ ਮੋਡ)';
      case 'ur':
        return 'لاگ ان چھوڑیں (ڈیمو موڈ)';
      case 'es':
        return 'Omitir inicio de sesión (Modo demo)';
      case 'fr':
        return 'Passer la connexion (Mode démo)';
      case 'de':
        return 'Anmeldung überspringen (Demomodus)';
      case 'pt':
        return 'Pular login (Modo de demonstração)';
      case 'it':
        return 'Salta il login (Modalità demo)';
      case 'zh':
        return '跳过登录（演示模式）';
      case 'ja':
        return 'ログインをスキップ（デモモード）';
      case 'ko':
        return '로그인 건너뛰기 (데모 모드)';
      case 'ar':
        return 'تخطي تسجيل الدخول (وضع العرض التوضيحي)';
      default:
        return 'Skip Login (Demo Mode)';
    }
  }

  String get demoModeDevCaption {
    switch (locale.languageCode) {
      case 'hi':
        return 'डेमो मोड परीक्षण के लिए त्वरित पहुँच की अनुमति देता है';
      case 'te':
        return 'డెమో మోడ్ పరీక్ష కోసం తక్షణ ప్రాప్యతను అనుమతిస్తుంది';
      case 'ta':
        return 'டெமோ பயன்முறை சோதனைக் கான உடனடி அணுகலை அனுமதிக்கிறது';
      case 'kn':
        return 'డెమో మోడ్ పరీక్షిసలుక్షణ అక్రాస అనుమతిసత్తదె';
      case 'ml':
        return 'ഡെമോ മോഡ് പരിശോധനയ്ക്കായി തൽക്ഷണ ആക്സസ് നൽകുന്നു';
      case 'bn':
        return 'ডেমো মোড পরীক্ষার জন্য তাৎক্ষণিক প্রবেশের সুযোগ দেয়';
      case 'mr':
        return 'डेमो मोड चाचणीसाठी त्वरित प्रवेशाची अनुमती देतो';
      case 'gu':
        return 'ડેમો મોડ પરીક્ષણ માટે ત્વરિત એક્સેસની મંજૂરી આપે છે';
      case 'pa':
        return 'ਡੇਮੋ ਮੋਡ ਟੈਸਟਿੰਗ ਲਈ ਤੁਰੰਤ ਪਹੁੰਚ ਦੀ ਇਜਾਜ਼ਤ ਦਿੰਦਾ ਹੈ';
      case 'ur':
        return 'ڈیمو موڈ ٹیسٹنگ کے لیے فوری رسائی کی اجازت دیتا ہے';
      case 'es':
        return 'El modo demo permite acceso instantáneo para pruebas';
      case 'fr':
        return 'Le mode démo permet un accès instantané pour les tests';
      case 'de':
        return 'Der Demomodus ermöglicht sofortigen Zugriff zum Testen';
      case 'pt':
        return 'O modo de demonstração permite acesso instantâneo para testes';
      case 'it':
        return 'La modalità demo consente un accesso immediato per i test';
      case 'zh':
        return '演示模式允许即时访问以进行测试';
      case 'ja':
        return 'デモモードではテスト用の即時アクセスが可能です';
      case 'ko':
        return '데모 모드를 통해 테스트용 즉시 액세스가 가능합니다';
      case 'ar':
        return 'يتيح وضع العرض التوضيحي الوصول الفوري للاختبار';
      default:
        return 'Demo mode allows instant access for testing';
    }
  }

  // ---------------------------------------------------------------------------
  // AUTH - OTP SCREEN
  // ---------------------------------------------------------------------------

  String get pleaseEnterValid6DigitOtp {
    switch (locale.languageCode) {
      case 'hi':
        return 'कृपया एक वैध 6-अंकीय ओटीपी दर्ज करें';
      case 'te':
        return 'దయచేసి సరైన 6 అంకెల OTP ని నమోదు చేయండి';
      case 'ta':
        return 'செல்லுபடியாகும் 6 இலக்க OTP ஐ உள்ளிடவும்';
      case 'kn':
        return 'దయవిట్టు చెల్లుపడియాగువ 6 అలకియ OTP నమూదించి';
      case 'ml':
        return 'ദയവായി സാധുവായ 6 അക്ക OTP നൽകുക';
      case 'bn':
        return 'একটি বৈধ ৬-সংখ্যার ওটিপি লিখুন';
      case 'mr':
        return 'कृपया एक वैध ६-अंकी OTP प्रविष्ट करा';
      case 'gu':
        return 'કૃપા કરીને માન્ય 6-આંકડાનો OTP દાખલ કરો';
      case 'pa':
        return 'ਕਿਰਪਾ ਕਰਕੇ ਇੱਕ ਮਾਨਤਾ ਪ੍ਰਾਪਤ 6-ਅੰਕਾਂ ਦਾ OTP ਦਰਜ ਕਰੋ';
      case 'ur':
        return 'براہ کرم ایک درست 6 ہندسوں کا او ٹی پی درج کریں';
      case 'es':
        return 'Por favor ingrese un OTP válido de 6 dígitos';
      case 'fr':
        return 'Veuillez saisir un OTP valide à 6 chiffres';
      case 'de':
        return 'Bitte geben Sie einen gültigen 6-stelligen OTP ein';
      case 'pt':
        return 'Por favor, insira um OTP válido de 6 dígitos';
      case 'it':
        return 'Inserisci un OTP valido di 6 cifre';
      case 'zh':
        return '请输入有效的6位验证码';
      case 'ja':
        return '有効な6桁のOTPを入力してください';
      case 'ko':
        return '올바른 6자리 OTP를 입력하세요';
      case 'ar':
        return 'يرجى إدخال رمز OTP صالح مكون من 6 أرقام';
      default:
        return 'Please enter a valid 6-digit OTP';
    }
  }

  String get newDemoOtpReady {
    switch (locale.languageCode) {
      case 'hi':
        return 'नया डेमो ओटीपी तैयार है';
      case 'te':
        return 'క్రొత్త డెమో OTP సిద్ధంగా ఉంది';
      case 'ta':
        return 'புதிய டெமோ OTP தயாராக உள்ளது';
      case 'kn':
        return 'ಹೊಸ ಡೆಮೊ OTP ಸಿದ್ಧವಾಗಿದೆ';
      case 'ml':
        return 'പുതിയ ഡെമോ OTP തയ്യാറാണ്';
      case 'bn':
        return 'নতুন ডেমো ওটিপি তৈরি';
      case 'mr':
        return 'नवीन डेमो OTP तयार आहे';
      case 'gu':
        return 'નવો ડેમો OTP તૈયાર છે';
      case 'pa':
        return 'ਨਵਾਂ ਡੇਮੋ OTP ਤਿਆਰ ਹੈ';
      case 'ur':
        return 'نیا ڈیمو او ٹی پی تیار ہے';
      case 'es':
        return 'Nuevo OTP de demostración listo';
      case 'fr':
        return 'Nouvel OTP démo prêt';
      case 'de':
        return 'Neuer Demo-OTP bereit';
      case 'pt':
        return 'Novo OTP de demonstração pronto';
      case 'it':
        return 'Nuovo OTP demo pronto';
      case 'zh':
        return '新的演示验证码就绪';
      case 'ja':
        return '新しいデモOTPの準備ができました';
      case 'ko':
        return '새 데모 OTP 준비 완료';
      case 'ar':
        return 'رمز OTP التوضيحي الجديد جاهز';
      default:
        return 'New demo OTP is ready';
    }
  }

  String get otpVerification {
    switch (locale.languageCode) {
      case 'hi':
        return 'ओटीपी सत्यापन';
      case 'te':
        return 'OTP పరిశీలన';
      case 'ta':
        return 'OTP சரிபார்ப்பு';
      case 'kn':
        return 'OTP ಪರಿಶೀಲನೆ';
      case 'ml':
        return 'OTP പരിശോധന';
      case 'bn':
        return 'ওটিপি যাচাইকরণ';
      case 'mr':
        return 'OTP पडताळणी';
      case 'gu':
        return 'OTP ચકાસણી';
      case 'pa':
        return 'OTP ਦੀ ਪੁਸ਼ਟੀ';
      case 'ur':
        return 'او ٹی پی کی تصدیق';
      case 'es':
        return 'Verificación OTP';
      case 'fr':
        return 'Vérification OTP';
      case 'de':
        return 'OTP-Verifizierung';
      case 'pt':
        return 'Verificação OTP';
      case 'it':
        return 'Verifica OTP';
      case 'zh':
        return '验证码验证';
      case 'ja':
        return 'OTP検証';
      case 'ko':
        return 'OTP 인증';
      case 'ar':
        return 'التحقق من رمز OTP';
      default:
        return 'OTP Verification';
    }
  }

  String enterVerificationCodeSentTo(String phone) {
    switch (locale.languageCode) {
      case 'hi':
        return '$phone पर भेजा गया सत्यापन कोड दर्ज करें';
      case 'te':
        return '$phone కు పంపిన పరిశీలన కోడ్‌ను నమోదు చేయండి';
      case 'ta':
        return '$phone -க்கு அனுப்பப்பட்ட சரிபார்ப்புக் குறியீட்டை உள்ளிடவும்';
      case 'kn':
        return '$phone ಗೆ ಕಳುಹಿಸಲಾದ ಪರಿಶೀಲನಾ ಕೋಡ್ ನಮೂದಿಸಿ';
      case 'ml':
        return '$phone-ലേക്ക് അയച്ച സ്ഥിരീകരണ കോഡ് നൽകുക';
      case 'bn':
        return '$phone নম্বরে পাঠানো যাচাইকরণ কোডটি লিখুন';
      case 'mr':
        return '$phone वर पाठवलेला पडताळणी कोड प्रविष्ट करा';
      case 'gu':
        return '$phone પર મોકલેલ ચકાસણી કોડ દાખલ કરો';
      case 'pa':
        return '$phone ਤੇ ਭੇਜਿਆ ਗਿਆ ਪੁਸ਼ਟੀਕਰਨ ਕੋਡ ਦਰਜ ਕਰੋ';
      case 'ur':
        return '$phone پر بھیجا گیا تصدیقی کوڈ درج کریں';
      case 'es':
        return 'Ingrese el código de verificación enviado a $phone';
      case 'fr':
        return 'Saisissez le code de vérification envoyé au $phone';
      case 'de':
        return 'Geben Sie den Verifizierungscode ein, der an $phone gesendet wurde';
      case 'pt':
        return 'Insira o código de verificação enviado para $phone';
      case 'it':
        return 'Inserisci il codice di verifica inviato a $phone';
      case 'zh':
        return '输入发送至 $phone 的验证码';
      case 'ja':
        return '$phone に送信された認証コードを入力してください';
      case 'ko':
        return '$phone (으)로 전송된 인증 코드를 입력하세요';
      case 'ar':
        return 'أدخل رمز التحقق المرسل إلى $phone';
      default:
        return 'Enter the verification code sent to $phone';
    }
  }

  String get demoModeUseOtp {
    switch (locale.languageCode) {
      case 'hi':
        return 'डेमो मोड: किसी भी 6-अंकीय ओटीपी का उपयोग करें (उदा. 123456)';
      case 'te':
        return 'డెమో మోడ్: ఏదైనా 6-అంకెల OTP ఉపయోగించండి (ఉదా. 123456)';
      case 'ta':
        return 'டெமோ பயன்முறை: ஏதேனும் 6 இலக்க OTP ஐப் பயன்படுத்தவும் (எ.கா. 123456)';
      case 'kn':
        return 'ಡೆಮೊ ಮೋಡ್: ಯಾವುದೇ 6-ಅಂಕಿಯ OTP ಬಳಸಿ (ಉದಾ. 123456)';
      case 'ml':
        return 'ഡെമോ മോഡ്: ഏതെങ്കിലും 6 അക്ക OTP ഉപയോഗിക്കുക (ഉദാ. 123456)';
      case 'bn':
        return 'ডেমো মোড: যেকোনো ৬-সংখ্যার ওটিপি ব্যবহার করুন (যেমন ১২৩৪৫৬)';
      case 'mr':
        return 'डेमो मोड: कोणताही ६-अंकी OTP वापरा (उदा. १२३४५६)';
      case 'gu':
        return 'ડેમો મોડ: કોઈપણ 6-આંકડાનો OTP વાપરો (દા.ત. 123456)';
      case 'pa':
        return 'ਡੇਮੋ ਮੋਡ: ਕਿਸੇ ਵੀ 6-ਅੰਕਾਂ ਦੇ OTP ਦੀ ਵਰਤੋਂ ਕਰੋ (ਉਦਾ. 123456)';
      case 'ur':
        return 'ڈیمو موڈ: کوئی بھی 6 ہندسوں کا او ٹی پی استعمال کریں (مثلاً 123456)';
      case 'es':
        return 'Modo demo: use cualquier OTP de 6 dígitos (ej. 123456)';
      case 'fr':
        return 'Mode démo : utilisez n\'importe quel OTP à 6 chiffres (ex. 123456)';
      case 'de':
        return 'Demomodus: Verwenden Sie einen beliebigen 6-stelligen OTP (z. B. 123456)';
      case 'pt':
        return 'Modo demo: use qualquer OTP de 6 dígitos (ex. 123456)';
      case 'it':
        return 'Modalità demo: usa qualsiasi OTP di 6 cifre (es. 123456)';
      case 'zh':
        return '演示模式：使用任意6位验证码（例如 123456）';
      case 'ja':
        return 'デモモード: 任意の6桁のOTP（例: 123456）を使用してください';
      case 'ko':
        return '데모 모드: 6자리 OTP(예: 123456)를 사용하세요';
      case 'ar':
        return 'وضع العرض التوضيحي: استخدم أي رمز OTP مكون من 6 أرقام (مثل 123456)';
      default:
        return 'Demo Mode: Use any 6-digit OTP (e.g. 123456)';
    }
  }

  String get sixDigitOtp {
    switch (locale.languageCode) {
      case 'hi':
        return '6-अंकीय ओटीपी';
      case 'te':
        return '6-అంకెల OTP';
      case 'ta':
        return '6 இலக்க OTP';
      case 'kn':
        return '6-ಅಂಕಿಯ OTP';
      case 'ml':
        return '6 അക്ക OTP';
      case 'bn':
        return '৬-সংখ্যার ওটিপি';
      case 'mr':
        return '६-अंकी OTP';
      case 'gu':
        return '6-આંકડાનો OTP';
      case 'pa':
        return '6-ਅੰਕਾਂ ਦਾ OTP';
      case 'ur':
        return '6 ہندسوں کا او ٹی پی';
      case 'es':
        return 'OTP de 6 dígitos';
      case 'fr':
        return 'OTP à 6 chiffres';
      case 'de':
        return '6-stelliger OTP';
      case 'pt':
        return 'OTP de 6 dígitos';
      case 'it':
        return 'OTP a 6 cifre';
      case 'zh':
        return '6位验证码';
      case 'ja':
        return '6桁のOTP';
      case 'ko':
        return '6자리 OTP';
      case 'ar':
        return 'رمز OTP من 6 أرقام';
      default:
        return '6-Digit OTP';
    }
  }

  String get verifyCode {
    switch (locale.languageCode) {
      case 'hi':
        return 'कोड सत्यापित करें';
      case 'te':
        return 'కోడ్‌ను సరిచూడండి';
      case 'ta':
        return 'குறியீட்டைச் சரிபார்க்கவும்';
      case 'kn':
        return 'ಕೋಡ್ ಪರಿಶೀಲಿಸಿ';
      case 'ml':
        return 'കോഡ് സ്ഥിരീകരിക്കുക';
      case 'bn':
        return 'কোড যাচাই করুন';
      case 'mr':
        return 'कोड पडताळून पहा';
      case 'gu':
        return 'કોડ ચકાસો';
      case 'pa':
        return 'ਕੋਡ ਦੀ ਪੁਸ਼ਟੀ ਕਰੋ';
      case 'ur':
        return 'کوڈ کی تصدیق کریں';
      case 'es':
        return 'Verificar código';
      case 'fr':
        return 'Vérifier le code';
      case 'de':
        return 'Code verifizieren';
      case 'pt':
        return 'Verificar código';
      case 'it':
        return 'Verifica codice';
      case 'zh':
        return '验证代码';
      case 'ja':
        return 'コードを検証';
      case 'ko':
        return '코드 인증';
      case 'ar':
        return 'التحقق من الرمز';
      default:
        return 'Verify Code';
    }
  }

  String resendCodeIn(Object seconds) {
    switch (locale.languageCode) {
      case 'hi':
        return '$seconds सेकंड में पुनः कोड भेजें';
      case 'te':
        return '$seconds సెకన్లలో కోడ్ మళ్లీ పంపండి';
      case 'ta':
        return '$seconds வினாடிகளில் குறியீட்டை மீண்டும் அனுப்பவும்';
      case 'kn':
        return '$seconds ಸೆಕೆಂಡುಗಳಲ್ಲಿ ಕೋಡ್ ಪುನಃ ಕಳುಹಿಸಿ';
      case 'ml':
        return '$seconds സെക്കൻഡിൽ കോഡ് വീണ്ടും അയക്കുക';
      case 'bn':
        return '$seconds সেকেণ্ডে পুনরায় কোড পাঠান';
      case 'mr':
        return '$seconds सेकंदात कोड पुन्हा पाठवा';
      case 'gu':
        return '$seconds સેકન્ડમાં કોડ ફરી મોકલો';
      case 'pa':
        return '$seconds ਸਕਿੰਟਾਂ ਵਿੱਚ ਕੋਡ ਦੁਬਾਰਾ ਭੇਜੋ';
      case 'ur':
        return '$seconds سیکنڈ میں دوبارہ کوڈ بھیجیں';
      case 'es':
        return 'Reenviar código en $seconds s';
      case 'fr':
        return 'Renvoyer le code dans $seconds s';
      case 'de':
        return 'Code in $seconds s erneut senden';
      case 'pt':
        return 'Reenviar código em $seconds s';
      case 'it':
        return 'Rinvia codice tra $seconds s';
      case 'zh':
        return '$seconds 秒后重新发送代码';
      case 'ja':
        return '$seconds秒後にコードを再送';
      case 'ko':
        return '$seconds초 후 코드 재전송';
      case 'ar':
        return 'إعادة إرسال الرمز خلال $seconds ثانية';
      default:
        return 'Resend code in $seconds s';
    }
  }

  String get resendCode {
    switch (locale.languageCode) {
      case 'hi':
        return 'पुनः कोड भेजें';
      case 'te':
        return 'కోడ్ మళ్లీ పంపండి';
      case 'ta':
        return 'குறியீட்டை மீண்டும் அனுப்பவும்';
      case 'kn':
        return 'ಕೋಡ್ ಪುನಃ ಕಳುಹಿಸಿ';
      case 'ml':
        return 'കോഡ് വീണ്ടും അയക്കുക';
      case 'bn':
        return 'পুনরায় কোড পাঠান';
      case 'mr':
        return 'कोड पुन्हा पाठवा';
      case 'gu':
        return 'કોડ ફરી મોકલો';
      case 'pa':
        return 'ਕੋਡ ਦੁਬਾਰਾ ਭੇਜੋ';
      case 'ur':
        return 'دوبارہ کوڈ بھیجیں';
      case 'es':
        return 'Reenviar código';
      case 'fr':
        return 'Renvoyer le code';
      case 'de':
        return 'Code erneut senden';
      case 'pt':
        return 'Reenviar código';
      case 'it':
        return 'Rinvia codice';
      case 'zh':
        return '重新发送代码';
      case 'ja':
        return 'コードを再送';
      case 'ko':
        return '코드 재전송';
      case 'ar':
        return 'إعادة إرسال الرمز';
      default:
        return 'Resend Code';
    }
  }

  String get secureVerificationFooter {
    switch (locale.languageCode) {
      case 'hi':
        return 'सुरक्षित और एन्क्रिप्टेड सत्यापन';
      case 'te':
        return 'సురక్షిత మరియు ఎన్క్రిప్టెడ్ పరిశీలన';
      case 'ta':
        return 'பாதுகாப்பான & மறைகுறியாக்கப்பட்ட சரிபார்ப்பு';
      case 'kn':
        return 'ಸುರಕ್ಷಿತ ಮತ್ತು എൻക്രിപ്റ്റ് പരിശീലന';
      case 'ml':
        return 'സുരക്ഷിതവും എൻക്രിപ്റ്റ് ചെയ്തതുമായ പരിശോധന';
      case 'bn':
        return 'নিরাপদ এবং এনক্রিপ্ট করা যাচাইকরণ';
      case 'mr':
        return 'सुरक्षित आणि एनक्रिप्टेड पडताळणी';
      case 'gu':
        return 'સુરક્ષિત અને એન્ક્રિપ્ટેડ ચકાસણી';
      case 'pa':
        return 'ਸੁਰੱਖਿਅਤ ਅਤੇ ਐਨਕ੍ਰਿਪਟਡ ਪੁਸ਼ਟੀ';
      case 'ur':
        return 'محفوظ اور انکرپٹڈ تصدیق';
      case 'es':
        return 'Verificación segura y encriptada';
      case 'fr':
        return 'Vérification sécurisée et cryptée';
      case 'de':
        return 'Sichere & verschlüsselte Verifizierung';
      case 'pt':
        return 'Verificação segura e criptografada';
      case 'it':
        return 'Verifica sicura e crittografata';
      case 'zh':
        return '安全和加密验证';
      case 'ja':
        return '安全で暗号化された検証';
      case 'ko':
        return '안전하고 암호화된 인증';
      case 'ar':
        return 'تحقق آمن ومشفَّر';
      default:
        return 'Secure & Encrypted Verification';
    }
  }

  // ---------------------------------------------------------------------------
  // AUTH - PROFILE SETUP SCREEN
  // ---------------------------------------------------------------------------

  String get unableToSelectProfilePicture {
    switch (locale.languageCode) {
      case 'hi':
        return 'प्रोफ़ाइल चित्र चुनने में असमर्थ';
      case 'te':
        return 'ప్రొఫైల్ చిత్రాన్ని ఎంచుకోలేకపోయాము';
      case 'ta':
        return 'சுயவிவரப் படத்தைத் தேர்ந்தெடுக்க முடியவில்லை';
      case 'kn':
        return 'ಪ್ರೊಫೈಲ್ ಚಿತ್ರವನ್ನು ಆಯ್ಕೆ ಮಾಡಲು ಸಾಧ್ಯವಾಗಿಲ್ಲ';
      case 'ml':
        return 'പ്രൊഫൈൽ ചിത്രം തിരഞ്ഞെടുക്കാൻ കഴിഞ്ഞില്ല';
      case 'bn':
        return 'প্রোফাইল ছবি নির্বাচন করা যায়নি';
      case 'mr':
        return 'प्रोफाइल चित्र निवडण्यात अक्षम';
      case 'gu':
        return 'પ્રોફાઇલ ચિત્ર પસંદ કરવામાં અસમર્થ';
      case 'pa':
        return 'ਪ੍ਰੋਫਾਈਲ ਤਸਵੀਰ ਚੁਣਨ ਵਿੱਚ ਅਸਮਰੱਥ';
      case 'ur':
        return 'پروفائل تصویر منتخب کرنے میں ناکام';
      case 'es':
        return 'No se pudo seleccionar la foto de perfil';
      case 'fr':
        return 'Impossible de sélectionner la photo de profil';
      case 'de':
        return 'Profilbild konnte nicht ausgewählt werden';
      case 'pt':
        return 'Não foi possível selecionar a foto de perfil';
      case 'it':
        return 'Impossibile selezionare l\'immagine del profilo';
      case 'zh':
        return '无法选择个人资料图片';
      case 'ja':
        return 'プロフィール画像を選択できません';
      case 'ko':
        return '프로필 사진을 선택할 수 없습니다';
      case 'ar':
        return 'تعذر تحديد صورة الملف الشخصي';
      default:
        return 'Unable to select profile picture';
    }
  }

  String get choosePreferredLanguage {
    switch (locale.languageCode) {
      case 'hi':
        return 'पसंदीदा भाषा चुनें';
      case 'te':
        return 'ప్రాధాన్యత భాషను ఎంచుకోండి';
      case 'ta':
        return 'விருப்பமான மொழியைத் தேர்ந்தெடுக்கவும்';
      case 'kn':
        return 'ಆದ್ಯತೆಯ ಭಾಷೆಯನ್ನು ಆಯ್ಕೆಮಾಡಿ';
      case 'ml':
        return 'മുൻഗണനയുള്ള ഭാഷ തിരഞ്ഞെടുക്കുക';
      case 'bn':
        return 'পছন্দের ভাষা নির্বাচন করুন';
      case 'mr':
        return 'पसंतीची भाषा निवडा';
      case 'gu':
        return 'પસંદગીની ભાષા પસંદ કરો';
      case 'pa':
        return 'ਪਸੰਦੀਦਾ ਭਾਸ਼ਾ ਚੁਣੋ';
      case 'ur':
        return 'پسندیدہ زبان منتخب کریں';
      case 'es':
        return 'Elija su idioma preferido';
      case 'fr':
        return 'Choisissez votre langue préférée';
      case 'de':
        return 'Wählen Sie Ihre bevorzugte Sprache';
      case 'pt':
        return 'Escolha seu idioma preferido';
      case 'it':
        return 'Scegli la tua lingua preferita';
      case 'zh':
        return '选择首选语言';
      case 'ja':
        return '希望する言語を選択';
      case 'ko':
        return '선호하는 언어 선택';
      case 'ar':
        return 'اختر اللغة المفضلة';
      default:
        return 'Choose Preferred Language';
    }
  }

  String get canChangeLaterInSettings {
    switch (locale.languageCode) {
      case 'hi':
        return 'आप इसे बाद में सेटिंग्स में बदल सकते हैं';
      case 'te':
        return 'మీరు దీన్ని తరువాత సెట్టింగ్‌లలో మార్చవచ్చు';
      case 'ta':
        return 'இதை அமைப்புகளில் பின்னர் மாற்றலாம்';
      case 'kn':
        return 'ನೀವು ಇದನ್ನು ನಂತರ සැಟ್ಟಿಂಗ್ಸ್‌ನಲ್ಲಿ ಬದಲಾಯಿಸಬಹುದು';
      case 'ml':
        return 'നിങ്ങൾക്ക് ഇത് പിന്നീട് ക്രമീകരണങ്ങളിൽ മാറ്റാം';
      case 'bn':
        return 'আপনি এটি পরে সেটিংসে পরিবর্তন করতে পারেন';
      case 'mr':
        return 'तुम्ही हे नंतर सेटिंग्जमध्ये बदलू शकता';
      case 'gu':
        return 'તમે તેને પછીથી સેટિંગ્સમાં બદલી શકો છો';
      case 'pa':
        return 'ਤੁਸੀਂ ਇਸਨੂੰ ਬਾਅਦ ਵਿੱਚ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਬਦਲ ਸਕਦੇ ਹੋ';
      case 'ur':
        return 'آپ اسے بعد میں ترتیبات میں تبدیل کر سکتے ہیں';
      case 'es':
        return 'Puede cambiar esto más adelante en Ajustes';
      case 'fr':
        return 'Vous pourrez modifier cela plus tard dans les paramètres';
      case 'de':
        return 'Sie können dies später in den Einstellungen ändern';
      case 'pt':
        return 'Você pode alterar isso mais tarde nas Configurações';
      case 'it':
        return 'Puoi modificarlo in seguito nelle Impostazioni';
      case 'zh':
        return '您以后可以在设置中更改此设置';
      case 'ja':
        return 'これは後で設定から変更できます';
      case 'ko':
        return '나중에 설정에서 변경할 수 있습니다';
      case 'ar':
        return 'يمكنك تغيير هذا لاحقًا في الإعدادات';
      default:
        return 'You can change this later in Settings';
    }
  }

  String get locationPermissionNotGranted {
    switch (locale.languageCode) {
      case 'hi':
        return 'स्थान की अनुमति नहीं दी गई थी';
      case 'te':
        return 'స్థాన అనుమతి మంజూరు చేయబడలేదు';
      case 'ta':
        return 'இருப்பிட அனுமதி வழங்கப்படவில்லை';
      case 'kn':
        return 'ಸ್ಥಳದ ಅನುಮತಿಯನ್ನು ನೀಡಲಾಗಿಲ್ಲ';
      case 'ml':
        return 'ലൊക്കേഷൻ അനുമതി നൽകിയിട്ടില്ല';
      case 'bn':
        return 'অবস্থানের অনুমতি দেওয়া হয়নি';
      case 'mr':
        return 'स्थान परवानगी दिली नाही';
      case 'gu':
        return 'સ્થાન પરવાનગી આપવામાં આવી ન હતી';
      case 'pa':
        return 'ਸਥਾਨ ਦੀ ਇਜਾਜ਼ਤ ਨਹੀਂ ਦਿੱਤੀ ਗਈ ਸੀ';
      case 'ur':
        return 'مقام کی اجازت نہیں دی گئی تھی';
      case 'es':
        return 'Permiso de ubicación no concedido';
      case 'fr':
        return 'Permission de localisation non accordée';
      case 'de':
        return 'Standortberechtigung wurde nicht erteilt';
      case 'pt':
        return 'Permissão de localização não concedida';
      case 'it':
        return 'Autorizzazione di posizione non concessa';
      case 'zh':
        return '未授予位置权限';
      case 'ja':
        return '位置情報の権限が許可されませんでした';
      case 'ko':
        return '위치 권한이 허용되지 않았습니다';
      case 'ar':
        return 'لم يتم منح إذن الموقع';
      default:
        return 'Location permission was not granted';
    }
  }

  String get locationAccessEnabledSuccess {
    switch (locale.languageCode) {
      case 'hi':
        return 'स्थान पहुंच सफलतापूर्वक सक्षम की गई';
      case 'te':
        return 'స్థాన ప్రాప్యత విజయవంతంగా ప్రారంభించబడింది';
      case 'ta':
        return 'இருப்பிட அணுகல் வெற்றிகரமாக இயக்கப்பட்டது';
      case 'kn':
        return 'ಸ್ಥಳ ಪ್ರವೇಶವನ್ನು ಯಶಸ್ವಿಯಾಗಿ ಸಕ್ರಿಯಗೊಳಿಸಲಾಗಿದೆ';
      case 'ml':
        return 'ലൊക്കേഷൻ ആക്സസ് വിജയികരമായി നൽകി';
      case 'bn':
        return 'অবস্থান অ্যাক্সেস সফলভাবে সক্ষম হয়েছে';
      case 'mr':
        return 'स्थान प्रवेश यशस्वीरित्या सक्षम केला';
      case 'gu':
        return 'સ્થાન એક્સેસ સફળતાપૂર્વક સક્ષમ કરાયું';
      case 'pa':
        return 'ਸਥਾਨ ਪਹੁੰਚ ਸਫਲਤਾਪੂਰਵਕ ਚਾਲੂ ਕੀਤੀ ਗਈ';
      case 'ur':
        return 'مقام کی رسائی کامیابی کے ساتھ فعال ہو گئی';
      case 'es':
        return 'Acceso a la ubicación activado con éxito';
      case 'fr':
        return 'Accès à la localisation activé avec succès';
      case 'de':
        return 'Standortzugriff erfolgreich aktiviert';
      case 'pt':
        return 'Acesso à localização ativado com sucesso';
      case 'it':
        return 'Accesso alla posizione attivato con successo';
      case 'zh':
        return '成功启用位置访问';
      case 'ja':
        return '位置情報へのアクセスが有効になりました';
      case 'ko':
        return '위치 액세스가 성공적으로 활성화되었습니다';
      case 'ar':
        return 'تم تمكين الوصول إلى الموقع بنجاح';
      default:
        return 'Location access enabled successfully';
    }
  }

  String get unableToEnableLocation {
    switch (locale.languageCode) {
      case 'hi':
        return 'स्थान सक्षम करने में असमर्थ';
      case 'te':
        return 'స్థానాన్ని ప్రారంభించలేకపోయాము';
      case 'ta':
        return 'இருப்பிடத்தை இயக்க முடியவில்லை';
      case 'kn':
        return 'ಸ್ಥಳವನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಲು ಸಾಧ್ಯವಾಗಿಲ್ಲ';
      case 'ml':
        return 'ലൊക്കേഷൻ പ്രാപ്തമാക്കാൻ കഴിഞ്ഞില്ല';
      case 'bn':
        return 'অবস্থান চালু করা যায়নি';
      case 'mr':
        return 'स्थान सक्षम करण्यात अक्षम';
      case 'gu':
        return 'સ્થાન સક્ષમ કરવામાં અસમર્થ';
      case 'pa':
        return 'ਸਥਾਨ ਚਾਲੂ ਕਰਨ ਵਿੱਚ ਅਸਮਰੱਥ';
      case 'ur':
        return 'مقام کو فعال کرنے میں ناکام';
      case 'es':
        return 'No se pudo activar la ubicación';
      case 'fr':
        return 'Impossible d\'activer la localisation';
      case 'de':
        return 'Standort konnte nicht aktiviert werden';
      case 'pt':
        return 'Não foi possível ativar a localização';
      case 'it':
        return 'Impossibile attivare la posizione';
      case 'zh':
        return '无法启用位置';
      case 'ja':
        return '位置情報を有効にできません';
      case 'ko':
        return '위치를 활성화할 수 없습니다';
      case 'ar':
        return 'تعذر تمكين الموقع';
      default:
        return 'Unable to enable location';
    }
  }

  String get locationIsTurnedOff {
    switch (locale.languageCode) {
      case 'hi':
        return 'स्थान सेवाएं बंद हैं';
      case 'te':
        return 'స్థాన సేవలు నిలిపివేయబడ్డాయి';
      case 'ta':
        return 'இருப்பிடச் சேவைகள் முடக்கப்பட்டுள்ளன';
      case 'kn':
        return 'ಸ್ಥಳ ಸೇವೆಗಳು ಆಫ್ ಆಗಿವೆ';
      case 'ml':
        return 'ലൊക്കേഷൻ സേവനങ്ങൾ ഓഫ് ചെയ്തിരിക്കുന്നു';
      case 'bn':
        return 'অবস্থান পরিষেবা বন্ধ রয়েছে';
      case 'mr':
        return 'स्थान सेवा बंद आहेत';
      case 'gu':
        return 'સ્થાન સેવાઓ બંધ છે';
      case 'pa':
        return 'ਸਥਾਨ ਸੇਵਾਵਾਂ ਬੰਦ ਹਨ';
      case 'ur':
        return 'لوکیشن سروسز بند ہیں';
      case 'es':
        return 'Servicios de ubicación desactivados';
      case 'fr':
        return 'Services de localisation désactivés';
      case 'de':
        return 'Standortdienste ausgeschaltet';
      case 'pt':
        return 'Serviços de localização desativados';
      case 'it':
        return 'Servizi di localizzazione disattivati';
      case 'zh':
        return '位置服务已关闭';
      case 'ja':
        return '位置情報サービスがオフになっています';
      case 'ko':
        return '위치 서비스가 꺼져 있습니다';
      case 'ar':
        return 'خدمات الموقع متوقفة';
      default:
        return 'Location Services Turned Off';
    }
  }

  String get turnOnLocationServicesContent {
    switch (locale.languageCode) {
      case 'hi':
        return 'आगे बढ़ने के लिए कृपया अपनी डिवाइस सेटिंग्स में स्थान सेवाएं चालू करें।';
      case 'te':
        return 'కొనసాగడానికి దయచేసి మీ పరికర సెట్టింగ్‌లలో స్థాన సేవలను ఆన్ చేయండి.';
      case 'ta':
        return 'தொடர உங்கள் சாதன அமைப்புகளில் இருப்பிடச் சேவைகளை இயக்கவும்.';
      case 'kn':
        return 'ಮುಂದುವರಿಯಲು ದಯವಿಟ್ಟು ನಿಮ್ಮ ಸಾಧನ ಸಂಯೋಜನೆಗಳಲ್ಲಿ ಸ್ಥಳ ಸೇವೆಗಳನ್ನು ಆನ್ ಮಾಡಿ.';
      case 'ml':
        return 'തുടരുന്നതിന് ദയവായി ഉപകരണ ക്രമീകരണങ്ങളിൽ ലൊക്കേഷൻ സേവനങ്ങൾ ഓൺ ചെയ്യുക.';
      case 'bn':
        return 'এগিয়ে যেতে দয়া করে আপনার ডিভাইস সেটিংসে অবস্থান পরিষেবা অন করুন।';
      case 'mr':
        return 'पुढे जाण्यासाठी कृपया तुमच्या डिव्हाइस सेटिंग्जमध्ये स्थान सेवा सुरू करा.';
      case 'gu':
        return 'આગળ વધવા માટે કૃપા કરીને તમારા ઉપકરણ સેટિંગ્સમાં સ્થાન સેવાઓ ચાલુ કરો.';
      case 'pa':
        return 'ਜਾਰੀ ਰੱਖਣ ਲਈ ਕਿਰਪਾ ਕਰਕੇ ਆਪਣੀ ਡਿਵਾਈਸ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਸਥਾਨ ਸੇਵਾਵਾਂ ਚਾਲੂ ਕਰੋ।';
      case 'ur':
        return 'جاری رکھنے کے لیے براہ کرم اپنے آلے کی ترتیبات میں لوکیشن سروسز آن کریں۔';
      case 'es':
        return 'Active los servicios de ubicación en los ajustes de su dispositivo para continuar.';
      case 'fr':
        return 'Veuillez activer les services de localisation dans les paramètres de votre appareil pour continuer.';
      case 'de':
        return 'Bitte aktivieren Sie die Standortdienste in Ihren Geräteeinstellungen, um fortzufahren.';
      case 'pt':
        return 'Por favor, ative os serviços de localização nas configurações do seu dispositivo para continuar.';
      case 'it':
        return 'Attiva i servizi di localizzazione nelle impostazioni del dispositivo per proseguire.';
      case 'zh':
        return '请在设备设置中打开位置服务以继续。';
      case 'ja':
        return '続行するには、デバイスの設定で位置情報サービスをオンにしてください。';
      case 'ko':
        return '계속하려면 기기 설정에서 위치 서비스를 켜세요.';
      case 'ar':
        return 'يرجى تشغيل خدمات الموقع في إعدادات جهازك للمتابعة.';
      default:
        return 'Please turn on location services in your device settings to proceed.';
    }
  }

  String get cancel {
    switch (locale.languageCode) {
      case 'hi':
        return 'रद्द करें';
      case 'te':
        return 'రద్దు చేయండి';
      case 'ta':
        return 'ரத்து செய்';
      case 'kn':
        return 'ರದ್ದುಗೊಳಿಸಿ';
      case 'ml':
        return 'റദ്ദാക്കുക';
      case 'bn':
        return 'বাতিল';
      case 'mr':
        return 'रद्द करा';
      case 'gu':
        return 'રદ કરો';
      case 'pa':
        return 'ਰੱਦ ਕਰੋ';
      case 'ur':
        return 'منسوخ کریں';
      case 'es':
        return 'Cancelar';
      case 'fr':
        return 'Annuler';
      case 'de':
        return 'Abbrechen';
      case 'pt':
        return 'Cancelar';
      case 'it':
        return 'Annulla';
      case 'zh':
        return '取消';
      case 'ja':
        return 'キャンセル';
      case 'ko':
        return '취소';
      case 'ar':
        return 'إلغاء';
      default:
        return 'Cancel';
    }
  }

  String get openSettings {
    switch (locale.languageCode) {
      case 'hi':
        return 'सेटिंग्स खोलें';
      case 'te':
        return 'సెట్టింగ్‌లు తెరవండి';
      case 'ta':
        return 'அமைப்புகளைத் திறக்கவும்';
      case 'kn':
        return 'ಸ್ಯಾಟಿಂಗ್ಸ್ ತೆರೆಯಿರಿ';
      case 'ml':
        return 'ക്രമീകരണങ്ങൾ തുറക്കുക';
      case 'bn':
        return 'সেটিংস খুলুন';
      case 'mr':
        return 'सेटिंग्ज उघडा';
      case 'gu':
        return 'સેટિંગ્સ ખોલો';
      case 'pa':
        return 'ਸੈਟਿੰਗਾਂ ਖੋਲ੍ਹੋ';
      case 'ur':
        return 'ترتیبات کھولیں';
      case 'es':
        return 'Abrir Ajustes';
      case 'fr':
        return 'Ouvrir les paramètres';
      case 'de':
        return 'Einstellungen öffnen';
      case 'pt':
        return 'Abrir Configurações';
      case 'it':
        return 'Apri Impostazioni';
      case 'zh':
        return '打开设置';
      case 'ja':
        return '設定を開く';
      case 'ko':
        return '설정 열기';
      case 'ar':
        return 'فتح الإعدادات';
      default:
        return 'Open Settings';
    }
  }

  String get locationPermissionIsBlocked {
    switch (locale.languageCode) {
      case 'hi':
        return 'स्थान अनुमति ब्लॉक की गई';
      case 'te':
        return 'స్థాన అనుమతి నిరోధించబడింది';
      case 'ta':
        return 'இருப்பிட அனுமதி தடுக்கப்பட்டது';
      case 'kn':
        return 'ಸ್ಥಳದ ಅನುಮತಿಯನ್ನು ನಿರ್ಬಂಧಿಸಲಾಗಿದೆ';
      case 'ml':
        return 'ലൊക്കേഷൻ അനുമതി തടഞ്ഞു';
      case 'bn':
        return 'অবস্থানের অনুমতি ব্লক করা হয়েছে';
      case 'mr':
        return 'स्थान परवानगी ब्लॉक केली';
      case 'gu':
        return 'સ્થાન પરવાનગી અવરોધિત છે';
      case 'pa':
        return 'ਸਥਾਨ ਦੀ ਇਜਾਜ਼ਤ ਬਲੌਕ ਕੀਤੀ ਗਈ';
      case 'ur':
        return 'مقام کی اجازت مسدود ہے';
      case 'es':
        return 'Permiso de ubicación bloqueado';
      case 'fr':
        return 'Permission de localisation bloquée';
      case 'de':
        return 'Standortberechtigung blockiert';
      case 'pt':
        return 'Permissão de localização bloqueada';
      case 'it':
        return 'Autorizzazione di posizione bloccata';
      case 'zh':
        return '位置权限被封锁';
      case 'ja':
        return '位置情報の権限がブロックされています';
      case 'ko':
        return '위치 권한이 차단되었습니다';
      case 'ar':
        return 'إذن الموقع محظور';
      default:
        return 'Location Permission Blocked';
    }
  }

  String get locationPermissionBlockedContent {
    switch (locale.languageCode) {
      case 'hi':
        return 'स्थान अनुमति स्थायी रूप से अस्वीकृत है। कृपया इसे ऐप सेटिंग्स में सक्षम करें।';
      case 'te':
        return 'స్థాన అనుమతి శాశ్వతంగా నిరాకరించబడింది. దయచేసి యాప్ సెట్టింగ్‌లలో దీన్ని ప్రారంభించండి.';
      case 'ta':
        return 'இருப்பிட அனுமதி நிரந்தரமாக நிராகரிக்கப்பட்டது. பயன்பாட்டு அமைப்புகளில் அதை இயக்கவும்.';
      case 'kn':
        return 'ಸ್ಥಳ ಅನುಮತಿಯನ್ನು ಕಾಯಂ ಆಗಿ ನಿರಾಕರಿಸಲಾಗಿದೆ. ದಯವಿಟ್ಟು ಅಪ್ಲಿಕೇಶನ್ සැಟ್ಟಿಂಗ್ಸ್‌ನಲ್ಲಿ ಸಕ್ರಿಯಗೊಳಿಸಿ.';
      case 'ml':
        return 'ലൊക്കേഷൻ അനുമതി സ്ഥിരമായി നിരസിച്ചു. ദയവായി ആപ്പ് ക്രമീകരണങ്ങളിൽ ഇത് പ്രാപ്തമാക്കുക.';
      case 'bn':
        return 'অবস্থানের অনুমতি স্থায়ীভাবে প্রত্যাখ্যান করা হয়েছে। অ্যাপ সেটিংসে এটি সক্ষম করুন।';
      case 'mr':
        return 'स्थान परवानगी कायमची नाकारली आहे. कृपया ॲप सेटिंग्जमध्ये ती सक्षम करा.';
      case 'gu':
        return 'સ્થાન પરવાનગી કાયમી ધોરણે અસ્વીકારવામાં આવી છે. કૃપા કરીને તેને ઍપ સેટિંગ્સમાં સક્ષમ કરો.';
      case 'pa':
        return 'ਸਥਾਨ ਦੀ ਇਜਾਜ਼ਤ ਪੱਕੇ ਤੌਰ ਤੇ ਰੱਦ ਕੀਤੀ ਗਈ ਹੈ। ਕਿਰਪਾ ਕਰਕੇ ਇਸਨੂੰ ਐਪ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਚਾਲੂ ਕਰੋ।';
      case 'ur':
        return 'مقام کی اجازت مستقل طور پر مسترد کر دی گئی ہے۔ براہ کرم ایپ کی ترتیبات میں اسے فعال کریں۔';
      case 'es':
        return 'El permiso de ubicación está denegado permanentemente. Actívelo en los ajustes de la aplicación.';
      case 'fr':
        return 'La permission de localisation est refusée de manière permanente. Veuillez l\'activer dans les paramètres de l\'application.';
      case 'de':
        return 'Standortberechtigung ist dauerhaft verweigert. Bitte aktivieren Sie sie in den App-Einstellungen.';
      case 'pt':
        return 'A permissão de localização foi negada permanentemente. Por favor, ative-a nas Configurações do App.';
      case 'it':
        return 'L\'autorizzazione di posizione è negata in modo permanente. Abilitala nelle Impostazioni dell\'app.';
      case 'zh':
        return '位置权限已被永久拒绝。请在应用设置中启用它。';
      case 'ja':
        return '位置情報の権限が永久に拒否されています。アプリの設定で有効にしてください。';
      case 'ko':
        return '위치 권한이 영구적으로 거부되었습니다. 앱 설정에서 활성화하세요.';
      case 'ar':
        return 'تم رفض إذن الموقع بشكل دائم. يرجى تمكينه في إعدادات التطبيق.';
      default:
        return 'Location permission is permanently denied. Please enable it in App Settings.';
    }
  }

  String get pleaseChoosePreferredLanguage {
    switch (locale.languageCode) {
      case 'hi':
        return 'कृपया अपनी पसंदीदा भाषा चुनें';
      case 'te':
        return 'దయచేసి మీ ప్రాధాన్యత గల భాషను ఎంచుకోండి';
      case 'ta':
        return 'உங்கள் விருப்பமான மொழியைத் தேர்ந்தெடுக்கவும்';
      case 'kn':
        return 'ದಯವಿಟ್ಟು ನಿಮ್ಮ ಆದ್ಯತೆಯ ಭಾಷೆಯನ್ನು ಆಯ್ಕೆಮಾಡಿ';
      case 'ml':
        return 'ദയവായി നിങ്ങളുടെ മുൻഗണനയുള്ള ഭാഷ തിരഞ്ഞെടുക്കുക';
      case 'bn':
        return 'আপনার পছন্দের ভাষা নির্বাচন করুন';
      case 'mr':
        return 'कृपया तुमची पसंतीची भाषा निवडा';
      case 'gu':
        return 'કૃપા કરીને તમારી પસંદગીની ભાષા પસંદ કરો';
      case 'pa':
        return 'ਕਿਰਪਾ ਕਰਕੇ ਆਪਣੀ ਪਸੰਦੀਦਾ ਭਾਸ਼ਾ ਚੁਣੋ';
      case 'ur':
        return 'براہ کرم اپنی پسندیدہ زبان منتخب کریں';
      case 'es':
        return 'Por favor elija su idioma preferido';
      case 'fr':
        return 'Veuillez choisir votre langue préférée';
      case 'de':
        return 'Bitte wählen Sie Ihre bevorzugte Sprache';
      case 'pt':
        return 'Por favor, escolha seu idioma preferido';
      case 'it':
        return 'Scegli la tua lingua preferita';
      case 'zh':
        return '请选择您的首选语言';
      case 'ja':
        return '希望する言語を選択してください';
      case 'ko':
        return '선호하는 언어를 선택하세요';
      case 'ar':
        return 'يرجى اختيار لغتك المفضلة';
      default:
        return 'Please choose your preferred language';
    }
  }

  String get noAuthenticatedUserFound {
    switch (locale.languageCode) {
      case 'hi':
        return 'कोई प्रमाणित उपयोगकर्ता नहीं मिला';
      case 'te':
        return 'ఏ ప్రామాణీకరించబడిన వినియోగదారు కనుగొనబడలేదు';
      case 'ta':
        return 'சான்றளிக்கப்பட்ட பயனர் எவரும் காணப்படவில்லை';
      case 'kn':
        return 'ಯಾವುದೇ ದೃಢೀಕರಿಸಿದ ಬಳಕೆದಾರರು ಕಂಡುಬಂದಿಲ್ಲ';
      case 'ml':
        return 'ഓതന്റിക്കേറ്റ് ചെയ്ത ഉപയോക്താവിനെ കണ്ടെത്തിയില്ല';
      case 'bn':
        return 'কোনো প্রমাণীকৃত ব্যবহারকারী পাওয়া যায়নি';
      case 'mr':
        return 'कोणताही प्रमाणीकृत वापरकर्ता आढळला नाही';
      case 'gu':
        return 'કોઈ પ્રમાણિત વપરાશકર્તા મળ્યા નથી';
      case 'pa':
        return 'ਕੋਈ ਪ੍ਰਮਾਣਿਤ ਵਰਤੋਂਕਾਰ ਨਹੀਂ ਮਿਲਿਆ';
      case 'ur':
        return 'کوئی تصدیق شدہ صارف نہیں ملا';
      case 'es':
        return 'No se encontró ningún usuario autenticado';
      case 'fr':
        return 'Aucun utilisateur authentifié trouvé';
      case 'de':
        return 'Kein authentifizierter Benutzer gefunden';
      case 'pt':
        return 'Nenhum usuário autenticado encontrado';
      case 'it':
        return 'Nessun utente autenticato trovato';
      case 'zh':
        return '未找到已身份验证的用户';
      case 'ja':
        return '認証されたユーザーが見つかりません';
      case 'ko':
        return '인증된 사용자를 찾을 수 없습니다';
      case 'ar':
        return 'لم يتم العثور على مستخدم موثق';
      default:
        return 'No authenticated user found';
    }
  }

  String failedToSaveProfile(String error) {
    switch (locale.languageCode) {
      case 'hi':
        return 'प्रोफ़ाइल सहेजने में विफल: $error';
      case 'te':
        return 'ప్రొఫైల్ సేవ్ చేయడంలో విఫలమైంది: $error';
      case 'ta':
        return 'சுயவிவரத்தைச் சேமிக்க முடியவில்லை: $error';
      case 'kn':
        return 'ಪ್ರೊಫೈಲ್ ಉಳಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
      case 'ml':
        return 'പ്രൊഫൈൽ സൂക്ഷിക്കുന്നതിൽ പരാജയപ്പെട്ടു: $error';
      case 'bn':
        return 'প্রোফাইল সংরক্ষণ করতে ব্যর্থ হয়েছে: $error';
      case 'mr':
        return 'प्रोफाइल जतन करण्यात अयशस्वी: $error';
      case 'gu':
        return 'પ્રોફાઇલ સાચવવામાં નિષ્ફળ: $error';
      case 'pa':
        return 'ਪ੍ਰੋਫਾਈਲ ਸੰਭਾਲਣ ਵਿੱਚ ਅਸਫਲ: $error';
      case 'ur':
        return 'پروفائل محفوظ کرنے میں ناکام: $error';
      case 'es':
        return 'Error al guardar el perfil: $error';
      case 'fr':
        return 'Échec de l\'enregistrement du profil : $error';
      case 'de':
        return 'Profil konnte nicht gespeichert werden: $error';
      case 'pt':
        return 'Falha ao salvar perfil: $error';
      case 'it':
        return 'Impossibile salvare il profilo: $error';
      case 'zh':
        return '保存个人资料失败：$error';
      case 'ja':
        return 'プロフィールの保存に失敗しました: $error';
      case 'ko':
        return '프로필 저장 실패: $error';
      case 'ar':
        return 'فشل حفظ الملف الشخصي: $error';
      default:
        return 'Failed to save profile: $error';
    }
  }

  String get profilePictureNotSaved {
    switch (locale.languageCode) {
      case 'hi':
        return 'प्रोफ़ाइल चित्र सहेजा नहीं गया';
      case 'te':
        return 'ప్రొఫైల్ చిత్రం భద్రపరచబడలేదు';
      case 'ta':
        return 'சுயவிவரப் படம் சேமிக்கப்படவில்லை';
      case 'kn':
        return 'ಪ್ರೊಫೈಲ್ ಚಿತ್ರವನ್ನು ಉಳಿಸಲಾಗಿಲ್ಲ';
      case 'ml':
        return 'പ്രൊഫൈൽ ചിത്രം സൂക്ഷിച്ചില്ല';
      case 'bn':
        return 'প্রোফাইল ছবি সংরক্ষিত হয়নি';
      case 'mr':
        return 'प्रोफाइल चित्र जतन केले नाही';
      case 'gu':
        return 'પ્રોફાઇલ ચિત્ર સાચવવામાં આવ્યું નથી';
      case 'pa':
        return 'ਪ੍ਰੋਫਾਈਲ ਤਸਵੀਰ ਸੰਭਾਲੀ ਨਹੀਂ ਗਈ';
      case 'ur':
        return 'پروفائل تصویر محفوظ نہیں ہوئی';
      case 'es':
        return 'Foto de perfil no guardada';
      case 'fr':
        return 'Photo de profil non enregistrée';
      case 'de':
        return 'Profilbild nicht gespeichert';
      case 'pt':
        return 'Foto de perfil não salva';
      case 'it':
        return 'Immagine del profilo non salvata';
      case 'zh':
        return '未保存个人资料图片';
      case 'ja':
        return 'プロフィール画像が保存されませんでした';
      case 'ko':
        return '프로필 사진이 저장되지 않았습니다';
      case 'ar':
        return 'لم يتم حفظ صورة الملف الشخصي';
      default:
        return 'Profile Picture Not Saved';
    }
  }

  String get photoUploadErrorContent {
    switch (locale.languageCode) {
      case 'hi':
        return 'प्रोफ़ाइल चित्र अपलोड करने में विफल। आप इसे बाद में सेट कर सकते हैं।';
      case 'te':
        return 'ప్రొఫైల్ చిత్రాన్ని అప్‌లోడ్ చేయడంలో విఫలమైంది. మీరు దీన్ని తరువాత అమర్చవచ్చు.';
      case 'ta':
        return 'சுயவிவரப் படத்தைப் பதிவேற்ற முடியவில்லை. இதை அமைப்புகளில் பின்னர் அமைக்கலாம்.';
      case 'kn':
        return 'ಪ್ರೊಫೈಲ್ ಚಿತ್ರ ಅಪ್‌ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ. ನೀವು ಇದನ್ನು ನಂತರ ಹೊಂದಿಸಬಹುದು.';
      case 'ml':
        return 'പ്രൊഫൈൽ ചിത്രം അപ്‌ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു. പിന്നീട് സജ്ജമാക്കാം.';
      case 'bn':
        return 'প্রোফাইল ছবি আপলোড করতে ব্যর্থ হয়েছে। আপনি এটি পরে সেট আপ করতে পারেন।';
      case 'mr':
        return 'प्रोफाइल चित्र अपलोड करण्यात अयशस्वी. तुम्ही ते नंतर सेट करू शकता.';
      case 'gu':
        return 'પ્રોફાઇલ ચિત્ર અપલોડ કરવામાં નિષ્ફળ. તમે તેને પછીથી સેટ કરી શકો છો.';
      case 'pa':
        return 'ਪ੍ਰੋਫਾਈਲ ਤਸਵੀਰ ਅੱਪਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ। ਤੁਸੀਂ ਇਸਨੂੰ ਬਾਅਦ ਵਿੱਚ ਸੈੱਟ ਕਰ ਸਕਦੇ ਹੋ।';
      case 'ur':
        return 'پروفائل تصویر اپ لوڈ کرنے میں ناکام۔ آپ اسے بعد میں ترتیب دے سکتے ہیں۔';
      case 'es':
        return 'Error al cargar la foto de perfil. Puede configurarla más tarde.';
      case 'fr':
        return 'Échec du téléchargement de la photo de profil. Vous pourrez la définir plus tard.';
      case 'de':
        return 'Fehler beim Hochladen des Profilbilds. Sie können es später einrichten.';
      case 'pt':
        return 'Falha ao enviar a foto de perfil. Você pode configurá-la mais tarde.';
      case 'it':
        return 'Impossibile caricare l\'immagine del profilo. Puoi impostarla in seguito.';
      case 'zh':
        return '上传个人资料图片失败。您可以稍后进行设置。';
      case 'ja':
        return 'プロフィール画像のアップロードに失敗しました。後で設定できます。';
      case 'ko':
        return '프로필 사진 업로드 실패. 나중에 설정할 수 있습니다.';
      case 'ar':
        return 'فشل تحميل صورة الملف الشخصي. يمكنك إعدادها لاحقًا.';
      default:
        return 'Failed to upload profile picture. You can set it up later.';
    }
  }

  String get continueButton {
    switch (locale.languageCode) {
      case 'hi':
        return 'जारी रखें';
      case 'te':
        return 'కొనసాగించండి';
      case 'ta':
        return 'தொடரவும்';
      case 'kn':
        return 'ಮುಂದುವರಿಸಿ';
      case 'ml':
        return 'തുടരുക';
      case 'bn':
        return 'চালিয়ে যান';
      case 'mr':
        return 'पुढे जा';
      case 'gu':
        return 'આગળ વધો';
      case 'pa':
        return 'ਜਾਰੀ ਰੱਖੋ';
      case 'ur':
        return 'جاری رکھیں';
      case 'es':
        return 'Continuar';
      case 'fr':
        return 'Continuer';
      case 'de':
        return 'Weiter';
      case 'pt':
        return 'Continuar';
      case 'it':
        return 'Continua';
      case 'zh':
        return '继续';
      case 'ja':
        return '続行';
      case 'ko':
        return '계속';
      case 'ar':
        return 'متابعة';
      default:
        return 'Continue';
    }
  }

  String get stayConnected {
    switch (locale.languageCode) {
      case 'hi':
        return 'जुड़े रहें';
      case 'te':
        return 'కనెక్ట్ అయి ఉండండి';
      case 'ta':
        return 'இணைந்திருங்கள்';
      case 'kn':
        return 'ಸಂಪರ್ಕದಲ್ಲಿರಿ';
      case 'ml':
        return 'ബന്ധപ്പെടുക';
      case 'bn':
        return 'যুক্ত থাকুন';
      case 'mr':
        return 'कनेक्ट राहा';
      case 'gu':
        return 'જોડાયેલા રહો';
      case 'pa':
        return 'ਜੁੜੇ ਰਹੋ';
      case 'ur':
        return 'جڑے رہیں';
      case 'es':
        return 'Mantente conectado';
      case 'fr':
        return 'Restez connecté';
      case 'de':
        return 'Bleiben Sie in Verbindung';
      case 'pt':
        return 'Mantenha-se conectado';
      case 'it':
        return 'Rimani connesso';
      case 'zh':
        return '保持联系';
      case 'ja':
        return 'つながりを維持';
      case 'ko':
        return '연결 상태 유지';
      case 'ar':
        return 'ابق على اتصال';
      default:
        return 'Stay Connected';
    }
  }

  String get notificationChoiceContent {
    switch (locale.languageCode) {
      case 'hi':
        return 'स्वास्थ्य अनुस्मारक, अपॉइंटमेंट अलर्ट और महत्वपूर्ण अपडेट प्राप्त करने के लिए सूचनाएं सक्षम करें।';
      case 'te':
        return 'ఆరోగ్య జ్ఞప్తికర్తలు, అపాయింట్‌మెంట్ హెచ్చరికలు మరియు ముఖ్యమైన నవీకరణలను స్వీకరించడానికి సూచనలను ప్రారంభించండి.';
      case 'ta':
        return 'சுகாதார நினைவூட்டல்கள், சந்திப்பு எச்சரிக்கைகள் மற்றும் முக்கிய புதுப்பிப்புகளைப் பெற அறிவிப்புகளை இயக்கவும்.';
      case 'kn':
        return 'ಆರೋಗ್ಯ ಜ್ಞಾಪನೆಗಳು, ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್ ಎಚ್ಚರಿಕೆಗಳು ಮತ್ತು ಪ್ರಮುಖ ನವೀಕರಣಗಳನ್ನು ಪಡೆಯಲು ಸೂಚನೆಗಳನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ.';
      case 'ml':
        return 'ആരോഗ്യ ഓർമ്മപ്പെടുത്തലുകൾ, അപ്പോയിന്റ്മെന്റ് അലേർട്ടുകൾ, പ്രധാന അപ്ഡേറ്റുകൾ എന്നിവ ലഭിക്കാൻ അറിയിപ്പുകൾ പ്രാപ്തമാക്കുക.';
      case 'bn':
        return 'স্বাস্থ্য রিমাইন্ডার, অ্যাপয়েন্টমেন্ট সতর্কতা এবং গুরুত্বপূর্ণ আপডেট পেতে বিজ্ঞপ্তিগুলি সক্ষম করুন।';
      case 'mr':
        return 'आरोग्य स्मरणपत्रे, अपॉइंटमेंट सूचना आणि महत्त्वाच्या अपडेट्स मिळवण्यासाठी सूचना सक्षम करा.';
      case 'gu':
        return 'આરોગ્ય રિમાઇન્ડર્સ, એપોઇન્ટમેન્ટ ચેતવણીઓ અને મહત્વપૂર્ણ અપડેટ્સ મેળવવા માટે સૂચનાઓ સક્ષમ કરો.';
      case 'pa':
        return 'ਸਿਹਤ ਰੀਮਾਈਂਡਰ, ਅਪਾਇੰਟਮੈਂਟ ਅਲਰਟ ਅਤੇ ਮਹੱਤਵਪੂਰਨ ਅਪਡੇਟ ਪ੍ਰਾਪਤ ਕਰਨ ਲਈ ਨੋਟੀਫਿਕੇਸ਼ਨ ਚਾਲੂ ਕਰੋ।';
      case 'ur':
        return 'صحت کی یاد دہانیاں، اپائنٹمنٹ الرٹس اور اہم اپ ڈیٹس حاصل کرنے کے لیے اطلاعات کو فعال کریں۔';
      case 'es':
        return 'Active las notificaciones para recibir recordatorios de salud, alertas de citas y actualizaciones importantes.';
      case 'fr':
        return 'Activez les notifications pour recevoir des rappels de santé, des alertes de rendez-vous et des mises à jour importantes.';
      case 'de':
        return 'Aktivieren Sie Benachrichtigungen, um Gesundheitserinnerungen, Terminhinweise und wichtige Updates zu erhalten.';
      case 'pt':
        return 'Ative as notificações para receber lembretes de saúde, alertas de consultas e atualizações importantes.';
      case 'it':
        return 'Abilita le notifiche per ricevere promemoria sulla salute, avvisi di appuntamento e aggiornamenti importanti.';
      case 'zh':
        return '启用通知以接收健康提醒、预约提醒和重要更新。';
      case 'ja':
        return '健康のリマインダー、予約のアラート、重要なお知らせを受け取るには通知を有効にしてください。';
      case 'ko':
        return '건강 알림, 예약 알림 및 중요 업데이트를 받으려면 알림을 활성화하세요.';
      case 'ar':
        return 'مكِّن الإشعارات لتلقي تذكيرات الصحة وتنبيهات المواعيد والتحديثات المهمة.';
      default:
        return 'Enable notifications to receive health reminders, appointment alerts, and important updates.';
    }
  }

  String get maybeLater {
    switch (locale.languageCode) {
      case 'hi':
        return 'शायद बाद में';
      case 'te':
        return 'బహుశా తరువాత';
      case 'ta':
        return 'பின்னர் முயற்சி செய்யலாம்';
      case 'kn':
        return 'ಬಹುಶಃ ನಂತರ';
      case 'ml':
        return 'പിന്നീടാകാം';
      case 'bn':
        return 'হয়তো পরে';
      case 'mr':
        return 'कदाचित नंतर';
      case 'gu':
        return 'કદાચ પછીથી';
      case 'pa':
        return 'ਸ਼ਾਇਦ ਬਾਅਦ ਵਿੱਚ';
      case 'ur':
        return 'شاید بعد میں';
      case 'es':
        return 'Tal vez más tarde';
      case 'fr':
        return 'Plus tard peut-être';
      case 'de':
        return 'Vielleicht später';
      case 'pt':
        return 'Talvez mais tarde';
      case 'it':
        return 'Forse più tardi';
      case 'zh':
        return '以后再说';
      case 'ja':
        return '後で';
      case 'ko':
        return '나중에';
      case 'ar':
        return 'ربما لاحقاً';
      default:
        return 'Maybe Later';
    }
  }

  String get chooseNotifications {
    switch (locale.languageCode) {
      case 'hi':
        return 'सूचनाएं कॉन्फ़िगर करें';
      case 'te':
        return 'సూచనలను కాన్ఫిగర్ చేయండి';
      case 'ta':
        return 'அறிவிப்புகளை அமைவடிவாக்கவும்';
      case 'kn':
        return 'ಸೂಚನೆಗಳನ್ನು ಕಾನ್ಫಿಗರ್ ಮಾಡಿ';
      case 'ml':
        return 'അറിയിപ്പുകൾ സജ്ജമാക്കുക';
      case 'bn':
        return 'বিজ্ঞপ্তি কনফিগার করুন';
      case 'mr':
        return 'सूचना कॉन्फिगर करा';
      case 'gu':
        return 'સૂચનાઓ ગોઠવો';
      case 'pa':
        return 'ਨੋਟੀਫਿਕੇਸ਼ਨਾਂ ਨੂੰ ਕੌਂਫਿਗਰ ਕਰੋ';
      case 'ur':
        return 'اطلاعات کو کنفیگر کریں';
      case 'es':
        return 'Configurar notificaciones';
      case 'fr':
        return 'Configurer les notifications';
      case 'de':
        return 'Benachrichtigungen konfigurieren';
      case 'pt':
        return 'Configurar notificações';
      case 'it':
        return 'Configura notifiche';
      case 'zh':
        return '配置通知';
      case 'ja':
        return '通知を設定';
      case 'ko':
        return '알림 설정';
      case 'ar':
        return 'تكوين الإشعارات';
      default:
        return 'Configure Notifications';
    }
  }

  String get profileSetup {
    switch (locale.languageCode) {
      case 'hi':
        return 'प्रोफ़ाइल सेटअप';
      case 'te':
        return 'ప్రొఫైల్ సెటప్';
      case 'ta':
        return 'சுயவிவர அமைவு';
      case 'kn':
        return 'ಪ್ರೊಫೈಲ್ ಸಿದ್ಧತೆ';
      case 'ml':
        return 'പ്രൊഫൈൽ സജ്ജീകരണം';
      case 'bn':
        return 'প্রোফাইল সেটআপ';
      case 'mr':
        return 'प्रोफाइल सेटअप';
      case 'gu':
        return 'પ્રોફાઇલ સેટઅપ';
      case 'pa':
        return 'ਪ੍ਰੋਫਾਈਲ ਸੈੱਟਅੱਪ';
      case 'ur':
        return 'پروفائل سیٹ اپ';
      case 'es':
        return 'Configuración del perfil';
      case 'fr':
        return 'Configuration du profil';
      case 'de':
        return 'Profil-Einrichtung';
      case 'pt':
        return 'Configuração do perfil';
      case 'it':
        return 'Configurazione del profilo';
      case 'zh':
        return '个人资料设置';
      case 'ja':
        return 'プロフィール設定';
      case 'ko':
        return '프로필 설정';
      case 'ar':
        return 'إعداد الملف الشخصي';
      default:
        return 'Profile Setup';
    }
  }

  String get personalizeCareJourney {
    switch (locale.languageCode) {
      case 'hi':
        return 'अपनी देखभाल यात्रा को वैयक्तिकृत करें';
      case 'te':
        return 'మీ సంరక్షణ ప్రయాణాన్ని వ్యక్తిగతీకరించండి';
      case 'ta':
        return 'உங்கள் பராமரிப்பு பயணத்தைத் தனிப்பயனாக்குங்கள்';
      case 'kn':
        return 'ನಿಮ್ಮ ಆರೈಕೆ ಪ್ರಯಾಣವನ್ನು ವೈಯಕ್ತಿಕಗೊಳಿಸಿ';
      case 'ml':
        return 'നിങ്ങളുടെ പരിചരണ യാത്ര വ്യക്തിഗതമാക്കുക';
      case 'bn':
        return 'আপনার যত্নের যাত্রাকে ব্যক্তিগতকৃত করুন';
      case 'mr':
        return 'तुमचा काळजीचा प्रवास वैयक्तिकृत करा';
      case 'gu':
        return 'તમારી સંભાળની યાત્રાને વ્યક્તિગત કરો';
      case 'pa':
        return 'ਆਪਣੀ ਦੇਖਭਾਲ ਦੀ ਯਾਤਰਾ ਨੂੰ ਨਿੱਜੀ ਬਣਾਓ';
      case 'ur':
        return 'اپنے نگہداشت کے سفر کو ذاتی نوعیت کا بنائیں';
      case 'es':
        return 'Personalice su proceso de cuidado';
      case 'fr':
        return 'Personnalisez votre parcours de soins';
      case 'de':
        return 'Personalisieren Sie Ihre Betreuungsreise';
      case 'pt':
        return 'Personalize sua jornada de cuidados';
      case 'it':
        return 'Personalizza il tuo percorso di cura';
      case 'zh':
        return '个性化您的护理之旅';
      case 'ja':
        return 'ケアの旅をパーソナライズ';
      case 'ko':
        return '맞춤형 케어 여정 설정';
      case 'ar':
        return 'خصص رحلة الرعاية الخاصة بك';
      default:
        return 'Personalize your care journey';
    }
  }

  String get uploadProfilePictureOptional {
    switch (locale.languageCode) {
      case 'hi':
        return 'प्रोफ़ाइल चित्र अपलोड करें (वैकल्पिक)';
      case 'te':
        return 'ప్రొఫైల్ చిత్రాన్ని అప్‌లోడ్ చేయండి (ఐచ్ఛికం)';
      case 'ta':
        return 'சுயவிவரப் படத்தைப் பதிவேற்றவும் (விருப்பத்தேர்வு)';
      case 'kn':
        return 'ಪ್ರೊಫೈಲ್ ಚಿತ್ರವನ್ನು ಅಪ್‌ಲೋಡ್ ಮಾಡಿ (ಐಚ್ಛಿಕ)';
      case 'ml':
        return 'പ്രൊഫൈൽ ചിത്രം അപ്‌ലോഡ് ചെയ്യുക (ഓപ്ഷണൽ)';
      case 'bn':
        return 'প্রোফাইল ছবি আপলোড করুন (ঐচ্ছিক)';
      case 'mr':
        return 'प्रोफाइल चित्र अपलोड करा (ऐच्छिक)';
      case 'gu':
        return 'પ્રોફાઇલ ચિત્ર અપલોડ કરો (વૈકલ્પિક)';
      case 'pa':
        return 'ਪ੍ਰੋਫਾਈਲ ਤਸਵੀਰ ਅੱਪਲੋਡ ਕਰੋ (ਵਿਕਲਪਿਕ)';
      case 'ur':
        return 'پروفائل تصویر اپ لوڈ کریں (اختیاری)';
      case 'es':
        return 'Subir foto de perfil (Opcional)';
      case 'fr':
        return 'Importer une photo de profil (Optionnel)';
      case 'de':
        return 'Profilbild hochladen (Optional)';
      case 'pt':
        return 'Enviar foto de perfil (Opcional)';
      case 'it':
        return 'Carica immagine del profilo (Opzionale)';
      case 'zh':
        return '上传个人资料图片（可选）';
      case 'ja':
        return 'プロフィール画像をアップロード（任意）';
      case 'ko':
        return '프로필 사진 업로드 (선택)';
      case 'ar':
        return 'تحميل صورة الملف الشخصي (اختياري)';
      default:
        return 'Upload Profile Picture (Optional)';
    }
  }

  String get fullNameRequiredLabel {
    switch (locale.languageCode) {
      case 'hi':
        return 'पूरा नाम *';
      case 'te':
        return 'పూర్తి పేరు *';
      case 'ta':
        return 'முழு பெயர் *';
      case 'kn':
        return 'ಪೂರ್ಣ ಹೆಸರು *';
      case 'ml':
        return 'പൂർണ്ണ പേര് *';
      case 'bn':
        return 'সম্পূর্ণ নাম *';
      case 'mr':
        return 'पूर्ण नाव *';
      case 'gu':
        return 'પૂરું નામ *';
      case 'pa':
        return 'ਪੂਰਾ ਨਾਮ *';
      case 'ur':
        return 'پورا نام *';
      case 'es':
        return 'Nombre completo *';
      case 'fr':
        return 'Nom complet *';
      case 'de':
        return 'Vollständiger Name *';
      case 'pt':
        return 'Nome completo *';
      case 'it':
        return 'Nome completo *';
      case 'zh':
        return '全名 *';
      case 'ja':
        return '氏名 *';
      case 'ko':
        return '성명 *';
      case 'ar':
        return 'الاسم الكامل *';
      default:
        return 'Full Name *';
    }
  }

  String get enterFullNameHint {
    switch (locale.languageCode) {
      case 'hi':
        return 'अपना पूरा नाम दर्ज करें';
      case 'te':
        return 'మీ పూర్తి పేరును నమోదు చేయండి';
      case 'ta':
        return 'உங்கள் முழு பெயரை உள்ளிடவும்';
      case 'kn':
        return 'ನಿಮ್ಮ ಪೂರ್ಣ ಹೆಸರನ್ನು ನಮೂದಿಸಿ';
      case 'ml':
        return 'നിങ്ങളുടെ പൂർണ്ണ പേര് നൽകുക';
      case 'bn':
        return 'আপনার সম্পূর্ণ নাম লিখুন';
      case 'mr':
        return 'तुमचे पूर्ण नाव प्रविष्ट करा';
      case 'gu':
        return 'તમારું પૂરું નામ દાખલ કરો';
      case 'pa':
        return 'ਆਪਣਾ ਪੂਰਾ ਨਾਮ ਦਰਜ ਕਰੋ';
      case 'ur':
        return 'اپنا پورا نام درج کریں';
      case 'es':
        return 'Ingrese su nombre completo';
      case 'fr':
        return 'Saisissez votre nom complet';
      case 'de':
        return 'Geben Sie Ihren vollständigen Namen ein';
      case 'pt':
        return 'Insira seu nome completo';
      case 'it':
        return 'Inserisci il tuo nome completo';
      case 'zh':
        return '输入您的全名';
      case 'ja':
        return '氏名を入力してください';
      case 'ko':
        return '성명을 입력하세요';
      case 'ar':
        return 'أدخل اسمك الكامل';
      default:
        return 'Enter your full name';
    }
  }

  String get fullNameRequired {
    switch (locale.languageCode) {
      case 'hi':
        return 'पूरा नाम आवश्यक है';
      case 'te':
        return 'పూర్తి పేరు అవసరం';
      case 'ta':
        return 'முழு பெயர் தேவை';
      case 'kn':
        return 'ಪೂರ್ಣ ಹೆಸರು ಅಗತ್ಯವಿದೆ';
      case 'ml':
        return 'പൂർണ്ണ പേര് ആവശ്യമാണ്';
      case 'bn':
        return 'সম্পূর্ণ নাম প্রয়োজন';
      case 'mr':
        return 'पूर्ण नाव आवश्यक आहे';
      case 'gu':
        return 'પૂરું નામ જરૂરી છે';
      case 'pa':
        return 'ਪੂਰਾ ਨਾਮ ਜ਼ਰੂਰੀ ਹੈ';
      case 'ur':
        return 'پورا نام درکار ہے';
      case 'es':
        return 'Se requiere el nombre completo';
      case 'fr':
        return 'Le nom complet est requis';
      case 'de':
        return 'Vollständiger Name ist erforderlich';
      case 'pt':
        return 'Nome completo é obrigatório';
      case 'it':
        return 'Il nome completo è obbligatorio';
      case 'zh':
        return '全名为必填项';
      case 'ja':
        return '氏名は必須です';
      case 'ko':
        return '성명은 필수 항목입니다';
      case 'ar':
        return 'الاسم الكامل مطلوب';
      default:
        return 'Full name is required';
    }
  }

  String get nameMinLength {
    switch (locale.languageCode) {
      case 'hi':
        return 'नाम कम से कम 2 अक्षरों का होना चाहिए';
      case 'te':
        return 'పేరు కనీసం 2 అక్షరాలు ఉండాలి';
      case 'ta':
        return 'பெயர் குறைந்தபட்சம் 2 எழுத்துக்கள் இருக்க வேண்டும்';
      case 'kn':
        return 'ಹೆಸರು ಕನಿಷ್ಠ 2 ಅಕ್ಷರಗಳಿರಬೇಕು';
      case 'ml':
        return 'പേര് കുറഞ്ഞത് 2 അക്ഷരങ്ങളായിരിക്കണം';
      case 'bn':
        return 'নাম অন্তত ২ অক্ষরের হতে হবে';
      case 'mr':
        return 'नाव किमान २ अक्षरांचे असणे आवश्यक आहे';
      case 'gu':
        return 'નામ ઓછામાં ઓછું 2 અક્ષરોનું હોવું જોઈએ';
      case 'pa':
        return 'ਨਾਮ ਘੱਟੋ-ਘੱਟ 2 ਅੱਖਰਾਂ ਦਾ ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ';
      case 'ur':
        return 'نام کم از کم 2 حروف کا ہونا چاہیے';
      case 'es':
        return 'El nombre debe tener al menos 2 caracteres';
      case 'fr':
        return 'Le nom doit comporter au moins 2 caractères';
      case 'de':
        return 'Der Name muss mindestens 2 Zeichen lang sein';
      case 'pt':
        return 'O nome deve ter pelo menos 2 caracteres';
      case 'it':
        return 'Il nome deve contenere almeno 2 caratteri';
      case 'zh':
        return '姓名必须至少包含 2 个字符';
      case 'ja':
        return '名前は少なくとも2文字以上である必要があります';
      case 'ko':
        return '이름은 2자 이상이어야 합니다';
      case 'ar':
        return 'يجب أن يتكون الاسم من حرفين على الأقل';
      default:
        return 'Name must be at least 2 characters';
    }
  }

  String get ageRequiredLabel {
    switch (locale.languageCode) {
      case 'hi':
        return 'आयु *';
      case 'te':
        return 'వయస్సు *';
      case 'ta':
        return 'வயது *';
      case 'kn':
        return 'ವಯಸ್ಸು *';
      case 'ml':
        return 'പ്രായം *';
      case 'bn':
        return 'বয়স *';
      case 'mr':
        return 'वय *';
      case 'gu':
        return 'ઉંમર *';
      case 'pa':
        return 'ਉਮਰ *';
      case 'ur':
        return 'عمر *';
      case 'es':
        return 'Edad *';
      case 'fr':
        return 'Âge *';
      case 'de':
        return 'Alter *';
      case 'pt':
        return 'Idade *';
      case 'it':
        return 'Età *';
      case 'zh':
        return '年龄 *';
      case 'ja':
        return '年齢 *';
      case 'ko':
        return '연령 *';
      case 'ar':
        return 'العمر *';
      default:
        return 'Age *';
    }
  }

  String get yearsHint {
    switch (locale.languageCode) {
      case 'hi':
        return 'उदा. 35';
      case 'te':
        return 'ఉదా. 35';
      case 'ta':
        return 'எ.கா. 35';
      case 'kn':
        return 'ಉದಾ. 35';
      case 'ml':
        return 'ഉദാ. 35';
      case 'bn':
        return 'যেমন ৩৫';
      case 'mr':
        return 'उदा. ३५';
      case 'gu':
        return 'દા.ત. 35';
      case 'pa':
        return 'ਉਦਾ. 35';
      case 'ur':
        return 'مثلاً 35';
      case 'es':
        return 'ej. 35';
      case 'fr':
        return 'ex. 35';
      case 'de':
        return 'z. B. 35';
      case 'pt':
        return 'ex. 35';
      case 'it':
        return 'es. 35';
      case 'zh':
        return '例如 35';
      case 'ja':
        return '例: 35';
      case 'ko':
        return '예: 35';
      case 'ar':
        return 'مثال: 35';
      default:
        return 'e.g. 35';
    }
  }

  String get ageRequired {
    switch (locale.languageCode) {
      case 'hi':
        return 'आयु आवश्यक है';
      case 'te':
        return 'వయస్సు అవసరం';
      case 'ta':
        return 'வயது தேவை';
      case 'kn':
        return 'ವಯಸ್ಸು ಅಗತ್ಯವಿದೆ';
      case 'ml':
        return 'പ്രായം ആവശ്യമാണ്';
      case 'bn':
        return 'বয়স প্রয়োজন';
      case 'mr':
        return 'वय आवश्यक आहे';
      case 'gu':
        return 'ઉંમર જરૂરી છે';
      case 'pa':
        return 'ਉਮਰ ਜ਼ਰੂਰੀ ਹੈ';
      case 'ur':
        return 'عمر درکار ہے';
      case 'es':
        return 'Se requiere la edad';
      case 'fr':
        return 'L\'âge est requis';
      case 'de':
        return 'Alter ist erforderlich';
      case 'pt':
        return 'A idade é obrigatória';
      case 'it':
        return 'L\'età è obbligatoria';
      case 'zh':
        return '年龄为必填项';
      case 'ja':
        return '年齢は必須です';
      case 'ko':
        return '연령은 필수 항목입니다';
      case 'ar':
        return 'العمر مطلوب';
      default:
        return 'Age is required';
    }
  }

  String get enterValidAge {
    switch (locale.languageCode) {
      case 'hi':
        return 'कृपया एक वैध आयु दर्ज करें (1-120)';
      case 'te':
        return 'దయచేసి సరియైన వయస్సును నమోదు చేయండి (1-120)';
      case 'ta':
        return 'செல்லுபடியாகும் வயதை உள்ளிடவும் (1-120)';
      case 'kn':
        return 'ದಯವಿಟ್ಟು ಮಾನ್ಯವಾದ ವಯಸ್ಸನ್ನು ನಮೂದಿಸಿ (1-120)';
      case 'ml':
        return 'ദയവായി സാധുവായ പ്രായം നൽകുക (1-120)';
      case 'bn':
        return 'একটি বৈধ বয়স লিখুন (১-১২০)';
      case 'mr':
        return 'कृपया वैध वय प्रविष्ट करा (१-१२०)';
      case 'gu':
        return 'કૃપા કરીને માન્ય ઉંમર દાખલ કરો (1-120)';
      case 'pa':
        return 'ਕਿਰਪਾ ਕਰਕੇ ਮਾਨਤਾ ਪ੍ਰਾਪਤ ਉਮਰ ਦਰਜ ਕਰੋ (1-120)';
      case 'ur':
        return 'براہ کرم ایک درست عمر درج کریں (1-120)';
      case 'es':
        return 'Por favor ingrese una edad válida (1-120)';
      case 'fr':
        return 'Veuillez saisir un âge valide (1-120)';
      case 'de':
        return 'Bitte geben Sie ein gültiges Alter ein (1-120)';
      case 'pt':
        return 'Por favor, insira uma idade válida (1-120)';
      case 'it':
        return 'Inserisci un\'età valida (1-120)';
      case 'zh':
        return '请输入有效的年龄 (1-120)';
      case 'ja':
        return '有効な年齢を入力してください (1-120)';
      case 'ko':
        return '올바른 연령을 입력하세요 (1-120)';
      case 'ar':
        return 'يرجى إدخال عمر صالح (1-120)';
      default:
        return 'Please enter a valid age (1-120)';
    }
  }

  String get emailAddressOptionalLabel {
    switch (locale.languageCode) {
      case 'hi':
        return 'ईमेल पता (वैकल्पिक)';
      case 'te':
        return 'ఇమెయిల్ చిరునామా (ఐచ్ఛికం)';
      case 'ta':
        return 'மின்னஞ்சல் முகவரி (விருப்பத்தேர்வு)';
      case 'kn':
        return 'ಇಮೇಲ್ ವಿಳಾಸ (ಐಚ್ಛಿಕ)';
      case 'ml':
        return 'ഇമെയിൽ വിലാസം (ഓപ്ഷണൽ)';
      case 'bn':
        return 'ইমেল ঠিকানা (ঐচ্ছিক)';
      case 'mr':
        return 'ईमेल पत्ता (ऐच्छिक)';
      case 'gu':
        return 'ઇમેઇલ સરનામું (વૈકલ્પિક)';
      case 'pa':
        return 'ਈਮੇਲ ਪਤਾ (ਵਿਕਲਪਿਕ)';
      case 'ur':
        return 'ای میل ایڈریس (اختیاری)';
      case 'es':
        return 'Correo electrónico (Opcional)';
      case 'fr':
        return 'Adresse e-mail (Optionnel)';
      case 'de':
        return 'E-Mail-Adresse (Optional)';
      case 'pt':
        return 'Endereço de e-mail (Opcional)';
      case 'it':
        return 'Indirizzo e-mail (Opzionale)';
      case 'zh':
        return '电子邮件地址（可选）';
      case 'ja':
        return 'メールアドレス（任意）';
      case 'ko':
        return '이메일 주소 (선택)';
      case 'ar':
        return 'عنوان البريد الإلكتروني (اختياري)';
      default:
        return 'Email Address (Optional)';
    }
  }

  String get enterValidEmail {
    switch (locale.languageCode) {
      case 'hi':
        return 'कृपया एक वैध ईमेल पता दर्ज करें';
      case 'te':
        return 'దయచేసి సరైన ఇమెయిల్ చిరునామాను నమోదు చేయండి';
      case 'ta':
        return 'செல்லுபடியாகும் மின்னஞ்சல் முகவரியை உள்ளிடவும்';
      case 'kn':
        return 'ದಯವಿಟ್ಟು ಮಾನ್ಯವಾದ ಇಮೇಲ್ ವಿಳಾಸವನ್ನು ನಮೂದಿಸಿ';
      case 'ml':
        return 'ദയവായി സാധുവായ ഇമെയിൽ വിലാസം നൽകുക';
      case 'bn':
        return 'একটি বৈধ ইমেল ঠিকানা লিখুন';
      case 'mr':
        return 'कृपया वैध ईमेल पत्ता प्रविष्ट करा';
      case 'gu':
        return 'કૃપા કરીને માન્ય ઇમેઇલ સરનામું દાખલ કરો';
      case 'pa':
        return 'ਕਿਰਪਾ ਕਰਕੇ ਇੱਕ ਮਾਨਤਾ ਪ੍ਰਾਪਤ ਈਮੇਲ ਪਤਾ ਦਰਜ ਕਰੋ';
      case 'ur':
        return 'براہ کرم ایک درست ای میل ایڈریس درج کریں';
      case 'es':
        return 'Por favor ingrese un correo electrónico válido';
      case 'fr':
        return 'Veuillez saisir une adresse e-mail valide';
      case 'de':
        return 'Bitte geben Sie eine gültige E-Mail-Adresse ein';
      case 'pt':
        return 'Por favor, insira um e-mail válido';
      case 'it':
        return 'Inserisci un indirizzo e-mail valido';
      case 'zh':
        return '请输入有效的电子邮件地址';
      case 'ja':
        return '有効なメールアドレスを入力してください';
      case 'ko':
        return '올바른 이메일 주소를 입력하세요';
      case 'ar':
        return 'يرجى إدخال عنوان بريد إلكتروني صالح';
      default:
        return 'Please enter a valid email address';
    }
  }

  String get yourDataIsSecure {
    switch (locale.languageCode) {
      case 'hi':
        return 'आपका डेटा सुरक्षित है';
      case 'te':
        return 'మీ డేటా సురక్షితంగా ఉంది';
      case 'ta':
        return 'உங்கள் தரவு பாதுகாப்பானது';
      case 'kn':
        return 'ನಿಮ್ಮ ಡೇಟಾ ಸುರಕ್ಷಿತವಾಗಿದೆ';
      case 'ml':
        return 'നിങ്ങളുടെ ഡാറ്റ സുരക്ഷിതമാണ്';
      case 'bn':
        return 'আপনার ডেটা নিরাপদ';
      case 'mr':
        return 'तुमचा डेटा सुरक्षित आहे';
      case 'gu':
        return 'તમારો ડેટા સુરક્ષિત છે';
      case 'pa':
        return 'ਤੁਹਾਡਾ ਡਾਟਾ ਸੁਰੱਖਿਅਤ ਹੈ';
      case 'ur':
        return 'آپ کا ڈیٹا محفوظ ہے';
      case 'es':
        return 'Sus datos están seguros';
      case 'fr':
        return 'Vos données sont en sécurité';
      case 'de':
        return 'Ihre Daten sind sicher';
      case 'pt':
        return 'Seus dados estão seguros';
      case 'it':
        return 'I tuoi dati sono al sicuro';
      case 'zh':
        return '您的数据是安全的';
      case 'ja':
        return 'お客様のデータは安全です';
      case 'ko':
        return '귀하의 데이터는 안전합니다';
      case 'ar':
        return 'بياناتك آمنة';
      default:
        return 'Your Data is Secure';
    }
  }

  String get securityDataDescription {
    switch (locale.languageCode) {
      case 'hi':
        return 'हम आपकी गोपनीयता का सम्मान करते हैं। आपकी व्यक्तिगत स्वास्थ्य जानकारी सुरक्षित रूप से संग्रहीत की जाती है और कभी साझा नहीं की जाती है।';
      case 'te':
        return 'మేము మీ గోప్యతను గౌరవిస్తాము. మీ వ్యక్తిగత ఆరోగ్య సమాచారం సురక్షితంగా నిల్వ చేయబడుతుంది మరియు ఎప్పుడూ భాగస్వామ్యం చేయబడదు.';
      case 'ta':
        return 'உங்கள் தனியுரிமையை நாங்கள் மதிக்கிறோம். உங்கள் தனிப்பட்ட சுகாதாரத் தகவல் பாதுகாப்பாக சேமிக்கப்படும் மற்றும் பகிரப்படாது.';
      case 'kn':
        return 'ನಾವು ನಿಮ್ಮ ಗೌಪ್ಯತೆಯನ್ನು ಗೌರವಿಸುತ್ತೇವೆ. ನಿಮ್ಮ ವೈಯಕ್ತಿಕ ಆರೋಗ್ಯ ಮಾಹಿತಿಯನ್ನು ಸುರಕ್ಷಿತವಾಗಿ ಸಂಗ್ರಹಿಸಲಾಗುತ್ತದೆ ಮತ್ತು ಹಂಚಿಕೊಳ್ಳಲಾಗುವುದಿಲ್ಲ.';
      case 'ml':
        return 'ഞങ്ങൾ നിങ്ങളുടെ സ്വകാര്യതയെ മാനിക്കുന്നു. നിങ്ങളുടെ വ്യക്തിഗത ആരോഗ്യ വിവരങ്ങൾ സുരക്ഷിതമായി സൂക്ഷിക്കുന്നു.';
      case 'bn':
        return 'আমরা আপনার গোপনীয়তাকে শ্রদ্ধা করি। আপনার ব্যক্তিগত স্বাস্থ্য তথ্য নিরাপদে সংরক্ষিত হয় এবং কখনও শেয়ার করা হয় না।';
      case 'mr':
        return 'आम्ही तुमच्या गोपनीयतेचा आदर करतो. तुमची वैयक्तिक आरोग्य माहिती सुरक्षितपणे साठवली जाते आणि कधीही शेअर केली जात नाही.';
      case 'gu':
        return 'અમે તમારી ગોપનીયતાનો આદર કરીએ છીએ. તમારી વ્યક્તિગત સ્વાસ્થ્ય માહિતી સુરક્ષિત રીતે સંગ્રહિત થાય છે.';
      case 'pa':
        return 'ਅਸੀਂ ਤੁਹਾਡੀ ਗੋਪਨੀਯਤਾ ਦਾ ਆਦਰ ਕਰਦੇ ਹਾਂ। ਤੁਹਾਡੀ ਨਿੱਜੀ ਸਿਹਤ ਜਾਣਕਾਰੀ ਸੁਰੱਖਿਅਤ ਢੰਗ ਨਾਲ ਸੰਭਾਲੀ ਜਾਂਦੀ ਹੈ।';
      case 'ur':
        return 'ہم آپ کی پرائیویسی کا احترام کرتے ہیں۔ آپ کی ذاتی صحت کی معلومات محفوظ طریقے سے محفوظ کی جاتی ہیں اور کبھی شيئر نہیں کی جاتیں۔';
      case 'es':
        return 'Respetamos su privacidad. Su información de salud personal se almacena de forma segura y nunca se comparte.';
      case 'fr':
        return 'Nous respectons votre vie privée. Vos informations de santé personnelles sont stockées en toute sécurité et ne sont jamais partagées.';
      case 'de':
        return 'Wir respektieren Ihre Privatsphäre. Ihre persönlichen Gesundheitsdaten werden sicher gespeichert und niemals weitergegeben.';
      case 'pt':
        return 'Respeitamos sua privacidade. Suas informações pessoais de saúde são armazenadas com segurança e nunca compartilhadas.';
      case 'it':
        return 'Rispettiamo la tua privacy. Le tue informazioni sanitarie personali sono archiviate in modo sicuro e mai condivise.';
      case 'zh':
        return '我们尊重您的隐私。您的个人健康信息得到安全存储，绝不共享。';
      case 'ja':
        return '私達はお客様のプライバシーを尊重します。個人の健康情報は安全に保存され、共有されることはありません。';
      case 'ko':
        return '귀하의 개인정보를 존중합니다. 개인 건강 정보는 안전하게 저장되며 절대 공유되지 않습니다.';
      case 'ar':
        return 'نحن نحترم خصوصيتك. يتم تخزين معلوماتك الصحية الشخصية بأمان ولا يتم مشاركتها أبداً.';
      default:
        return 'We respect your privacy. Your personal health information is stored securely and never shared.';
    }
  }

  String get completeSetup {
    switch (locale.languageCode) {
      case 'hi':
        return 'सेटअप पूरा करें';
      case 'te':
        return 'సెటప్ పూర్తి చేయండి';
      case 'ta':
        return 'அமைவை முடிக்கவும்';
      case 'kn':
        return 'ಸಿದ್ಧತೆಯನ್ನು ಪೂರ್ಣಗೊಳಿಸಿ';
      case 'ml':
        return 'സജ്ജീകരണം പൂർത്തിയാക്കുക';
      case 'bn':
        return 'সেটআপ সম্পন্ন করুন';
      case 'mr':
        return 'सेटअप पूर्ण करा';
      case 'gu':
        return 'સેટઅપ પૂર્ણ કરો';
      case 'pa':
        return 'ਸੈੱਟਅੱਪ ਪੂਰਾ ਕਰੋ';
      case 'ur':
        return 'سیٹ اپ مکمل کریں';
      case 'es':
        return 'Completar configuración';
      case 'fr':
        return 'Terminer la configuration';
      case 'de':
        return 'Einrichtung abschließen';
      case 'pt':
        return 'Concluir configuração';
      case 'it':
        return 'Completa configurazione';
      case 'zh':
        return '完成设置';
      case 'ja':
        return 'セットアップを完了';
      case 'ko':
        return '설정 완료';
      case 'ar':
        return 'إكمال الإعداد';
      default:
        return 'Complete Setup';
    }
  }

  String get locationPermissions {
    switch (locale.languageCode) {
      case 'hi':
        return 'स्थान पहुंच';
      case 'te':
        return 'స్థాన ప్రాప్యత';
      case 'ta':
        return 'இருப்பிட அணுகல்';
      case 'kn':
        return 'ಸ್ಥಳ ಪ್ರವೇಶ';
      case 'ml':
        return 'ലൊക്കേഷൻ ആക്സസ്';
      case 'bn':
        return 'অবস্থান অ্যাক্সেস';
      case 'mr':
        return 'स्थान प्रवेश';
      case 'gu':
        return 'સ્થાન એક્સેસ';
      case 'pa':
        return 'ਸਥਾਨ ਪਹੁੰਚ';
      case 'ur':
        return 'مقام کی رسائی';
      case 'es':
        return 'Acceso a la ubicación';
      case 'fr':
        return 'Accès à la localisation';
      case 'de':
        return 'Standortzugriff';
      case 'pt':
        return 'Acesso à localização';
      case 'it':
        return 'Accesso alla posizione';
      case 'zh':
        return '位置访问';
      case 'ja':
        return '位置情報へのアクセス';
      case 'ko':
        return '위치 액세스';
      case 'ar':
        return 'الوصول إلى الموقع';
      default:
        return 'Location Access';
    }
  }

  String get optionalTag {
    switch (locale.languageCode) {
      case 'hi':
        return 'वैकल्पिक';
      case 'te':
        return 'ఐచ్ఛికం';
      case 'ta':
        return 'விருப்பத்தேர்வு';
      case 'kn':
        return 'ಐಚ್ಛಿಕ';
      case 'ml':
        return 'ഓപ്ഷണൽ';
      case 'bn':
        return 'ঐচ্ছিক';
      case 'mr':
        return 'ऐच्छिक';
      case 'gu':
        return 'વૈકલ્પિક';
      case 'pa':
        return 'ਵਿਕਲਪਿਕ';
      case 'ur':
        return 'اختیاری';
      case 'es':
        return 'OPCIONAL';
      case 'fr':
        return 'OPTIONNEL';
      case 'de':
        return 'OPTIONAL';
      case 'pt':
        return 'OPCIONAL';
      case 'it':
        return 'OPZIONALE';
      case 'zh':
        return '可选';
      case 'ja':
        return '任意';
      case 'ko':
        return '선택';
      case 'ar':
        return 'اختياري';
      default:
        return 'OPTIONAL';
    }
  }

  String get locationAccessEnabledDesc {
    switch (locale.languageCode) {
      case 'hi':
        return 'स्थान पहुंच सक्रिय है। यह आवश्यकता पड़ने पर आस-पास की स्वास्थ्य सुविधाओं को खोजने में मदद करता है।';
      case 'te':
        return 'స్థాన ప్రాప్యత సక్రియంగా ఉంది. ఇది అవసరమైనప్పుడు సమీపంలోని ఆరోగ్య సౌకర్యాలను కనుగొనడంలో సహాయపడుతుంది.';
      case 'ta':
        return 'இருப்பிட அணுகல் செயலில் உள்ளது. தேவைப்படும்போது அருகிலுள்ள சுகாதார மையங்களைக் கண்டறிய இது உதவுகிறது.';
      case 'kn':
        return 'ಸ್ಥಳ ಪ್ರವೇಶವು ಸಕ್ರಿಯವಾಗಿದೆ. ಅಗತ್ಯವಿದ್ದಾಗ ಹತ್ತಿರದ ಆರೋಗ್ಯ ಕೇಂದ್ರಗಳನ್ನು ಹುಡುಕಲು ಇದು సహాయపడుతుంది.';
      case 'ml':
        return 'ലൊക്കേഷൻ ആക്സസ് സജീവമാണ്. ഇത് ആവശ്യമുള്ളപ്പോൾ അടുത്തുള്ള ആരോഗ്യ കേന്ദ്രങ്ങൾ കണ്ടെത്താൻ സഹായിക്കുന്നു.';
      case 'bn':
        return 'অবস্থান অ্যাক্সেস সক্রিয় রয়েছে। এটি প্রয়োজনের সময় নিকটস্থ স্বাস্থ্য সুবিধা খুঁজে পেতে সহায়তা করে।';
      case 'mr':
        return 'स्थान प्रवेश सक्रिय आहे. हे आवश्यकतेनुसार जवळपासच्या आरोग्य सुविधा शोधण्यात मदत करते.';
      case 'gu':
        return 'સ્થાન એક્સેસ સક્રિય છે. તે જરૂર પડ્યે નજીકની આરોગ્ય સુવિધાઓ શોધવામાં મદદ કરે છે.';
      case 'pa':
        return 'ਸਥਾਨ ਪਹੁੰਚ ਚਾਲੂ ਹੈ। ਇਹ ਲੋੜ ਪੈਣ \'ਤੇ ਨੇੜਲੀਆਂ ਸਿਹਤ ਸੁਵਿਧਾਵਾਂ ਲੱਭਣ ਵਿੱਚ ਮਦਦ ਕਰਦਾ ਹੈ।';
      case 'ur':
        return 'مقام کی رسائی فعال ہے۔ یہ ضرورت پڑنے پر قریبی صحت کی سہولیات تلاش کرنے میں مدد کرتا ہے۔';
      case 'es':
        return 'El acceso a la ubicación está activo. Esto nos ayuda a encontrar centros de salud cercanos cuando sea necesario.';
      case 'fr':
        return 'L\'accès à la localisation est actif. Cela nous aide à trouver les établissements de santé à proximité.';
      case 'de':
        return 'Der Standortzugriff ist aktiv. Dies hilft uns, bei Bedarf nahegelegene Gesundheitseinrichtungen zu finden.';
      case 'pt':
        return 'O acesso à localização está ativo. Isso nos ajuda a encontrar instalações de saúde próximas.';
      case 'it':
        return 'L\'accesso alla posizione è attivo. Ci aiuta a trovare le strutture sanitarie nelle vicinanze.';
      case 'zh':
        return '位置访问已激活。这有助于我们在需要时查找附近的医疗设施。';
      case 'ja':
        return '位置情報へのアクセスが有効です。必要なときに近くの医療施設を見つけるのに役立ちます。';
      case 'ko':
        return '위치 액세스가 활성화되었습니다. 필요할 때 가까운 의료 시설을 찾는 데 도움이 됩니다.';
      case 'ar':
        return 'الوصول إلى الموقع نشط. يساعدنا هذا في العثور على المرافق الصحية القريبة عند الحاجة.';
      default:
        return 'Location access is active. This helps us find nearby healthcare facilities when needed.';
    }
  }

  String get enableLocationDesc {
    switch (locale.languageCode) {
      case 'hi':
        return 'आस-पास के देखभाल केंद्रों और आपातकालीन सेवाओं को आसानी से खोजने के लिए स्थान पहुंच सक्षम करें।';
      case 'te':
        return 'సమీపంలోని సంరక్షణ కేంద్రాలు మరియు అత్యవసర సేవలను సులభంగా కనుగొనడానికి స్థాన ప్రాప్యతను ప్రారంభించండి.';
      case 'ta':
        return 'அருகிலுள்ள பராமரிப்பு மையங்கள் மற்றும் அவசர சேவைகளை எளிதில் கண்டறிய இருப்பிட அணுகலை இயக்கவும்.';
      case 'kn':
        return 'ಹತ್ತಿರದ ಆರೈಕೆ ಕೇಂದ್ರಗಳು ಮತ್ತು ತುರ್ತು સેવાಗಳನ್ನು ಸುಲಭವಾಗಿ ಹುಡುಕಲು ಸ್ಥಳ ಪ್ರವೇಶವನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ.';
      case 'ml':
        return 'അടുത്തുള്ള പരിചരണ കേന്ദ്രങ്ങളും അടിയന്തിര സേവനങ്ങളും എളുപ്പത്തിൽ കണ്ടെത്താൻ ലൊക്കേഷൻ ആക്സസ് നൽകുക.';
      case 'bn':
        return 'নিকটস্থ যত্ন কেন্দ্র এবং জরুরি পরিষেবাগুলি সহজে খুঁজে পেতে অবস্থান অ্যাক্সেস সক্ষম করুন।';
      case 'mr':
        return 'जवळपासची काळजी केंद्रे आणि आपत्कालीन सेवा सहज शोधण्यासाठी स्थान प्रवेश सक्षम करा.';
      case 'gu':
        return 'નજીકના સંભાળ કેન્દ્રો અને કટોકટીની સેવાઓ સરળતાથી શોધવા માટે સ્થાન એક્સેસ સક્ષમ કરો.';
      case 'pa':
        return 'ਨੇੜਲੇ ਦੇਖਭਾਲ ਕੇਂਦਰਾਂ ਅਤੇ ਸੰਕਟਕਾਲੀਨ ਸੇਵਾਵਾਂ ਨੂੰ ਆਸਾਨੀ ਨਾਲ ਲੱਭਣ ਲਈ ਸਥਾਨ ਪਹੁੰਚ ਚਾਲੂ ਕਰੋ।';
      case 'ur':
        return 'قریبی دیکھ بھال کے مراکزی اور ہنگامی خدمات کو آسانی سے تلاش کرنے کے لیے مقام کی رسائی کو فعال کریں۔';
      case 'es':
        return 'Active el acceso a la ubicación para encontrar fácilmente centros de atención y servicios de emergencia cercanos.';
      case 'fr':
        return 'Activez l\'accès à la localisation pour trouver facilement les centres de soins et services d\'urgence proches.';
      case 'de':
        return 'Aktivieren Sie den Standortzugriff, um nahegelegene Pflegezentren und Notdienste leicht zu finden.';
      case 'pt':
        return 'Ative o acesso à localização para encontrar facilmente centros de atendimento e serviços de emergência próximos.';
      case 'it':
        return 'Attiva l\'accesso alla posizione per trovare facilmente i centri di cura e i servizi di emergenza nelle vicinanze.';
      case 'zh':
        return '启用位置访问以便轻松查找附近的护理中心和紧急服务。';
      case 'ja':
        return '近くのケアセンターや緊急サービスを簡単に見つけるには、位置情報へのアクセスを有効にしてください。';
      case 'ko':
        return '가까운 케어 센터 및 응급 서비스를 쉽게 찾으려면 위치 액세스를 활성화하세요.';
      case 'ar':
        return 'مكِّن الوصول إلى الموقع للعثور بسهولة على مراكز الرعاية وخدمات الطوارئ القريبة.';
      default:
        return 'Enable location access to easily find nearby care centers and emergency services.';
    }
  }

  String get locationEnabled {
    switch (locale.languageCode) {
      case 'hi':
        return 'स्थान सक्षम किया गया';
      case 'te':
        return 'స్థానం ప్రారంభించబడింది';
      case 'ta':
        return 'இருப்பிடம் இயக்கப்பட்டது';
      case 'kn':
        return 'ಸ್ಥಳವನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಲಾಗಿದೆ';
      case 'ml':
        return 'ലൊക്കേഷൻ പ്രാപ്തമാക്കി';
      case 'bn':
        return 'অবস্থান সক্ষম হয়েছে';
      case 'mr':
        return 'स्थान सक्षम केले';
      case 'gu':
        return 'સ્થાન સક્ષમ કરેલ છે';
      case 'pa':
        return 'ਸਥਾਨ ਚਾਲੂ ਹੈ';
      case 'ur':
        return 'مقام فعال ہے';
      case 'es':
        return 'Ubicación activada';
      case 'fr':
        return 'Localisation activée';
      case 'de':
        return 'Standort aktiviert';
      case 'pt':
        return 'Localização ativada';
      case 'it':
        return 'Posizione attivata';
      case 'zh':
        return '已启用位置';
      case 'ja':
        return '位置情報が有効です';
      case 'ko':
        return '위치 활성화됨';
      case 'ar':
        return 'تم تمكين الموقع';
      default:
        return 'Location Enabled';
    }
  }

  String get enableLocation {
    switch (locale.languageCode) {
      case 'hi':
        return 'स्थान सक्षम करें';
      case 'te':
        return 'స్థానాన్ని ప్రారంభించండి';
      case 'ta':
        return 'இருப்பிடத்தை இயக்கவும்';
      case 'kn':
        return 'ಸ್ಥಳವನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';
      case 'ml':
        return 'ലൊക്കേഷൻ പ്രാപ്തമാക്കുക';
      case 'bn':
        return 'অবস্থান সক্ষম করুন';
      case 'mr':
        return 'स्थान सक्षम करा';
      case 'gu':
        return 'સ્થાન સક્ષમ કરો';
      case 'pa':
        return 'ਸਥਾਨ ਚਾਲੂ ਕਰੋ';
      case 'ur':
        return 'مقام فعال کریں';
      case 'es':
        return 'Activar ubicación';
      case 'fr':
        return 'Activer la localisation';
      case 'de':
        return 'Standort aktivieren';
      case 'pt':
        return 'Ativar localização';
      case 'it':
        return 'Attiva posizione';
      case 'zh':
        return '启用位置';
      case 'ja':
        return '位置情報を有効にする';
      case 'ko':
        return '위치 활성화';
      case 'ar':
        return 'تمكين الموقع';
      default:
        return 'Enable Location';
    }
  }

  String get bloodGroupRequiredLabel {
    switch (locale.languageCode) {
      case 'hi':
        return 'रक्त समूह *';
      case 'te':
        return 'రక్త గ్రూపు *';
      case 'ta':
        return 'இரத்த வகை *';
      case 'kn':
        return 'ರಕ್ತದ ಗುಂಪು *';
      case 'ml':
        return 'രക്തഗ്രൂപ്പ് *';
      case 'bn':
        return 'রক্তের গ্রুপ *';
      case 'mr':
        return 'रक्तगट *';
      case 'gu':
        return 'બ્લડ ગ્રુપ *';
      case 'pa':
        return 'ਬਲੱਡ ਗਰੁੱਪ *';
      case 'ur':
        return 'بلڈ گروپ *';
      case 'es':
        return 'Grupo sanguíneo *';
      case 'fr':
        return 'Groupe sanguin *';
      case 'de':
        return 'Blutgruppe *';
      case 'pt':
        return 'Grupo sanguíneo *';
      case 'it':
        return 'Gruppo sanguigno *';
      case 'zh':
        return '血型 *';
      case 'ja':
        return '血液型 *';
      case 'ko':
        return '혈액형 *';
      case 'ar':
        return 'فصيلة الدم *';
      default:
        return 'Blood Group *';
    }
  }

  String get selectHint {
    switch (locale.languageCode) {
      case 'hi':
        return 'चुनें';
      case 'te':
        return 'ఎంచుకోండి';
      case 'ta':
        return 'தேர்ந்தெடுக்கவும்';
      case 'kn':
        return 'ಆಯ್ಕೆಮಾಡಿ';
      case 'ml':
        return 'തിരഞ്ഞെടുക്കുക';
      case 'bn':
        return 'নির্বাচন করুন';
      case 'mr':
        return 'निवडा';
      case 'gu':
        return 'પસંદ કરો';
      case 'pa':
        return 'ਚੁਣੋ';
      case 'ur':
        return 'منتخب کریں';
      case 'es':
        return 'Seleccionar';
      case 'fr':
        return 'Sélectionner';
      case 'de':
        return 'Auswählen';
      case 'pt':
        return 'Selecionar';
      case 'it':
        return 'Seleziona';
      case 'zh':
        return '选择';
      case 'ja':
        return '選択';
      case 'ko':
        return '선택';
      case 'ar':
        return 'حدد';
      default:
        return 'Select';
    }
  }

  String get bloodGroupRequired {
    switch (locale.languageCode) {
      case 'hi':
        return 'रक्त समूह आवश्यक है';
      case 'te':
        return 'రక్త గ్రూపు అవసరం';
      case 'ta':
        return 'இரத்த வகை தேவை';
      case 'kn':
        return 'ರಕ್ತದ ಗುಂಪು ಅಗತ್ಯವಿದೆ';
      case 'ml':
        return 'രക്തഗ്രൂപ്പ് ആവശ്യമാണ്';
      case 'bn':
        return 'রক্তের গ্রুপ প্রয়োজন';
      case 'mr':
        return 'रक्तगट आवश्यक आहे';
      case 'gu':
        return 'બ્લડ ગ્રુપ જરૂરી છે';
      case 'pa':
        return 'ਬਲੱਡ ਗਰੁੱਪ ਜ਼ਰੂਰੀ ਹੈ';
      case 'ur':
        return 'بلڈ گروپ درکار ہے';
      case 'es':
        return 'Se requiere el grupo sanguíneo';
      case 'fr':
        return 'Le groupe sanguin est requis';
      case 'de':
        return 'Blutgruppe ist erforderlich';
      case 'pt':
        return 'Grupo sanguíneo é obrigatório';
      case 'it':
        return 'Il gruppo sanguigno è obbligatorio';
      case 'zh':
        return '血型为必填项';
      case 'ja':
        return '血液型は必須です';
      case 'ko':
        return '혈액형은 필수 항목입니다';
      case 'ar':
        return 'فصيلة الدم مطلوبة';
      default:
        return 'Blood group is required';
    }
  }

  // ============================================================
  // SETTINGS & PROFILE GETTERS (BATCH 2 - PART 1)
  // ============================================================

  String get settingsTitle {
    switch (locale.languageCode) {
      case 'hi': return 'सेटिंग्स';
      case 'te': return 'సెట్టింగ్‌లు';
      case 'ta': return 'அமைப்புகள்';
      case 'kn': return 'ಸೇಟಿಂಗ್‌ಗಳು';
      case 'ml': return 'ക്രമീകരണങ്ങൾ';
      case 'bn': return 'সেটিংস';
      case 'mr': return 'सेटिंग्ज';
      case 'gu': return 'સેટિંગ્સ';
      case 'pa': return 'ਸੈਟਿੰਗਾਂ';
      case 'ur': return 'سیٹنگز';
      case 'es': return 'Ajustes';
      case 'fr': return 'Paramètres';
      case 'de': return 'Einstellungen';
      case 'pt': return 'Configurações';
      case 'it': return 'Impostazioni';
      case 'zh': return '设置';
      case 'ja': return '設定';
      case 'ko': return '설정';
      case 'ar': return 'الإعدادات';
      default: return 'Settings';
    }
  }

  String get accountSettingsSection {
    switch (locale.languageCode) {
      case 'hi': return 'खाता सेटिंग्स';
      case 'te': return 'ఖాతా సెట్టింగ్‌లు';
      case 'ta': return 'கணக்கு அமைப்புகள்';
      case 'kn': return 'ಖಾತೆ ಸಂಯೋಜನೆಗಳು';
      case 'ml': return 'അക്കൗണ്ട് ക്രമീകരണങ്ങൾ';
      case 'bn': return 'অ্যাকাউন্ট সেটিংস';
      case 'mr': return 'खाते सेटिंग्ज';
      case 'gu': return 'ખાતાની સેટિંગ્સ';
      case 'pa': return 'ਖਾਤਾ ਸੈਟਿੰਗਾਂ';
      case 'ur': return 'اکاؤنٹ سیٹنگز';
      case 'es': return 'Configuración de la cuenta';
      case 'fr': return 'Paramètres du compte';
      case 'de': return 'Konto-Einstellungen';
      case 'pt': return 'Configurações da conta';
      case 'it': return 'Impostazioni account';
      case 'zh': return '账户设置';
      case 'ja': return 'アカウント設定';
      case 'ko': return '계정 설정';
      case 'ar': return 'إعدادات الحساب';
      default: return 'Account Settings';
    }
  }

  String get myHealthSection {
    switch (locale.languageCode) {
      case 'hi': return 'मेरा स्वास्थ्य';
      case 'te': return 'నా ఆరోగ్యం';
      case 'ta': return 'என் சுகாதாரம்';
      case 'kn': return 'ನನ್ನ ಆರೋಗ್ಯ';
      case 'ml': return 'എന്റെ ആരോഗ്യം';
      case 'bn': return 'আমার স্বাস্থ্য';
      case 'mr': return 'माझे आरोग्य';
      case 'gu': return 'મારું સ્વાસ્થ્ય';
      case 'pa': return 'ਮੇਰੀ ਸਿਹਤ';
      case 'ur': return 'میری صحت';
      case 'es': return 'Mi salud';
      case 'fr': return 'Ma santé';
      case 'de': return 'Meine Gesundheit';
      case 'pt': return 'Minha saúde';
      case 'it': return 'La mia salute';
      case 'zh': return '我的健康';
      case 'ja': return '私の健康';
      case 'ko': return '내 건강';
      case 'ar': return 'صحتي';
      default: return 'My Health';
    }
  }

  String get appPreferencesSection {
    switch (locale.languageCode) {
      case 'hi': return 'ऐप प्राथमिकताएं';
      case 'te': return 'యాప్ ప్రాధాన్యతలు';
      case 'ta': return 'செயலி விருப்பங்கள்';
      case 'kn': return 'ಆ್ಯಪ್ ಆದ್ಯತೆಗಳು';
      case 'ml': return 'ആപ്പ് മുൻഗണനകൾ';
      case 'bn': return 'অ্যাপ পছন্দসমূহ';
      case 'mr': return 'अॅप प्राधान्ये';
      case 'gu': return 'એપ્લિકેશન પસંદગીઓ';
      case 'pa': return 'ਐਪ ਤਰਜੀਹਾਂ';
      case 'ur': return 'ایپ کی ترجیحات';
      case 'es': return 'Preferencias de la aplicación';
      case 'fr': return 'Préférences de l\'application';
      case 'de': return 'App-Einstellungen';
      case 'pt': return 'Preferências do aplicativo';
      case 'it': return 'Preferenze app';
      case 'zh': return '应用偏好';
      case 'ja': return 'アプリの好みの設定';
      case 'ko': return '앱 환경설정';
      case 'ar': return 'تفضيلات التطبيق';
      default: return 'App Preferences';
    }
  }

  String get privacyAndSecuritySection {
    switch (locale.languageCode) {
      case 'hi': return 'गोपनीयता और सुरक्षा';
      case 'te': return 'గోప్యత & భద్రత';
      case 'ta': return 'தனியுரிமை மற்றும் பாதுகாப்பு';
      case 'kn': return 'ಗೌಪ್ಯತೆ ಮತ್ತು ಭದ್ರತೆ';
      case 'ml': return 'സ്വകാര്യതയും സുരക്ഷയും';
      case 'bn': return 'গোপনীয়তা ও নিরাপত্তা';
      case 'mr': return 'गोपनीयता आणि सुरक्षा';
      case 'gu': return 'ગોપનીયતા અને સુરક્ષા';
      case 'pa': return 'ਗੋਪਨੀਯਤਾ ਅਤੇ ਸੁਰੱਖਿਆ';
      case 'ur': return 'رازداری اور سیکیورٹی';
      case 'es': return 'Privacidad y seguridad';
      case 'fr': return 'Confidentialité et sécurité';
      case 'de': return 'Datenschutz & Sicherheit';
      case 'pt': return 'Privacidade e segurança';
      case 'it': return 'Privacy e sicurezza';
      case 'zh': return '隐私与安全';
      case 'ja': return 'プライバシーとセキュリティ';
      case 'ko': return '개인정보 보호 및 보안';
      case 'ar': return 'الخصوصية والأمان';
      default: return 'Privacy & Security';
    }
  }

  String get supportSection {
    switch (locale.languageCode) {
      case 'hi': return 'सहायता';
      case 'te': return 'మద్దతు';
      case 'ta': return 'ஆதரவு';
      case 'kn': return 'ಬೆಂಬಲ';
      case 'ml': return 'പിന്തുണ';
      case 'bn': return 'সহায়তা';
      case 'mr': return 'सपोर्ट';
      case 'gu': return 'સહાય';
      case 'pa': return 'ਸਹਾਇਤਾ';
      case 'ur': return 'سپورٹ';
      case 'es': return 'Soporte';
      case 'fr': return 'Support';
      case 'de': return 'Unterstützung';
      case 'pt': return 'Suporte';
      case 'it': return 'Supporto';
      case 'zh': return '支持';
      case 'ja': return 'サポート';
      case 'ko': return '지원';
      case 'ar': return 'الدعم';
      default: return 'Support';
    }
  }

  String get editProfileTitle {
    switch (locale.languageCode) {
      case 'hi': return 'प्रोफ़ाइल संपादित करें';
      case 'te': return 'ప్రొఫైల్‌ను సవరించండి';
      case 'ta': return 'சுயவிவரத்தைத் திருத்து';
      case 'kn': return 'ಪ್ರೊಫೈಲ್ ತಿದ್ದಿ';
      case 'ml': return 'പ്രൊഫൈൽ എഡിറ്റ് ചെയ്യുക';
      case 'bn': return 'প্রোফাইল সম্পাদনা করুন';
      case 'mr': return 'प्रोफाइल संपादित करा';
      case 'gu': return 'પ્રોફાઇલ સંપાદિત કરો';
      case 'pa': return 'ਪ੍ਰੋਫਾਈਲ ਐਡਿਟ ਕਰੋ';
      case 'ur': return 'پروفائل میں ترمیم کریں';
      case 'es': return 'Editar perfil';
      case 'fr': return 'Modifier le profil';
      case 'de': return 'Profil bearbeiten';
      case 'pt': return 'Editar perfil';
      case 'it': return 'Modifica profilo';
      case 'zh': return '编辑个人资料';
      case 'ja': return 'プロフィール編集';
      case 'ko': return '프로필 편집';
      case 'ar': return 'تعديل الملف الشخصي';
      default: return 'Edit Profile';
    }
  }

  String get updatePersonalDetailsSubtitle {
    switch (locale.languageCode) {
      case 'hi': return 'अपने व्यक्तिगत विवरण अपडेट करें';
      case 'te': return 'మీ వ్యక్తిగత వివరాలను నవీకరించండి';
      case 'ta': return 'உங்கள் தனிப்பட்ட விவரங்களைப் புதுப்பிக்கவும்';
      case 'kn': return 'ನಿಮ್ಮ ವೈಯಕ್ತಿಕ ವಿವರಗಳನ್ನು ನವೀಕರಿಸಿ';
      case 'ml': return 'നിങ്ങളുടെ വ്യക്തിഗത വിവരങ്ങൾ അപ്ഡേറ്റ് ചെയ്യുക';
      case 'bn': return 'আপনার ব্যক্তিগত বিবরণ আপডেট করুন';
      case 'mr': return 'तुमचे वैयक्तिक तपशील अपडेट करा';
      case 'gu': return 'તમારી વ્યક્તિગત વિગતો અપડેટ કરો';
      case 'pa': return 'ਆਪਣੇ ਨਿੱਜੀ ਵੇਰਵੇ ਅੱਪਡੇਟ ਕਰੋ';
      case 'ur': return 'اپنی ذاتی تفصیلات کو اپ ڈیٹ کریں';
      case 'es': return 'Actualiza tus datos personales';
      case 'fr': return 'Mettez à jour vos informations personnelles';
      case 'de': return 'Aktualisieren Sie Ihre persönlichen Daten';
      case 'pt': return 'Atualize seus dados pessoais';
      case 'it': return 'Aggiorna i tuoi dati personali';
      case 'zh': return '更新您的个人信息';
      case 'ja': return '個人情報を更新する';
      case 'ko': return '개인 정보 업데이트';
      case 'ar': return 'تحديث تفاصيلك الشخصية';
      default: return 'Update your personal details';
    }
  }

  String get waterIntakeTitle {
    switch (locale.languageCode) {
      case 'hi': return 'जल सेवन';
      case 'te': return 'నీటి వినియోగం';
      case 'ta': return 'நீர் அருந்துதல்';
      case 'kn': return 'ನೀರಿನ ಪ್ರಮಾಣ';
      case 'ml': return 'വെള്ളം കുടിക്കുന്നത്';
      case 'bn': return 'জল গ্রহণ';
      case 'mr': return 'पाणी सेवन';
      case 'gu': return 'પાણીનું સેવન';
      case 'pa': return 'ਪਾਣੀ ਦਾ ਸੇਵਨ';
      case 'ur': return 'پانی کی مقدار';
      case 'es': return 'Consumo de agua';
      case 'fr': return 'Consommation d\'eau';
      case 'de': return 'Wasseraufnahme';
      case 'pt': return 'Consumo de água';
      case 'it': return 'Assunzione di acqua';
      case 'zh': return '饮水量';
      case 'ja': return '水分摂取量';
      case 'ko': return '수분 섭취';
      case 'ar': return 'تناول الماء';
      default: return 'Water Intake';
    }
  }

  String get trackDailyHydrationSubtitle {
    switch (locale.languageCode) {
      case 'hi': return 'अपने दैनिक जल स्तर को ट्रैक करें';
      case 'te': return 'మీ రోజువారీ నీటి తీసుకోవడం ట్రాక్ చేయండి';
      case 'ta': return 'உங்கள் தினசரி நீர் அருந்துதலைக் கண்காணிக்கவும்';
      case 'kn': return 'ನಿಮ್ಮ ದೈನಂದಿನ ನೀರಿನ ಸೇವನೆಯನ್ನು ಟ್ರ್ಯಾಕ್ ಮಾಡಿ';
      case 'ml': return 'ദിവസേനയുള്ള ജലാംശം ട്രാക്ക് ചെയ്യുക';
      case 'bn': return 'আপনার দৈনিক হাইড্রেশন ট্র্যাক করুন';
      case 'mr': return 'तुमचे दैनंदिन पाणी सेवन ट्रॅक करा';
      case 'gu': return 'તમારા દૈનિક હાઇડ્રેશનને ટ્રેક કરો';
      case 'pa': return 'ਆਪਣੇ ਰੋਜ਼ਾਨਾ ਪਾਣੀ ਦੇ ਸੇਵਨ ਨੂੰ ਟ੍ਰੈਕ ਕਰੋ';
      case 'ur': return 'اپنی روزانہ کی ہائیڈریشن کو ٹریک کریں';
      case 'es': return 'Rastrea tu hidratación diaria';
      case 'fr': return 'Suivez votre hydratation quotidienne';
      case 'de': return 'Verfolgen Sie Ihre tägliche Flüssigkeitsaufnahme';
      case 'pt': return 'Acompanhe sua hidratação diária';
      case 'it': return 'Monitora la tua idratazione giornaliera';
      case 'zh': return '追踪您的每日饮水量';
      case 'ja': return '毎日の水分補給を記録';
      case 'ko': return '일일 수분 섭취량 추적';
      case 'ar': return 'تتبع شرب الماء اليومي';
      default: return 'Track your daily hydration';
    }
  }

  String get healthHistoryTitle {
    switch (locale.languageCode) {
      case 'hi': return 'स्वास्थ्य इतिहास';
      case 'te': return 'ఆరోగ్య చరిత్ర';
      case 'ta': return 'சுகாதார வரலாறு';
      case 'kn': return 'ಆರೋಗ್ಯ ಇತಿಹಾಸ';
      case 'ml': return 'ആരോഗ്യ ചരിത്രം';
      case 'bn': return 'স্বাস্থ্য ইতিহাস';
      case 'mr': return 'आरोग्य इतिहास';
      case 'gu': return 'સ્વાસ્થ્ય ઇતિહાસ';
      case 'pa': return 'ਸਿਹਤ ਇਤਿਹਾਸ';
      case 'ur': return 'صحت کی ہسٹری';
      case 'es': return 'Historial de salud';
      case 'fr': return 'Historique de santé';
      case 'de': return 'Gesundheitsverlauf';
      case 'pt': return 'Histórico de saúde';
      case 'it': return 'Cronologia salute';
      case 'zh': return '健康记录';
      case 'ja': return '健康履歴';
      case 'ko': return '건강 기록';
      case 'ar': return 'السجل الصحي';
      default: return 'Health History';
    }
  }

  String get assessmentHistoryTitle {
    switch (locale.languageCode) {
      case 'hi': return 'मूल्यांकन इतिहास';
      case 'te': return 'అంచనా చరిత్ర';
      case 'ta': return 'மதிப்பீட்டு வரலாறு';
      case 'kn': return 'ಮೌಲ್ಯಮಾಪನ ಇತಿಹಾಸ';
      case 'ml': return 'അസസ്സ്മെന്റ് ചരിത്രം';
      case 'bn': return 'মূল্যায়ন ইতিহাস';
      case 'mr': return 'मूल्यमापन इतिहास';
      case 'gu': return 'મૂલ્યાંકન ઇતિહાસ';
      case 'pa': return 'ਮੁਲਾਂਕਣ ਇਤਿਹਾਸ';
      case 'ur': return 'تشخیص کی ہسٹری';
      case 'es': return 'Historial de evaluaciones';
      case 'fr': return 'Historique des évaluations';
      case 'de': return 'Bewertungsverlauf';
      case 'pt': return 'Histórico de avaliações';
      case 'it': return 'Cronologia valutazioni';
      case 'zh': return '评估历史';
      case 'ja': return '評価履歴';
      case 'ko': return '평가 기록';
      case 'ar': return 'سجل التقييمات';
      default: return 'Assessment History';
    }
  }

  String get moodHistoryTitle {
    switch (locale.languageCode) {
      case 'hi': return 'मनोदशा का इतिहास';
      case 'te': return 'మూడ్ చరిత్ర';
      case 'ta': return 'மனநிலை வரலாறு';
      case 'kn': return 'ಮನಸ್ಥಿತಿ ಇತಿಹಾಸ';
      case 'ml': return 'മൂഡ് ചരിത്രം';
      case 'bn': return 'মুড ইতিহাস';
      case 'mr': return 'मनाची स्थिती इतिहास';
      case 'gu': return 'મૂડ ઇતિહાસ';
      case 'pa': return 'ਮੂਡ ਇਤਿਹਾਸ';
      case 'ur': return 'موڈ کی ہسٹری';
      case 'es': return 'Historial de estado de ánimo';
      case 'fr': return 'Historique de l\'humeur';
      case 'de': return 'Stimmungsverlauf';
      case 'pt': return 'Histórico de humor';
      case 'it': return 'Cronologia dell\'umore';
      case 'zh': return '情绪记录';
      case 'ja': return '気分履歴';
      case 'ko': return '기분 기록';
      case 'ar': return 'سجل المزاج';
      default: return 'Mood History';
    }
  }

  String get symptomHistoryTitle {
    switch (locale.languageCode) {
      case 'hi': return 'लक्षण इतिहास';
      case 'te': return 'లక్షణాల చరిత్ర';
      case 'ta': return 'அறிகுறி வரலாறு';
      case 'kn': return 'లక్షణಗಳ ಇತಿಹಾಸ';
      case 'ml': return 'ലക്ഷണങ്ങളുടെ ചരിത്രം';
      case 'bn': return 'লক্ষণ ইতিহাস';
      case 'mr': return 'लक्षणे इतिहास';
      case 'gu': return 'લક્ષણ ઇતિહાસ';
      case 'pa': return 'ਲੱਛਣ ਇਤਿਹਾਸ';
      case 'ur': return 'علامات کی ہسٹری';
      case 'es': return 'Historial de síntomas';
      case 'fr': return 'Historique des symptômes';
      case 'de': return 'Symptomverlauf';
      case 'pt': return 'Histórico de sintomas';
      case 'it': return 'Cronologia sintomi';
      case 'zh': return '症状记录';
      case 'ja': return '症状履歴';
      case 'ko': return '증상 기록';
      case 'ar': return 'سجل الأعراض';
      default: return 'Symptom History';
    }
  }

  String get medicationHistoryTitle {
    switch (locale.languageCode) {
      case 'hi': return 'दवा इतिहास';
      case 'te': return 'మందుల చరిత్ర';
      case 'ta': return 'மருந்து வரலாறு';
      case 'kn': return 'ಔಷಧಿ ಇತಿಹಾಸ';
      case 'ml': return 'മരുന്ന് ചരിത്രം';
      case 'bn': return 'ঔষধ ইতিহাস';
      case 'mr': return 'औषध इतिहास';
      case 'gu': return 'દવા ઇતિહાસ';
      case 'pa': return 'ਦਵਾਈਆਂ ਦਾ ਇਤਿਹਾਸ';
      case 'ur': return 'ادویات کی ہسٹری';
      case 'es': return 'Historial de medicamentos';
      case 'fr': return 'Historique des médicaments';
      case 'de': return 'Medikamentenverlauf';
      case 'pt': return 'Histórico de medicamentos';
      case 'it': return 'Cronologia farmaci';
      case 'zh': return '用药记录';
      case 'ja': return '服薬履歴';
      case 'ko': return '투약 기록';
      case 'ar': return 'سجل الأدوية';
      default: return 'Medication History';
    }
  }

  String get wellbeingHistoryTitle {
    switch (locale.languageCode) {
      case 'hi': return 'वेलबीइंग इतिहास';
      case 'te': return 'క్షేమ సమాచార చరిత్ర';
      case 'ta': return 'நல்வாழ்வு வரலாறு';
      case 'kn': return 'ಕ್ಷೇಮ ಇತಿಹಾಸ';
      case 'ml': return 'ക്ഷേമ ചരിത്രം';
      case 'bn': return 'ওয়েলবিয়িং ইতিহাস';
      case 'mr': return 'वेलबीइंग इतिहास';
      case 'gu': return 'વેલબીઇંગ ઇતિહાસ';
      case 'pa': return 'ਭਲਾਈ ਇਤਿਹਾਸ';
      case 'ur': return 'بہبود کی ہسٹری';
      case 'es': return 'Historial de bienestar';
      case 'fr': return 'Historique de bien-être';
      case 'de': return 'Wohlbefindungsverlauf';
      case 'pt': return 'Histórico de bem-estar';
      case 'it': return 'Cronologia benessere';
      case 'zh': return '健康福祉记录';
      case 'ja': return 'ウェルビーイング履歴';
      case 'ko': return '웰빙 기록';
      case 'ar': return 'سجل العافية';
      default: return 'Wellbeing History';
    }
  }

  String get viewRecordedHealthActivitiesSubtitle {
    switch (locale.languageCode) {
      case 'hi': return 'दर्ज की गई स्वास्थ्य गतिविधियों को देखें';
      case 'te': return 'నమోదైన ఆరోగ్య కార్యకలాపాలను చూడండి';
      case 'ta': return 'பதிவுசெய்யப்பட்ட சுகாதார நடவடிக்கைகளைப் பார்க்கவும்';
      case 'kn': return 'ದಾಖಲಾದ ಆರೋಗ್ಯ ಚಟುವಟಿಕೆಗಳನ್ನು ವೀಕ್ಷಿಸಿ';
      case 'ml': return 'രേഖപ്പെടുത്തിയ ആരോഗ്യ പ്രവർത്തനങ്ങൾ കാണുക';
      case 'bn': return 'রেকর্ড করা স্বাস্থ্য সংক্রান্ত কার্যক্রম দেখুন';
      case 'mr': return 'नोंदवलेल्या आरोग्य हालचाली पहा';
      case 'gu': return 'રેકોર્ડ કરેલી સ્વાસ્થ્ય પ્રવૃત્તિઓ જુઓ';
      case 'pa': return 'ਰਿਕਾਰਡ ਕੀਤੀਆਂ ਸਿਹਤ ਗਤੀਵਿਧੀਆਂ ਦੇਖੋ';
      case 'ur': return 'ریکارڈ شدہ صحت کی سرگرمیاں دیکھیں';
      case 'es': return 'Ver actividades de salud registradas';
      case 'fr': return 'Consulter les activités de santé enregistrées';
      case 'de': return 'Aufgezeichnete Gesundheitsaktivitäten anzeigen';
      case 'pt': return 'Ver atividades de saúde registradas';
      case 'it': return 'Visualizza le attività di salute registrate';
      case 'zh': return '查看已记录的健康活动';
      case 'ja': return '記録された健康アクティビティを表示';
      case 'ko': return '기록된 건강 활동 보기';
      case 'ar': return 'عرض الأنشطة الصحية المسجلة';
      default: return 'View recorded health activities';
    }
  }

  String get notificationPreferencesTitle {
    switch (locale.languageCode) {
      case 'hi': return 'अधिसूचना प्राथमिकताएं';
      case 'te': return 'నోటిఫికేషన్ ప్రాధాన్యతలు';
      case 'ta': return 'அறிவிப்பு விருப்பங்கள்';
      case 'kn': return 'ಸೂಚನೆ ಆದ್ಯತೆಗಳು';
      case 'ml': return 'നോട്ടിഫിക്കേഷൻ മുൻഗണനകൾ';
      case 'bn': return 'বিজ্ঞপ্তি পছন্দসমূহ';
      case 'mr': return 'सूचना प्राधान्ये';
      case 'gu': return 'નોટિફિકેશન પસંદગીઓ';
      case 'pa': return 'ਨੋਟੀਫਿਕੇਸ਼ਨ ਤਰਜੀਹਾਂ';
      case 'ur': return 'نوٹیفکیشن کی ترجیحات';
      case 'es': return 'Preferencias de notificaciones';
      case 'fr': return 'Préférences de notification';
      case 'de': return 'Benachrichtigungseinstellungen';
      case 'pt': return 'Preferências de notificação';
      case 'it': return 'Preferenze notifiche';
      case 'zh': return '通知偏好设置';
      case 'ja': return '通知の設定';
      case 'ko': return '알림 환경설정';
      case 'ar': return 'تفضيلات الإشعارات';
      default: return 'Notification Preferences';
    }
  }

  String get manageAppAlertsSubtitle {
    switch (locale.languageCode) {
      case 'hi': return 'ऐप अलर्ट और रिमाइंडर प्रबंधित करें';
      case 'te': return 'యాప్ హెచ్చరికలు & రిమైండర్‌లను నిర్వర్తించండి';
      case 'ta': return 'செயலி விழிப்பூட்டல்கள் மற்றும் நினைவூட்டல்களை நிர்வகிக்கவும்';
      case 'kn': return 'ಆ್ಯಪ್ ಎಚ್ಚರಿಕೆಗಳು ಮತ್ತು ಜ್ಞಾಪನೆಗಳನ್ನು ನಿರ್ವಹಿಸಿ';
      case 'ml': return 'ആപ്പ് അലേർട്ടുകളും ഓർമ്മപ്പെടുത്തലുകളും കൈകാര്യം ചെയ്യുക';
      case 'bn': return 'অ্যাপ সতর্কবার্তা ও রিমাইন্ডার পরিচালনা করুন';
      case 'mr': return 'अ‍ॅप सूचना आणि स्मरणपत्रे व्यवस्थापित करा';
      case 'gu': return 'એપ્લિકેશન ચેતવણીઓ અને યાદ અપાવનારાઓનું સંચાલન કરો';
      case 'pa': return 'ਐਪ ਚੇਤਾਵਨੀਆਂ ਅਤੇ ਰੀਮਾਈਂਡਰ ਪ੍ਰਬੰਧਿਤ ਕਰੋ';
      case 'ur': return 'ایپ الرٹس اور یاد دہانیوں کا نظم کریں';
      case 'es': return 'Gestiona las alertas y recordatorios de la app';
      case 'fr': return 'Gérer les alertes et rappels de l\'application';
      case 'de': return 'App-Benachrichtigungen & Erinnerungen verwalten';
      case 'pt': return 'Gerenciar alertas e lembretes do aplicativo';
      case 'it': return 'Gestisci avvisi e promemoria dell\'app';
      case 'zh': return '管理应用提醒与通知';
      case 'ja': return 'アプリのアラートとリマインダーを管理';
      case 'ko': return '앱 알림 및 미리 알림 관리';
      case 'ar': return 'إدارة تنبيهات وتذكيرات التطبيق';
      default: return 'Manage app alerts and reminders';
    }
  }

  String get changeAppLanguageSubtitle {
    switch (locale.languageCode) {
      case 'hi': return 'आवेदन की भाषा बदलें';
      case 'te': return 'అనువర్తన భాషను మార్చండి';
      case 'ta': return 'செயலி மொழியை மாற்றவும்';
      case 'kn': return 'ಅಪ್ಲಿಕೇಶನ್ ಭಾಷೆಯನ್ನು ಬದಲಾಯಿಸಿ';
      case 'ml': return 'ആപ്ലിക്കേഷൻ ഭാഷ മാറ്റുക';
      case 'bn': return 'অ্যাপ্লিকেশনের ভাষা পরিবর্তন করুন';
      case 'mr': return 'अॅप्लिकेशनची भाषा बदला';
      case 'gu': return 'એપ્લિકેશન ભાષા બદલો';
      case 'pa': return 'ਐਪਲੀਕੇਸ਼ਨ ਦੀ ਭਾਸ਼ਾ ਬਦਲੋ';
      case 'ur': return 'ایپلی کیشن کی زبان تبدیل کریں';
      case 'es': return 'Cambiar el idioma de la aplicación';
      case 'fr': return 'Changer la langue de l\'application';
      case 'de': return 'App-Sprache ändern';
      case 'pt': return 'Alterar o idioma do aplicativo';
      case 'it': return 'Cambia la lingua dell\'applicazione';
      case 'zh': return '更改应用程序语言';
      case 'ja': return 'アプリの言語を変更';
      case 'ko': return '애플리케이션 언어 변경';
      case 'ar': return 'تغيير لغة التطبيق';
      default: return 'Change application language';
    }
  }

  String get privacyPolicyTitle {
    switch (locale.languageCode) {
      case 'hi': return 'गोपनीयता नीति';
      case 'te': return 'గోప్యతా విధానం';
      case 'ta': return 'தனியுரிமைக் கொள்கை';
      case 'kn': return 'ಗೌಪ್ಯತಾ ನೀತಿ';
      case 'ml': return 'സ്വകാര്യതാ നയം';
      case 'bn': return 'গোপনীয়তা নীতি';
      case 'mr': return 'गोपनीयता धोरण';
      case 'gu': return 'ગોપનીયતા નીતિ';
      case 'pa': return 'ਗੋਪਨੀਯਤਾ ਨੀਤੀ';
      case 'ur': return 'رازداری کی پالیسی';
      case 'es': return 'Política de privacidad';
      case 'fr': return 'Politique de confidentialité';
      case 'de': return 'Datenschutz-Bestimmungen';
      case 'pt': return 'Política de privacidade';
      case 'it': return 'Informativa sulla privacy';
      case 'zh': return '隐私政策';
      case 'ja': return 'プライバシーポリシー';
      case 'ko': return '개인정보 처리방침';
      case 'ar': return 'سياسة الخصوصية';
      default: return 'Privacy Policy';
    }
  }

  String get readDataPrivacySubtitle {
    switch (locale.languageCode) {
      case 'hi': return 'हमारी डेटा गोपनीयता प्रथाओं को पढ़ें';
      case 'te': return 'మా డేటా గోప్యతా పద్ధతులను చదవండి';
      case 'ta': return 'எங்கள் தரவு தனியுரிமை நடைமுறைகளைப் படிக்கவும்';
      case 'kn': return 'ನಮ್ಮ ಡೇಟಾ ಗೌಪ್ಯತೆ ಅಭ್ಯಾಸಗಳನ್ನು ಓದಿ';
      case 'ml': return 'ഞങ്ങളുടെ ഡാറ്റാ സ്വകാര്യതാ രീതികൾ വായിക്കുക';
      case 'bn': return 'আমাদের ডেটা গোপনীয়তা নিয়মাবলী পড়ুন';
      case 'mr': return 'आमचे डेटा गोपनीयता नियम वाचा';
      case 'gu': return 'અમારી ડેટા ગોપનીયતા નીતિઓ વાંચો';
      case 'pa': return 'ਸਾਡੇ ਡਾਟਾ ਗੋਪਨੀਯਤਾ ਨਿਯਮ ਪੜ੍ਹੋ';
      case 'ur': return 'ہماری ڈیٹا پرائیویسی کے طریقہ کار پڑھیں';
      case 'es': return 'Lee nuestras prácticas de privacidad de datos';
      case 'fr': return 'Lisez nos pratiques en matière de confidentialité des données';
      case 'de': return 'Lesen Sie unsere Datenschutzbestimmungen';
      case 'pt': return 'Leia nossas práticas de privacidade de dados';
      case 'it': return 'Leggi le nostre pratiche sulla privacy dei dati';
      case 'zh': return '阅读我们的数据隐私惯例';
      case 'ja': return '当社のデータプライバシーの取り組みを読む';
      case 'ko': return '데이터 개인정보 보호 관행 읽기';
      case 'ar': return 'اقرأ ممارسات الخصوصية الخاصة بنا';
      default: return 'Read our data privacy practices';
    }
  }

  String get termsOfServiceTitle {
    switch (locale.languageCode) {
      case 'hi': return 'सेवा की शर्तें';
      case 'te': return 'సేవా నిబంధనలు';
      case 'ta': return 'சேவை விதிமுறைகள்';
      case 'kn': return 'ಸೇವಾ ನಿಯಮಗಳು';
      case 'ml': return 'സേവന നിബന്ധനകൾ';
      case 'bn': return 'সেবার শর্তাবলী';
      case 'mr': return 'सेवा अटी';
      case 'gu': return 'સેવાની શરતો';
      case 'pa': return 'ਸੇਵਾ ਦੀਆਂ ਸ਼ਰਤਾਂ';
      case 'ur': return 'سروس کی شرائط';
      case 'es': return 'Términos de servicio';
      case 'fr': return 'Conditions d\'utilisation';
      case 'de': return 'Nutzungsbedingungen';
      case 'pt': return 'Termos de serviço';
      case 'it': return 'Termini di servizio';
      case 'zh': return '服务条款';
      case 'ja': return '利用規約';
      case 'ko': return '서비스 약관';
      case 'ar': return 'شروط الخدمة';
      default: return 'Terms of Service';
    }
  }

  String get viewTermsSubtitle {
    switch (locale.languageCode) {
      case 'hi': return 'आवेदन के नियम और शर्तें देखें';
      case 'te': return 'అనువర్తన నిబంధనలు మరియు షరతులను చూడండి';
      case 'ta': return 'செயலி விதிமுறைகள் மற்றும் நிபந்தனைகளைப் பார்க்கவும்';
      case 'kn': return 'ಅಪ್ಲಿಕೇಶನ್ ನಿಯಮಗಳು ಮತ್ತು ಷರತ್ತುಗಳನ್ನು ವೀಕ್ಷಿಸಿ';
      case 'ml': return 'ആപ്ലിക്കേഷൻ നിബന്ധനകളും വ്യവസ്ഥകളും കാണുക';
      case 'bn': return 'অ্যাপ্লিকেশনের শর্তাবলী দেখুন';
      case 'mr': return 'अ‍ॅप्लिकेशनच्या अटी आणि शर्ती पहा';
      case 'gu': return 'એપ્લિકેશન ની શરતો જુઓ';
      case 'pa': return 'ਐਪਲੀਕੇਸ਼ਨ ਦੀਆਂ ਸ਼ਰਤਾਂ ਦੇਖੋ';
      case 'ur': return 'ایپلی کیشن کی شرائط و ضوابط دیکھیں';
      case 'es': return 'Ver términos y condiciones de la aplicación';
      case 'fr': return 'Consulter les conditions d\'utilisation';
      case 'de': return 'Allgemeine Geschäftsbedingungen anzeigen';
      case 'pt': return 'Ver termos e condições do aplicativo';
      case 'it': return 'Visualizza i termini e le condizioni dell\'applicazione';
      case 'zh': return '查看应用程序条款和条件';
      case 'ja': return 'アプリの利用規約を表示';
      case 'ko': return '애플리케이션 약관 및 조건 보기';
      case 'ar': return 'عرض شروط وأحكام التطبيق';
      default: return 'View application terms and conditions';
    }
  }

  String get helpCenterTitle {
    switch (locale.languageCode) {
      case 'hi': return 'सहायता केंद्र';
      case 'te': return 'సహాయ కేంద్రం';
      case 'ta': return 'உதவி மையம்';
      case 'kn': return 'ಸಹಾಯ ಕೇಂದ್ರ';
      case 'ml': return 'സഹായ കേന്ദ്രം';
      case 'bn': return 'সহায়তা কেন্দ্র';
      case 'mr': return 'मदत केंद्र';
      case 'gu': return 'મદદ કેન્દ્ર';
      case 'pa': return 'ਮਦਦ ਕੇਂਦਰ';
      case 'ur': return 'ہیلپ سینٹر';
      case 'es': return 'Centro de ayuda';
      case 'fr': return 'Centre d\'aide';
      case 'de': return 'Hilfe-Center';
      case 'pt': return 'Central de ajuda';
      case 'it': return 'Centro assistenza';
      case 'zh': return '帮助中心';
      case 'ja': return 'ヘルプセンター';
      case 'ko': return '도움말 센터';
      case 'ar': return 'مركز المساعدة';
      default: return 'Help Center';
    }
  }

  String get findAnswersSubtitle {
    switch (locale.languageCode) {
      case 'hi': return 'सामान्य प्रश्नों के उत्तर खोजें';
      case 'te': return 'సాధారణ ప్రశ్నలకు సమాధానాలు కనుగొనండి';
      case 'ta': return 'பொதுவான கேள்விகளுக்கான பதில்களைக் கண்டறியவும்';
      case 'kn': return 'ಸಾಮಾನ್ಯ ಪ್ರಶ್ನೆಗಳಿಗೆ ಉತ್ತರಗಳನ್ನು ಹುಡುಕಿ';
      case 'ml': return 'സാധാരണ ചോദ്യങ്ങൾക്ക് ഉത്തരം കണ്ടെത്തുക';
      case 'bn': return 'সাধারণ প্রশ্নের উত্তর খুঁজুন';
      case 'mr': return 'सामान्य प्रश्नांची उत्तरे शोधा';
      case 'gu': return 'સામાન્ય પ્રશ્નોના જવાબો શોધો';
      case 'pa': return 'ਆਮ ਸਵਾਲਾਂ ਦੇ ਜਵਾਬ ਲੱਭੋ';
      case 'ur': return 'عام سوالات کے جوابات تلاش کریں';
      case 'es': return 'Encuentra respuestas a preguntas frecuentes';
      case 'fr': return 'Trouvez des réponses aux questions fréquentes';
      case 'de': return 'Antworten auf häufige Fragen finden';
      case 'pt': return 'Encontre respostas para perguntas frequentes';
      case 'it': return 'Trova risposte alle domande frequenti';
      case 'zh': return '寻找常见问题的解答';
      case 'ja': return 'よくある質問の回答を探す';
      case 'ko': return '자주 묻는 질문에 대한 답변 찾기';
      case 'ar': return 'العثور على إجابات للأسئلة الشائعة';
      default: return 'Find answers to common questions';
    }
  }

  String get contactUsTitle {
    switch (locale.languageCode) {
      case 'hi': return 'संपर्क करें';
      case 'te': return 'మమ్మల్ని సంప్రదించండి';
      case 'ta': return 'எங்களைத் தொடர்பு கொள்ளவும்';
      case 'kn': return 'ನಮ್ಮನ್ನು ಸಂಪರ್ಕಿಸಿ';
      case 'ml': return 'ഞങ്ങളെ ബന്ധപ്പെടുക';
      case 'bn': return 'যোগাযোগ করুন';
      case 'mr': return 'आमच्याशी संपर्क साधा';
      case 'gu': return 'અમારો સંપર્ક કરો';
      case 'pa': return 'ਸਾਡੇ ਨਾਲ ਸੰਪਰਕ ਕਰੋ';
      case 'ur': return 'ہم سے رابطہ کریں';
      case 'es': return 'Contacto';
      case 'fr': return 'Contactez-nous';
      case 'de': return 'Kontaktieren Sie uns';
      case 'pt': return 'Fale conosco';
      case 'it': return 'Contattaci';
      case 'zh': return '联系我们';
      case 'ja': return 'お問い合わせ';
      case 'ko': return '문의하기';
      case 'ar': return 'اتصل بنا';
      default: return 'Contact Us';
    }
  }

  String get reachOutSupportSubtitle {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion सहायता टीम से संपर्क करें';
      case 'te': return 'CareCompanion మద్దతు బృందాన్ని సంప్రదించండి';
      case 'ta': return 'CareCompanion ஆதரவு குழுவை அணுகவும்';
      case 'kn': return 'CareCompanion ಬೆಂಬಲ ತಂಡವನ್ನು ಸಂಪರ್ಕಿಸಿ';
      case 'ml': return 'CareCompanion പിന്തുണ ടീമുമായി ബന്ധപ്പെടുക';
      case 'bn': return 'CareCompanion সহায়তা টিমের সাথে যোগাযোগ করুন';
      case 'mr': return 'CareCompanion मदत टीमशी संपर्क साधा';
      case 'gu': return 'CareCompanion સપોર્ટ ટીમનો સંપર્ક કરો';
      case 'pa': return 'CareCompanion ਸਹਾਇਤਾ ਟੀਮ ਨਾਲ ਸੰਪਰਕ ਕਰੋ';
      case 'ur': return 'CareCompanion سپورٹ ٹیم سے رابطہ کریں';
      case 'es': return 'Ponte en contacto con el soporte de CareCompanion';
      case 'fr': return 'Contactez l\'équipe d\'assistance CareCompanion';
      case 'de': return 'Wenden Sie sich an das CareCompanion Support-Team';
      case 'pt': return 'Entre em contato com a equipe de suporte CareCompanion';
      case 'it': return 'Contatta il team di supporto di CareCompanion';
      case 'zh': return '联系 CareCompanion 支持团队';
      case 'ja': return 'CareCompanion サポートチームにお問い合わせ';
      case 'ko': return 'CareCompanion 지원 팀에 문의하기';
      case 'ar': return 'تواصل مع فريق دعم CareCompanion';
      default: return 'Reach out to the CareCompanion support team';
    }
  }

  String get logoutTitle {
    switch (locale.languageCode) {
      case 'hi': return 'लॉग आउट';
      case 'te': return 'లాగ్ అవుట్';
      case 'ta': return 'வெளியேறு';
      case 'kn': return 'ಲಾಗ್ ಔಟ್';
      case 'ml': return 'ലോഗ് ഔട്ട്';
      case 'bn': return 'লগ আউট';
      case 'mr': return 'लॉग आउट';
      case 'gu': return 'લોગ આઉટ';
      case 'pa': return 'ਲੌਗ ਆਊਟ';
      case 'ur': return 'لاگ آؤٹ';
      case 'es': return 'Cerrar sesión';
      case 'fr': return 'Déconnexion';
      case 'de': return 'Abmelden';
      case 'pt': return 'Sair';
      case 'it': return 'Disconnettersi';
      case 'zh': return '退出登录';
      case 'ja': return 'ログアウト';
      case 'ko': return '로그아웃';
      case 'ar': return 'تسجيل الخروج';
      default: return 'Logout';
    }
  }

  String get signOutAccountSubtitle {
    switch (locale.languageCode) {
      case 'hi': return 'अपने खाते से बाहर निकलें';
      case 'te': return 'మీ ఖాతా నుండి బయటకు సైన్ అవుట్ చేయండి';
      case 'ta': return 'உங்கள் கணக்கிலிருந்து வெளியேறவும்';
      case 'kn': return 'ನಿಮ್ಮ ಖಾತೆಯಿಂದ ಹೊರಬನ್ನಿ';
      case 'ml': return 'നിങ്ങളുടെ അക്കൗണ്ടിൽ നിന്ന് സൈൻ ഔട്ട് ചെയ്യുക';
      case 'bn': return 'আপনার অ্যাকাউন্ট থেকে সাইন আউট করুন';
      case 'mr': return 'तुमच्या खात्यातून साइन आउट करा';
      case 'gu': return 'તમારા ખાતામાંથી સાઇન આઉટ કરો';
      case 'pa': return 'ਆਪਣੇ ਖਾਤੇ ਤੋਂ ਸਾਈਨ ਆਊਟ ਕਰੋ';
      case 'ur': return 'اپنے اکاؤنٹ سے سائن آؤٹ کریں';
      case 'es': return 'Cierra la sesión de tu cuenta';
      case 'fr': return 'Se déconnecter de votre compte';
      case 'de': return 'Aus Ihrem Konto abmelden';
      case 'pt': return 'Sair da sua conta';
      case 'it': return 'Disconnettiti dal tuo account';
      case 'zh': return '退出您的账户';
      case 'ja': return 'アカウントからサインアウト';
      case 'ko': return '계정에서 로그아웃';
      case 'ar': return 'تسجيل الخروج من حسابك';
      default: return 'Sign out of your account';
    }
  }

  String get confirmLogoutTitle {
    switch (locale.languageCode) {
      case 'hi': return 'लॉगआउट की पुष्टि करें';
      case 'te': return 'లాగ్ అవుట్‌ను నిర్ధారించండి';
      case 'ta': return 'வெளியேறுவதை உறுதிப்படுத்தவும்';
      case 'kn': return 'ಲಾಗ್ ಔಟ್ ದೃಢೀಕರಿಸಿ';
      case 'ml': return 'ലോഗ് ഔട്ട് സ്ഥിരീകരിക്കുക';
      case 'bn': return 'লগআউট নিশ্চিত করুন';
      case 'mr': return 'लॉगआउटची पुष्टी करा';
      case 'gu': return 'લોગઆઉટની પુષ્ટિ કરો';
      case 'pa': return 'ਲੌਗਆਊਟ ਦੀ ਪੁਸ਼ਟੀ ਕਰੋ';
      case 'ur': return 'لاگ آؤٹ کی تصدیق کریں';
      case 'es': return 'Confirmar cierre de sesión';
      case 'fr': return 'Confirmer la déconnexion';
      case 'de': return 'Abmeldung bestätigen';
      case 'pt': return 'Confirmar saída';
      case 'it': return 'Conferma disconnessione';
      case 'zh': return '确认退出登录';
      case 'ja': return 'ログアウトの確認';
      case 'ko': return '로그아웃 확인';
      case 'ar': return 'تأكيد تسجيل الخروج';
      default: return 'Confirm Logout';
    }
  }

  String get confirmLogoutMessage {
    switch (locale.languageCode) {
      case 'hi': return 'क्या आप निश्चित रूप से लॉग आउट करना चाहते हैं?';
      case 'te': return 'మీరు ఖచ్చితంగా లాగ్ అవుట్ చేయాలనుకుంటున్నారా?';
      case 'ta': return 'நிச்சயமாக வெளியேற விரும்புகிறீர்களா?';
      case 'kn': return 'ನೀವು ಖಚಿತವಾಗಿ ಲಾಗ್ ಔಟ್ ಮಾಡಲು ಬಯಸುತ್ತೀರಾ?';
      case 'ml': return 'നിങ്ങൾക്ക് തീർച്ചയായും ലോഗ് ഔട്ട് ചെയ്യണോ?';
      case 'bn': return 'আপনি কি নিশ্চিত যে আপনি লগ আউট করতে চান?';
      case 'mr': return 'तुमची खात्री आहे की तुम्ही लॉग आउट करू इच्छिता?';
      case 'gu': return 'શું તમે ખરેખર લોગ આઉટ કરવા માંગો છો?';
      case 'pa': return 'ਕੀ ਤੁਸੀਂ ਯਕੀਨਨ ਲੌਗ ਆਊਟ ਕਰਨਾ ਚਾਹੁੰਦੇ ਹੋ?';
      case 'ur': return 'کیا آپ واقعی لاگ آؤٹ کرنا چاہتے ہیں؟';
      case 'es': return '¿Estás seguro de que quieres cerrar sesión?';
      case 'fr': return 'Êtes-vous sûr de vouloir vous déconnecter ?';
      case 'de': return 'Sind Sie sicher, dass Sie sich abmelden möchten?';
      case 'pt': return 'Tem certeza de que deseja sair?';
      case 'it': return 'Sei sicuro di volerti disconnettere?';
      case 'zh': return '您确定要退出登录吗？';
      case 'ja': return '本当にログアウトしますか？';
      case 'ko': return '정말 로그아웃하시겠습니까?';
      case 'ar': return 'هل أنت تأكد من أنك تريد تسجيل الخروج؟';
      default: return 'Are you sure you want to log out?';
    }
  }

  String get cancelButton {
    switch (locale.languageCode) {
      case 'hi': return 'रद्द करें';
      case 'te': return 'రద్దు చేయి';
      case 'ta': return 'ரத்துசெய்';
      case 'kn': return 'ರದ್ದುಮಾಡಿ';
      case 'ml': return 'റദ്ദാക്കുക';
      case 'bn': return 'বাতিল করুন';
      case 'mr': return 'रद्द करा';
      case 'gu': return 'રદ કરો';
      case 'pa': return 'ਰੱਦ ਕਰੋ';
      case 'ur': return 'منسوخ کریں';
      case 'es': return 'Cancelar';
      case 'fr': return 'Annuler';
      case 'de': return 'Abbrechen';
      case 'pt': return 'Cancelar';
      case 'it': return 'Annulla';
      case 'zh': return '取消';
      case 'ja': return 'キャンセル';
      case 'ko': return '취소';
      case 'ar': return 'إلغاء';
      default: return 'Cancel';
    }
  }

  String appVersionLabel(String version) {
    switch (locale.languageCode) {
      case 'hi': return 'संस्करण $version';
      case 'te': return 'వెర్షన్ $version';
      case 'ta': return 'பதிப்பு $version';
      case 'kn': return 'ಆವೃತ್ತಿ $version';
      case 'ml': return 'പതിപ്പ് $version';
      case 'bn': return 'সংস্করণ $version';
      case 'mr': return 'आवृत्ती $version';
      case 'gu': return 'આવૃત્તિ $version';
      case 'pa': return 'ਵਰਜ਼ਨ $version';
      case 'ur': return 'ورژن $version';
      case 'es': return 'Versión $version';
      case 'fr': return 'Version $version';
      case 'de': return 'Version $version';
      case 'pt': return 'Versão $version';
      case 'it': return 'Versione $version';
      case 'zh': return '版本 $version';
      case 'ja': return 'バージョン $version';
      case 'ko': return '버전 $version';
      case 'ar': return 'الإصدار $version';
      default: return 'Version $version';
    }
  }

  String get fullNameLabel {
    switch (locale.languageCode) {
      case 'hi': return 'पूरा नाम';
      case 'te': return 'పూర్తి పేరు';
      case 'ta': return 'முழு பெயர்';
      case 'kn': return 'ಪೂರ್ಣ ಹೆಸರು';
      case 'ml': return 'പൂർണ്ണ പേര്';
      case 'bn': return 'সম্পূর্ণ নাম';
      case 'mr': return 'पूर्ण नाव';
      case 'gu': return 'પૂરું નામ';
      case 'pa': return 'ਪੂਰਾ ਨਾਮ';
      case 'ur': return 'پورا نام';
      case 'es': return 'NOMBRE COMPLETO';
      case 'fr': return 'NOM COMPLET';
      case 'de': return 'VOLLSTÄNDIGER NAME';
      case 'pt': return 'NOME COMPLETO';
      case 'it': return 'NOME COMPLETO';
      case 'zh': return '姓名';
      case 'ja': return '氏名';
      case 'ko': return '성명';
      case 'ar': return 'الاسم الكامل';
      default: return 'FULL NAME';
    }
  }

  String get fullNameHint {
    switch (locale.languageCode) {
      case 'hi': return 'जैसे: रानी शर्मा';
      case 'te': return 'ఉదా. సీతారామ్';
      case 'ta': return 'எ.கா. அனிதா';
      case 'kn': return 'ಉದಾ. ಕಾವ್ಯಾ';
      case 'ml': return 'ഉദാ. ലക്ഷ്മി';
      case 'bn': return 'যেমন: সুপ্রিয়া';
      case 'mr': return 'उदा. स्नेहा';
      case 'gu': return 'દા.ત. પૂજા';
      case 'pa': return 'ਜਿਵੇਂ: ਸਿਮਰਨ';
      case 'ur': return 'مثلاً سارہ';
      case 'es': return 'ej. Jane Doe';
      case 'fr': return 'ex. Jane Doe';
      case 'de': return 'z. B. Jane Doe';
      case 'pt': return 'ex.: Maria Silva';
      case 'it': return 'es. Maria Rossi';
      case 'zh': return '例如：张伟';
      case 'ja': return '例：山田花子';
      case 'ko': return '예: 홍길동';
      case 'ar': return 'مثال: أمل أحمد';
      default: return 'e.g. Jane Doe';
    }
  }

  String get ageLabel {
    switch (locale.languageCode) {
      case 'hi': return 'आयु';
      case 'te': return 'వయస్సు';
      case 'ta': return 'வயது';
      case 'kn': return 'ವಯಸ್ಸು';
      case 'ml': return 'പ്രായം';
      case 'bn': return 'বয়স';
      case 'mr': return 'वय';
      case 'gu': return 'ઉંમર';
      case 'pa': return 'ਉਮਰ';
      case 'ur': return 'عمر';
      case 'es': return 'EDAD';
      case 'fr': return 'ÂGE';
      case 'de': return 'ALTER';
      case 'pt': return 'IDADE';
      case 'it': return 'ETÀ';
      case 'zh': return '年龄';
      case 'ja': return '年齢';
      case 'ko': return '나이';
      case 'ar': return 'العمر';
      default: return 'AGE';
    }
  }

  String get ageHint {
    switch (locale.languageCode) {
      case 'hi': return 'जैसे: 28';
      case 'te': return 'ఉదా. 28';
      case 'ta': return 'எ.கா. 28';
      case 'kn': return 'ಉದಾ. 28';
      case 'ml': return 'ഉദാ. 28';
      case 'bn': return 'যেমন: 28';
      case 'mr': return 'उदा. 28';
      case 'gu': return 'દા.ત. 28';
      case 'pa': return 'ਜਿਵੇਂ: 28';
      case 'ur': return 'مثلاً 28';
      case 'es': return 'ej. 28';
      case 'fr': return 'ex. 28';
      case 'de': return 'z. B. 28';
      case 'pt': return 'ex.: 28';
      case 'it': return 'es. 28';
      case 'zh': return '例如：28';
      case 'ja': return '例：28';
      case 'ko': return '예: 28';
      case 'ar': return 'مثال: 28';
      default: return 'e.g. 28';
    }
  }

  String get bloodGroupLabel {
    switch (locale.languageCode) {
      case 'hi': return 'रक्त समूह';
      case 'te': return 'రక్త గ్రూపు';
      case 'ta': return 'இரத்த வகை';
      case 'kn': return 'ರಕ್ತದ ಗುಂಪು';
      case 'ml': return 'രക്തഗ്രൂപ്പ്';
      case 'bn': return 'রক্তের গ্রুপ';
      case 'mr': return 'रक्तगट';
      case 'gu': return 'બ્લડ ગ્રુપ';
      case 'pa': return 'ਬਲੱਡ ਗਰੁੱਪ';
      case 'ur': return 'بلڈ گروپ';
      case 'es': return 'GRUPO SANGUÍNEO';
      case 'fr': return 'GROUPE SANGUIN';
      case 'de': return 'BLUTGRUPPE';
      case 'pt': return 'GRUPO SANGUÍNEO';
      case 'it': return 'GRUPPO SANGUIGNO';
      case 'zh': return '血型';
      case 'ja': return '血液型';
      case 'ko': return '혈액형';
      case 'ar': return 'فصيلة الدم';
      default: return 'BLOOD GROUP';
    }
  }

  String get selectBloodGroupHint {
    switch (locale.languageCode) {
      case 'hi': return 'रक्त समूह चुनें';
      case 'te': return 'రక్త గ్రూపును ఎంచుకోండి';
      case 'ta': return 'இரத்த வகையைத் தேர்ந்தெடுக்கவும்';
      case 'kn': return 'ರಕ್ತದ ಗುಂಪನ್ನು ಆಯ್ಕೆಮಾಡಿ';
      case 'ml': return 'രക്തഗ്രൂപ്പ് തിരഞ്ഞെടുക്കുക';
      case 'bn': return 'রক্তের গ্রুপ নির্বাচন করুন';
      case 'mr': return 'रक्तगट निवडा';
      case 'gu': return 'બ્લડ ગ્રુપ પસંદ કરો';
      case 'pa': return 'ਬਲੱਡ ਗਰੁੱਪ ਚੁਣੋ';
      case 'ur': return 'بلڈ گروپ منتخب کریں';
      case 'es': return 'Seleccionar grupo sanguíneo';
      case 'fr': return 'Sélectionner le groupe sanguin';
      case 'de': return 'Blutgruppe auswählen';
      case 'pt': return 'Selecionar grupo sanguíneo';
      case 'it': return 'Seleziona gruppo sanguigno';
      case 'zh': return '选择血型';
      case 'ja': return '血液型を選択';
      case 'ko': return '혈액형 선택';
      case 'ar': return 'اختر فصيلة الدم';
      default: return 'Select Blood Group';
    }
  }

  String get emailAddressLabel {
    switch (locale.languageCode) {
      case 'hi': return 'ईमेल पता';
      case 'te': return 'ఈమెయిల్ అడ్రస్';
      case 'ta': return 'மின்னஞ்சல் முகவரி';
      case 'kn': return 'ಇಮೇಲ್ ವಿಳಾಸ';
      case 'ml': return 'ഇമെയിൽ വിലാസം';
      case 'bn': return 'ইমেল ঠিকানা';
      case 'mr': return 'ईमेल पत्ता';
      case 'gu': return 'ઇમેઇલ સરનામું';
      case 'pa': return 'ਈਮੇਲ ਪਤਾ';
      case 'ur': return 'ای میل ایڈریس';
      case 'es': return 'CORREO ELECTRÓNICO';
      case 'fr': return 'ADRESSE E-MAIL';
      case 'de': return 'E-MAIL-ADRESSE';
      case 'pt': return 'ENDEREÇO DE E-MAIL';
      case 'it': return 'INDIRIZZO EMAIL';
      case 'zh': return '电子邮件地址';
      case 'ja': return 'メールアドレス';
      case 'ko': return '이메일 주소';
      case 'ar': return 'البريد الإلكتروني';
      default: return 'EMAIL ADDRESS';
    }
  }

  String get emailAddressHint {
    switch (locale.languageCode) {
      case 'hi': return 'जैसे: jane@example.com';
      case 'te': return 'ఉదా. jane@example.com';
      case 'ta': return 'எ.கா. jane@example.com';
      case 'kn': return 'ಉದಾ. jane@example.com';
      case 'ml': return 'ഉദാ. jane@example.com';
      case 'bn': return 'যেমন: jane@example.com';
      case 'mr': return 'उदा. jane@example.com';
      case 'gu': return 'દા.ત. jane@example.com';
      case 'pa': return 'ਜਿਵੇਂ: jane@example.com';
      case 'ur': return 'مثلاً jane@example.com';
      case 'es': return 'ej. jane@example.com';
      case 'fr': return 'ex. jane@example.com';
      case 'de': return 'z. B. jane@example.com';
      case 'pt': return 'ex.: jane@example.com';
      case 'it': return 'es. jane@example.com';
      case 'zh': return '例如：jane@example.com';
      case 'ja': return '例：jane@example.com';
      case 'ko': return '예: jane@example.com';
      case 'ar': return 'مثال: jane@example.com';
      default: return 'e.g. Jane Doe';
    }
  }

  String get saveChangesButton {
    switch (locale.languageCode) {
      case 'hi': return 'परिवर्तन सहेजें';
      case 'te': return 'మార్పులను సేవ్ చేయండి';
      case 'ta': return 'மாற்றங்களைச் சேமி';
      case 'kn': return 'ಬದಲಾವಣೆಗಳನ್ನು ಉಳಿಸಿ';
      case 'ml': return 'മാറ്റങ്ങൾ സംരക്ഷിക്കുക';
      case 'bn': return 'পরিবর্তন সংরক্ষণ করুন';
      case 'mr': return 'बदल जतन करा';
      case 'gu': return 'ફેરફારો સાચવો';
      case 'pa': return 'ਤਬਦੀਲੀਆਂ ਸੰਭਾਲੋ';
      case 'ur': return 'تبدیلیاں محفوظ کریں';
      case 'es': return 'Guardar cambios';
      case 'fr': return 'Enregistrer les modifications';
      case 'de': return 'Änderungen speichern';
      case 'pt': return 'Salvar alterações';
      case 'it': return 'Salva modifiche';
      case 'zh': return '保存更改';
      case 'ja': return '変更を保存';
      case 'ko': return '변경사항 저장';
      case 'ar': return 'حفظ التغييرات';
      default: return 'Save Changes';
    }
  }

  String get pleaseEnterValidAge {
    switch (locale.languageCode) {
      case 'hi': return 'कृपया एक वैध आयु दर्ज करें';
      case 'te': return 'దయచేసి చెల్లుబాటు అయ్యే వయస్సును నమోదు చేయండి';
      case 'ta': return 'சரியான வயதை உள்ளிடவும்';
      case 'kn': return 'ದಯವಿಟ್ಟು ಮಾನ್ಯವಾದ ವಯಸ್ಸನ್ನು ನಮೂದಿಸಿ';
      case 'ml': return 'ദയവായി സാധുവായ പ്രായം നൽകുക';
      case 'bn': return 'অনুগ্রহ করে একটি সঠিক বয়স লিখুন';
      case 'mr': return 'कृपया वैध वय प्रविष्ट करा';
      case 'gu': return 'કૃપા કરીને માન્ય ઉંમર દાખલ કરો';
      case 'pa': return 'ਕਿਰਪਾ ਕਰਕੇ ਇੱਕ ਵੈਧ ਉਮਰ ਦਰਜ ਕਰੋ';
      case 'ur': return 'براہ کرم ایک درست عمر درج کریں';
      case 'es': return 'Por favor ingrese una edad válida';
      case 'fr': return 'Veuillez saisir un âge valide';
      case 'de': return 'Bitte geben Sie ein gültiges Alter ein';
      case 'pt': return 'Por favor, insira uma idade válida';
      case 'it': return 'Inserisci un\'età valida';
      case 'zh': return '请输入有效的年龄';
      case 'ja': return '有効な年齢を入力してください';
      case 'ko': return '유효한 나이를 입력하세요';
      case 'ar': return 'يرجى إدخال عمر صحيح';
      default: return 'Please enter a valid age';
    }
  }

  String get pleaseEnterValidEmail {
    switch (locale.languageCode) {
      case 'hi': return 'कृपया एक वैध ईमेल पता दर्ज करें';
      case 'te': return 'దయచేసి చెల్లుబాటు అయ్యే ఈమెయిల్ విలాసాన్ని నమోదు చేయండి';
      case 'ta': return 'சரியான மின்னஞ்சல் முகவரியை உள்ளிடவும்';
      case 'kn': return 'ದಯವಿಟ್ಟು ಮಾನ್ಯವಾದ ಇಮೇಲ್ ವಿಳಾಸವನ್ನು ನಮೂದಿಸಿ';
      case 'ml': return 'ദയവായി സാധുവായ ഇമെയിൽ വിലാസം നൽകുക';
      case 'bn': return 'অনুগ্রহ করে একটি বৈধ ইমেল ঠিকানা দিন';
      case 'mr': return 'कृपया वैध ईमेल पत्ता प्रविष्ट करा';
      case 'gu': return 'કૃપા કરીને માન્ય ઇમેઇલ સરનામું દાખલ કરો';
      case 'pa': return 'ਕਿਰਪਾ ਕਰਕੇ ਇੱਕ ਵੈਧ ਈਮੇਲ ਪਤਾ ਦਰਜ ਕਰੋ';
      case 'ur': return 'براہ کرم ایک درست ای میل ایڈریس درج کریں';
      case 'es': return 'Por favor ingrese un correo electrónico válido';
      case 'fr': return 'Veuillez saisir une adresse e-mail valide';
      case 'de': return 'Bitte geben Sie eine gültige E-Mail-Adresse ein';
      case 'pt': return 'Por favor, insira um e-mail válido';
      case 'it': return 'Inserisci un indirizzo email valido';
      case 'zh': return '请输入有效的电子邮件地址';
      case 'ja': return '手効なメールアドレスを入力してください';
      case 'ko': return '유효한 이메일 주소를 입력하세요';
      case 'ar': return 'يرجى إدخال بريد إلكتروني صحيح';
      default: return 'Please enter a valid email address';
    }
  }

  String get profileUpdatedSuccess {
    switch (locale.languageCode) {
      case 'hi': return 'प्रोफ़ाइल सफलतापूर्वक अपडेट की गई।';
      case 'te': return 'ప్రొఫైల్ విజయవంతంగా నవీకరించబడింది.';
      case 'ta': return 'சுயவிவரம் வெற்றிகரமாக புதுப்பிக்கப்பட்டது.';
      case 'kn': return 'ಪ್ರೊಫೈಲ್ ಅನ್ನು ಯಶಸ್ವಿಯಾಗಿ ನವೀಕರಿಸಲಾಗಿದೆ.';
      case 'ml': return 'പ്രൊഫൈൽ വിജയം ആയി അപ്ഡേറ്റ് ചെയ്തു.';
      case 'bn': return 'প্রোফাইল সফলভাবে আপডেট করা হয়েছে।';
      case 'mr': return 'प्रोफाइल यशस्वीरित्या अद्यतनित केले.';
      case 'gu': return 'પ્રોફાઇલ સફળતાપૂર્વક અપડેટ થઈ.';
      case 'pa': return 'ਪ੍ਰੋਫਾਈਲ ਸਫਲਤਾਪੂਰਵਕ ਅੱਪਡੇਟ ਕੀਤੀ ਗਈ।';
      case 'ur': return 'پروفائل کامیابی کے ساتھ اپ ڈیٹ ہو گئی۔';
      case 'es': return 'Perfil actualizado con éxito.';
      case 'fr': return 'Profil mis à jour avec succès.';
      case 'de': return 'Profil erfolgreich aktualisiert.';
      case 'pt': return 'Perfil atualizado com sucesso.';
      case 'it': return 'Profilo aggiornato con successo.';
      case 'zh': return '个人资料更新成功。';
      case 'ja': return 'プロフィールが正常に更新されました。';
      case 'ko': return '프로필이 성공적으로 업데이트되었습니다.';
      case 'ar': return 'تم تحديث الملف الشخصي بنجاح.';
      default: return 'Profile updated successfully.';
    }
  }

  String failedToUpdateProfile(String error) {
    switch (locale.languageCode) {
      case 'hi': return 'प्रोफ़ाइल अपडेट करने में विफल: $error';
      case 'te': return 'ప్రొఫైల్ నవీకరించడం విఫలమైంది: $error';
      case 'ta': return 'சுயவிவரத்தைப் புதுப்பிக்க முடியவில்லை: $error';
      case 'kn': return 'ಪ್ರೊಫೈಲ್ ನವೀಕರಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
      case 'ml': return 'പ്രൊഫൈൽ അപ്ഡേറ്റ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
      case 'bn': return 'প্রোফাইল আপডেট করতে ব্যর্থ হয়েছে: $error';
      case 'mr': return 'प्रोफाइल अद्यतनित करण्यात अयशस्वी: $error';
      case 'gu': return 'પ્રોફાઇલ અપડેટ કરવામાં નિષ્ફળ: $error';
      case 'pa': return 'ਪ੍ਰੋਫਾਈਲ ਅੱਪਡੇਟ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
      case 'ur': return 'پروفائل اپ ڈیٹ کرنے میں ناکام: $error';
      case 'es': return 'Error al actualizar el perfil: $error';
      case 'fr': return 'Échec de la mise à jour du profil: $error';
      case 'de': return 'Fehler beim Aktualisieren des Profils: $error';
      case 'pt': return 'Falha ao atualizar perfil: $error';
      case 'it': return 'Impossibile aggiornare il profilo: $error';
      case 'zh': return '更新个人资料失败：$error';
      case 'ja': return 'プロフィールの更新に失敗しました: $error';
      case 'ko': return '프로필 업데이트 실패: $error';
      case 'ar': return 'فشل تحديث الملف الشخصي: $error';
      default: return 'Failed to update profile: $error';
    }
  }

  String get locationAccessDisabledTitle {
    switch (locale.languageCode) {
      case 'hi': return 'स्थान पहुँच अक्षम की गई';
      case 'te': return 'లొకేషన్ యాక్సెస్ నిలిపివేయబడింది';
      case 'ta': return 'இருப்பிட அணுகல் முடக்கப்பட்டது';
      case 'kn': return 'ಸ್ಥಳ ಪ್ರವೇಶವನ್ನು ನಿಷ್ಕ್ರಿಯಗೊಳಿಸಲಾಗಿದೆ';
      case 'ml': return 'ലൊക്കേഷൻ ആക്സസ് പ്രവർത്തനരഹിതമാക്കി';
      case 'bn': return 'লোকেশন অ্যাক্সেস নিষ্ক্রিয় করা হয়েছে';
      case 'mr': return 'स्थान प्रवेश अक्षम केला';
      case 'gu': return 'સ્થાન ઍક્સેસ અક્ષમ કરવામાં આવી છે';
      case 'pa': return 'ਲੋਕੇਸ਼ਨ ਪਹੁੰਚ ਅਯੋਗ ਕੀਤੀ ਗਈ';
      case 'ur': return 'لوکیشن تک رسائی غیر فعال کر دی گئی';
      case 'es': return 'Acceso a la ubicación desactivado';
      case 'fr': return 'Accès à la localisation désactivé';
      case 'de': return 'Standortzugriff deaktiviert';
      case 'pt': return 'Acesso à localização desativado';
      case 'it': return 'Accesso alla posizione disattivato';
      case 'zh': return '定位服务已禁用';
      case 'ja': return '位置情報アクセスが無効です';
      case 'ko': return '위치 접근 비활성화됨';
      case 'ar': return 'وصول الموقع معطل';
      default: return 'Location Access Disabled';
    }
  }

  String get tapCameraToAddPhotoHint {
    switch (locale.languageCode) {
      case 'hi': return 'प्रोफ़ाइल चित्र जोड़ने के लिए कैमरा आइकन पर टैप करें';
      case 'te': return 'ప్రొఫైల్ చిత్రాన్ని జోడించడానికి కెమెరా చిహ్నాన్ని నొక్కండి';
      case 'ta': return 'சுயவிவரப் படத்தைச் சேர்க்க கேமரா ஐகானைத் தட்டவும்';
      case 'kn': return 'ಪ್ರೊಫೈಲ್ ಚಿತ್ರವನ್ನು ಸೇರಿಸಲು ಕ್ಯಾಮೆರಾ ಐಕಾನ್ ಅನ್ನು ಟ್ಯಾಪ್ ಮಾಡಿ';
      case 'ml': return 'പ്രൊഫൈൽ ചിത്രം ചേർക്കാൻ ക്യാമറ ഐക്കണിൽ ടാപ്പുചെയ്യുക';
      case 'bn': return 'প্রোফাইল ছবি যোগ করতে ক্যামেরা আইকনে ট্যাপ করুন';
      case 'mr': return 'प्रोफाइल फोटो जोडण्यासाठी कॅमेरा चिन्हावर टॅप करा';
      case 'gu': return 'પ્રોફાઇલ ચિત્ર ઉમેરવા માટે કેમેરા આઇકોન પર ટેપ કરો';
      case 'pa': return 'ਪ੍ਰੋਫਾਈਲ ਤਸਵੀਰ ਜੋੜਨ ਲਈ ਕੈਮਰਾ ਆਈਕਨ \'ਤੇ ਟੈਪ ਕਰੋ';
      case 'ur': return 'پروفائل تصویر شامل کرنے کے لیے کیمرہ آئیکن پر ٹیپ کریں';
      case 'es': return 'Toca el icono de la cámara para añadir una foto de perfil';
      case 'fr': return 'Appuyez sur l\'icône de l\'appareil photo pour ajouter une photo de profil';
      case 'de': return 'Tippen Sie auf das Kamerasymbol, um ein Profilbild hinzuzufügen';
      case 'pt': return 'Toque no ícone da câmera para adicionar uma foto de perfil';
      case 'it': return 'Tocca l\'icona della fotocamera per aggiungere una foto del profilo';
      case 'zh': return '点击相机图标添加个人资料照片';
      case 'ja': return 'カメラアイコンをタップしてプロフィール写真を追加';
      case 'ko': return '프로필 사진을 추가하려면 카메라 아이콘을 탭하세요';
      case 'ar': return 'انقر على أيقونة الكاميرا لإضافة صورة ملف شخصي';
      default: return 'Tap the camera icon to add a profile picture';
    }
  }

  String get yourProfileSection {
    switch (locale.languageCode) {
      case 'hi': return 'आपकी प्रोफ़ाइल';
      case 'te': return 'మీ ప్రొఫైల్';
      case 'ta': return 'உங்கள் சுயவிவரம்';
      case 'kn': return 'ನಿಮ್ಮ ಪ್ರೊಫೈಲ್';
      case 'ml': return 'നിങ്ങളുടെ പ്രൊഫൈൽ';
      case 'bn': return 'আপনার প্রোফাইল';
      case 'mr': return 'तुमचे प्रोफाईल';
      case 'gu': return 'તમારી પ્રોફાઇલ';
      case 'pa': return 'ਤੁਹਾਡੀ ਪ੍ਰੋਫਾਈਲ';
      case 'ur': return 'آپ کی پروفائل';
      case 'es': return 'Tu perfil';
      case 'fr': return 'Votre profil';
      case 'de': return 'Ihr Profil';
      case 'pt': return 'Seu perfil';
      case 'it': return 'Il tuo profilo';
      case 'zh': return '您的个人资料';
      case 'ja': return 'あなたのプロフィール';
      case 'ko': return '귀하의 프로필';
      case 'ar': return 'ملفك الشخصي';
      default: return 'Your Profile';
    }
  }

  String get fullNameRequiredError {
    switch (locale.languageCode) {
      case 'hi': return 'पूरा नाम आवश्यक है';
      case 'te': return 'పూర్తి పేరు అవసరం';
      case 'ta': return 'முழு பெயர் தேவை';
      case 'kn': return 'ಪೂರ್ಣ ಹೆಸರು ಅಗತ್ಯವಿದೆ';
      case 'ml': return 'പൂർണ്ണ പേര് ആവശ്യമാണ്';
      case 'bn': return 'সম্পূর্ণ নাম আবশ্যক';
      case 'mr': return 'पूर्ण नाव आवश्यक आहे';
      case 'gu': return 'પૂરું નામ જરૂરી છે';
      case 'pa': return 'ਪੂਰਾ ਨਾਮ ਲਾਜ਼ਮੀ ਹੈ';
      case 'ur': return 'مکمل نام درکار ہے';
      case 'es': return 'El nombre completo es obligatorio';
      case 'fr': return 'Le nom complet est requis';
      case 'de': return 'Vollständiger Name ist erforderlich';
      case 'pt': return 'O nome completo é obrigatório';
      case 'it': return 'Il nome completo è obbligatorio';
      case 'zh': return '需要输入全名';
      case 'ja': return 'フルネームは必須です';
      case 'ko': return '성명을 입력해야 합니다';
      case 'ar': return 'الاسم الكامل مطلوب';
      default: return 'Full name is required';
    }
  }

  String get nameTooShortError {
    switch (locale.languageCode) {
      case 'hi': return 'नाम कम से कम 2 अक्षरों का होना चाहिए';
      case 'te': return 'పేరు కనీసం 2 అక్షరాలు ఉండాలి';
      case 'ta': return 'பெயர் குறைந்தது 2 எழுத்துக்கள் இருக்க வேண்டும்';
      case 'kn': return 'ಹೆಸರು ಕನಿಷ್ಠ 2 ಅಕ್ಷರಗಳಿರಬೇಕು';
      case 'ml': return 'പേരിന് കുറഞ്ഞത് 2 അക്ഷരങ്ങളെങ്കിലും ഉണ്ടായിരിക്കണം';
      case 'bn': return 'নাম অন্তত ২ অক্ষরের হতে হবে';
      case 'mr': return 'नाव किमान २ अक्षरांचे असावे';
      case 'gu': return 'નામ ઓછામાં ઓછા 2 અક્ષરોનું હોવું જોઈએ';
      case 'pa': return 'ਨਾਮ ਘੱਟੋ-ਘੱਟ 2 ਅੱਖਰਾਂ ਦਾ ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ';
      case 'ur': return 'نام کم از کم 2 حروف پر مشتمل ہونا چاہیے';
      case 'es': return 'El nombre debe tener al menos 2 caracteres';
      case 'fr': return 'Le nom doit comporter au moins 2 caractères';
      case 'de': return 'Der Name muss mindestens 2 Zeichen lang sein';
      case 'pt': return 'O nome deve ter pelo menos 2 caracteres';
      case 'it': return 'Il nome deve contenere almeno 2 caratteri';
      case 'zh': return '姓名必须至少包含 2 个字符';
      case 'ja': return '名前は2文字以上にする必要があります';
      case 'ko': return '이름은 2자 이상이어야 합니다';
      case 'ar': return 'يجب أن يتكون الاسم من حرفين على الأقل';
      default: return 'Name must be at least 2 characters';
    }
  }

  String get ageRequiredError {
    switch (locale.languageCode) {
      case 'hi': return 'आयु आवश्यक है';
      case 'te': return 'వయస్సు అవసరం';
      case 'ta': return 'வயது தேவை';
      case 'kn': return 'ವಯಸ್ಸು ಅಗತ್ಯವಿದೆ';
      case 'ml': return 'പ്രായം ആവശ്യമാണ്';
      case 'bn': return 'বয়স আবশ্যক';
      case 'mr': return 'वय आवश्यक आहे';
      case 'gu': return 'ઉંમર જરૂરી છે';
      case 'pa': return 'ਉਮਰ ਲਾਜ਼ਮੀ ਹੈ';
      case 'ur': return 'عمر درکار ہے';
      case 'es': return 'La edad es obligatoria';
      case 'fr': return 'L\'âge est requis';
      case 'de': return 'Alter ist erforderlich';
      case 'pt': return 'A idade é obrigatória';
      case 'it': return 'L\'età è obbligatoria';
      case 'zh': return '需要输入年龄';
      case 'ja': return '年齢は必須です';
      case 'ko': return '나이를 입력해야 합니다';
      case 'ar': return 'العمر مطلوب';
      default: return 'Age is required';
    }
  }

  String get bloodGroupRequiredError {
    switch (locale.languageCode) {
      case 'hi': return 'रक्त समूह आवश्यक है';
      case 'te': return 'రక్త గ్రూపు అవసరం';
      case 'ta': return 'இரத்த வகை தேவை';
      case 'kn': return 'ರಕ್ತದ ಗುಂಪು ಅಗತ್ಯವಿದೆ';
      case 'ml': return 'രക്തഗ്രൂപ്പ് ആവശ്യമാണ്';
      case 'bn': return 'রক্তের গ্রুপ আবশ্যক';
      case 'mr': return 'रक्तगट आवश्यक आहे';
      case 'gu': return 'બ્લડ ગ્રુપ જરૂરી છે';
      case 'pa': return 'ਬਲੱਡ ਗਰੁੱਪ ਲਾਜ਼ਮੀ ਹੈ';
      case 'ur': return 'بلڈ گروپ درکار ہے';
      case 'es': return 'El grupo sanguíneo es obligatorio';
      case 'fr': return 'Le groupe sanguin est requis';
      case 'de': return 'Blutgruppe ist erforderlich';
      case 'pt': return 'O grupo sanguíneo é obrigatório';
      case 'it': return 'Il gruppo sanguigno è obbligatorio';
      case 'zh': return '需要选择血型';
      case 'ja': return '血液型は必須です';
      case 'ko': return '혈액형을 선택해야 합니다';
      case 'ar': return 'فصيلة الدم مطلوبة';
      default: return 'Blood group is required';
    }
  }

  String get profileSecuredNotice {
    switch (locale.languageCode) {
      case 'hi': return 'आपकी प्रोफ़ाइल जानकारी सुरक्षित रूप से संग्रहीत की जाती है और आपके CareCompanion अनुभव को वैयक्तिकृत करने के लिए उपयोग की जाती है।';
      case 'te': return 'మీ ప్రొఫైల్ సమాచారం సురక్షితంగా నిల్వ చేయబడుతుంది మరియు మీ CareCompanion అనుభవాన్ని వ్యక్తిగతీకరించడానికి ఉపయోగించబడుతుంది.';
      case 'ta': return 'உங்கள் சுயவிவரத் தகவல் பாதுகாப்பாக சேமிக்கப்பட்டு உங்கள் CareCompanion அனுபவத்தைத் தனிப்பயனாக்கப் பயன்படுத்தப்படுகிறது.';
      case 'kn': return 'ನಿಮ್ಮ ಪ್ರೊಫೈಲ್ ಮಾಹಿತಿಯನ್ನು ಸುರಕ್ಷಿತವಾಗಿ ಸಂಗ್ರಹಿಸಲಾಗುತ್ತದೆ ಮತ್ತು ನಿಮ್ಮ CareCompanion ಅನುಭವವನ್ನು ವೈಯಕ್ತೀಕರಿಸಲು ಬಳಸಲಾಗುತ್ತದೆ.';
      case 'ml': return 'നിങ്ങളുടെ പ്രൊഫൈൽ വിവരങ്ങൾ സുരക്ഷിതമായി സൂക്ഷിക്കുകയും നിങ്ങളുടെ CareCompanion അനുഭവം വ്യക്തിഗതമാക്കാൻ ഉപയോഗിക്കുകയും ചെയ്യുന്നു.';
      case 'bn': return 'আপনার প্রোফাইল তথ্য সুরক্ষিতভাবে সংরক্ষিত হয় এবং আপনার CareCompanion অভিজ্ঞতা কাস্টমাইজ করতে ব্যবহৃত হয়।';
      case 'mr': return 'तुमची प्रोफाइल माहिती सुरक्षितपणे साठवली जाते आणि तुमचा CareCompanion अनुभव वैयक्तिकृत करण्यासाठी वापरली जाते.';
      case 'gu': return 'તમારી પ્રોફાઇલ માહિતી સુરક્ષિત રીતે સંગ્રહિત થાય છે અને તમારા CareCompanion અનુભવને વ્યક્તિગત કરવા માટે ઉપયોગમાં લેવાય છે.';
      case 'pa': return 'ਤੁਹਾਡੀ ਪ੍ਰੋਫਾਈਲ ਜਾਣਕਾਰੀ ਸੁਰੱਖਿਅਤ ਢੰਗ ਨਾਲ ਸਟੋਰ ਕੀਤੀ ਜਾਂਦੀ ਹੈ ਅਤੇ ਤੁਹਾਡੇ CareCompanion ਤਜ਼ਰਬੇ ਨੂੰ ਨਿੱਜੀ ਬਣਾਉਣ ਲਈ ਵਰਤੀ ਜਾਂਦੀ ਹੈ।';
      case 'ur': return 'آپ کی پروفائل کی معلومات کو محفوظ طریقے سے ذخیرہ کیا جاتا ہے اور آپ کے CareCompanion تجربے کو ذاتی بنانے کے لیے استعمال کیا جاتا ہے۔';
      case 'es': return 'La información de tu perfil se almacena de forma segura y se utiliza para personalizar tu experiencia en CareCompanion.';
      case 'fr': return 'Les informations de votre profil sont stockées en toute sécurité et utilisées pour personnaliser votre expérience CareCompanion.';
      case 'de': return 'Ihre Profilinformationen werden sicher gespeichert und verwendet, um Ihr CareCompanion-Erlebnis zu personalisieren.';
      case 'pt': return 'As informações do seu perfil são armazenadas com segurança e usadas para personalizar sua experiência no CareCompanion.';
      case 'it': return 'Le informazioni del tuo profilo sono memorizzate in modo sicuro e utilizzate per personalizzare la tua esperienza con CareCompanion.';
      case 'zh': return '您的个人资料信息经过安全存储，用于为您提供个性化的 CareCompanion 体验。';
      case 'ja': return 'プロフィール情報は安全に保存され、CareCompanion 体験のパーソナライズに使用されます。';
      case 'ko': return '귀하의 프로필 정보는 안전하게 저장되며 CareCompanion 경험을 맞춤 설정하는 데 사용됩니다.';
      case 'ar': return 'يتم تخزين معلومات ملفك الشخصي بأمان وتُستخدم لتخصيص تجربتك في CareCompanion.';
      default: return 'Your profile information is stored securely and is used to personalize your CareCompanion experience.';
    }
  }

  String get locationEnabledTitle {
    switch (locale.languageCode) {
      case 'hi': return 'स्थान सक्षम है';
      case 'te': return 'లొకేషన్ ప్రారంభించబడింది';
      case 'ta': return 'இருப்பிடம் இயக்கப்பட்டது';
      case 'kn': return 'ಸ್ಥಳವನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಲಾಗಿದೆ';
      case 'ml': return 'ലൊക്കേഷൻ സജ്ജമാക്കി';
      case 'bn': return 'লোকেশন সক্রিয় করা হয়েছে';
      case 'mr': return 'स्थान सक्षम केले';
      case 'gu': return 'સ્થાન સક્ષમ કરેલ છે';
      case 'pa': return 'ਲੋਕੇਸ਼ਨ ਚਾਲੂ ਹੈ';
      case 'ur': return 'لوکیشن فعال ہے';
      case 'es': return 'Ubicación activada';
      case 'fr': return 'Localisation activée';
      case 'de': return 'Standort aktiviert';
      case 'pt': return 'Localização ativada';
      case 'it': return 'Posizione abilitata';
      case 'zh': return '已启用定位';
      case 'ja': return '位置情報が有効です';
      case 'ko': return '위치 활성화됨';
      case 'ar': return 'تم تمكين الموقع';
      default: return 'Location Enabled';
    }
  }

  String get enableLocationTitle {
    switch (locale.languageCode) {
      case 'hi': return 'स्थान सक्षम करें';
      case 'te': return 'లొకేషన్‌ను ప్రారంభించండి';
      case 'ta': return 'இருப்பிடத்தை இயக்கவும்';
      case 'kn': return 'ಸ್ಥಳವನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';
      case 'ml': return 'ലൊക്കേഷൻ സജ്ജമാക്കുക';
      case 'bn': return 'লোকেশন সক্রিয় করুন';
      case 'mr': return 'स्थान सक्षम करा';
      case 'gu': return 'સ્થાન સક્ષમ કરો';
      case 'pa': return 'ਲੋਕੇਸ਼ਨ ਚਾਲੂ ਕਰੋ';
      case 'ur': return 'لوکیشن فعال کریں';
      case 'es': return 'Activar ubicación';
      case 'fr': return 'Activer la localisation';
      case 'de': return 'Standort aktivieren';
      case 'pt': return 'Ativar localização';
      case 'it': return 'Abilita posizione';
      case 'zh': return '启用定位';
      case 'ja': return '位置情報を有効にする';
      case 'ko': return '위치 활성화';
      case 'ar': return 'تمكين الموقع';
      default: return 'Enable Location';
    }
  }

  String get locationEnabledDesc {
    switch (locale.languageCode) {
      case 'hi': return 'इस डिवाइस पर स्थान पहुंच सक्षम है।';
      case 'te': return 'ఈ పరికరంలో లొకేషన్ యాక్సెస్ ప్రారంభించబడింది.';
      case 'ta': return 'இந்தச் சாதனத்தில் இருப்பிட அணுகல் இயக்கப்பட்டுள்ளது.';
      case 'kn': return 'ಈ ಸಾಧನದಲ್ಲಿ ಸ್ಥಳ ಪ್ರವೇಶವನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಲಾಗಿದೆ.';
      case 'ml': return 'ഈ ഉപകരണത്തിൽ ലൊക്കേഷൻ ആക്സസ് സജ്ജമാക്കിയിരിക്കുന്നു.';
      case 'bn': return 'এই ডিভাইসে অবস্থান অ্যাক্সেস সক্ষম আছে।';
      case 'mr': return 'या डिव्हाइसवर स्थान प्रवेश सक्षम आहे.';
      case 'gu': return 'આ ઉપકરણ પર સ્થાન ઍક્સેસ સક્ષમ છે.';
      case 'pa': return 'ਇਸ ਡਿਵਾਈਸ \'ਤੇ ਲੋਕੇਸ਼ਨ ਪਹੁੰਚ ਚਾਲੂ ਹੈ।';
      case 'ur': return 'اس ڈیوائس پر لوکیشن تک رسائی فعال ہے۔';
      case 'es': return 'El acceso a la ubicación está activado en este dispositivo.';
      case 'fr': return 'L\'accès à la localisation est activé sur cet appareil.';
      case 'de': return 'Standortzugriff ist auf diesem Gerät aktiviert.';
      case 'pt': return 'O acesso à localização está ativado neste dispositivo.';
      case 'it': return 'L\'accesso alla posizione è abilitato su questo dispositivo.';
      case 'zh': return '此设备上的位置权限已启用。';
      case 'ja': return 'このデバイスで位置情報アクセスが有効です。';
      case 'ko': return '이 기기에서 위치 접근이 활성화되어 있습니다.';
      case 'ar': return 'وصول الموقع مُمكّن على هذا الجهاز.';
      default: return 'Location access is enabled on this device.';
    }
  }

  String get allowLocationDesc {
    switch (locale.languageCode) {
      case 'hi': return 'जब आपको स्थान-आधारित सुविधाओं की आवश्यकता हो तो स्थान पहुँच की अनुमति दें।';
      case 'te': return 'మీకు లొకేషన్-ఆధారిత ఫీచర్లు అవసరమైనప్పుడు లొకేషన్ యాక్సెస్‌ను అనుమతించండి.';
      case 'ta': return 'இருப்பிடம் சார்ந்த அம்சங்கள் தேவைப்படும்போது இருப்பிட அணுகலை அனுமதிக்கவும்.';
      case 'kn': return 'ಸ್ಥಳ ಆಧಾರಿತ ವೈಶಿಷ್ಟ್ಯಗಳು ಅಗತ್ಯವಿದ್ದಾಗ ಸ್ಥಳ ಪ್ರವೇಶವನ್ನು ಅನುಮತಿಸಿ.';
      case 'ml': return 'ലൊക്കേഷൻ അധിഷ്ഠിത ഫീച്ചറുകൾ ആവശ്യമായി വരുമ്പോൾ ലൊക്കേഷൻ ആക്സസ് അനുവദിക്കുക.';
      case 'bn': return 'লোকেশন-ভিত্তিক বৈশিষ্ট্যের প্রয়োজন হলে অবস্থান অ্যাক্সেসের অনুমতি দিন।';
      case 'mr': return 'जेव्हा तुम्हाला स्थानावर आधारित वैशिष्‍ट्यांची गरज असेल तेव्हा स्थान प्रवेशास अनुमती द्या.';
      case 'gu': return 'જ્યારે તમને સ્થાન-આધારિત સુવિધાઓની જરૂર હોય ત્યારે સ્થાન ઍક્સેસની મંજૂરી આપો.';
      case 'pa': return 'ਜਦੋਂ ਤੁਹਾਨੂੰ ਲੋਕੇਸ਼ਨ-ਅਧਾਰਿਤ ਵਿਸ਼ੇਸ਼ਤਾਵਾਂ ਦੀ ਲੋੜ ਹੋਵੇ ਤਾਂ ਲੋਕੇਸ਼ਨ ਪਹੁੰਚ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ।';
      case 'ur': return 'جب آپ کو لوکیشن پر مبنی خصوصیات کی ضرورت ہو تو لوکیشن تک رسائی کی اجازت دیں۔';
      case 'es': return 'Permite el acceso a la ubicación cuando necesites funciones basadas en la ubicación.';
      case 'fr': return 'Autorisez l\'accès à la localisation lorsque vous avez besoin de fonctionnalités basées sur la localisation.';
      case 'de': return 'Erlauben Sie den Standortzugriff, wenn Sie standortbasierte Funktionen benötigen.';
      case 'pt': return 'Permita o acesso à localização quando precisar de recursos baseados em localização.';
      case 'it': return 'Consenti l\'accesso alla posizione quando hai bisogno di funzionalità basate sulla posizione.';
      case 'zh': return '当您需要基于位置的功能时，请允许访问位置信息。';
      case 'ja': return '位置情報に基づく機能が必要な場合は、位置情報アクセスを許可してください。';
      case 'ko': return '위치 기반 기능이 필요할 때 위치 접근을 허용하세요.';
      case 'ar': return 'اسمح بالوصول إلى الموقع عندما تحتاج إلى ميزات تستند إلى الموقع.';
      default: return 'Allow location access when you need location-based features.';
    }
  }

  String get enterAgeHint {
    switch (locale.languageCode) {
      case 'hi': return 'अपनी आयु दर्ज करें';
      case 'te': return 'మీ వయస్సును నమోదు చేయండి';
      case 'ta': return 'உங்கள் வயதை உள்ளிடவும்';
      case 'kn': return 'ನಿಮ್ಮ ವಯಸ್ಸನ್ನು ನಮೂದಿಸಿ';
      case 'ml': return 'നിങ്ങളുടെ പ്രായം നൽകുക';
      case 'bn': return 'আপনার বয়স লিখুন';
      case 'mr': return 'तुमचे वय प्रविष्ट करा';
      case 'gu': return 'તમારી ઉંમર દાખલ કરો';
      case 'pa': return 'ਆਪਣੀ ਉਮਰ ਦਰਜ ਕਰੋ';
      case 'ur': return 'اپنی عمر درج کریں';
      case 'es': return 'Ingresa tu edad';
      case 'fr': return 'Entrez votre âge';
      case 'de': return 'Geben Sie Ihr Alter ein';
      case 'pt': return 'Insira sua idade';
      case 'it': return 'Inserisci la tua età';
      case 'zh': return '输入您的年龄';
      case 'ja': return '年齢を入力してください';
      case 'ko': return '나이를 입력하세요';
      case 'ar': return 'أدخل عمرك';
      default: return 'Enter your age';
    }
  }

  String get locationAccessDisabledMessage {
    switch (locale.languageCode) {
      case 'hi': return 'इस डिवाइस पर स्थान अनुमति अक्षम कर दी गई है। यदि आप स्थान-आधारित स्वास्थ्य सेवाएं चाहते हैं तो इसे सेटिंग्स में सक्षम करें।';
      case 'te': return 'ఈ పరికరంలో లొకేషన్ అనుమతి నిలిపివేయబడింది. మీరు స్థాన-ఆధారిత ఆరోగ్య సేవలను కోరుకుంటే సెట్టింగ్‌లలో దీన్ని ప్రారంభించండి.';
      case 'ta': return 'இந்தச் சாதனத்தில் இருப்பிட அனுமதி முடக்கப்பட்டுள்ளது. இருப்பிடம் சார்ந்த சுகாதாரச் சேவைகள் வேண்டுமெனில் அமைப்புகளில் அதை இயக்கம் செய்யவும்.';
      case 'kn': return 'ಈ ಸಾಧನದಲ್ಲಿ ಸ್ಥಳದ ಅನುಮತಿಯನ್ನು ನಿಷ್ಕ್ರಿಯಗೊಳಿಸಲಾಗಿದೆ. ಸ್ಥಳ ಆಧಾರಿತ ಆರೋಗ್ಯ ಸೇವೆಗಳು ಬೇಕಾದರೆ ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಸಕ್ರಿಯಗೊಳಿಸಿ.';
      case 'ml': return 'ഈ ഉപകരണത്തിൽ ലൊക്കേഷൻ അനുമതി പ്രവർത്തനരഹിതമാക്കിയിരിക്കുന്നു. ലൊക്കേഷൻ അധിഷ്ഠിത സേവനങ്ങൾ ആവശ്യമുണ്ടെങ്കിൽ ക്രമീകരണത്തിൽ ഇത് പ്രാപ്തമാക്കുക.';
      case 'bn': return 'এই ডিভাইসে লোকেশন অনুমতি নিষ্ক্রিয় করা হয়েছে। আপনি লোকেশন-ভিত্তিক স্বাস্থ্য পরিষেবা চাইলে সেটিংসে এটি সক্ষম করুন।';
      case 'mr': return 'या उपकरणावर स्थान परवानगी अक्षम केली गेली आहे. तुम्हाला स्थान-आधारित आरोग्य सेवा हव्या असल्यास सेटिंग्जमध्ये सक्षम करा.';
      case 'gu': return 'આ ઉપકરણ પર સ્થાન પરવાનગી અક્ષમ કરવામાં આવી છે. જો તમે સ્થાન-આધારિત આરોગ્ય સેવાઓ ઇચ્છતા હોવ તો તેને સેટિંગ્સમાં સક્ષમ કરો.';
      case 'pa': return 'ਇਸ ਡਿਵਾਈਸ \'ਤੇ ਲੋਕੇਸ਼ਨ ਇਜਾਜ਼ਤ ਅਯੋਗ ਕੀਤੀ ਗਈ ਹੈ। ਜੇਕਰ ਤੁਸੀਂ ਲੋਕੇਸ਼ਨ-ਅਧਾਰਿਤ ਸਿਹਤ ਸੇਵਾਵਾਂ ਚਾਹੁੰਦੇ ਹੋ ਤਾਂ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਇਸਨੂੰ ਯੋਗ ਕਰੋ।';
      case 'ur': return 'اس ڈیوائس پر لوکیشن کی اجازت غیر فعال کر دی گئی ہے۔ اگر آپ لوکیشن پر مبنی صحت کی خدمات چاہتے ہیں تو سیٹنگز میں اسے فعال کریں۔';
      case 'es': return 'El permiso de ubicación se ha desactivado en este dispositivo. Habilítalo en la configuración si deseas servicios de salud basados en la ubicación.';
      case 'fr': return 'L\'autorisation de localisation a été désactivée sur cet appareil. Activez-la dans les paramètres si vous souhaitez des services de santé basés sur la localisation.';
      case 'de': return 'Der Standortzugriff wurde auf diesem Gerät deaktiviert. Aktivieren Sie ihn in den Einstellungen, wenn Sie standortbasierte Gesundheitsdienste wünschen.';
      case 'pt': return 'A permissão de localização foi desativada neste dispositivo. Ative-a nas configurações se desejar serviços de saúde baseados em localização.';
      case 'it': return 'L\'autorizzazione alla posizione è stata disattivata su questo dispositivo. Abilitala nelle impostazioni se desideri servizi sanitari basati sulla posizione.';
      case 'zh': return '此设备上的定位权限已被禁用。如果您需要基于位置的健康服务，请在设置中启用它。';
      case 'ja': return 'このデバイスでは位置情報の権限が無効になっています。位置情報に基づくヘルスケアサービスをご希望の場合は、設定で有効にしてください。';
      case 'ko': return '이 기기에서 위치 권한이 비활성화되었습니다. 위치 기반 건강 서비스를 원하는 경우 설정에서 활성화하세요.';
      case 'ar': return 'تم تعطيل إذن الموقع على هذا الجهاز. قم بتمكينه في الإعدادات إذا كنت تريد خدمات صحية تعتمد على الموقع.';
      default: return 'Location permission has been disabled on this device. Enable it in settings if you want location-based health services.';
    }
  }

  String get okButton {
    switch (locale.languageCode) {
      case 'hi': return 'ठीक है';
      case 'te': return 'సరే';
      case 'ta': return 'சரி';
      case 'kn': return 'ಸರಿ';
      case 'ml': return 'ശരി';
      case 'bn': return 'ঠিক আছে';
      case 'mr': return 'ठीक आहे';
      case 'gu': return 'બરાબર';
      case 'pa': return 'ਠੀਕ ਹੈ';
      case 'ur': return 'ٹھیک ہے';
      case 'es': return 'Aceptar';
      case 'fr': return 'OK';
      case 'de': return 'OK';
      case 'pt': return 'OK';
      case 'it': return 'OK';
      case 'zh': return '确定';
      case 'ja': return 'OK';
      case 'ko': return '확인';
      case 'ar': return 'موافق';
      default: return 'OK';
    }
  }

  String get myProfileTitle {
    switch (locale.languageCode) {
      case 'hi': return 'मेरी प्रोफ़ाइल';
      case 'te': return 'నా ప్రొఫైల్';
      case 'ta': return 'என் சுயவிவரம்';
      case 'kn': return 'ನನ್ನ ಪ್ರೊಫೈಲ್';
      case 'ml': return 'എന്റെ പ്രൊഫൈൽ';
      case 'bn': return 'আমার প্রোফাইল';
      case 'mr': return 'माझी प्रोफाइल';
      case 'gu': return 'મારી પ્રોફાઇલ';
      case 'pa': return 'ਮੇਰੀ ਪ੍ਰੋਫਾਈਲ';
      case 'ur': return 'میری پروفائل';
      case 'es': return 'Mi perfil';
      case 'fr': return 'Mon profil';
      case 'de': return 'Mein Profil';
      case 'pt': return 'Meu perfil';
      case 'it': return 'Il mio profilo';
      case 'zh': return '我的个人资料';
      case 'ja': return 'マイプロフィール';
      case 'ko': return '내 프로필';
      case 'ar': return 'ملفي الشخصي';
      default: return 'My Profile';
    }
  }

  String get personalInformationSection {
    switch (locale.languageCode) {
      case 'hi': return 'व्यक्तिगत जानकारी';
      case 'te': return 'వ్యక్తిగత సమాచారం';
      case 'ta': return 'தனிப்பட்ட தகவல்';
      case 'kn': return 'ವೈಯಕ್ತಿಕ ಮಾಹಿತಿ';
      case 'ml': return 'വ്യക്തിഗത വിവരങ്ങൾ';
      case 'bn': return 'ব্যক্তিগত তথ্য';
      case 'mr': return 'वैयक्तिक माहिती';
      case 'gu': return 'વ્યક્તિગત માહિતી';
      case 'pa': return 'ਨਿੱਜੀ ਜਾਣਕਾਰੀ';
      case 'ur': return 'ذاتی معلومات';
      case 'es': return 'Información personal';
      case 'fr': return 'Informations personnelles';
      case 'de': return 'Persönliche Informationen';
      case 'pt': return 'Informações pessoais';
      case 'it': return 'Informazioni personali';
      case 'zh': return '个人信息';
      case 'ja': return '個人情報';
      case 'ko': return '개인 정보';
      case 'ar': return 'المعلومات الشخصية';
      default: return 'Personal Information';
    }
  }

  String get ageItemLabel {
    switch (locale.languageCode) {
      case 'hi': return 'आयु';
      case 'te': return 'వయస్సు';
      case 'ta': return 'வயது';
      case 'kn': return 'ವಯಸ್ಸು';
      case 'ml': return 'പ്രായം';
      case 'bn': return 'বয়স';
      case 'mr': return 'वय';
      case 'gu': return 'ઉંમર';
      case 'pa': return 'ਉਮਰ';
      case 'ur': return 'عمر';
      case 'es': return 'Edad';
      case 'fr': return 'Âge';
      case 'de': return 'Alter';
      case 'pt': return 'Idade';
      case 'it': return 'Età';
      case 'zh': return '年龄';
      case 'ja': return '年齢';
      case 'ko': return '나이';
      case 'ar': return 'العمر';
      default: return 'Age';
    }
  }

  String get bloodGroupItemLabel {
    switch (locale.languageCode) {
      case 'hi': return 'रक्त समूह';
      case 'te': return 'రక్త గ్రూపు';
      case 'ta': return 'இரத்த வகை';
      case 'kn': return 'ರಕ್ತದ ಗುಂಪು';
      case 'ml': return 'രക്തഗ്രൂപ്പ്';
      case 'bn': return 'রক্তের গ্রুপ';
      case 'mr': return 'रक्तगट';
      case 'gu': return 'બ્લડ ગ્રુપ';
      case 'pa': return 'ਬਲੱਡ ਗਰੁੱਪ';
      case 'ur': return 'بلڈ گروپ';
      case 'es': return 'Grupo sanguíneo';
      case 'fr': return 'Groupe sanguin';
      case 'de': return 'Blutgruppe';
      case 'pt': return 'Grupo sanguíneo';
      case 'it': return 'Gruppo sanguigno';
      case 'zh': return '血型';
      case 'ja': return '血液型';
      case 'ko': return '혈액형';
      case 'ar': return 'فصيلة الدم';
      default: return 'Blood Group';
    }
  }

  String get emailItemLabel {
    switch (locale.languageCode) {
      case 'hi': return 'ईमेल';
      case 'te': return 'ఈమెయిల్';
      case 'ta': return 'மின்னஞ்சல்';
      case 'kn': return 'ಇಮೇಲ್';
      case 'ml': return 'ഇമെയിൽ';
      case 'bn': return 'ইমেল';
      case 'mr': return 'ईमेल';
      case 'gu': return 'ઇમેઇલ';
      case 'pa': return 'ਈਮੇਲ';
      case 'ur': return 'ای میل';
      case 'es': return 'Correo electrónico';
      case 'fr': return 'E-mail';
      case 'de': return 'E-Mail';
      case 'pt': return 'E-mail';
      case 'it': return 'Email';
      case 'zh': return '电子邮件';
      case 'ja': return 'メール';
      case 'ko': return '이메일';
      case 'ar': return 'البريد الإلكتروني';
      default: return 'Email';
    }
  }

  String get notProvidedLabel {
    switch (locale.languageCode) {
      case 'hi': return 'उपलब्ध नहीं है';
      case 'te': return 'అందించబడలేదు';
      case 'ta': return 'வழங்கப்படவில்லை';
      case 'kn': return 'ನೀಡಲಾಗಿಲ್ಲ';
      case 'ml': return 'നൽകിയിട്ടില്ല';
      case 'bn': return 'প্রদান করা হয়নি';
      case 'mr': return 'दिलेले नाही';
      case 'gu': return 'આપેલ નથી';
      case 'pa': return 'ਨਹੀਂ ਦਿੱਤਾ ਗਿਆ';
      case 'ur': return 'فراہم نہیں کیا گیا';
      case 'es': return 'No facilitado';
      case 'fr': return 'Non fourni';
      case 'de': return 'Nicht angegeben';
      case 'pt': return 'Não fornecido';
      case 'it': return 'Non fornito';
      case 'zh': return '未提供';
      case 'ja': return '未提供';
      case 'ko': return '제공되지 않음';
      case 'ar': return 'غير محدد';
      default: return 'Not provided';
    }
  }

  String get noProfileDataFound {
    switch (locale.languageCode) {
      case 'hi': return 'कोई प्रोफ़ाइल डेटा नहीं मिला।';
      case 'te': return 'ఏ ప్రొఫైల్ డేటా దొరకలేదు.';
      case 'ta': return 'சுயவிவரத் தரவு எதுவும் கிடைக்கவில்லை.';
      case 'kn': return 'ಯಾವ ಪ್ರೊಫೈಲ್ ಡೇಟಾ ಕಂಡುಬಂದಿಲ್ಲ.';
      case 'ml': return 'പ്രൊഫൈൽ വിവരങ്ങൾ ലഭ്യമല്ല.';
      case 'bn': return 'কোনো প্রোফাইল ডেটা পাওয়া যায়নি।';
      case 'mr': return 'कोणताही प्रोफाइल डेटा आढळला नाही.';
      case 'gu': return 'કોઈ પ્રોફાઇલ ડેટા મળ્યો નથી.';
      case 'pa': return 'ਕੋਈ ਪ੍ਰੋਫਾਈਲ ਡਾਟਾ ਨਹੀਂ ਮਿਲਿਆ।';
      case 'ur': return 'پروفائل کا کوئی ڈیٹا نہیں ملا۔';
      case 'es': return 'No se encontraron datos del perfil.';
      case 'fr': return 'Aucune donnée de profil trouvée.';
      case 'de': return 'Keine Profildaten gefunden.';
      case 'pt': return 'Nenhum dado de perfil encontrado.';
      case 'it': return 'Nessun dato di profilo trovato.';
      case 'zh': return '未找到个人资料数据。';
      case 'ja': return 'プロフィールデータが見つかりません。';
      case 'ko': return '프로필 데이터를 찾을 수 없습니다.';
      case 'ar': return 'لم يتم العثور على بيانات الملف الشخصي.';
      default: return 'No profile data found.';
    }
  }

  String get assessmentsHistoryDesc {
    switch (locale.languageCode) {
      case 'hi': return 'अपने पिछले स्तन स्वास्थ्य मूल्यांकनों और प्रत्येक मूल्यांकन में दर्ज की गई जानकारी की समीक्षा करें।';
      case 'te': return 'మీ మునుపటి రొమ్ము ఆరోగ్య అంచనాలు మరియు ప్రతి అంచనాలో నమోదైన సమాచారాన్ని సమీక్షించండి.';
      case 'ta': return 'உங்கள் ముந்தைய மார்பக சுகாதார மதிப்பீடுகள் மற்றும் ஒவ்வொரு மதிப்பீட்டிலும் பதிவு செய்யப்பட்ட தகவல்களை மதிப்பாய்வு செய்யவும்.';
      case 'kn': return 'ನಿಮ್ಮ ಹಿಂದಿನ ಸ್ತನ ಆರೋಗ್ಯ ಮೌಲ್ಯಮಾಪನಗಳನ್ನು ಮತ್ತು ಪ್ರತಿ ಮೌಲ್ಯಮಾಪನದಲ್ಲಿ ದಾಖಲಾದ ಮಾಹಿತಿಯನ್ನು ಪರಿಶೀಲಿಸಿ.';
      case 'ml': return 'നിങ്ങളുടെ മുൻ സ്തന ആരോഗ്യ വിലയിരുത്തലുകളും ഓരോ വിലയിരുത്തലിലും രേഖപ്പെടുത്തിയ വിവരങ്ങളും അവലോകനം ചെയ്യുക.';
      case 'bn': return 'আপনার পূর্ববর্তী স্তন স্বাস্থ্য মূল্যায়ন এবং প্রতিটি মূল্যায়নে রেকর্ড করা তথ্য পর্যালোচনা করুন।';
      case 'mr': return 'तुमच्या मागील स्तन आरोग्य मूल्यमापनांचे आणि प्रत्येक मूल्यमापनात नोंदवलेल्या माहितीचे पुनरावलोकन करा.';
      case 'gu': return 'તમારા અગાઉના સ્તન સ્વાસ્થ્ય મૂલ્યાંકનો અને દરેક મૂલ્યાંકન વખતે રેકોર્ડ કરાયેલી માહિતીની સમીક્ષા કરો.';
      case 'pa': return 'ਆਪਣੇ ਪਿਛਲੇ ਛਾਤੀ ਦੀ ਸਿਹਤ ਮੁਲਾਂਕਣਾਂ ਅਤੇ ਹਰੇਕ ਮੁਲਾਂਕਣ \'ਤੇ ਰਿਕਾਰਡ ਕੀਤੀ ਜਾਣਕਾਰੀ ਦੀ ਸਮੀਖਿਆ ਕਰੋ।';
      case 'ur': return 'اپنی پچھلی چھاتی کی صحت کے جائزہ اور ہر جائزہ میں ریکارڈ کی گئی معلومات کا جائزہ لیں۔';
      case 'es': return 'Revisa tus evaluaciones previas de salud mamaria y la información registrada en cada una.';
      case 'fr': return 'Examinez vos évaluations précédentes de la santé mammaire et les informations enregistrées à chaque évaluation.';
      case 'de': return 'Überprüfen Sie Ihre bisherigen Brustgesundheitsbewertungen und die jeweils aufgezeichneten Informationen.';
      case 'pt': return 'Revise suas avaliações anteriores de saúde das mamas e as informações registradas em cada avaliação.';
      case 'it': return 'Rivedi le tue precedenti valutazioni sulla salute del seno e le informazioni registrate in ciascuna.';
      case 'zh': return '回顾您之前的乳腺健康评估以及每次评估中记录的信息。';
      case 'ja': return '過去の乳房健康評価と各評価で記録された情報を確認します。';
      case 'ko': return '이전 유방 건강 평가 및 각 평가에 기록된 정보를 검토하세요.';
      case 'ar': return 'مراجعة تقييمات صحة الثدي السابقة والمعلومات المسجلة في كل تقييم.';
      default: return 'Review your previous breast health assessments and the information recorded at each assessment.';
    }
  }

  String get moodHistoryDesc {
    switch (locale.languageCode) {
      case 'hi': return 'समय के साथ अपने पिछले मनोदशा की जाँच-पड़ताल की समीक्षा करें।';
      case 'te': return 'కాలక్రమేణా మీ మునుపటి మూడ్ చెక్-ఇన్‌లను సమీక్షించండి.';
      case 'ta': return 'காலப்போக்கில் உங்கள் முந்தைய மனநிலை பதிவுகளை மதிப்பாய்வு செய்யவும்.';
      case 'kn': return 'ಸಮಯದೊಂದಿಗೆ ನಿಮ್ಮ ಹಿಂದಿನ ಮನಸ್ಥಿತಿ ತಪಾಸಣೆಗಳನ್ನು ಪರಿಶೀಲಿಸಿ.';
      case 'ml': return 'കാലക്രമേണ നിങ്ങളുടെ മുൻ മൂഡ് ചെക്ക്-ഇന്നുകൾ അവലോകനം ചെയ്യുക.';
      case 'bn': return 'সময়ের সাথে আপনার পূর্ববর্তী মুড চেক-ইনগুলি পর্যালোচনা করুন।';
      case 'mr': return 'वेळेनुसार तुमच्या मागील मूड नोंदींचे पुनरावलोकन करा.';
      case 'gu': return 'સમય જતાં તમારા અગાઉના મૂડ ચેક-ઇન્સની સમીક્ષા કરો.';
      case 'pa': return 'ਸਮੇਂ ਦੇ ਨਾਲ ਆਪਣੇ ਪਿਛਲੇ ਮੂਡ ਚੈੱਕ-ਇਨਾਂ ਦੀ ਸਮੀਖਿਆ ਕਰੋ।';
      case 'ur': return 'وقت کے ساتھ ساتھ اپنے پچھلے موڈ چیک ان کا جائزہ لیں۔';
      case 'es': return 'Revisa tus registros previos de estado de ánimo a lo largo del tiempo.';
      case 'fr': return 'Examinez vos contrôles d\'humeur précédents au fil du temps.';
      case 'de': return 'Überprüfen Sie Ihre bisherigen Stimmungseinträge im Laufe der Zeit.';
      case 'pt': return 'Revise seus registros de humor anteriores ao longo do tempo.';
      case 'it': return 'Rivedi i tuoi precedenti controlli dell\'umore nel tempo.';
      case 'zh': return '随着时间的推移回顾您之前的情绪登记。';
      case 'ja': return '時間の経過に伴う過去の気分チェックインを確認します。';
      case 'ko': return '시간에 따른 이전 기분 체크인을 검토하세요.';
      case 'ar': return 'مراجعة تسجيلات المزاج السابقة بمرور الوقت.';
      default: return 'Review your previous mood check-ins over time.';
    }
  }

  String get symptomHistoryDesc {
    switch (locale.languageCode) {
      case 'hi': return 'आपके द्वारा दर्ज किए गए लक्षणों और उनके दर्ज किए जाने की तारीखों की समीक्षा करें।';
      case 'te': return 'మీరు నమోదు చేసిన లక్షణాలు మరియు అవి లాగ్ చేయబడిన తేదీలను సమీక్షించండి.';
      case 'ta': return 'நீங்கள் பதிவுசெய்த அறிகுறிகளையும் அவை பதிவு செய்யப்பட்ட தேதிகளையும் மதிப்பாய்வு செய்யவும்.';
      case 'kn': return 'ನೀವು ದಾಖಲಿಸಿದ ಲಕ್ಷಣಗಳು ಮತ್ತು ಅವುಗಳನ್ನು ನಮೂದಿಸಿದ ದಿನಾಂಕಗಳನ್ನು ಪರಿಶೀಲಿಸಿ.';
      case 'ml': return 'നിങ്ങൾ രേഖപ്പെടുത്തിയ ലക്ഷണങ്ങളും അവ രേഖപ്പെടുത്തിയ തീയതികളും അവലോകനം ചെയ്യുക.';
      case 'bn': return 'আপনার রেকর্ড করা লক্ষণগুলি এবং সেগুলি প্রবেশের তারিখগুলি পর্যালোচনা করুন।';
      case 'mr': return 'तुम्ही नोंदवलेली लक्षणे आणि ती नोंदवलेल्या तारखांचे पुनरावलोकन करा.';
      case 'gu': return 'તમે રેકોર્ડ કરેલા લક્ષણો અને તે દાખલ કર્યાની તારીખોની સમીક્ષા કરો.';
      case 'pa': return 'ਆਪਣੇ ਰਿਕਾਰਡ ਕੀਤੇ ਲੱਛਣਾਂ ਅਤੇ ਉਹਨਾਂ ਦੇ ਦਰਜ ਕੀਤੇ ਜਾਣ ਦੀਆਂ ਤਾਰੀਖਾਂ ਦੀ ਸਮੀਖਿਆ ਕਰੋ।';
      case 'ur': return 'ان علامات کا جائزہ لیں جو آپ نے ریکارڈ کی ہیں اور وہ تاریخیں جب وہ درج کی گئی تھیں۔';
      case 'es': return 'Revisa los síntomas que has registrado y las fechas en que se registraron.';
      case 'fr': return 'Examinez les symptômes que vous avez enregistrés et leurs dates d\'enregistrement.';
      case 'de': return 'Überprüfen Sie die von Ihnen aufgezeichneten Symptome und deren Datum.';
      case 'pt': return 'Revise os sintomas registrados e as datas em que foram registrados.';
      case 'it': return 'Rivedi i sintomi che hai registrato e le date in cui sono stati inseriti.';
      case 'zh': return '回顾您记录的症状以及记录日期。';
      case 'ja': return '記録した症状と記録された日付を確認します。';
      case 'ko': return '기록한 증상과 기록된 날짜를 검토하세요.';
      case 'ar': return 'مراجعة الأعراض التي قمت بتسجيلها وتواريخ تسجيلها.';
      default: return 'Review symptoms you have recorded and the dates they were logged.';
    }
  }

  String get waterHistoryDesc {
    switch (locale.languageCode) {
      case 'hi': return 'समय के साथ अपने जल सेवन रिकॉर्ड की समीक्षा करें।';
      case 'te': return 'కాలక్రమేణా మీ నీటి వినియోగ వివరాలను సమీక్షించండి.';
      case 'ta': return 'காலப்போக்கில் உங்கள் நீர் அருந்துதல் பதிவுகளை மதிப்பாய்வு செய்யவும்.';
      case 'kn': return 'ಸಮಯದೊಂದಿಗೆ ನಿಮ್ಮ ನೀರಿನ ಸೇವನೆಯ ದಾಖಲೆಗಳನ್ನು ಪರಿಶೀಲಿಸಿ.';
      case 'ml': return 'കാലക്രമേണ നിങ്ങളുടെ ജല ഉപഭോഗ വിവരങ്ങൾ അവലോകനം ചെയ്യുക.';
      case 'bn': return 'সময়ের সাথে আপনার জল গ্রহণের রেকর্ডগুলি পর্যালোচনা করুন।';
      case 'mr': return 'वेळेनुसार तुमच्या पाणी सेवनाच्या नोंदींचे पुनरावलोकन करा.';
      case 'gu': return 'સમય જતાં તમારા પાણીના સેવનના રેકોર્ડ્સની સમીક્ષા કરો.';
      case 'pa': return 'ਸਮੇਂ ਦੇ ਨਾਲ ਆਪਣੇ ਪਾਣੀ ਦੇ ਸੇਵਨ ਦੇ ਰਿਕਾਰਡਾਂ ਦੀ ਸਮੀਖਿਆ ਕਰੋ।';
      case 'ur': return 'وقت کے ساتھ ساتھ اپنے پانی کی مقدار کا جائزہ لیں۔';
      case 'es': return 'Revisa tus registros de consumo de agua a lo largo del tiempo.';
      case 'fr': return 'Examinez vos enregistrements de consommation d\'eau au fil du temps.';
      case 'de': return 'Überprüfen Sie Ihre Wasseraufnahmedaten im Laufe der Zeit.';
      case 'pt': return 'Revise seus registros de consumo de água ao longo do tempo.';
      case 'it': return 'Rivedi i tuoi registri di assunzione di acqua nel tempo.';
      case 'zh': return '随着时间的推移回顾您的饮水记录。';
      case 'ja': return '時間の経過に伴う水分摂取記録を確認します。';
      case 'ko': return '시간에 따른 수분 섭취 기록을 검토하세요.';
      case 'ar': return 'مراجعة سجلات شرب الماء بمرور الوقت.';
      default: return 'Review your water intake records over time.';
    }
  }

  String get medicationHistoryDesc {
    switch (locale.languageCode) {
      case 'hi': return 'समय के साथ अपनी दवाओं और दवा सेवन इतिहास की समीक्षा करें।';
      case 'te': return 'కాలక్రమేణా మీ మందులు మరియు మందుల వినియోగ చరిత్రను సమీక్షించండి.';
      case 'ta': return 'காலப்போக்கில் உங்கள் மருந்துகள் மற்றும் மருந்து உட்கொள்ளல் வரலாற்றை மதிப்பாய்வு செய்யவும்.';
      case 'kn': return 'ಸಮಯದೊಂದಿಗೆ ನಿಮ್ಮ ಔಷಧಗಳು ಮತ್ತು ಔಷಧ ಸೇವನೆಯ ಇತಿಹಾಸವನ್ನು ಪರಿಶೀಲಿಸಿ.';
      case 'ml': return 'കാലക്രമേണ നിങ്ങളുടെ മരുന്നുകളും മരുന്ന് കഴിച്ചതിന്റെ ചരിത്രവും അവലോകനം ചെയ്യുക.';
      case 'bn': return 'সময়ের সাথে আপনার ওষুধ এবং ওষুধ গ্রহণের ইতিহাস পর্যালোচনা করুন।';
      case 'mr': return 'वेळेनुसार तुमची औषधे आणि औषध सेवनाच्या इतिहासाचे पुनरावलोकन करा.';
      case 'gu': return 'સમય જતાં તમારી દવાઓ અને દવાના સેવનના ઇતિહાસની સમીક્ષા કરો.';
      case 'pa': return 'ਸਮੇਂ ਦੇ ਨਾਲ ਆਪਣੀਆਂ ਦਵਾਈਆਂ ਅਤੇ ਦਵਾਈਆਂ ਦੇ ਸੇਵਨ ਦੇ ਇਤਿਹਾਸ ਦੀ ਸਮੀਖਿਆ ਕਰੋ।';
      case 'ur': return 'وقت کے ساتھ ساتھ اپنی ادویات اور دوا لینے کی ہسٹری کا جائزہ لیں۔';
      case 'es': return 'Revisa tus medicamentos y el historial de tomas a lo largo del tiempo.';
      case 'fr': return 'Examinez vos médicaments et l\'historique de leur prise au fil du temps.';
      case 'de': return 'Überprüfen Sie Ihre Medikamente und die Einnahmehistorie im Laufe der Zeit.';
      case 'pt': return 'Revise seus medicamentos e histórico de ingestão ao longo do tempo.';
      case 'it': return 'Rivedi i tuoi farmaci e la cronologia delle assunzioni nel tempo.';
      case 'zh': return '随着时间的推移回顾您的药物和用药历史。';
      case 'ja': return '時間の経過に伴う薬と服薬履歴を確認します。';
      case 'ko': return '시간에 따른 약물 및 복용 기록을 검토하세요.';
      case 'ar': return 'مراجعة أدويتك وسجل تناول الأدوية بمرور الوقت.';
      default: return 'Review your medicines and medication intake history over time.';
    }
  }

  String get wellbeingHistoryDesc {
    switch (locale.languageCode) {
      case 'hi': return 'आपके द्वारा उपयोग किए गए साँस लेने के अभ्यासों और शांत करने वाली गतिविधियों की समीक्षा करें।';
      case 'te': return 'మీరు ఉపయోగించిన శ్వాస వ్యాయామాలు మరియు ప్రశాంతపరిచే కార్యకలాపాలను సమీక్షించండి.';
      case 'ta': return 'நீங்கள் பயன்படுத்திய மூச்சுப் பயிற்சிகள் மற்றும் அமைதிப்படுத்தும் நடவடிக்கைகளை மதிப்பாய்வு செய்யவும்.';
      case 'kn': return 'ನೀವು ಬಳಸಿದ ಉಸಿರಾಟದ ವ್ಯಾಯಾಮಗಳು ಮತ್ತು ಶಮನಗೊಳಿಸುವ ಚಟುವಟಿಕೆಗಳನ್ನು ಪರಿಶೀಲಿಸಿ.';
      case 'ml': return 'നിങ്ങൾ ഉപയോഗിച്ച ശ്വസന വ്യായാമങ്ങളും ആശ്വാസകരമായ പ്രവർത്തനങ്ങളും അവലോകനം ചെയ്യുക.';
      case 'bn': return 'আপনার ব্যবহৃত শ্বাস-প্রশ্বাসের ব্যায়াম এবং আরামদায়ক কার্যক্রম পর্যালোচনা করুন।';
      case 'mr': return 'तुम्ही वापरलेले श्वासोच्छवासाचे व्यायाम आणि शांत करणाऱ्या हालचालींचे पुनरावलोकन करा.';
      case 'gu': return 'તમે ઉપયોગ કરેલ શ્વાસ લેવાની કસરતો અને શાંત પ્રવૃત્તિઓની સમીક્ષા કરો.';
      case 'pa': return 'ਆਪਣੇ ਵਰਤੇ ਗਏ ਸਾਹ ਲੈਣ ਦੇ ਅਭਿਆਸਾਂ ਅਤੇ ਸ਼ਾਂਤ ਕਰਨ ਵਾਲੀਆਂ ਗਤੀਵਿਧੀਆਂ ਦੀ ਸਮੀਖਿਆ ਕਰੋ।';
      case 'ur': return 'ان سانس کی مشقوں اور سکون بخش سرگرمیوں کا جائزہ لیں جو آپ نے استعمال کی ہیں۔';
      case 'es': return 'Revisa los ejercicios de respiración y actividades de relajación que has utilizado.';
      case 'fr': return 'Examinez les exercices de respiration et activités apaisantes que vous avez utilisés.';
      case 'de': return 'Überprüfen Sie Atemübungen und beruhigende Aktivitäten, die Sie genutzt haben.';
      case 'pt': return 'Revise os exercícios de respiração e atividades relaxantes que você usou.';
      case 'it': return 'Rivedi gli esercizi di respirazione e le attività rilassanti che hai utilizzato.';
      case 'zh': return '回顾您已使用的呼吸练习和舒缓活动。';
      case 'ja': return '使用した呼吸法やリラックスアクティビティを確認します。';
      case 'ko': return '사용한 호흡 운동 및 진정 활동을 검토하세요.';
      case 'ar': return 'مراجعة تمارين التنفس والأنشطة المهدئة التي استخدمتها.';
      default: return 'Review breathing exercises and soothing activities you have used.';
    }
  }

  String get noAssessmentsYet {
    switch (locale.languageCode) {
      case 'hi': return 'अभी तक कोई मूल्यांकन नहीं';
      case 'te': return 'ఇంకా ఎలాంటి అంచనాలు లేవు';
      case 'ta': return 'இதுவரை மதிப்பீடுகள் இல்லை';
      case 'kn': return 'ಇನ್ನೂ ಯಾವುದೇ ಮೌಲ್ಯಮಾಪನಗಳಿಲ್ಲ';
      case 'ml': return 'മൂല്യനിർണ്ണയങ്ങളൊന്നും ഇതുവരെയില്ല';
      case 'bn': return 'এখনও কোনো মূল্যায়ন নেই';
      case 'mr': return 'अद्याप कोणतेही मूल्यमापन नाही';
      case 'gu': return 'હજી સુધી કોઈ મૂલ્યાંકન નથી';
      case 'pa': return 'ਅਜੇ ਤੱਕ ਕੋਈ ਮੁਲਾਂਕਣ ਨਹੀਂ';
      case 'ur': return 'ابھی تک کوئی تشخیص نہیں';
      case 'es': return 'Aún no hay evaluaciones';
      case 'fr': return 'Pas encore d\'évaluation';
      case 'de': return 'Noch keine Bewertungen';
      case 'pt': return 'Nenhuma avaliação ainda';
      case 'it': return 'Nessuna valutazione ancora';
      case 'zh': return '尚无评估';
      case 'ja': return '評価はまだありません';
      case 'ko': return '아직 평가가 없습니다';
      case 'ar': return 'لا توجد تقييمات بعد';
      default: return 'No assessments yet';
    }
  }

  String get noMoodEntriesYet {
    switch (locale.languageCode) {
      case 'hi': return 'अभी तक कोई मनोदशा प्रविष्टि नहीं';
      case 'te': return 'ఇంకా మూడ్ నమోదులు లేవు';
      case 'ta': return 'இதுவரை மனநிலை பதிவுகள் இல்லை';
      case 'kn': return 'ಇನ್ನೂ ಯಾವುದೇ ಮನಸ್ಥಿತಿ ದಾಖಲೆಗಳಿಲ್ಲ';
      case 'ml': return 'മൂഡ് രേഖപ്പെടുത്തലുകൾ ഇതുവരെയില്ല';
      case 'bn': return 'এখনও কোনো মুড এন্ট্রি নেই';
      case 'mr': return 'अद्याप कोणतीही मूड नोंद नाही';
      case 'gu': return 'હજી સુધી કોઈ મૂડ એન્ટ્રી નથી';
      case 'pa': return 'ਅਜੇ ਤੱਕ ਕੋਈ ਮੂਡ ਐਂਟਰੀ ਨਹੀਂ';
      case 'ur': return 'ابھی تک موڈ کی کوئی انٹری نہیں';
      case 'es': return 'Aún no hay entradas de estado de ánimo';
      case 'fr': return 'Pas encore d\'entrée d\'humeur';
      case 'de': return 'Noch keine Stimmungseinträge';
      case 'pt': return 'Nenhuma entrada de humor ainda';
      case 'it': return 'Nessuna voce sull\'umore ancora';
      case 'zh': return '尚无情绪记录';
      case 'ja': return '気分の記録はまだありません';
      case 'ko': return '아직 기분 기록이 없습니다';
      case 'ar': return 'لا توجد إدخالات مزاج بعد';
      default: return 'No mood entries yet';
    }
  }

  String get noSymptomsLoggedYet {
    switch (locale.languageCode) {
      case 'hi': return 'अभी तक कोई लक्षण दर्ज नहीं किया गया';
      case 'te': return 'ఇంకా ఏ లక్షణాలు నమోదు చేయబడలేదు';
      case 'ta': return 'இதுவரை அறிகுறிகள் எதுவும் பதிவு செய்யப்படவில்லை';
      case 'kn': return 'ಇನ್ನೂ ಯಾವುದೇ ಲಕ್ಷಣಗಳು ದಾಖಲಾಗಿಲ್ಲ';
      case 'ml': return 'ലക്ഷണങ്ങളൊന്നും ഇതുവരെ രേഖപ്പെടുത്തിയിട്ടില്ല';
      case 'bn': return 'এখনও কোনো লক্ষণ রেকর্ড করা হয়নি';
      case 'mr': return 'अद्याप कोणतीही लक्षणे नोंदवली नाहीत';
      case 'gu': return 'હજી સુધી કોઈ લક્ષણો રેકોર્ડ થયા નથી';
      case 'pa': return 'ਅਜੇ ਤੱਕ ਕੋਈ ਲੱਛਣ ਦਰਜ ਨਹੀਂ ਕੀਤਾ ਗਿਆ';
      case 'ur': return 'ابھی تک کوئی علامات درج نہیں کی گئیں';
      case 'es': return 'Aún no se han registrado síntomas';
      case 'fr': return 'Aucun symptôme enregistré pour le moment';
      case 'de': return 'Noch keine Symptome erfasst';
      case 'pt': return 'Nenhum sintoma registrado ainda';
      case 'it': return 'Nessun sintomo ancora registrato';
      case 'zh': return '尚无记录的症状';
      case 'ja': return '症状の記録はまだありません';
      case 'ko': return '아직 기록된 증상이 없습니다';
      case 'ar': return 'لم يتم تسجيل أي أعراض بعد';
      default: return 'No symptoms logged yet';
    }
  }

  String get noMedicationHistoryYet {
    switch (locale.languageCode) {
      case 'hi': return 'अभी तक कोई दवा इतिहास नहीं';
      case 'te': return 'ఇంకా ఎలాంటి మందుల చరిత్ర లేదు';
      case 'ta': return 'இதுவரை மருந்து வரலாறு இல்லை';
      case 'kn': return 'ಇನ್ನೂ ಯಾವುದೇ ಔಷಧಿ ಇತಿಹಾಸವಿಲ್ಲ';
      case 'ml': return 'മരുന്ന് ചരിത്രമൊന്നും ഇതുവരെയില്ല';
      case 'bn': return 'এখনও কোনো ওষুধ ইতিহাস নেই';
      case 'mr': return 'अद्याप कोणताही औषध इतिहास नाही';
      case 'gu': return 'હજી સુધી કોઈ દવા ઇતિહાસ નથી';
      case 'pa': return 'ਅਜੇ ਤੱਕ ਕੋਈ ਦਵਾਈਆਂ ਦਾ ਇਤਿਹਾਸ ਨਹੀਂ';
      case 'ur': return 'ابھی تک ادویات کی کوئی ہسٹری نہیں';
      case 'es': return 'Aún no hay historial de medicamentos';
      case 'fr': return 'Pas encore d\'historique de médicaments';
      case 'de': return 'Noch kein Medikamentenverlauf';
      case 'pt': return 'Nenhum histórico de medicamentos ainda';
      case 'it': return 'Nessuna cronologia farmaci ancora';
      case 'zh': return '尚无用药记录';
      case 'ja': return '服薬履歴はまだありません';
      case 'ko': return '아직 투약 기록이 없습니다';
      case 'ar': return 'لا يوجد سجل أدوية بعد';
      default: return 'No medication history yet';
    }
  }

  String get noWellbeingActivitiesYet {
    switch (locale.languageCode) {
      case 'hi': return 'अभी तक कोई वेलबीइंग गतिविधि नहीं';
      case 'te': return 'ఇంకా ఎలాంటి క్షేమ కార్యకలాపాలు లేవు';
      case 'ta': return 'இதுவரை நல்வாழ்வு நடவடிக்கைகள் இல்லை';
      case 'kn': return 'ಇನ್ನೂ ಯಾವುದೇ ಕ್ಷೇಮ ಚಟುವಟಿಕೆಗಳಿಲ್ಲ';
      case 'ml': return 'ക്ഷേമ പ്രവർത്തനങ്ങൾ ഇതുവരെയില്ല';
      case 'bn': return 'এখনও কোনো ওয়েলবিয়িং কার্যক্রম নেই';
      case 'mr': return 'अद्याप कोणतीही वेलबीइंग हालचाल नाही';
      case 'gu': return 'હજી સુધી કોઈ વેલબીઇંગ પ્રવૃત્તિઓ નથી';
      case 'pa': return 'ਅਜੇ ਤੱਕ ਕੋਈ ਭਲਾਈ ਗਤੀਵਿਧੀ ਨਹੀਂ';
      case 'ur': return 'ابھی تک بہبود کی کوئی سرگرمی نہیں';
      case 'es': return 'Aún no hay actividades de bienestar';
      case 'fr': return 'Pas encore d\'activité de bien-être';
      case 'de': return 'Noch keine Wohlbefindensaktivitäten';
      case 'pt': return 'Nenhuma atividade de bem-estar ainda';
      case 'it': return 'Nessuna attività di benessere ancora';
      case 'zh': return '尚无健康福祉活动';
      case 'ja': return 'ウェルビーイングアクティビティはまだありません';
      case 'ko': return '아직 웰빙 활동이 없습니다';
      case 'ar': return 'لا توجد أنشطة عافية بعد';
      default: return 'No wellbeing activities yet';
    }
  }

  String get completedAssessmentsAppearHere {
    switch (locale.languageCode) {
      case 'hi': return 'आपके द्वारा पूर्ण किए गए मूल्यांकन यहां दिखाई देंगे ताकि आप बाद में उनकी समीक्षा कर सकें।';
      case 'te': return 'మీరు పూర్తీ చేసిన అంచనాలు ఇక్కడ కనిపిస్తాయి, తద్వారా మీరు తర్వాత సమీక్షించవచ్చు.';
      case 'ta': return 'நீங்கள் முடித்த மதிப்பீடுகள் இங்கே தோன்றும், எனவே பின்னர் அவற்றை மதிப்பாய்வு செய்யலாம்.';
      case 'kn': return 'ನಿಮ್ಮ ಪೂರ್ಣಗೊಂಡ ಮೌಲ್ಯಮಾಪನಗಳು ಇಲ್ಲಿ ಕಾಣಿಸಿಕೊಳ್ಳುತ್ತವೆ જેથી ನೀವು ನಂತರ ಪರಿಶೀಲಿಸಬಹುದು.';
      case 'ml': return 'പൂർത്തിയാക്കിയ നിങ്ങളുടെ അസസ്സ്മെന്റുകൾ പിന്നീട് അവലോകനം ചെയ്യാനായി ഇവിടെ കാണാം.';
      case 'bn': return 'আপনার সম্পন্ন করা মূল্যায়নগুলি এখানে দেখা যাবে যাতে আপনি পরে সেগুলি পর্যালোচনা করতে পারেন।';
      case 'mr': return 'तुमचे पूर्ण झालेले मूल्यमापन येथे दिसतील जेणेकरून तुम्ही नंतर त्यांचे पुनरावलोकन करू शकाल.';
      case 'gu': return 'તમારા પૂર્ણ થયેલા મૂલ્યાંકનો અહીં દેખાશે જેથી કરીને તમે પછીથી તેમની સમીક્ષા કરી શકો.';
      case 'pa': return 'ਤੁਹਾਡੇ ਪੂਰੇ ਕੀਤੇ ਮੁਲਾਂਕਣ ਇੱਥੇ ਦਿਖਾਈ ਦੇਣਗੇ ਤਾਂ ਜੋ ਤੁਸੀਂ ਬਾਅਦ ਵਿੱਚ ਉਹਨਾਂ ਦੀ ਸਮੀਖਿਆ ਕਰ ਸਕੋ।';
      case 'ur': return 'آپ کے مکمل شدہ جائزے یہاں ظاہر ہوں گے تاکہ آپ بعد میں ان کا جائزہ لے سکیں۔';
      case 'es': return 'Tus evaluaciones completadas aparecerán aquí para que puedas revisarlas más tarde.';
      case 'fr': return 'Vos évaluations terminées apparaîtront ici afin que vous puissiez les consulter plus tard.';
      case 'de': return 'Ihre abgeschlossenen Bewertungen werden hier angezeigt, damit Sie sie später überprüfen können.';
      case 'pt': return 'Suas avaliações concluídas aparecerão aqui para que você possa revisá-las mais tarde.';
      case 'it': return 'Le tue valutazioni completate appariranno qui in modo da poterle rivedere in seguito.';
      case 'zh': return '已完成的评估将显示在在此处，以便您稍后查看。';
      case 'ja': return '完了した評価はここに表示され、後で確認できます。';
      case 'ko': return '완료된 평가가 여기에 표시되어 나중에 검토할 수 있습니다.';
      case 'ar': return 'ستظهر التقييمات المكتملة هنا حتى تتمكن من مراجعتها لاحقًا.';
      default: return 'Your completed assessments will appear here so you can review them later.';
    }
  }

  String get moodCheckInsAppearHere {
    switch (locale.languageCode) {
      case 'hi': return 'आपके द्वारा लॉग करना शुरू करने के बाद आपकी मनोदशा जाँच यहाँ दिखाई देगी।';
      case 'te': return 'మీరు నమోదు చేయడం ప్రారంభించిన తర్వాత మీ మూడ్ చెక్-ఇన్‌లు ఇక్కడ కనిపిస్తాయి.';
      case 'ta': return 'நீங்கள் பதிவுசெய்யத் தொடங்கிய பிறகு உங்கள் மனநிலை பதிவுகள் இங்கே தோன்றும்.';
      case 'kn': return 'ನೀವು ಲಾಗ್ ಮಾಡಲು ಪ್ರಾರಂಭಿಸಿದ ನಂತರ ನಿಮ್ಮ ಮನಸ್ಥಿತಿ ತಪಾಸಣೆಗಳು ಇಲ್ಲಿ ಕಾಣಿಸಿಕೊಳ್ಳುತ್ತವೆ.';
      case 'ml': return 'ലോഗ് ചെയ്യാൻ തുടങ്ങിയ ശേഷം നിങ്ങളുടെ മൂഡ് വിവരങ്ങൾ ഇവിടെ കാണാം.';
      case 'bn': return 'আপনি সেগুলি লগ করা শুরু করার পরে আপনার মুড চেক-ইনগুলি এখানে প্রদর্শিত হবে।';
      case 'mr': return 'तुम्ही नोंद सुरू केल्यानंतर तुमच्या मूडच्या नोंदी येथे दिसतील.';
      case 'gu': return 'તમે લોગ કરવાનું શરૂ કર્યા પછી તમારા મૂડ ચેક-ઇન્સ અહીં દેખાશે.';
      case 'pa': return 'ਤੁਹਾਡੇ ਲੌਗ ਕਰਨ ਤੋਂ ਬਾਅਦ ਤੁਹਾਡੇ ਮੂਡ ਚੈੱਕ-ਇਨ ਇੱਥੇ ਦਿਖਾਈ ਦੇਣਗੇ।';
      case 'ur': return 'لاگ کرنا شروع کرنے کے بعد آپ کے موڈ چیک ان یہاں ظاہر ہوں گے۔';
      case 'es': return 'Tus registros de estado de ánimo aparecerán aquí después de que comiences a registrarlos.';
      case 'fr': return 'Vos contrôles d\'humeur apparaîtront ici une fois que vous aurez commencé à les enregistrer.';
      case 'de': return 'Ihre Stimmungseinträge werden hier angezeigt, sobald Sie mit dem Erfassen beginnen.';
      case 'pt': return 'Seus registros de humor aparecerão aqui depois que você começar a registrá-los.';
      case 'it': return 'I tuoi controlli dell\'umore appariranno qui dopo che avrai iniziato a registrarli.';
      case 'zh': return '在您开始记录后，您的情绪登记将显示在此处。';
      case 'ja': return '記録を開始すると、気分のチェックインがここに表示されます。';
      case 'ko': return '기록을 시작하면 기분 체크인이 여기에 표시됩니다.';
      case 'ar': return 'ستظهر تسجيلات المزاج هنا بعد البدء في تسجيلها.';
      default: return 'Your mood check-ins will appear here after you start logging them.';
    }
  }

  String get recordedSymptomsAppearHere {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion में आपके द्वारा दर्ज किए गए लक्षण यहाँ दिखाई देंगे।';
      case 'te': return 'CareCompanion లో మీరు నమోదు చేసిన లక్షణాలు ఇక్కడ కనిపిస్తాయి.';
      case 'ta': return 'CareCompanion இல் நீங்கள் பதிவுசெய்யும் அறிகுறிகள் இங்கே தோன்றும்.';
      case 'kn': return 'CareCompanion ನಲ್ಲಿ ನೀವು ದಾಖಲಿಸುವ ಲಕ್ಷಣಗಳು ಇಲ್ಲಿ ಕಾಣಿಸಿಕೊಳ್ಳುತ್ತವೆ.';
      case 'ml': return 'CareCompanion-ൽ നിങ്ങൾ രേഖപ്പെടുത്തുന്ന ലക്ഷണങ്ങൾ ഇവിടെ കാണാം.';
      case 'bn': return 'CareCompanion-এ আপনার রেকর্ড করা লক্ষণগুলি এখানে দেখা যাবে।';
      case 'mr': return 'CareCompanion मध्ये तुम्ही नोंदवलेली लक्षणे येथे दिसतील.';
      case 'gu': return 'CareCompanion માં તમે રેકોર્ડ કરો છો તે લક્ષણો અહીં દેખાશે.';
      case 'pa': return 'CareCompanion ਵਿੱਚ ਤੁਹਾਡੇ ਦੁਆਰਾ ਦਰਜ ਕੀਤੇ ਲੱਛਣ ਇੱਥੇ ਦਿਖਾਈ ਦੇਣਗੇ।';
      case 'ur': return 'CareCompanion میں جو علامات آپ ریکارڈ کریں گے وہ یہاں ظاہر ہوں گی۔';
      case 'es': return 'Los síntomas que registres en CareCompanion aparecerán aquí.';
      case 'fr': return 'Les symptômes que vous enregistrez dans CareCompanion apparaîtront ici.';
      case 'de': return 'Symptome, die Sie in CareCompanion erfassen, werden hier angezeigt.';
      case 'pt': return 'Os sintomas registrados no CareCompanion aparecerão aqui.';
      case 'it': return 'I sintomi registrati in CareCompanion appariranno qui.';
      case 'zh': return '您在 CareCompanion 中记录的症状将显示在此处。';
      case 'ja': return 'CareCompanion で記録した症状がここに表示されます。';
      case 'ko': return 'CareCompanion에 기록한 증상이 여기에 표시됩니다.';
      case 'ar': return 'ستظهر الأعراض التي تسجلها في CareCompanion هنا.';
      default: return 'Symptoms you record in CareCompanion will appear here.';
    }
  }

  String get medicinesAndIntakeRecordsAppearHere {
    switch (locale.languageCode) {
      case 'hi': return 'आपकी दवाएं और सेवन रिकॉर्ड यहाँ दिखाई देंगे।';
      case 'te': return 'మీ మందులు మరియు వినియోగ రికార్డులు ఇక్కడ కనిపిస్తాయి.';
      case 'ta': return 'உங்கள் மருந்துகள் மற்றும் உட்கொள்ளல் பதிவுகள் இங்கே தோன்றும்.';
      case 'kn': return 'ನಿಮ್ಮ ಔಷಧಗಳು ಮತ್ತು ಸೇವನೆಯ ದಾಖಲೆಗಳು ಇಲ್ಲಿ ಕಾಣಿಸಿಕೊಳ್ಳುತ್ತವೆ.';
      case 'ml': return 'നിങ്ങളുടെ മരുന്നുകളും ഉപഭോഗ വിവരങ്ങളും ഇവിടെ കാണാം.';
      case 'bn': return 'আপনার ওষুধ এবং গ্রহণের রেকর্ডগুলি এখানে দেখা যাবে।';
      case 'mr': return 'तुमची औषधे आणि सेवनाच्या नोंदी येथे दिसतील.';
      case 'gu': return 'તમારી દવાઓ અને સેવનના રેકોર્ડ્સ અહીં દેખાશે.';
      case 'pa': return 'ਤੁਹਾਡੀਆਂ ਦਵਾਈਆਂ ਅਤੇ ਸੇਵਨ ਦੇ ਰਿਕਾਰਡ ਇੱਥੇ ਦਿਖਾਈ ਦੇਣਗੇ।';
      case 'ur': return 'آپ کی ادویات اور دوا لینے کے ریکارڈ یہاں ظاہر ہوں گے۔';
      case 'es': return 'Tus medicamentos y registros de tomas aparecerán aquí.';
      case 'fr': return 'Vos médicaments et enregistrements de prise apparaîtront ici.';
      case 'de': return 'Ihre Medikamente und Einnahmedaten werden hier angezeigt.';
      case 'pt': return 'Seus medicamentos e registros de ingestão aparecerão aqui.';
      case 'it': return 'I tuoi farmaci e le cronologie delle assunzioni appariranno qui.';
      case 'zh': return '您的药物和服药记录将显示在此处。';
      case 'ja': return '薬と服薬記録がここに表示されます。';
      case 'ko': return '약물 및 복용 기록이 여기에 표시됩니다.';
      case 'ar': return 'ستظهر أدويتك وسجلات تناول الأدوية هنا.';
      default: return 'Your medicines and intake records will appear here.';
    }
  }

  String get breathingAndSoothingActivitiesAppearHere {
    switch (locale.languageCode) {
      case 'hi': return 'आपके द्वारा उपयोग किए जाने वाले साँस लेने के अभ्यास और शांत करने वाली गतिविधियां यहाँ दिखाई देंगी।';
      case 'te': return 'మీరు ఉపయోగించే శ్వాస వ్యాయామాలు మరియు ప్రశాంతపరిచే కార్యకలాపాలు ఇక్కడ కనిపిస్తాయి.';
      case 'ta': return 'நீங்கள் பயன்படுத்தும் மூச்சுப் பயிற்சிகள் மற்றும் அமைதிப்படுத்தும் நடவடிக்கைகள் இங்கே தோன்றும்.';
      case 'kn': return 'ನೀವು ಬಳಸುವ ಉಸಿರಾಟದ ವ್ಯಾಯಾಮಗಳು ಮತ್ತು ಶಮನಗೊಳಿಸುವ ಚಟುವಟಿಕೆಗಳು ಇಲ್ಲಿ ಕಾಣಿಸಿಕೊಳ್ಳುತ್ತವೆ.';
      case 'ml': return 'നിങ്ങൾ ഉപയോഗിക്കുന്ന ശ്വസന വ്യായാമങ്ങളും ആശ്വാസകരമായ പ്രവർത്തനങ്ങളും ഇവിടെ കാണാം.';
      case 'bn': return 'আপনার ব্যবহৃত শ্বাস-প্রশ্বাসের ব্যায়াম এবং আরামদায়ক কার্যক্রম এখানে দেখা যাবে।';
      case 'mr': return 'तुम्ही वापरलेले श्वासोच्छवासाचे व्यायाम आणि शांत करणाऱ्या हालचाली येथे दिसतील.';
      case 'gu': return 'તમે વાપરો છો તે શ્વાસ લેવાની કસરતો અને શાંત ప్రવૃત્તિઓ અહીં દેખાશે.';
      case 'pa': return 'ਤੁਹਾਡੇ ਦੁਆਰਾ ਵਰਤੇ ਗਏ ਸਾਹ ਲੈਣ ਦੇ ਅਭਿਆਸ ਅਤੇ ਸ਼ਾਂਤ ਕਰਨ ਵਾਲੀਆਂ ਗਤੀਵਿਧੀਆਂ ਇੱਥੇ ਦਿਖਾਈ ਦੇਣਗੀਆਂ।';
      case 'ur': return 'سانس کی مشقیں اور سکون بخش سرگرمیاں جو آپ استعمال کرتے ہیں یہاں ظاہر ہوں گی۔';
      case 'es': return 'Los ejercicios de respiración y actividades relajantes que utilices aparecerán aquí.';
      case 'fr': return 'Les exercices de respiration et activités apaisantes que vous utilisez apparaîtront ici.';
      case 'de': return 'Atemübungen und beruhigende Aktivitäten, die Sie nutzen, werden hier angezeigt.';
      case 'pt': return 'Os exercícios de respiração e atividades relaxantes que você usa aparecerão aqui.';
      case 'it': return 'Gli esercizi di respirazione e le attività rilassanti che utilizzi appariranno qui.';
      case 'zh': return '您使用的呼吸练习和舒缓活动将显示在此处。';
      case 'ja': return '使用した呼吸法やリラックスアクティビティがここに表示されます。';
      case 'ko': return '사용하는 호흡 운동 및 진정 활동이 여기에 표시됩니다.';
      case 'ar': return 'ستظهر تمارين التنفس والأنشطة المهدئة التي تستخدمها هنا.';
      default: return 'Breathing exercises and soothing activities you use will appear here.';
    }
  }

  String get breathingExerciseTitle {
    switch (locale.languageCode) {
      case 'hi': return 'साँस लेने का अभ्यास';
      case 'te': return 'శ్వాస వ్యాయామం';
      case 'ta': return 'மூச்சுப் பயிற்சி';
      case 'kn': return 'ಉಸಿರಾಟದ ವ್ಯಾಯಾಮ';
      case 'ml': return 'ശ്വസന വ്യായാമം';
      case 'bn': return 'শ্বাস-প্রশ্বাসের ব্যায়াম';
      case 'mr': return 'श्वासोच्छवासाचा सराव';
      case 'gu': return 'શ્વાસ લેવાની કસરત';
      case 'pa': return 'ਸਾਹ ਲੈਣ ਦਾ ਅਭਿਆਸ';
      case 'ur': return 'سانس کی مشق';
      case 'es': return 'Ejercicio de respiración';
      case 'fr': return 'Exercice de respiration';
      case 'de': return 'Atemübung';
      case 'pt': return 'Exercício de respiração';
      case 'it': return 'Esercizio di respirazione';
      case 'zh': return '呼吸练习';
      case 'ja': return '呼吸法';
      case 'ko': return '호흡 운동';
      case 'ar': return 'تمرين التنفس';
      default: return 'Breathing Exercise';
    }
  }

  String get soothingSoundTitle {
    switch (locale.languageCode) {
      case 'hi': return 'शांत करने वाली ध्वनि';
      case 'te': return 'ప్రశాంతపరిచే శబ్దం';
      case 'ta': return 'அமைதிப்படுத்தும் ஒலி';
      case 'kn': return 'ಶಮನಗೊಳಿಸುವ ಶಬ್ದ';
      case 'ml': return 'ആശ്വാസകരമായ ശബ്ദം';
      case 'bn': return 'আরামদায়ক শব্দ';
      case 'mr': return 'शांत करणारा आवाज';
      case 'gu': return 'શાંત અવાજ';
      case 'pa': return 'ਸ਼ਾਂਤ ਕਰਨ ਵਾਲੀ ਆਵਾਜ਼';
      case 'ur': return 'سکون بخش آواز';
      case 'es': return 'Sonido relajante';
      case 'fr': return 'Son apaisant';
      case 'de': return 'Beruhigender Klang';
      case 'pt': return 'Som relaxante';
      case 'it': return 'Suono rilassante';
      case 'zh': return '舒缓音乐';
      case 'ja': return 'リラックスサウンド';
      case 'ko': return '진정 사운드';
      case 'ar': return 'صوت مهدئ';
      default: return 'Soothing Sound';
    }
  }

  String get wellbeingActivityTitle {
    switch (locale.languageCode) {
      case 'hi': return 'वेलबीइंग गतिविधि';
      case 'te': return 'క్షేమ కార్యకలాపం';
      case 'ta': return 'நல்வாழ்வு நடவடிக்கை';
      case 'kn': return 'ಕ್ಷೇಮ ಚಟುವಟಿಕೆ';
      case 'ml': return 'ക്ഷേമ പ്രവർത്തനം';
      case 'bn': return 'ওয়েলবিয়িং কার্যক্রম';
      case 'mr': return 'वेलबीइंग हालचाल';
      case 'gu': return 'વેલબીઇંગ પ્રવૃત્તિ';
      case 'pa': return 'ਭਲਾਈ ਗਤੀਵਿਧੀ';
      case 'ur': return 'بہبود کی سرگرمی';
      case 'es': return 'Actividad de bienestar';
      case 'fr': return 'Activité de bien-être';
      case 'de': return 'Wohlbefindensaktivität';
      case 'pt': return 'Atividade de bem-estar';
      case 'it': return 'Attività di benessere';
      case 'zh': return '健康福祉活动';
      case 'ja': return 'ウェルビーイングアクティビティ';
      case 'ko': return '웰빙 활동';
      case 'ar': return 'نشاط العافية';
      default: return 'Wellbeing Activity';
    }
  }

  String get assessmentDetailsTitle {
    switch (locale.languageCode) {
      case 'hi': return 'मूल्यांकन विवरण';
      case 'te': return 'అంచనా వివరాలు';
      case 'ta': return 'மதிப்பீட்டு விவரங்கள்';
      case 'kn': return 'ಮೌಲ್ಯಮಾಪನ ವಿವರಗಳು';
      case 'ml': return 'അസസ്സ്മെന്റ് വിവരങ്ങൾ';
      case 'bn': return 'মূল্যায়ন বিবরণ';
      case 'mr': return 'मूल्यमापन तपशील';
      case 'gu': return 'મૂલ્યાંકન વિગતો';
      case 'pa': return 'ਮੁਲਾਂਕਣ ਵੇਰਵੇ';
      case 'ur': return 'تشخیص کی تفصیلات';
      case 'es': return 'Detalles de la evaluación';
      case 'fr': return 'Détails de l\'évaluation';
      case 'de': return 'Bewertungsdetails';
      case 'pt': return 'Detalhes da avaliação';
      case 'it': return 'Dettagli della valutazione';
      case 'zh': return '评估详情';
      case 'ja': return '評価の詳細';
      case 'ko': return '평가 세부 정보';
      case 'ar': return 'تفاصيل التقييم';
      default: return 'Assessment Details';
    }
  }

  String get recordedAnswersTitle {
    switch (locale.languageCode) {
      case 'hi': return 'दर्ज उत्तर';
      case 'te': return 'నమోదైన సమాధానాలు';
      case 'ta': return 'பதிவுசெய்யப்பட்ட பதில்கள்';
      case 'kn': return 'ದಾಖಲಾದ ಉತ್ತರಗಳು';
      case 'ml': return 'രേഖപ്പെടുത്തിയ ഉത്തരങ്ങൾ';
      case 'bn': return 'রেকর্ড করা উত্তরসমূহ';
      case 'mr': return 'नोंदवलेली उत्तरे';
      case 'gu': return 'રેકોર્ડ કરેલા જવાબો';
      case 'pa': return 'ਰਿਕਾਰਡ ਕੀਤੇ ਜਵਾਬ';
      case 'ur': return 'ریکارڈ شدہ جوابات';
      case 'es': return 'Respuestas registradas';
      case 'fr': return 'Réponses enregistrées';
      case 'de': return 'Aufgezeichnete Antworten';
      case 'pt': return 'Respostas registradas';
      case 'it': return 'Risposte registrate';
      case 'zh': return '已记录的回答';
      case 'ja': return '記録された回答';
      case 'ko': return '기록된 답변';
      case 'ar': return 'الإجابات المسجلة';
      default: return 'Recorded Answers';
    }
  }

  String get notRecordedLabel {
    switch (locale.languageCode) {
      case 'hi': return 'दर्ज नहीं किया गया';
      case 'te': return 'నమోదు కాలేదు';
      case 'ta': return 'பதிவு செய்யப்படவில்லை';
      case 'kn': return 'ದಾಖಲಾಗಿಲ್ಲ';
      case 'ml': return 'രേഖപ്പെടുത്തിയിട്ടില്ല';
      case 'bn': return 'রেকর্ড করা হয়নি';
      case 'mr': return 'नोंदवले नाही';
      case 'gu': return 'રેકોર્ડ થયેલ નથી';
      case 'pa': return 'ਰਿਕਾਰਡ ਨਹੀਂ ਕੀਤਾ ਗਿਆ';
      case 'ur': return 'ریکارڈ نہیں ہوا';
      case 'es': return 'No registrado';
      case 'fr': return 'Non enregistré';
      case 'de': return 'Nicht erfasst';
      case 'pt': return 'Não registrado';
      case 'it': return 'Non registrato';
      case 'zh': return '未记录';
      case 'ja': return '未記録';
      case 'ko': return '기록되지 않음';
      case 'ar': return 'غير مسجل';
      default: return 'Not recorded';
    }
  }

  String get noneSelectedLabel {
    switch (locale.languageCode) {
      case 'hi': return 'कोई चयनित नहीं';
      case 'te': return 'ఏదీ ఎంచుకోలేదు';
      case 'ta': return 'எதுவும் தேர்ந்தெடுக்கப்படவில்லை';
      case 'kn': return 'ಯಾವುದನ್ನೂ ಆಯ್ಕೆ ಮಾಡಲಾಗಿಲ್ಲ';
      case 'ml': return 'ഒന്നും തിരഞ്ഞെടുത്തിട്ടില്ല';
      case 'bn': return 'কোনোটি নির্বাচিত নয়';
      case 'mr': return 'काहीही निवडले नाही';
      case 'gu': return 'કોઈ પસંદ કરેલ નથી';
      case 'pa': return 'ਕੋਈ ਚੁਣਿਆ ਨਹੀਂ ਗਿਆ';
      case 'ur': return 'کوئی منتخب نہیں کیا گیا';
      case 'es': return 'Ninguno seleccionado';
      case 'fr': return 'Aucun sélectionné';
      case 'de': return 'Keine ausgewählt';
      case 'pt': return 'Nenhum selecionado';
      case 'it': return 'Nessuno selezionato';
      case 'zh': return '未选择';
      case 'ja': return '未選択';
      case 'ko': return '선택 안 됨';
      case 'ar': return 'لم يتم تحديد أي شيء';
      default: return 'None selected';
    }
  }

  String get resultLabel {
    switch (locale.languageCode) {
      case 'hi': return 'परिणाम';
      case 'te': return 'ఫలితం';
      case 'ta': return 'முடிவு';
      case 'kn': return 'ಫಲಿತಾಂಶ';
      case 'ml': return 'ഫലം';
      case 'bn': return 'ফলাফল';
      case 'mr': return 'निकाल';
      case 'gu': return 'પરિણામ';
      case 'pa': return 'ਨਤੀਜਾ';
      case 'ur': return 'نتیجہ';
      case 'es': return 'Resultado';
      case 'fr': return 'Résultat';
      case 'de': return 'Ergebnis';
      case 'pt': return 'Resultado';
      case 'it': return 'Risultato';
      case 'zh': return '结果';
      case 'ja': return '結果';
      case 'ko': return '결과';
      case 'ar': return 'النتيجة';
      default: return 'Result';
    }
  }

  String get recordedScoreLabel {
    switch (locale.languageCode) {
      case 'hi': return 'दर्ज स्कोर';
      case 'te': return 'నమోదైన స్కోరు';
      case 'ta': return 'பதிவு செய்யப்பட்ட மதிப்பெண்';
      case 'kn': return 'ದಾಖಲಾದ ಅಂಕ';
      case 'ml': return 'രേഖപ്പെടുത്തിയ സ്കോർ';
      case 'bn': return 'রেকর্ড করা স্কোর';
      case 'mr': return 'नोंदवलेला स्कोअर';
      case 'gu': return 'રેકોર્ડ કરેલ સ્કોર';
      case 'pa': return 'ਰਿਕਾਰਡ ਕੀਤਾ ਸਕੋਰ';
      case 'ur': return 'ریکارڈ شدہ اسکور';
      case 'es': return 'Puntuación registrada';
      case 'fr': return 'Score enregistré';
      case 'de': return 'Aufgezeichneter Wert';
      case 'pt': return 'Pontuação registrada';
      case 'it': return 'Punteggio registrato';
      case 'zh': return '记录的分数';
      case 'ja': return '記録されたスコア';
      case 'ko': return '기록된 점수';
      case 'ar': return 'النتيجة المسجلة';
      default: return 'Recorded Score';
    }
  }

  String get informationLabel {
    switch (locale.languageCode) {
      case 'hi': return 'जानकारी';
      case 'te': return 'సమాచారం';
      case 'ta': return 'தகவல்';
      case 'kn': return 'ಮಾಹಿತಿ';
      case 'ml': return 'വിവരങ്ങൾ';
      case 'bn': return 'তথ্য';
      case 'mr': return 'माहिती';
      case 'gu': return 'માહિતી';
      case 'pa': return 'ਜਾਣਕਾਰੀ';
      case 'ur': return 'معلومات';
      case 'es': return 'Información';
      case 'fr': return 'Information';
      case 'de': return 'Information';
      case 'pt': return 'Informação';
      case 'it': return 'Informazione';
      case 'zh': return '信息';
      case 'ja': return '情報';
      case 'ko': return '정보';
      case 'ar': return 'معلومات';
      default: return 'Information';
    }
  }

  String get noAnswersRecordedForAssessment {
    switch (locale.languageCode) {
      case 'hi': return 'इस मूल्यांकन के लिए कोई व्यक्तिगत उत्तर दर्ज नहीं किए गए थे।';
      case 'te': return 'ఈ అంచనా కోసం వ్యక్తిగత సమాధానాలు నమోదు చేయబడలేదు.';
      case 'ta': return 'இந்த மதிப்பீட்டிற்கு தனிப்பட்ட பதில்கள் எதுவும் பதிவு செய்யப்படவில்லை.';
      case 'kn': return 'ಈ ಮೌಲ್ಯಮಾಪನಕ್ಕಾಗಿ ಯಾವುದೇ ವೈಯಕ್ತಿಕ ಉತ್ತರಗಳನ್ನು ದಾಖಲಿಸಲಾಗಿಲ್ಲ.';
      case 'ml': return 'ഈ അസസ്സ്മെന്റിനായി വ്യക്തിഗത ഉത്തരങ്ങളൊന്നും രേഖപ്പെടുത്തിയിട്ടില്ല.';
      case 'bn': return 'এই মূল্যায়নের জন্য কোনো স্বতন্ত্র উত্তর রেকর্ড করা হয়নি।';
      case 'mr': return 'या मूल्यमापनासाठी कोणतीही वैयक्तिक उत्तरे नोंदवली गेली नाहीत.';
      case 'gu': return 'આ મૂલ્યાંકન માટે કોઈ પણ વ્યક્તિગત જવાબો રેકોર્ડ કરવામાં આવ્યા નથી.';
      case 'pa': return 'ਇਸ ਮੁਲਾਂਕਣ ਲਈ ਕੋਈ ਵੀ ਵਿਅਕਤੀਗਤ ਜਵਾਬ ਰਿਕਾਰਡ ਨਹੀਂ ਕੀਤਾ ਗਿਆ ਸੀ।';
      case 'ur': return 'اس تشخیص کے لیے کوئی انفرادی جوابات ریکارڈ نہیں کیے گئے تھے۔';
      case 'es': return 'No se registraron respuestas individuales para esta evaluación.';
      case 'fr': return 'Aucune réponse individuelle n\'a été enregistrée pour cette évaluation.';
      case 'de': return 'Für diese Bewertung wurden keine einzelnen Antworten aufgezeichnet.';
      case 'pt': return 'Nenhuma resposta individual foi registrada para esta avaliação.';
      case 'it': return 'Nessuna risposta individuale è stata registrata per questa valutazione.';
      case 'zh': return '未为此评估记录单独的回答。';
      case 'ja': return 'この評価に対する個別の回答は記録されていません。';
      case 'ko': return '이 평가에 대해 개별 답변이 기록되지 않았습니다.';
      case 'ar': return 'لم يتم تسجيل إجابات فردية لهذا التقييم.';
      default: return 'No individual answers were recorded for this assessment.';
    }
  }

  String get moodCheckInsTitle {
    switch (locale.languageCode) {
      case 'hi': return 'मनोदशा जाँच';
      case 'te': return 'మూడ్ చెక్-ఇన్లు';
      case 'ta': return 'மனநிலை பதிவுகள்';
      case 'kn': return 'ಮನಸ್ಥಿತಿ ತಪಾಸಣೆಗಳು';
      case 'ml': return 'മൂഡ് ചെക്ക്-ഇന്നുകൾ';
      case 'bn': return 'মুড চেক-ইন';
      case 'mr': return 'मूड नोंदी';
      case 'gu': return 'મૂડ ચેક-ઇન્સ';
      case 'pa': return 'ਮੂਡ ਚੈੱਕ-ਇਨ';
      case 'ur': return 'موڈ چیک ان';
      case 'es': return 'Registros de estado de ánimo';
      case 'fr': return 'Suivis d\'humeur';
      case 'de': return 'Stimmungs-Check-ins';
      case 'pt': return 'Registros de humor';
      case 'it': return 'Controlli dell\'umore';
      case 'zh': return '情绪打卡';
      case 'ja': return '気分チェックイン';
      case 'ko': return '기분 체크인';
      case 'ar': return 'تسجيلات المزاج';
      default: return 'Mood Check-ins';
    }
  }

  String get moodNotRecorded {
    switch (locale.languageCode) {
      case 'hi': return 'मनोदशा दर्ज नहीं की गई';
      case 'te': return 'మూడ్ నమోదు కాలేదు';
      case 'ta': return 'மனநிலை பதிவு செய்யப்படவில்லை';
      case 'kn': return 'ಮನಸ್ಥಿತಿ ದಾಖಲಾಗಿಲ್ಲ';
      case 'ml': return 'മൂഡ് രേഖപ്പെടുത്തിയിട്ടില്ല';
      case 'bn': return 'মুড রেকর্ড করা হয়নি';
      case 'mr': return 'मूड नोंदवला नाही';
      case 'gu': return 'મૂડ રેકોર્ડ થયેલ નથી';
      case 'pa': return 'ਮੂਡ ਰਿਕਾਰਡ ਨਹੀਂ ਕੀਤਾ ਗਿਆ';
      case 'ur': return 'موڈ ریکارڈ نہیں ہوا';
      case 'es': return 'Estado de ánimo no registrado';
      case 'fr': return 'Humeur non enregistrée';
      case 'de': return 'Stimmung nicht erfasst';
      case 'pt': return 'Humor não registrado';
      case 'it': return 'Umore non registrato';
      case 'zh': return '未记录情绪';
      case 'ja': return '気分が記録されていません';
      case 'ko': return '기분이 기록되지 않음';
      case 'ar': return 'المزاج غير مسجل';
      default: return 'Mood not recorded';
    }
  }

  String get logSymptomsButton {
    switch (locale.languageCode) {
      case 'hi': return 'लक्षण दर्ज करें';
      case 'te': return 'లక్షణాలను నమోదు చేయండి';
      case 'ta': return 'அறிகுறிகளைப் பதிவுசெய்';
      case 'kn': return 'ಲಕ್ಷಣಗಳನ್ನು ದಾಖಲಿಸಿ';
      case 'ml': return 'ലക്ഷണങ്ങൾ രേഖപ്പെടുത്തുക';
      case 'bn': return 'লক্ষণগুলি লিখুন';
      case 'mr': return 'लक्षणे नोंदवा';
      case 'gu': return 'લક્ષણો રેકોર્ડ કરો';
      case 'pa': return 'ਲੱਛਣ ਦਰਜ ਕਰੋ';
      case 'ur': return 'علامات درج کریں';
      case 'es': return 'Registrar síntomas';
      case 'fr': return 'Enregistrer les symptômes';
      case 'de': return 'Symptome erfassen';
      case 'pt': return 'Registrar sintomas';
      case 'it': return 'Registra sintomi';
      case 'zh': return '记录症状';
      case 'ja': return '症状を記録';
      case 'ko': return '증상 기록';
      case 'ar': return 'تسجيل الأعراض';
      default: return 'Log Symptoms';
    }
  }

  String get symptomEntriesTitle {
    switch (locale.languageCode) {
      case 'hi': return 'लक्षण प्रविष्टियां';
      case 'te': return 'లక్షణాల నమోదులు';
      case 'ta': return 'அறிகுறி பதிவுகள்';
      case 'kn': return 'ಲಕ್ಷಣ ನಮೂದುಗಳು';
      case 'ml': return 'ലക്ഷണ രേഖപ്പെടുത്തലുകൾ';
      case 'bn': return 'লক্ষণ এন্ট্রি';
      case 'mr': return 'लक्षणे नोंदी';
      case 'gu': return 'લક્ષણ એન્ટ્રીઓ';
      case 'pa': return 'ਲੱਛਣ ਐਂਟਰੀਆਂ';
      case 'ur': return 'علامات کی انٹریز';
      case 'es': return 'Entradas de síntomas';
      case 'fr': return 'Entrées de symptômes';
      case 'de': return 'Symptomeinträge';
      case 'pt': return 'Entradas de sintomas';
      case 'it': return 'Voci dei sintomi';
      case 'zh': return '症状条目';
      case 'ja': return '症状のエントリ';
      case 'ko': return '증상 항목';
      case 'ar': return 'إدخالات الأعراض';
      default: return 'Symptom Entries';
    }
  }

  String get waterEntriesTitle {
    switch (locale.languageCode) {
      case 'hi': return 'जल प्रविष्टियां';
      case 'te': return 'నీటి నమోదులు';
      case 'ta': return 'நீர் அருந்துதல் பதிவுகள்';
      case 'kn': return 'ನೀರಿನ ನಮೂದುಗಳು';
      case 'ml': return 'വെള്ളം കുടിച്ചതിന്റെ വിവരങ്ങൾ';
      case 'bn': return 'জল এন্ট্রি';
      case 'mr': return 'पाण्याच्या नोंदी';
      case 'gu': return 'પાણીની એન્ટ્રીઓ';
      case 'pa': return 'ਪਾਣੀ ਦੀਆਂ ਐਂਟਰੀਆਂ';
      case 'ur': return 'پانی کی انٹریز';
      case 'es': return 'Entradas de agua';
      case 'fr': return 'Entrées d\'eau';
      case 'de': return 'Wassereinträge';
      case 'pt': return 'Entradas de água';
      case 'it': return 'Voci di acqua';
      case 'zh': return '饮水记录条目';
      case 'ja': return '水分補給のエントリ';
      case 'ko': return '수분 항목';
      case 'ar': return 'إدخالات الماء';
      default: return 'Water Entries';
    }
  }

  String get manageMyMedicinesButton {
    switch (locale.languageCode) {
      case 'hi': return 'मेरी दवाओं का प्रबंधन करें';
      case 'te': return 'నా మందులను నిర్వహించండి';
      case 'ta': return 'என் மருந்துகளை நிர்வகிக்கவும்';
      case 'kn': return 'ನನ್ನ ಔಷಧಿಗಳನ್ನು ನಿರ್ವಹಿಸಿ';
      case 'ml': return 'എന്റെ മരുന്നുകൾ കൈകാര്യം ചെയ്യുക';
      case 'bn': return 'আমার ওষুধগুলি পরিচালনা করুন';
      case 'mr': return 'माझ्या औषधांचे व्यवस्थापन करा';
      case 'gu': return 'મારી દવાઓનું સંચાલન કરો';
      case 'pa': return 'ਮੇਰੀਆਂ ਦਵਾਈਆਂ ਦਾ ਪ੍ਰਬੰਧਨ ਕਰੋ';
      case 'ur': return 'میری ادویات کا نظم کریں';
      case 'es': return 'Gestionar mis medicamentos';
      case 'fr': return 'Gérer mes médicaments';
      case 'de': return 'Meine Medikamente verwalten';
      case 'pt': return 'Gerenciar meus medicamentos';
      case 'it': return 'Gestisci i miei farmaci';
      case 'zh': return '管理我的药物';
      case 'ja': return '薬を管理';
      case 'ko': return '내 약물 관리';
      case 'ar': return 'إدارة أدويتي';
      default: return 'Manage My Medicines';
    }
  }

  String get myMedicinesTitle {
    switch (locale.languageCode) {
      case 'hi': return 'मेरी दवाएं';
      case 'te': return 'నా మందులు';
      case 'ta': return 'என் மருந்துகள்';
      case 'kn': return 'ನನ್ನ ಔಷಧಿಗಳು';
      case 'ml': return 'എന്റെ മരുന്നുകൾ';
      case 'bn': return 'আমার ওষুধ';
      case 'mr': return 'माझी औषधे';
      case 'gu': return 'મારી દવાઓ';
      case 'pa': return 'ਮੇਰੀਆਂ ਦਵਾਈਆਂ';
      case 'ur': return 'میری ادویات';
      case 'es': return 'Mis medicamentos';
      case 'fr': return 'Mes médicaments';
      case 'de': return 'Meine Medikamente';
      case 'pt': return 'Meus medicamentos';
      case 'it': return 'I miei farmaci';
      case 'zh': return '我的药物';
      case 'ja': return '私の薬';
      case 'ko': return '내 약물';
      case 'ar': return 'أدويتي';
      default: return 'My Medicines';
    }
  }

  String scheduledTimeLabel(String time) {
    switch (locale.languageCode) {
      case 'hi': return 'निर्धारित समय: $time';
      case 'te': return 'షెడ్యూల్ చేయబడింది: $time';
      case 'ta': return 'திட்டமிடப்பட்டது: $time';
      case 'kn': return 'ನಿಗದಿತ সময়: $time';
      case 'ml': return 'ക്രമീകരിച്ച സമയം: $time';
      case 'bn': return 'নির্ধারিত সময়: $time';
      case 'mr': return 'वेळ निश्चित: $time';
      case 'gu': return 'સમય નિર્ધારિત: $time';
      case 'pa': return 'ਨਿਰਧਾਰਿਤ ਸਮਾਂ: $time';
      case 'ur': return 'شیڈول شدہ: $time';
      case 'es': return 'Programado: $time';
      case 'fr': return 'Programmé : $time';
      case 'de': return 'Geplant: $time';
      case 'pt': return 'Agendado: $time';
      case 'it': return 'Programmato: $time';
      case 'zh': return '计划时间：$time';
      case 'ja': return '予定時刻: $time';
      case 'ko': return '예정: $time';
      case 'ar': return 'المجدول: $time';
      default: return 'Scheduled: $time';
    }
  }

  String get noIntakeRecordsYet {
    switch (locale.languageCode) {
      case 'hi': return 'अभी तक सेवन का कोई रिकॉर्ड नहीं';
      case 'te': return 'ఇంకా ఎలాంటి వినియోగ రికార్డులు లేవు';
      case 'ta': return 'இதுவரை உட்கொள்ளல் பதிவுகள் இல்லை';
      case 'kn': return 'ಇನ್ನೂ ಯಾವುದೇ ಸೇವನೆಯ ದಾಖಲೆಗಳಿಲ್ಲ';
      case 'ml': return 'ഉപഭോഗ വിവരങ്ങൾ ഇതുവരെയില്ല';
      case 'bn': return 'এখনও কোনো গ্রহণের রেকর্ড নেই';
      case 'mr': return 'अद्याप सेवनाची कोणतीही नोंद नाही';
      case 'gu': return 'હજી સુધી સેવનના કોઈ રેકોર્ડ નથી';
      case 'pa': return 'ਅਜੇ ਤੱਕ ਸੇਵਨ ਦਾ ਕੋਈ ਰਿਕਾਰਡ ਨਹੀਂ';
      case 'ur': return 'ابھی تک دوا لینے کا کوئی ریکارڈ نہیں';
      case 'es': return 'Aún no hay registros de tomas';
      case 'fr': return 'Pas encore d\'enregistrement de prise';
      case 'de': return 'Noch keine Einnahmeaufzeichnungen';
      case 'pt': return 'Nenhum registro de ingestão ainda';
      case 'it': return 'Nessun registro di assunzione ancora';
      case 'zh': return '尚无服药记录';
      case 'ja': return '服薬記録はまだありません';
      case 'ko': return '아직 복용 기록이 없습니다';
      case 'ar': return 'لا توجد سجلات تناول بعد';
      default: return 'No intake records yet';
    }
  }

  String get intakeRecordsDesc {
    switch (locale.languageCode) {
      case 'hi': return 'ली गई और छूटी हुई दवाओं की घटनाएं यहां उनकी तारीख और समय के साथ दिखाई देंगी।';
      case 'te': return 'తీసుకున్న మరియు తప్పిపోయిన మందుల సంఘటనలు వాటి తేదీ మరియు సమయంతో ఇక్కడ కనిపిస్తాయి.';
      case 'ta': return 'எடுத்துக்கொண்ட மற்றும் தவறவிட்ட மருந்து நிகழ்வுகள் அவற்றின் தேதி மற்றும் நேரத்துடன் இங்கே தோன்றும்.';
      case 'kn': return 'ತೆಗೆದುಕೊಂಡ ಮತ್ತು ತಪ್ಪಿಸಿಕೊಂಡ ಔಷಧಿ ಘಟನೆಗಳು ಅವುಗಳ ದಿನಾಂಕ ಮತ್ತು ಸಮಯದೊಂದಿಗೆ ಇಲ್ಲಿ ಕಾಣಿಸಿಕೊಳ್ಳುತ್ತವೆ.';
      case 'ml': return 'കഴിച്ചതും കഴിക്കാൻ വിട്ടുപോയതുമായ മരുന്നുകളുടെ വിവരങ്ങൾ തീയതിയും സമയവും സഹിതം ഇവിടെ കാണാം.';
      case 'bn': return 'নেওয়া এবং মিস করা ওষুধের ঘটনাগুলি তাদের তারিখ এবং সময় সহ এখানে প্রদর্শিত হবে।';
      case 'mr': return 'घेतलेली आणि चुकलेली औषधांची माहिती त्यांच्या तारीख आणि वेळेसह येथे दिसेल.';
      case 'gu': return 'લીધેલી અને ચૂકી ગયેલી દવાની ઘટનાઓ તેમની તારીખ અને સમય સાથે અહીં દેખાશે.';
      case 'pa': return 'ਲਈਆਂ ਗਈਆਂ ਅਤੇ ਛੁੱਟੀਆਂ ਦਵਾਈਆਂ ਦੀਆਂ ਘਟਨਾਵਾਂ ਇੱਥੇ ਉਨ੍ਹਾਂ ਦੀ ਮਿਤੀ ਅਤੇ ਸਮੇਂ ਨਾਲ ਦਿਖਾਈ ਦੇਣਗੀਆਂ।';
      case 'ur': return 'لی گئی اور چھوٹی ہوئی ادویات کے واقعات ان کی تاریخ اور وقت کے ساتھ یہاں ظاہر ہوں گے۔';
      case 'es': return 'Los eventos de medicamentos tomados y omitidos aparecerán aquí con su fecha y hora.';
      case 'fr': return 'Les événements de médicaments pris et manqués apparaîtront ici avec leur date et heure.';
      case 'de': return 'Eingenommene und verpasste Medikamente werden hier mit Datum und Uhrzeit angezeigt.';
      case 'pt': return 'Os eventos de medicamentos tomados e esquecidos aparecerão aqui com data e hora.';
      case 'it': return 'Gli eventi di farmaci assunti e saltati appariranno qui con la loro data e ora.';
      case 'zh': return '已服和漏服的药物记录将与日期和时间一起显示在此处。';
      case 'ja': return '服用および飲み忘れた薬の記録が日時とともにここに表示されます。';
      case 'ko': return '복용한 약물과 거른 약물 기록이 날짜 및 시간과 함께 여기에 표시됩니다.';
      case 'ar': return 'ستظهر أحداث الأدوية المتناولة والفيائتة هنا مع تاريخها ووقتها.';
      default: return 'Taken and missed medication events will appear here with their date and time.';
    }
  }

  String get medicationIntakeTitle {
    switch (locale.languageCode) {
      case 'hi': return 'दवा का सेवन';
      case 'te': return 'మందుల వినియోగం';
      case 'ta': return 'மருந்து உட்கொள்ளல்';
      case 'kn': return 'ಔಷಧಿ ಸೇವನೆ';
      case 'ml': return 'മരുന്ന് കഴിക്കൽ';
      case 'bn': return 'ওষুধ গ্রহণ';
      case 'mr': return 'औषध सेवन';
      case 'gu': return 'દવાનું સેવન';
      case 'pa': return 'ਦਵਾਈ ਦਾ ਸੇਵਨ';
      case 'ur': return 'دوا کا استعمال';
      case 'es': return 'Toma de medicamentos';
      case 'fr': return 'Prise de médicaments';
      case 'de': return 'Medikamenteneinnahme';
      case 'pt': return 'Ingestão de medicamentos';
      case 'it': return 'Assunzione farmaci';
      case 'zh': return '服药记录';
      case 'ja': return '服薬';
      case 'ko': return '약물 복용';
      case 'ar': return 'ناول الدواء';
      default: return 'Medication Intake';
    }
  }

  String get takenLabel {
    switch (locale.languageCode) {
      case 'hi': return 'ली गई';
      case 'te': return 'తీసుకున్నారు';
      case 'ta': return 'எடுத்துக்கொண்டது';
      case 'kn': return 'ತೆಗೆದುಕೊಳ್ಳಲಾಗಿದೆ';
      case 'ml': return 'കഴിച്ചു';
      case 'bn': return 'গৃহীত';
      case 'mr': return 'घेतले';
      case 'gu': return 'લીધેલ';
      case 'pa': return 'ਲਈ ਗਈ';
      case 'ur': return 'لی گئی';
      case 'es': return 'Tomado';
      case 'fr': return 'Pris';
      case 'de': return 'Eingenommen';
      case 'pt': return 'Tomado';
      case 'it': return 'Assunto';
      case 'zh': return '已服';
      case 'ja': return '服用済み';
      case 'ko': return '복용함';
      case 'ar': return 'تم التناول';
      default: return 'Taken';
    }
  }

  String get missedLabel {
    switch (locale.languageCode) {
      case 'hi': return 'छूट गई';
      case 'te': return 'తప్పిపోయింది';
      case 'ta': return 'தவறியது';
      case 'kn': return 'ತಪ್ಪಿಸಿಕೊಂಡಿದೆ';
      case 'ml': return 'വിട്ടുപോയി';
      case 'bn': return 'মিস হয়েছে';
      case 'mr': return 'चुकले';
      case 'gu': return 'ચૂકી ગયા';
      case 'pa': return 'ਖੁੰਝ ਗਈ';
      case 'ur': return 'چھوٹ گئی';
      case 'es': return 'Omitido';
      case 'fr': return 'Manqué';
      case 'de': return 'Verpasst';
      case 'pt': return 'Esquecido';
      case 'it': return 'Saltato';
      case 'zh': return '漏服';
      case 'ja': return '飲み忘れ';
      case 'ko': return '거름';
      case 'ar': return 'فائت';
      default: return 'Missed';
    }
  }

  String get wellbeingActivitiesTitle {
    switch (locale.languageCode) {
      case 'hi': return 'वेलबीइंग गतिविधियां';
      case 'te': return 'క్షేమ కార్యకలాపాలు';
      case 'ta': return 'நல்வாழ்வு நடவடிக்கைகள்';
      case 'kn': return 'ಕ್ಷೇಮ ಚಟುವಟಿಕೆಗಳು';
      case 'ml': return 'ക്ഷേമ പ്രവർത്തനങ്ങൾ';
      case 'bn': return 'ওয়েলবিয়িং কার্যক্রম';
      case 'mr': return 'वेलबीइंग हालचाली';
      case 'gu': return 'વેલબીઇંગ પ્રવૃત્તિઓ';
      case 'pa': return 'ਭਲਾਈ ਗਤੀਵਿਧੀਆਂ';
      case 'ur': return 'بہبود کی سرگرمیاں';
      case 'es': return 'Actividades de bienestar';
      case 'fr': return 'Activités de bien-être';
      case 'de': return 'Wohlbefindensaktivitäten';
      case 'pt': return 'Atividades de bem-estar';
      case 'it': return 'Attività di benessere';
      case 'zh': return '健康福祉活动';
      case 'ja': return 'ウェルビーイングアクティビティ';
      case 'ko': return '웰빙 활동';
      case 'ar': return 'أنشطة العافية';
      default: return 'Wellbeing Activities';
    }
  }

  String get breathingExercisesSection {
    switch (locale.languageCode) {
      case 'hi': return 'साँस लेने के अभ्यास';
      case 'te': return 'శ్వాస వ్యాయామాలు';
      case 'ta': return 'மூச்சுப் பயிற்சிகள்';
      case 'kn': return 'ಉಸಿರಾಟದ ವ್ಯಾಯಾಮಗಳು';
      case 'ml': return 'ശ്വസന വ്യായാമങ്ങൾ';
      case 'bn': return 'শ্বাস-প্রশ্বাসের ব্যায়াম';
      case 'mr': return 'श्वासोच्छवासाचे सराव';
      case 'gu': return 'શ્વાસ લેવાની કસરતો';
      case 'pa': return 'ਸਾਹ ਲੈਣ ਦੇ ਅਭਿਆਸ';
      case 'ur': return 'سانس کی مشقیں';
      case 'es': return 'Ejercicios de respiración';
      case 'fr': return 'Exercices de respiration';
      case 'de': return 'Atemübungen';
      case 'pt': return 'Exercícios de respiração';
      case 'it': return 'Esercizi di respirazione';
      case 'zh': return '呼吸练习';
      case 'ja': return '呼吸法';
      case 'ko': return '호흡 운동';
      case 'ar': return 'تمارين التنفس';
      default: return 'Breathing Exercises';
    }
  }

  String get soothingSoundsSection {
    switch (locale.languageCode) {
      case 'hi': return 'शांत करने वाली ध्वनियां';
      case 'te': return 'ప్రశాంతపరిచే శబ్దాలు';
      case 'ta': return 'அமைதிப்படுத்தும் ஒலிகள்';
      case 'kn': return 'ಶಮನಗೊಳಿಸುವ ಶಬ್ದಗಳು';
      case 'ml': return 'ആശ്വാസകരമായ ശബ്ദങ്ങൾ';
      case 'bn': return 'আরামদায়ক শব্দসমূহ';
      case 'mr': return 'शांत करणारे आवाज';
      case 'gu': return 'શાંત અવાજો';
      case 'pa': return 'ਸ਼ਾਂਤ ਕਰਨ ਵਾਲੀਆਂ ਆਵਾਜ਼ਾਂ';
      case 'ur': return 'سکون بخش آوازیں';
      case 'es': return 'Sonidos relajantes';
      case 'fr': return 'Sons apaisants';
      case 'de': return 'Beruhigende Klänge';
      case 'pt': return 'Sons relaxantes';
      case 'it': return 'Suoni rilassanti';
      case 'zh': return '舒缓声音';
      case 'ja': return 'リラックスサウンド';
      case 'ko': return '진정 사운드';
      case 'ar': return 'أصوات مهدئة';
      default: return 'Soothing Sounds';
    }
  }

  String get completedLabel {
    switch (locale.languageCode) {
      case 'hi': return 'पूर्ण';
      case 'te': return 'పూర్తయింది';
      case 'ta': return 'முடிந்தது';
      case 'kn': return 'ಪೂರ್ಣಗೊಂಡಿದೆ';
      case 'ml': return 'പൂർത്തിയായി';
      case 'bn': return 'সম্পন্ন';
      case 'mr': return 'पूर्ण झाले';
      case 'gu': return 'પૂર્ણ થયું';
      case 'pa': return 'ਪੂਰਾ ਹੋਇਆ';
      case 'ur': return 'مکمل';
      case 'es': return 'Completado';
      case 'fr': return 'Terminé';
      case 'de': return 'Abgeschlossen';
      case 'pt': return 'Concluído';
      case 'it': return 'Completato';
      case 'zh': return '已完成';
      case 'ja': return '完了';
      case 'ko': return '완료됨';
      case 'ar': return 'مكتمل';
      default: return 'Completed';
    }
  }

  String get stoppedEarlyLabel {
    switch (locale.languageCode) {
      case 'hi': return 'जल्दी रोक दिया गया';
      case 'te': return 'ముందే ఆపివేయబడింది';
      case 'ta': return 'முன்னதாகவே நிறுத்தப்பட்டது';
      case 'kn': return 'ಬೇಗನೆ ನಿಲ್ಲಿಸಲಾಗಿದೆ';
      case 'ml': return 'നേരത്തെ നിർത്തി';
      case 'bn': return 'আগে বন্ধ করা হয়েছে';
      case 'mr': return 'लवकर थांबवले';
      case 'gu': return 'વહેલું બંધ કર્યું';
      case 'pa': return 'ਜਲਦੀ ਰੋਕਿਆ ਗਿਆ';
      case 'ur': return 'جلدی روک دیا گیا';
      case 'es': return 'Detenido antes de tiempo';
      case 'fr': return 'Arrêté plus tôt';
      case 'de': return 'Vorzeitig beendet';
      case 'pt': return 'Interrompido antes';
      case 'it': return 'Interrotto prima';
      case 'zh': return '提前停止';
      case 'ja': return '途中終了';
      case 'ko': return '조기 중단됨';
      case 'ar': return 'توقف مبكرًا';
      default: return 'Stopped early';
    }
  }

  String get tryAgainButton {
    switch (locale.languageCode) {
      case 'hi': return 'पुनः प्रयास करें';
      case 'te': return 'మళ్ళీ ప్రయత్నించండి';
      case 'ta': return 'மீண்டும் முயற்சிக்கவும்';
      case 'kn': return 'ಮತ್ತೊಮ್ಮೆ ಪ್ರಯತ್ನಿಸಿ';
      case 'ml': return 'വീണ്ടും ശ്രമിക്കുക';
      case 'bn': return 'আবার চেষ্টা করুন';
      case 'mr': return 'पुन्हा प्रयत्न करा';
      case 'gu': return 'ફરી પ્રયાસ કરો';
      case 'pa': return 'ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ';
      case 'ur': return 'دوبارہ کوشش کریں';
      case 'es': return 'Intentar de nuevo';
      case 'fr': return 'Réessayer';
      case 'de': return 'Erneut versuchen';
      case 'pt': return 'Tentar novamente';
      case 'it': return 'Riprova';
      case 'zh': return '重试';
      case 'ja': return '再試行';
      case 'ko': return '다시 시도';
      case 'ar': return 'إعادة المحاولة';
      default: return 'Try Again';
    }
  }

  String get previousAssessmentsTitle {
    switch (locale.languageCode) {
      case 'hi': return 'पिछले मूल्यांकन';
      case 'te': return 'మునుపటి అంచనాలు';
      case 'ta': return 'முந்தைய மதிப்பீடுகள்';
      case 'kn': return 'ಹಿಂದಿನ ಮೌಲ್ಯಮಾಪನಗಳು';
      case 'ml': return 'മുൻ അസസ്സ്മെന്റുകൾ';
      case 'bn': return 'পূর্ববর্তী মূল্যায়ন';
      case 'mr': return 'मागील मूल्यमापन';
      case 'gu': return 'અગાઉના મૂલ્યાંકનો';
      case 'pa': return 'ਪਿਛਲੇ ਮੁਲਾਂਕਣ';
      case 'ur': return 'پچھلے جائزے';
      case 'es': return 'Evaluaciones anteriores';
      case 'fr': return 'Évaluations précédentes';
      case 'de': return 'Frühere Bewertungen';
      case 'pt': return 'Avaliações anteriores';
      case 'it': return 'Valutazioni precedenti';
      case 'zh': return '以往的评估';
      case 'ja': return '過去の評価';
      case 'ko': return '이전 평가';
      case 'ar': return 'التقييمات السابقة';
      default: return 'Previous Assessments';
    }
  }

  String get assessmentCompletedLabel {
    switch (locale.languageCode) {
      case 'hi': return 'मूल्यांकन पूरा हुआ';
      case 'te': return 'అంచనా పూర్తయింది';
      case 'ta': return 'மதிப்பீடு முடிந்தது';
      case 'kn': return 'ಮೌಲ್ಯಮಾಪನ ಪೂರ್ಣಗೊಂಡಿದೆ';
      case 'ml': return 'അസസ്സ്മെന്റ് പൂർത്തിയായി';
      case 'bn': return 'মূল্যায়ন সম্পন্ন';
      case 'mr': return 'मूल्यमापन पूर्ण झाले';
      case 'gu': return 'મૂલ્યાંકન પૂર્ણ થયું';
      case 'pa': return 'ਮੁਲਾਂਕਣ ਪੂਰਾ ਹੋਇਆ';
      case 'ur': return 'تشخیص مکمل ہو گئی';
      case 'es': return 'Evaluación completada';
      case 'fr': return 'Évaluation terminée';
      case 'de': return 'Bewertung abgeschlossen';
      case 'pt': return 'Avaliação concluída';
      case 'it': return 'Valutazione completata';
      case 'zh': return '评估已完成';
      case 'ja': return '評価完了';
      case 'ko': return '평가 완료됨';
      case 'ar': return 'اكتمل التقييم';
      default: return 'Assessment completed';
    }
  }

  String get unableToLoadHealthHistory {
    switch (locale.languageCode) {
      case 'hi': return 'अभी आपका स्वास्थ्य इतिहास लोड करने में असमर्थ।';
      case 'te': return 'ప్రస్తుతం మీ ఆరోగ్య చరిత్రను లోడ్ చేయడం సాధ్యపడలేదు.';
      case 'ta': return 'இப்போது உங்கள் சுகாதார வரலாற்றை ஏற்ற முடியவில்லை.';
      case 'kn': return 'ಈಗ ನಿಮ್ಮ ಆರೋಗ್ಯ ಇತಿಹಾಸವನ್ನು ಲೋಡ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗುತ್ತಿಲ್ಲ.';
      case 'ml': return 'നിങ്ങളുടെ ആരോഗ്യ വിവരങ്ങൾ ഇപ്പോൾ ലഭ്യമാക്കാൻ സാധിക്കുന്നില്ല.';
      case 'bn': return 'এখন আপনার স্বাস্থ্য ইতিহাস লোড করতে অক্ষম।';
      case 'mr': return 'सध्या तुमचा आरोग्य इतिहास लोड करण्यात अक्षम.';
      case 'gu': return 'હમણાં તમારો સ્વાસ્થ્ય ઇતિહાસ લોડ કરવામાં અસમર્થ.';
      case 'pa': return 'ਹੁਣੇ ਤੁਹਾਡੀ ਸਿਹਤ ਦਾ ਇਤਿਹਾਸ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਮਰੱਥ।';
      case 'ur': return 'فی الحال آپ کی صحت کی ہسٹری لوڈ کرنے میں ناکام۔';
      case 'es': return 'No se puede cargar tu historial de salud en este momento.';
      case 'fr': return 'Impossible de charger votre historique de santé pour le moment.';
      case 'de': return 'Ihr Gesundheitsverlauf kann derzeit nicht geladen werden.';
      case 'pt': return 'Não foi possível carregar seu histórico de saúde agora.';
      case 'it': return 'Impossibile caricare la cronologia sanitaria in questo momento.';
      case 'zh': return '目前无法加载您的健康历史记录。';
      case 'ja': return '現在、健康履歴を読み込めません。';
      case 'ko': return '지금은 건강 기록을 불러올 수 없습니다.';
      case 'ar': return 'تعذر تحميل سجلك الصحي حاليًا.';
      default: return 'Unable to load your health history right now.';
    }
  }

  String get signInToViewAssessmentHistory {
    switch (locale.languageCode) {
      case 'hi': return 'कृपया अपना मूल्यांकन इतिहास देखने के लिए साइन इन करें।';
      case 'te': return 'దయచేసి మీ అంచనా చరిత్రను చూడటానికి సైన్ ఇన్ చేయండి.';
      case 'ta': return 'உங்கள் மதிப்பீட்டு வரலாற்றைப் பார்க்க உள்நுழையவும்.';
      case 'kn': return 'ನಿಮ್ಮ ಮೌಲ್ಯಮಾಪನ ಇತಿಹಾಸವನ್ನು ವೀಕ್ಷಿಸಲು ದಯವಿಟ್ಟು ಸೈನ್ ಇನ್ ಮಾಡಿ.';
      case 'ml': return 'നിങ്ങളുടെ അസസ്സ്മെന്റ് ചരിത്രം കാണുന്നതിന് ദയവായി സൈൻ ഇൻ ചെയ്യുക.';
      case 'bn': return 'আপনার মূল্যায়ন ইতিহাস দেখতে অনুগ্রহ করে সাইন ইন করুন।';
      case 'mr': return 'कृपया तुमचा मूल्यमापन इतिहास पाहण्यासाठी साइन इन करा.';
      case 'gu': return 'તમારો મૂલ્યાંકન ઇતિહાસ જોવા માટે કૃપા કરીને સાઇન ઇન કરો.';
      case 'pa': return 'ਕਿਰਪਾ ਕਰਕੇ ਆਪਣੇ ਮੁਲਾਂਕਣ ਦਾ ਇਤਿਹਾਸ ਦੇਖਣ ਲਈ ਸਾਈਨ ਇਨ ਕਰੋ।';
      case 'ur': return 'اپنی تشخیص کی ہسٹری دیکھنے کے لیے براہ کرم سائن ان کریں۔';
      case 'es': return 'Por favor inicia sesión para ver tu historial de evaluaciones.';
      case 'fr': return 'Veuillez vous connecter pour voir votre historique d\'évaluations.';
      case 'de': return 'Bitte melden Sie sich an, um Ihren Bewertungsverlauf anzuzeigen.';
      case 'pt': return 'Por favor, entre para ver seu histórico de avaliações.';
      case 'it': return 'Accedi per visualizzare la cronologia delle valutazioni.';
      case 'zh': return '请登录以查看您的评估历史。';
      case 'ja': return '評価履歴を表示するにはサインインしてください。';
      case 'ko': return '평가 기록을 보려면 로그인하세요.';
      case 'ar': return 'يرجى تسجيل الدخول لعرض سجل التقييمات الخاص بك.';
      default: return 'Please sign in to view your assessment history.';
    }
  }

  String get signInToViewMoodHistory {
    switch (locale.languageCode) {
      case 'hi': return 'कृपया अपनी मनोदशा का इतिहास देखने के लिए साइन इन करें।';
      case 'te': return 'దయచేసి మీ మూడ్ చరిత్రను చూడటానికి సైన్ ఇన్ చేయండి.';
      case 'ta': return 'உங்கள் மனநிலை வரலாற்றைப் பார்க்க உள்நுழையவும்.';
      case 'kn': return 'ನಿಮ್ಮ ಮನಸ್ಥಿತಿ ಇತಿಹಾಸವನ್ನು ವೀಕ್ಷಿಸಲು ದಯವಿಟ್ಟು ಸೈನ್ ಇನ್ ಮಾಡಿ.';
      case 'ml': return 'നിങ്ങളുടെ മൂഡ് വിവരങ്ങൾ കാണുന്നതിന് ദയവായി സൈൻ ഇൻ ചെയ്യുക.';
      case 'bn': return 'আপনার মুড ইতিহাস দেখতে অনুগ্রহ করে সাইন ইন করুন।';
      case 'mr': return 'कृपया तुमचा मूड इतिहास पाहण्यासाठी साइन इन करा.';
      case 'gu': return 'તમારો મૂડ ઇતિહાસ જોવા માટે કૃપા કરીને સાઇન ઇન કરો.';
      case 'pa': return 'ਕਿਰਪਾ ਕਰਕੇ ਆਪਣੇ ਮੂਡ ਦਾ ਇਤਿਹਾਸ ਦੇਖਣ ਲਈ ਸਾਈਨ ਇਨ ਕਰੋ।';
      case 'ur': return 'اپنی موڈ کی ہسٹری دیکھنے کے لیے براہ کرم سائن ان کریں۔';
      case 'es': return 'Por favor inicia sesión para ver tu historial de estado de ánimo.';
      case 'fr': return 'Veuillez vous connecter pour voir votre historique d\'humeur.';
      case 'de': return 'Bitte melden Sie sich an, um Ihren Stimmungsverlauf anzuzeigen.';
      case 'pt': return 'Por favor, entre para ver seu histórico de humor.';
      case 'it': return 'Accedi per visualizzare la cronologia dell\'umore.';
      case 'zh': return '请登录以查看您的情绪记录。';
      case 'ja': return '気分履歴を表示するにはサインインしてください。';
      case 'ko': return '기분 기록을 보려면 로그인하세요.';
      case 'ar': return 'يرجى تسجيل الدخول لعرض سجل المزاج الخاص بك.';
      default: return 'Please sign in to view your mood history.';
    }
  }

  // ============================================================
  // SETTINGS & PROFILE GETTERS (BATCH 2 - PART 2)
  // ============================================================

  String get selfExamsCategoryTitle {
    switch (locale.languageCode) {
      case 'hi': return 'स्वयं परीक्षा';
      case 'te': return 'స్వయం పరీక్షలు';
      case 'ta': return 'சுய பரிசோதனைகள்';
      case 'kn': return 'ಸ್ವಯಂ ಪರೀಕ್ಷೆಗಳು';
      case 'ml': return 'സ്വയം പരിശോധനകൾ';
      case 'bn': return 'স্বয়ং পরীক্ষা';
      case 'mr': return 'स्वयं तपासणी';
      case 'gu': return 'સ્વયં પરીક્ષણો';
      case 'pa': return 'ਸਵੈ-ਜਾਂਚ';
      case 'ur': return 'خود معائنہ';
      case 'es': return 'Autoexámenes';
      case 'fr': return 'Auto-examens';
      case 'de': return 'Selbstuntersuchungen';
      case 'pt': return 'Autoexames';
      case 'it': return 'Autoesami';
      case 'zh': return '自我检查';
      case 'ja': return 'セルフチェック';
      case 'ko': return '자가 검진';
      case 'ar': return 'الفحوصات الذاتية';
      default: return 'Self Exams';
    }
  }

  String get selfExamsCategoryDesc {
    switch (locale.languageCode) {
      case 'hi': return 'पूर्ण की गई स्तन आत्म-परीक्षाओं के रिकॉर्ड।';
      case 'te': return 'పూర్తయిన రొమ్ము స్వయం పరీక్షల రికార్డులు.';
      case 'ta': return 'நிறைவடைந்த மார்பக சுய பரிசோதனைகளின் பதிவுகள்.';
      case 'kn': return 'ಪೂರ್ಣಗೊಂಡ ಸ್ತನ ಸ್ವಯಂ-ಪರೀಕ್ಷೆಗಳ ದಾಖಲೆಗಳು.';
      case 'ml': return 'പൂർത്തിയാക്കിയ സ്തന സ്വയം പരിശോധനകളുടെ വിവരങ്ങൾ.';
      case 'bn': return 'সম্পন্ন স্তন স্ব-পরীক্ষার রিকর্ড।';
      case 'mr': return 'पूर्ण झालेल्या स्तन स्वयं-तपासणीच्या नोंदी.';
      case 'gu': return 'પૂર્ણ થયેલ સ્તન સ્વયં પરીક્ષણોના રેકોર્ડ.';
      case 'pa': return 'ਪੂਰੀਆਂ ਹੋਈਆਂ ਛਾਤੀ ਦੀਆਂ ਸਵੈ-ਜਾਂਚਾਂ ਦੇ ਰਿਕਾਰਡ।';
      case 'ur': return 'چھاتی کے خود معائنے کا ریکارڈ۔';
      case 'es': return 'Registros de autoexámenes mamarios completados.';
      case 'fr': return 'Examens d\'auto-examen des seins terminés.';
      case 'de': return 'Aufzeichnungen durchgeführter Brust-Selbstuntersuchungen.';
      case 'pt': return 'Registros de autoexames de mama concluídos.';
      case 'it': return 'Registrazioni di autoesami del seno completati.';
      case 'zh': return '已完成的乳房自检记录。';
      case 'ja': return '完了した乳房セルフチェックの記録。';
      case 'ko': return '완료된 유방 자가 검진 기록.';
      case 'ar': return 'سجلات الفحص الذاتي للثدي المكتملة.';
      default: return 'Records of completed breast self-examinations.';
    }
  }

  String get mindfulnessCategoryTitle {
    switch (locale.languageCode) {
      case 'hi': return 'माइंडफुलनेस सत्र';
      case 'te': return 'మైండ్‌ఫుల్‌నెస్ సెషన్‌లు';
      case 'ta': return 'மனநிறைவு அமர்வுகள்';
      case 'kn': return 'ಮೈಂಡ್‌ಫುಲ್‌ನೆಸ್ ಅವಧಿಗಳು';
      case 'ml': return 'മൈൻഡ്ഫുൾനസ് സെഷനുകൾ';
      case 'bn': return 'মাইন্ডফুলনেস সেশন';
      case 'mr': return 'माइंडफुलनेस सत्रे';
      case 'gu': return 'માઇન્ડફુલનેસ સત્રો';
      case 'pa': return 'ਮਾਈਂਡਫੁੱਲਨੈੱਸ ਸੈਸ਼ਨ';
      case 'ur': return 'مائنڈفلنس سیشنز';
      case 'es': return 'Sesiones de atención plena';
      case 'fr': return 'Sessions de pleine conscience';
      case 'de': return 'Achtsamkeitssitzungen';
      case 'pt': return 'Sessões de atenção plena';
      case 'it': return 'Sessioni di consapevolezza';
      case 'zh': return '正念练习';
      case 'ja': return 'マインドフルネスセッション';
      case 'ko': return '마음챙김 세션';
      case 'ar': return 'جلسات اليقظة الذهنية';
      default: return 'Mindfulness Sessions';
    }
  }

  String get mindfulnessCategoryDesc {
    switch (locale.languageCode) {
      case 'hi': return 'पूर्ण किए गए सांस लेने के व्यायाम और विश्राम सत्र।';
      case 'te': return 'పూర్తయిన శ్వాస వ్యాయామాలు మరియు సడలింపు సెషన్‌లు.';
      case 'ta': return 'நிறைவடைந்த மூச்சுப் பயிற்சிகள் மற்றும் தளர்வு அமர்வுகள்.';
      case 'kn': return 'ಪೂರ್ಣಗೊಂಡ ಉಸಿರಾಟದ ವ್ಯಾಯಾಮಗಳು ಮತ್ತು ವಿಶ್ರಾಂತಿ ಅವಧಿಗಳು.';
      case 'ml': return 'പൂർത്തിയാക്കിയ ശ്വസന വ്യായാമങ്ങളും വിശ്രമ സെഷനുകളും.';
      case 'bn': return 'সম্পন্ন শ্বাসকষ্টের ব্যায়াম এবং রিল্যাক্সেশন সেশন।';
      case 'mr': return 'पूर्ण झालेले श्वासोच्छवासाचे व्यायाम आणि आराम सत्रे.';
      case 'gu': return 'પૂર્ણ થયેલ શ્વાસ લેવાની કસરતો અને આરામ સત્રો.';
      case 'pa': return 'ਪੂਰੇ ਕੀਤੇ ਸਾਹ ਦੇ ਅਭਿਆਸ ਅਤੇ ਆਰਾਮ ਦੇ ਸੈਸ਼ਨ।';
      case 'ur': return 'سانس کی مشقیں اور ریلیکسیشن سیشنز۔';
      case 'es': return 'Ejercicios de respiración y sesiones de relajación completados.';
      case 'fr': return 'Exercices de respiration et séances de relaxation terminés.';
      case 'de': return 'Abgeschlossene Atemübungen und Entspannungssitzungen.';
      case 'pt': return 'Exercícios de respiração e sessões de relaxamento concluídos.';
      case 'it': return 'Esercizi di respirazione e sessioni di rilassamento completati.';
      case 'zh': return '已完成的呼吸练习和放松身心活动。';
      case 'ja': return '完了した呼吸法やリラクゼーションセッション。';
      case 'ko': return '완료된 호흡 운동 및 휴식 세션.';
      case 'ar': return 'تمارِين التنفس وجلسات الاسترخاء المكتملة.';
      default: return 'Completed breathing exercises and relaxation sessions.';
    }
  }

  String get moodCheckInsCategoryTitle {
    switch (locale.languageCode) {
      case 'hi': return 'मूड चेक-इन';
      case 'te': return 'మూడ్ చెక్-ఇన్‌లు';
      case 'ta': return 'மனநிலை சோதனைகள்';
      case 'kn': return 'ಮೂಡ್ ಚೆಕ್-ಇನ್‌ಗಳು';
      case 'ml': return 'മൂഡ് ചെക്ക്-ഇന്നുകൾ';
      case 'bn': return 'মুড চেক-ইন';
      case 'mr': return 'मूड चेक-इन्स';
      case 'gu': return 'મૂડ ચેક-ઇન્સ';
      case 'pa': return 'ਮੂਡ ਚੈੱਕ-ਇਨ';
      case 'ur': return 'موڈ چیک اِنز';
      case 'es': return 'Registros de estado de ánimo';
      case 'fr': return 'Suivi de l\'humeur';
      case 'de': return 'Stimmungs-Check-ins';
      case 'pt': return 'Registros de humor';
      case 'it': return 'Monitoraggio dell\'umore';
      case 'zh': return '情绪打卡';
      case 'ja': return '気分チェックイン';
      case 'ko': return '기분 체크인';
      case 'ar': return 'تسجيلات المزاج';
      default: return 'Mood Check-ins';
    }
  }

  String get moodCheckInsCategoryDesc {
    switch (locale.languageCode) {
      case 'hi': return 'सहेजे गए भावनात्मक चेक-इन और मूड लॉग।';
      case 'te': return 'సేవ్ చేసిన భావోద్వేగ చెక్-ఇన్‌లు మరియు మూడ్ లాగ్‌లు.';
      case 'ta': return 'சேமிக்கப்பட்ட உணர்ச்சி சோதனைகள் மற்றும் மனநிலை பதிவுகள்.';
      case 'kn': return 'ಉಳಿಸಲಾದ ಭಾವನಾತ್ಮಕ ಚೆಕ್-ಇನ್‌ಗಳು ಮತ್ತು ಮೂಡ್ ಲಾಗ್‌ಗಳು.';
      case 'ml': return 'സേവ് ചെയ്ത വൈകാരിക ചെക്ക്-ഇന്നുകളും മൂഡ് ലോഗുകളും.';
      case 'bn': return 'সংরক্ষিত আবেগগত চেক-ইন এবং মুড লগ।';
      case 'mr': return 'जतन केलेल्या भावनिक नोंदी आणि मूड लॉग.';
      case 'gu': return 'સાચવેલ ભાવનાત્મક ચેક-ઇન્સ અને મૂડ લૉગ્સ.';
      case 'pa': return 'ਸੰਭਾਲੇ ਗਏ ਭਾਵਨਾਤਮਕ ਚੈੱਕ-ਇਨ ਅਤੇ ਮੂਡ ਲੌਗ।';
      case 'ur': return 'محفوظ شدہ جذباتی چیک اِنز اور موڈ لاگز۔';
      case 'es': return 'Registros emocionales y de estado de ánimo guardados.';
      case 'fr': return 'Enregistrements d\'humeur et contrôles émotionnels sauvegardés.';
      case 'de': return 'Gespeicherte emotionale Check-ins und Stimmungsprotokolle.';
      case 'pt': return 'Check-ins emocionais e diários de humor salvos.';
      case 'it': return 'Registrazioni emotive e dell\'umore salvate.';
      case 'zh': return '已保存的情感打卡与情绪日志。';
      case 'ja': return '保存された感情チェックインと気分ログ。';
      case 'ko': return '저장된 감정 체크인 및 기분 기록.';
      case 'ar': return 'تسجيلات المزاج والعواطف المحفوظة.';
      default: return 'Saved emotional check-ins and mood logs.';
    }
  }

  String get waterIntakeCategoryTitle {
    switch (locale.languageCode) {
      case 'hi': return 'जल सेवन';
      case 'te': return 'నీటి వినియోగం';
      case 'ta': return 'நீர் அருந்துதல்';
      case 'kn': return 'ನೀರಿನ ಪ್ರಮಾಣ';
      case 'ml': return 'വെള്ളം കുടിക്കുന്നത്';
      case 'bn': return 'জল গ্রহণ';
      case 'mr': return 'पाणी सेवन';
      case 'gu': return 'પાણીનું સેવન';
      case 'pa': return 'ਪਾਣੀ ਦਾ ਸੇਵਨ';
      case 'ur': return 'پانی کی مقدار';
      case 'es': return 'Consumo de agua';
      case 'fr': return 'Consommation d\'eau';
      case 'de': return 'Wasseraufnahme';
      case 'pt': return 'Consumo de água';
      case 'it': return 'Assunzione di acqua';
      case 'zh': return '饮水量';
      case 'ja': return '水分摂取';
      case 'ko': return '수분 섭취';
      case 'ar': return 'تناول الماء';
      default: return 'Water Intake';
    }
  }

  String get waterIntakeCategoryDesc {
    switch (locale.languageCode) {
      case 'hi': return 'दर्ज किए गए दैनिक जल स्तर के रिकॉर्ड।';
      case 'te': return 'నమోదైన రోజువారీ నీటి వినియోగ రికార్డులు.';
      case 'ta': return 'பதிவு செய்யப்பட்ட தினசரி நீர் அருந்தும் பதிவுகள்.';
      case 'kn': return 'ದಾಖಲಾದ ದೈನಂದಿನ ನೀರಿನ ಸೇವನೆ ದಾಖಲೆಗಳು.';
      case 'ml': return 'രേഖപ്പെടുത്തിയ പ്രതിദിന ജലാംശം വിവരങ്ങൾ.';
      case 'bn': return 'রেকর্ড করা দৈনন্দিন জল গ্রহণের রিকর্ড।';
      case 'mr': return 'नोंदवलेले दैनंदिन पाणी सेवनाचे रेकॉर्ड.';
      case 'gu': return 'રેકોર્ડ થયેલ દૈનિક હાઇડ્રેશન રેકોર્ડ્સ.';
      case 'pa': return 'ਰਿਕਾਰਡ ਕੀਤੇ ਰੋਜ਼ਾਨਾ ਪਾਣੀ ਦੇ ਸੇਵਨ ਦੇ ਰਿਕਾਰਡ।';
      case 'ur': return 'روزانہ کی ہائیڈریشن کے ریکارڈ۔';
      case 'es': return 'Registros de hidratación diaria guardados.';
      case 'fr': return 'Historique de consommation d\'eau quotidienne.';
      case 'de': return 'Protokollierte tägliche Flüssigkeitsaufnahme.';
      case 'pt': return 'Registros diários de hidratação.';
      case 'it': return 'Registrazioni di idratazione giornaliera.';
      case 'zh': return '每日饮水记录。';
      case 'ja': return '毎日の水分補給の記録。';
      case 'ko': return '일일 수분 섭취 기록.';
      case 'ar': return 'سجلات تناول الماء اليومية المسجلة.';
      default: return 'Logged daily hydration records.';
    }
  }

  String get noHealthHistoryRecorded {
    switch (locale.languageCode) {
      case 'hi': return 'अभी तक कोई स्वास्थ्य इतिहास दर्ज नहीं किया गया है।';
      case 'te': return 'ఇంకా ఎటువంటి ఆరోగ్య చరిత్ర నమోదు కాలేదు.';
      case 'ta': return 'இதுவரை எந்த சுகாதார வரலாறும் பதிவு செய்யப்படவில்லை.';
      case 'kn': return 'ಇನ್ನೂ ಯಾವುದೇ ಆರೋಗ್ಯ ಇತಿಹಾಸ ದಾಖಲಾಗಿಲ್ಲ.';
      case 'ml': return 'ആരോഗ്യ ചരിത്രമൊന്നും ഇതുവരെ രേഖപ്പെടുത്തിയിട്ടില്ല.';
      case 'bn': return 'এখনও কোনো স্বাস্থ্য ইতিহাস রেকর্ড করা হয়নি।';
      case 'mr': return 'अद्याप कोणताही आरोग्य इतिहास नोंदवलेला नाही.';
      case 'gu': return 'હજી સુધી કોઈ સ્વાસ્થ્ય ઇતિહાસ રેકોર્ડ થયો નથી.';
      case 'pa': return 'ਅਜੇ ਤੱਕ ਕੋਈ ਸਿਹਤ ਇਤਿਹਾਸ ਰਿਕਾਰਡ ਨਹੀਂ ਕੀਤਾ ਗਿਆ।';
      case 'ur': return 'ابھی تک صحت کی کوئی ہسٹری ریکارڈ نہیں کی گئی۔';
      case 'es': return 'Aún no se ha registrado historial de salud.';
      case 'fr': return 'Aucun historique de santé enregistré pour le moment.';
      case 'de': return 'Noch kein Gesundheitsverlauf aufgezeichnet.';
      case 'pt': return 'Nenhum histórico de saúde registrado ainda.';
      case 'it': return 'Nessuna cronologia sanitaria ancora registrata.';
      case 'zh': return '尚无健康历史记录。';
      case 'ja': return '健康履歴はまだ記録されていません。';
      case 'ko': return '기록된 건강 기록이 없습니다.';
      case 'ar': return 'لم يتم تسجيل أي سجل صحي بعد.';
      default: return 'No health history recorded yet.';
    }
  }

  String get completedActivitiesWillAppear {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion पर पूर्ण की गई गतिविधियां यहां दिखाई देंगी।';
      case 'te': return 'CareCompanion లో పూర్తయిన కార్యకలాపాలు ఇక్కడ కనిపిస్తాయి.';
      case 'ta': return 'CareCompanion இல் நிறைவடைந்த நடவடிக்கைகள் இங்கே தோன்றும்.';
      case 'kn': return 'CareCompanion ನಲ್ಲಿ ಪೂರ್ಣಗೊಂಡ ಚಟುವಟಿಕೆಗಳು ಇಲ್ಲಿ ಕಾಣಿಸಿಕೊಳ್ಳುತ್ತವೆ.';
      case 'ml': return 'CareCompanion-ൽ പൂർത്തിയാക്കിയ പ്രവർത്തനങ്ങൾ ഇവിടെ കാണാം.';
      case 'bn': return 'CareCompanion-এ সম্পন্ন করা কার্যক্রমগুলি এখানে প্রদর্শিত হবে।';
      case 'mr': return 'CareCompanion वर पूर्ण झालेल्या हालचाली येथे दिसतील.';
      case 'gu': return 'CareCompanion માં પૂર્ણ થયેલી પ્રવૃત્તિઓ અહીં દેખાશે.';
      case 'pa': return 'CareCompanion \'ਤੇ ਪੂਰੀਆਂ ਕੀਤੀਆਂ ਗਤੀਵਿਧੀਆਂ ਇੱਥੇ ਦਿਖਾਈ ਦੇਣਗੀਆਂ।';
      case 'ur': return 'CareCompanion میں مکمل کی گئی سرگرمیاں یہاں ظاہر ہوں گی۔';
      case 'es': return 'Las actividades completadas en CareCompanion aparecerán aquí.';
      case 'fr': return 'Les activités complétées dans CareCompanion apparaîtront ici.';
      case 'de': return 'In CareCompanion abgeschlossene Aktivitäten werden hier angezeigt.';
      case 'pt': return 'As atividades concluídas no CareCompanion aparecerão aqui.';
      case 'it': return 'Le attività completate in CareCompanion appariranno qui.';
      case 'zh': return '在 CareCompanion 中完成的活动将显示在此处。';
      case 'ja': return 'CareCompanion で完了したアクティビティがここに表示されます。';
      case 'ko': return 'CareCompanion에서 완료된 활동이 여기에 표시됩니다.';
      case 'ar': return 'ستظهر الأنشطة المكتملة عبر CareCompanion هنا.';
      default: return 'Completed activities across CareCompanion will appear here.';
    }
  }

  String durationSeconds(int sec) {
    switch (locale.languageCode) {
      case 'hi': return '$sec सेकंड';
      case 'te': return '$sec సెకెన్లు';
      case 'ta': return '$sec வினாடிகள்';
      case 'kn': return '$sec ಸೆಕೆಂಡುಗಳು';
      case 'ml': return '$sec സെക്കന്റ്';
      case 'bn': return '$sec সেকেন্ড';
      case 'mr': return '$sec सेकंद';
      case 'gu': return '$sec સેકન્ડ';
      case 'pa': return '$sec ਸਕਿੰਟ';
      case 'ur': return '$sec سیکنڈ';
      case 'es': return '$sec seg';
      case 'fr': return '$sec sec';
      case 'de': return '$sec Sek.';
      case 'pt': return '$sec seg';
      case 'it': return '$sec sec';
      case 'zh': return '$sec 秒';
      case 'ja': return '$sec 秒';
      case 'ko': return '$sec 초';
      case 'ar': return '$sec ثانية';
      default: return '$sec sec';
    }
  }

  String durationMinutes(int min) {
    switch (locale.languageCode) {
      case 'hi': return '$min मिनट';
      case 'te': return '$min నిమిషాలు';
      case 'ta': return '$min நிமிடங்கள்';
      case 'kn': return '$min ನಿಮಿಷಗಳು';
      case 'ml': return '$min മിനിറ്റ്';
      case 'bn': return '$min মিনিট';
      case 'mr': return '$min मिनिटे';
      case 'gu': return '$min મિનિટ';
      case 'pa': return '$min ਮਿੰਟ';
      case 'ur': return '$min منٹ';
      case 'es': return '$min min';
      case 'fr': return '$min min';
      case 'de': return '$min Min.';
      case 'pt': return '$min min';
      case 'it': return '$min min';
      case 'zh': return '$min 分钟';
      case 'ja': return '$min 分';
      case 'ko': return '$min 분';
      case 'ar': return '$min دقيقة';
      default: return '$min min';
    }
  }

  String waterAmountMl(int ml) {
    switch (locale.languageCode) {
      case 'hi': return '$ml मिलीलीटर';
      case 'te': return '$ml మి.లీ';
      case 'ta': return '$ml மி.லி';
      case 'kn': return '$ml ಮಿ.ಲೀ';
      case 'ml': return '$ml മി.ലി';
      case 'bn': return '$ml মি.লি.';
      case 'mr': return '$ml मि.ली.';
      case 'gu': return '$ml મિલી';
      case 'pa': return '$ml ਮਿ.ਲੀ.';
      case 'ur': return '$ml ملی لیٹر';
      case 'es': return '$ml ml';
      case 'fr': return '$ml ml';
      case 'de': return '$ml ml';
      case 'pt': return '$ml ml';
      case 'it': return '$ml ml';
      case 'zh': return '$ml 毫升';
      case 'ja': return '$ml ml';
      case 'ko': return '$ml ml';
      case 'ar': return '$ml مل';
      default: return '$ml ml';
    }
  }

  String moodScoreFormat(int score) {
    switch (locale.languageCode) {
      case 'hi': return 'मूड स्कोर: $score/5';
      case 'te': return 'మూడ్ స్కోరు: $score/5';
      case 'ta': return 'மனநிலை மதிப்பெண்: $score/5';
      case 'kn': return 'ಮೂಡ್ ಸ್ಕೋರ್: $score/5';
      case 'ml': return 'മൂഡ് സ്കോർ: $score/5';
      case 'bn': return 'মুড স্কোর: $score/5';
      case 'mr': return 'मूड स्कोर: $score/5';
      case 'gu': return 'મૂડ સ્કોર: $score/5';
      case 'pa': return 'ਮੂਡ ਸਕੋਰ: $score/5';
      case 'ur': return 'موڈ اسکور: $score/5';
      case 'es': return 'Puntuación de humor: $score/5';
      case 'fr': return 'Score d\'humeur : $score/5';
      case 'de': return 'Stimmungswert: $score/5';
      case 'pt': return 'Pontuação de humor: $score/5';
      case 'it': return 'Punteggio umore: $score/5';
      case 'zh': return '心情分数：$score/5';
      case 'ja': return '気分スコア: $score/5';
      case 'ko': return '기분 점수: $score/5';
      case 'ar': return 'درجة المزاج: $score/5';
      default: return 'Mood score: $score/5';
    }
  }

  String get selfExamCompletedTitle {
    switch (locale.languageCode) {
      case 'hi': return 'स्तन आत्म-परीक्षा पूर्ण';
      case 'te': return 'స్వయం పరీక్ష పూర్తయింది';
      case 'ta': return 'சுய பரிசோதனை முடிந்தது';
      case 'kn': return 'ಸ್ವಯಂ ಪರೀಕ್ಷೆ ಪೂರ್ಣಗೊಂಡಿದೆ';
      case 'ml': return 'സ്വയം പരിശോധന പൂർത്തിയായി';
      case 'bn': return 'স্ব-পরীক্ষা সম্পন্ন হয়েছে';
      case 'mr': return 'स्वयं तपासणी पूर्ण झाली';
      case 'gu': return 'સ્વયં પરીક્ષણ પૂર્ણ';
      case 'pa': return 'ਸਵੈ-ਜਾਂਚ ਪੂਰੀ ਹੋਈ';
      case 'ur': return 'خود معائنہ مکمل';
      case 'es': return 'Autoexamen completado';
      case 'fr': return 'Auto-examen terminé';
      case 'de': return 'Selbstuntersuchung abgeschlossen';
      case 'pt': return 'Autoexame concluído';
      case 'it': return 'Autoesame completato';
      case 'zh': return '自我检查已完成';
      case 'ja': return 'セルフチェック完了';
      case 'ko': return '자가 검진 완료';
      case 'ar': return 'اكتمال الفحص الذاتي';
      default: return 'Self Exam Completed';
    }
  }

  String get mindfulnessSessionTitle {
    switch (locale.languageCode) {
      case 'hi': return 'माइंडफुलनेस सत्र';
      case 'te': return 'మైండ్‌ఫుల్‌నెస్ సెషన్';
      case 'ta': return 'மனநிறைவு அமர்வு';
      case 'kn': return 'ಮೈಂಡ್‌ಫುಲ್‌ನೆಸ್ ಅವಧಿ';
      case 'ml': return 'മൈൻഡ്ഫുൾനസ് സെഷൻ';
      case 'bn': return 'মাইন্ডফুলনেস সেশন';
      case 'mr': return 'माइंडफुलनेस सत्र';
      case 'gu': return 'માઇન્ડફુલનેસ સત્ર';
      case 'pa': return 'ਮਾਈਂਡਫੁੱਲਨੈੱਸ ਸੈਸ਼ਨ';
      case 'ur': return 'مائنڈفلنس سیشن';
      case 'es': return 'Sesión de atención plena';
      case 'fr': return 'Session de pleine conscience';
      case 'de': return 'Achtsamkeitssitzung';
      case 'pt': return 'Sessão de atenção plena';
      case 'it': return 'Sessione di consapevolezza';
      case 'zh': return '正念练习';
      case 'ja': return 'マインドフルネスセッション';
      case 'ko': return '마음챙김 세션';
      case 'ar': return 'جلسة اليقظة الذهنية';
      default: return 'Mindfulness Session';
    }
  }

  String get moodCheckInTitle {
    switch (locale.languageCode) {
      case 'hi': return 'मूड चेक-इन';
      case 'te': return 'మూడ్ చెక్-ఇన్';
      case 'ta': return 'மனநிலை சோதனை';
      case 'kn': return 'ಮೂಡ್ ಚೆಕ್-ಇನ್';
      case 'ml': return 'മൂഡ് ചെക്ക്-ഇൻ';
      case 'bn': return 'মুড চেক-ইন';
      case 'mr': return 'मूड चेक-इन';
      case 'gu': return 'મૂડ ચેક-ઇન';
      case 'pa': return 'ਮੂਡ ਚੈੱਕ-ਇਨ';
      case 'ur': return 'موڈ چیک اِن';
      case 'es': return 'Registro de estado de ánimo';
      case 'fr': return 'Suivi de l\'humeur';
      case 'de': return 'Stimmungs-Check-in';
      case 'pt': return 'Registro de humor';
      case 'it': return 'Monitoraggio dell\'umore';
      case 'zh': return '情绪打卡';
      case 'ja': return '気分チェックイン';
      case 'ko': return '기분 체크인';
      case 'ar': return 'تسجيل المزاج';
      default: return 'Mood Check-in';
    }
  }

  String get waterLoggedTitle {
    switch (locale.languageCode) {
      case 'hi': return 'जल सेवन दर्ज किया गया';
      case 'te': return 'నీరు నమోదు చేయబడింది';
      case 'ta': return 'நீர் அருந்துதல் பதிவு செய்யப்பட்டது';
      case 'kn': return 'ನೀರು ದಾಖಲಿಸಲಾಗಿದೆ';
      case 'ml': return 'വെള്ളം കുടിച്ചത് രേഖപ്പെടുത്തി';
      case 'bn': return 'জল রেকর্ড করা হয়েছে';
      case 'mr': return 'पाणी नोंदवले';
      case 'gu': return 'પાણી લોગ કર્યું';
      case 'pa': return 'ਪਾਣੀ ਲੌਗ ਕੀਤਾ ਗਿਆ';
      case 'ur': return 'پانی لاگ کیا گیا';
      case 'es': return 'Agua registrada';
      case 'fr': return 'Eau enregistrée';
      case 'de': return 'Wasser getrunken';
      case 'pt': return 'Água registrada';
      case 'it': return 'Acqua registrata';
      case 'zh': return '已记录饮水';
      case 'ja': return '水分補給を記録';
      case 'ko': return '수분 섭취 기록됨';
      case 'ar': return 'تم تسجيل الماء';
      default: return 'Water Logged';
    }
  }

  String get detailsTitle {
    switch (locale.languageCode) {
      case 'hi': return 'विवरण';
      case 'te': return 'వివరాలు';
      case 'ta': return 'விவரங்கள்';
      case 'kn': return 'ವಿವರಗಳು';
      case 'ml': return 'വിശദാംശങ്ങൾ';
      case 'bn': return 'বিস্তারিত';
      case 'mr': return 'तपशील';
      case 'gu': return 'વિગતો';
      case 'pa': return 'ਵੇਰਵੇ';
      case 'ur': return 'تفصیلات';
      case 'es': return 'Detalles';
      case 'fr': return 'Détails';
      case 'de': return 'Details';
      case 'pt': return 'Detalhes';
      case 'it': return 'Dettagli';
      case 'zh': return '详情';
      case 'ja': return '詳細';
      case 'ko': return '상세 정보';
      case 'ar': return 'التفاصيل';
      default: return 'Details';
    }
  }

  String get closeButton {
    switch (locale.languageCode) {
      case 'hi': return 'बंद करें';
      case 'te': return 'మూసివేయి';
      case 'ta': return 'மூடு';
      case 'kn': return 'ಮುಚ್ಚಿ';
      case 'ml': return 'അടയ്ക്കുക';
      case 'bn': return 'বন্ধ করুন';
      case 'mr': return 'बंद करा';
      case 'gu': return 'બંધ કરો';
      case 'pa': return 'ਬੰਦ ਕਰੋ';
      case 'ur': return 'بند کریں';
      case 'es': return 'Cerrar';
      case 'fr': return 'Fermer';
      case 'de': return 'Schließen';
      case 'pt': return 'Fechar';
      case 'it': return 'Chiudi';
      case 'zh': return '关闭';
      case 'ja': return '闭じる';
      case 'ko': return '닫기';
      case 'ar': return 'إغلاق';
      default: return 'Close';
    }
  }

  String get notificationControlHeader {
    switch (locale.languageCode) {
      case 'hi': return 'अधिसूचना नियंत्रण';
      case 'te': return 'నోటిఫికేషన్ నియంత్రణ';
      case 'ta': return 'அறிவிப்பு கட்டுப்பாடு';
      case 'kn': return 'ಸೂಚನೆ ನಿಯಂತ್ರಣ';
      case 'ml': return 'നോട്ടിഫിക്കേഷൻ നിയന്ത്രണം';
      case 'bn': return 'বিজ্ঞপ্তি নিয়ন্ত্রণ';
      case 'mr': return 'सूचना नियंत्रण';
      case 'gu': return 'નોટિફિકેશન નિયંત્રણ';
      case 'pa': return 'ਨੋਟੀਫਿਕੇਸ਼ਨ ਕੰਟਰੋਲ';
      case 'ur': return 'نوٹیفکیشن کنٹرول';
      case 'es': return 'Control de notificaciones';
      case 'fr': return 'Contrôle des notifications';
      case 'de': return 'Benachrichtigungssteuerung';
      case 'pt': return 'Controle de notificações';
      case 'it': return 'Controllo notifiche';
      case 'zh': return '通知管理';
      case 'ja': return '通知の管理';
      case 'ko': return '알림 제어';
      case 'ar': return 'التحكم في الإشعارات';
      default: return 'Notification Control';
    }
  }

  String get notificationControlDesc {
    switch (locale.languageCode) {
      case 'hi': return 'प्रबंधिज करें कि CareCompanion आपको स्वास्थ्य गतिविधियों और अपडेट के बारे में कैसे याद दिलाता है।';
      case 'te': return 'ఆరోగ్య కార్యకలాపాలు మరియు అప్‌డేట్‌ల గురించి CareCompanion మీకు ఎలా గుర్తు చేస్తుందో నిర్వర్తించండి.';
      case 'ta': return 'சுகாதார நடவடிக்கைகள் மற்றும் புதுப்பிப்புகள் பற்றி CareCompanion உங்களுக்கு எப்படி நினைவூட்டுகிறது என்பதை நிர்வகிக்கவும்.';
      case 'kn': return 'ಆರೋಗ್ಯ ಚಟುವಟಿಕೆಗಳು ಮತ್ತು ನವೀಕರಣಗಳ ಬಗ್ಗೆ CareCompanion ඔබට ಹೇಗೆ ನೆನಪಿಸುತ್ತದೆ ಎಂಬುದನ್ನು ನಿರ್ವಹಿಸಿ.';
      case 'ml': return 'ആരോഗ്യ പ്രവർത്തനങ്ങളെയും അപ്‌ഡേറ്റുകളെയും കുറിച്ച് CareCompanion എങ്ങനെ ഓർമ്മിപ്പിക്കുന്നു എന്ന് നിയന്ത്രിക്കുക.';
      case 'bn': return 'CareCompanion কীভাবে আপনাকে স্বাস্থ্য সংক্রান্ত কার্যক্রম এবং আপডেট মনে করিয়ে দেয় তা পরিচালনা করুন।';
      case 'mr': return 'CareCompanion तुम्हाला आरोग्यविषयक उपक्रम आणि अपडेट्सची आठवण कशी करून देते ते व्यवस्थापित करा.';
      case 'gu': return 'CareCompanion તમને આરોગ્ય પ્રવૃત્તિઓ અને અપડેટ્સ વિશે કેવી રીતે યાદ અપાવે છે તેનું સંચાલન કરો.';
      case 'pa': return 'ਪ੍ਰਬੰਧਿਤ ਕਰੋ ਕਿ CareCompanion ਤੁਹਾਨੂੰ ਸਿਹਤ ਗਤੀਵਿਧੀਆਂ ਅਤੇ ਅੱਪਡੇਟਾਂ ਬਾਰੇ ਕਿਵੇਂ ਯਾਦ ਦਿਵਾਉਂਦਾ ਹੈ।';
      case 'ur': return 'نظم کریں کہ CareCompanion آپ کو صحت کی سرگرمیوں اور اپ ڈیٹس کے بارے میں کیسے یاد دلاتا ہے۔';
      case 'es': return 'Gestiona cómo CareCompanion te recuerda las actividades de salud y las actualizaciones.';
      case 'fr': return 'Gérer la façon dont CareCompanion vous rappelle les activités de santé et les mises à jour.';
      case 'de': return 'Verwalten Sie, wie CareCompanion Sie an Gesundheitsaktivitäten und Updates erinnert.';
      case 'pt': return 'Gerencie como o CareCompanion lembra você sobre atividades de saúde e atualizações.';
      case 'it': return 'Gestisci il modo in cui CareCompanion ti ricorda le attività di salute e gli aggiornamenti.';
      case 'zh': return '管理 CareCompanion 如何提醒您健康活动和更新。';
      case 'ja': return 'CareCompanion が健康アクティビティや更新をリマインドする方法を管理します。';
      case 'ko': return 'CareCompanion이 건강 활동 및 업데이트에 대해 상기시키는 방법을 관리하세요.';
      case 'ar': return 'إدارة كيفية تذكير CareCompanion لك بالأنشطة الصحية والتحديثات.';
      default: return 'Manage how CareCompanion reminds you about health activities and updates.';
    }
  }

  String get selfExamRemindersTitle {
    switch (locale.languageCode) {
      case 'hi': return 'आत्म-परीक्षा अनुस्मारक';
      case 'te': return 'స్వయం పరీక్ష జ్ఞాపకాలు';
      case 'ta': return 'சுய பரிசோதனை நினைவூட்டல்கள்';
      case 'kn': return 'ಸ್ವಯಂ ಪರೀಕ್ಷೆ ಜ್ಞಾಪನೆಗಳು';
      case 'ml': return 'സ്വയം പരിശോധന ഓർമ്മപ്പെടുത്തലുകൾ';
      case 'bn': return 'স্ব-পরীক্ষার রিমাইন্ডার';
      case 'mr': return 'स्वयं तपासणी स्मरणपत्रे';
      case 'gu': return 'સ્વયં પરીક્ષણ રિમાઇન્ડર્સ';
      case 'pa': return 'ਸਵੈ-ਜਾਂਚ ਰੀਮਾਈਂਡਰ';
      case 'ur': return 'خود معائنے کی یاد دہانیاں';
      case 'es': return 'Recordatorios de autoexamen';
      case 'fr': return 'Rappels d\'auto-examen';
      case 'de': return 'Erinnerungen zur Selbstuntersuchung';
      case 'pt': return 'Lembretes de autoexame';
      case 'it': return 'Promemoria autoesame';
      case 'zh': return '自检提醒';
      case 'ja': return 'セルフチェックのリマインダー';
      case 'ko': return '자가 검진 미리 알림';
      case 'ar': return 'تذكيرات الفحص الذاتي';
      default: return 'Self-Exam Reminders';
    }
  }

  String get selfExamRemindersSubtitle {
    switch (locale.languageCode) {
      case 'hi': return 'स्तन आत्म-परीक्षा के लिए मासिक अनुस्मारक प्राप्त करें';
      case 'te': return 'రొమ్ము స్వయం పరీక్షల కోసం నెలవారీ రిమైండర్‌లను పొందండి';
      case 'ta': return 'மார்பக சுய பரிசோதனைகளுக்கான மாதாந்திர நினைவூட்டல்களைப் பெறுங்கள்';
      case 'kn': return 'ಸ್ತನ ಸ್ವಯಂ-ಪರೀಕ್ಷೆಗಳಿಗೆ ಮಾಸಿಕ ಜ್ಞಾಪನೆಗಳನ್ನು ಪಡೆಯಿರಿ';
      case 'ml': return 'സ്തന സ്വയം പരിശോധനകൾക്കായി പ്രതിമാസ ഓർമ്മപ്പെടുത്തലുകൾ നേടുക';
      case 'bn': return 'স্তন স্ব-পরীক্ষার জন্য মাসিক রিমাইন্ডার পান';
      case 'mr': return 'स्तन स्वयं-तपासणीसाठी मासिक स्मरणपत्रे मिळवा';
      case 'gu': return 'સ્તન સ્વયં પરીક્ષણો માટે માસિક રિમાઇન્ડર્સ મેળવો';
      case 'pa': return 'ਛਾਤੀ ਦੀ ਸਵੈ-ਜਾਂਚ ਲਈ ਮਹੀਨਾਵਾਰ ਰੀਮਾਈਂਡਰ ਪ੍ਰਾਪਤ ਕਰੋ';
      case 'ur': return 'چھاتی کے خود معائنے کے لیے ماہانہ یاد دہانیاں حاصل کریں';
      case 'es': return 'Recibe recordatorios mensuales para autoexámenes mamarios';
      case 'fr': return 'Recevez des rappels mensuels pour les auto-examens des seins';
      case 'de': return 'Monatliche Erinnerungen für Brust-Selbstuntersuchungen erhalten';
      case 'pt': return 'Receba lembretes mensais para autoexames de mama';
      case 'it': return 'Ricevi promemoria mensili per gli autoesami del seno';
      case 'zh': return '获取每月乳房自检提醒';
      case 'ja': return '毎月の乳房セルフチェックのリマインダーを受け取る';
      case 'ko': return '유방 자가 검진을 위한 월간 미리 알림 받기';
      case 'ar': return 'الحصول على تذكيرات شهرية للفحص الذاتي للثدي';
      default: return 'Get monthly reminders for breast self-examinations';
    }
  }

  String get hydrationAlertsTitle {
    switch (locale.languageCode) {
      case 'hi': return 'हाइड्रेशन अलर्ट';
      case 'te': return 'హైడ్రేషన్ హెచ్చరికలు';
      case 'ta': return 'நீர்ச்சத்து விழிப்பூட்டல்கள்';
      case 'kn': return 'ಹೈಡ್ರೇಶನ್ ಎಚ್ಚರಿಕೆಗಳು';
      case 'ml': return 'ഹൈഡ്രേഷൻ അലേർട്ടുകൾ';
      case 'bn': return 'হাইড্রেশন অ্যালার্ট';
      case 'mr': return 'हायड्रेशन सूचना';
      case 'gu': return 'હાઇડ્રેશન ચેતવણીઓ';
      case 'pa': return 'ਹਾਈਡ੍ਰੇਸ਼ਨ ਅਲਰਟ';
      case 'ur': return 'ہائیڈریشن الرٹس';
      case 'es': return 'Alertas de hidratación';
      case 'fr': return 'Alertes d\'hydratation';
      case 'de': return 'Trinkerinnerungen';
      case 'pt': return 'Alertas de hidratação';
      case 'it': return 'Avvisi di idratazione';
      case 'zh': return '补水提醒';
      case 'ja': return '水分補給アラート';
      case 'ko': return '수분 섭취 알림';
      case 'ar': return 'تنبيهات شرب الماء';
      default: return 'Hydration Alerts';
    }
  }

  String get hydrationAlertsSubtitle {
    switch (locale.languageCode) {
      case 'hi': return 'दिन भर पानी पीने के लिए अनुस्मारक';
      case 'te': return 'రోజులో నీరు త్రాగడానికి రిమైండర్‌లు';
      case 'ta': return 'நாள் முழுவதும் தண்ணீர் குடிக்க நினைவூட்டல்கள்';
      case 'kn': return 'ದಿನವಿಡೀ ನೀರು ಕುಡಿಯಲು ಜ್ಞಾಪನೆಗಳು';
      case 'ml': return 'ദിവസം മുഴുവൻ വെള്ളം കുടിക്കാനുള്ള ഓർമ്മപ്പെടുത്തലുകൾ';
      case 'bn': return 'সারাদিন জল পানের রিমাইন্ডার';
      case 'mr': return 'दिवसभरात पाणी पिण्यासाठी स्मरणपत्रे';
      case 'gu': return 'આખો દિવસ પાણી પીવા માટેના રિમાઇન્ડર્સ';
      case 'pa': return 'ਸਾਰਾ ਦਿਨ ਪਾਣੀ ਪੀਣ ਲਈ ਰੀਮਾਈਂਡਰ';
      case 'ur': return 'دن بھر پانی پینے کے لیے یاد دہانیاں';
      case 'es': return 'Recordatorios para beber agua durante el día';
      case 'fr': return 'Rappels pour boire de l\'eau tout au long de la journée';
      case 'de': return 'Erinnerungen, den ganzen Tag über Wasser zu trinken';
      case 'pt': return 'Lembretes para beber água ao longo do dia';
      case 'it': return 'Promemoria per bere acqua durante il giorno';
      case 'zh': return '全天全时段饮水提醒';
      case 'ja': return '一日を通して水分を補給するためのリマインダー';
      case 'ko': return '하루 종일 물을 마시도록 상기시키는 알림';
      case 'ar': return 'تذكيرات لشرب الماء طوال اليوم';
      default: return 'Reminders to drink water throughout the day';
    }
  }

  String get mindfulnessAndMoodTitle {
    switch (locale.languageCode) {
      case 'hi': return 'माइंडफुलनेस और मूड';
      case 'te': return 'మైండ్‌ఫుల్‌నెస్ & మూడ్';
      case 'ta': return 'மனநிறைவு & மனநிலை';
      case 'kn': return 'ಮೈಂಡ್‌ಫುಲ್‌ನೆಸ್ ಮತ್ತು ಮೂಡ್';
      case 'ml': return 'മൈൻഡ്ഫുൾനസും മൂഡും';
      case 'bn': return 'মাইন্ডফুলনেস ও মুড';
      case 'mr': return 'माइंडफुलनेस आणि मूड';
      case 'gu': return 'માઇન્ડફુલનેસ અને મૂડ';
      case 'pa': return 'ਮਾਈਂਡਫੁੱਲਨੈੱਸ ਅਤੇ ਮੂਡ';
      case 'ur': return 'مائنڈفلنس اور موڈ';
      case 'es': return 'Atención plena y estado de ánimo';
      case 'fr': return 'Pleine conscience et humeur';
      case 'de': return 'Achtsamkeit & Stimmung';
      case 'pt': return 'Atenção plena e humor';
      case 'it': return 'Consapevolezza e umore';
      case 'zh': return '正念与情绪';
      case 'ja': return 'マインドフルネスと気分';
      case 'ko': return '마음챙김 및 기분';
      case 'ar': return 'اليقظة الذهنية والمزاج';
      default: return 'Mindfulness & Mood';
    }
  }

  String get mindfulnessAndMoodSubtitle {
    switch (locale.languageCode) {
      case 'hi': return 'मानसिक भलाई के लिए सौम्य चेक-इन';
      case 'te': return 'మానసిక ఆరోగ్యం కోసం మెత్తని చెక్-ఇన్‌లు';
      case 'ta': return 'மன நலனுக்கான மென்மையான சோதனைகள்';
      case 'kn': return 'ಮಾನಸಿಕ ಆರೋಗ್ಯಕ್ಕಾಗಿ ಶಾಂತಿಯುತ ಚೆಕ್-ಇನ್‌ಗಳು';
      case 'ml': return 'മാനസിക സൗഖ്യത്തിനായി ലളിതമായ ചെക്ക്-ഇന്നുകൾ';
      case 'bn': return 'মানসিক সুস্থতার জন্য সাধারণ চেক-ইন';
      case 'mr': return 'मानसिक स्वास्थ्यासाठी सौम्य चेक-इन्स';
      case 'gu': return 'માનસિક સુખાકારી માટે હળવા ચેક-ઇન્સ';
      case 'pa': return 'ਮਾਨਸਿਕ ਤੰਦਰੁਸਤੀ ਲਈ ਕੋਮਲ ਚੈੱਕ-ਇਨ';
      case 'ur': return 'ذہنی تندرستی کے لیے ملائم چیک اِنز';
      case 'es': return 'Recordatorios amables para el bienestar mental';
      case 'fr': return 'Douces vérifications pour le bien-être mental';
      case 'de': return 'Sanfte Check-ins für das mentale Wohlbefinden';
      case 'pt': return 'Check-ins suaves para o bem-estar mental';
      case 'it': return 'Controlli delicati per il benessere mentale';
      case 'zh': return '温和的心理健康关怀提示';
      case 'ja': return 'メンタルウェルビーイングのためのやさしいチェックイン';
      case 'ko': return '정신적 웰빙을 위한 부드러운 체크인';
      case 'ar': return 'فحوصات لطيفة للرفاهية الذهنية';
      default: return 'Gentle check-ins for mental wellbeing';
    }
  }

  String get appUpdatesNewsTitle {
    switch (locale.languageCode) {
      case 'hi': return 'ऐप अपडेट और समाचार';
      case 'te': return 'యాప్ అప్‌డేట్‌లు & వార్తలు';
      case 'ta': return 'செயலி புதுப்பிப்புகள் & செய்திகள்';
      case 'kn': return 'ಆ್ಯಪ್ ನವೀಕರಣಗಳು ಮತ್ತು ಸುದ್ದಿ';
      case 'ml': return 'ആപ്പ് അപ്ഡേറ്റുകളും വാർത്തകളും';
      case 'bn': return 'অ্যাপ আপডেট ও খবর';
      case 'mr': return 'अ‍ॅप अपडेट्स आणि बातम्या';
      case 'gu': return 'એપ્લિકેશન અપડેટ્સ અને સમાચાર';
      case 'pa': return 'ਐਪ ਅੱਪਡੇਟ ਅਤੇ ਖ਼ਬਰਾਂ';
      case 'ur': return 'ایپ اپ ڈیٹس اور خبریں';
      case 'es': return 'Actualizaciones y noticias de la app';
      case 'fr': return 'Mises à jour et actualités de l\'application';
      case 'de': return 'App-Updates & News';
      case 'pt': return 'Atualizações e notícias do aplicativo';
      case 'it': return 'Aggiornamenti app e notizie';
      case 'zh': return '应用更新与新闻';
      case 'ja': return 'アプリのアップデートとニュース';
      case 'ko': return '앱 업데이트 및 뉴스';
      case 'ar': return 'تحديثات الأخبار والتطبيق';
      default: return 'App Updates & News';
    }
  }

  String get appUpdatesNewsSubtitle {
    switch (locale.languageCode) {
      case 'hi': return 'नई सुविधाओं और मार्गदर्शन के बारे में सूचित रहें';
      case 'te': return 'కొత్త ఫీచర్లు మరియు మార్గదర్శకత్వం గురించి సమాచారంతో ఉండండి';
      case 'ta': return 'புதிய அம்சங்கள் மற்றும் வழிகாட்டுதல்கள் பற்றி அறிந்து கொள்ளுங்கள்';
      case 'kn': return 'ಹೊಸ ವೈಶಿಷ್ಟ್ಯಗಳು ಮತ್ತು ಮಾರ್ಗದರ್ಶನದ ಬಗ್ಗೆ ತಿಳಿದುಕೊಳ್ಳಿ';
      case 'ml': return 'പുതിയ ഫീച്ചറുകളെയും മാർഗ്ഗനിർദ്ദേശങ്ങളെയും കുറിച്ച് അറിയുക';
      case 'bn': return 'নতুন বৈশিষ্ট্য এবং নির্দেশনা সম্পর্কে অবহিত থাকুন';
      case 'mr': return 'नवीन वैशिष्ट्ये आणि मार्गदर्शनाबद्दल माहिती मिळवा';
      case 'gu': return 'નવી સુવિધાઓ અને માર્ગદર્શન વિશે માહિતગાર રહો';
      case 'pa': return 'ਨਵੀਆਂ ਵਿਸ਼ੇਸ਼ਤਾਵਾਂ ਅਤੇ ਮਾਰਗਦਰਸ਼ਨ ਬਾਰੇ ਜਾਣੂ ਰਹੋ';
      case 'ur': return 'نئی خصوصیات اور رہنمائی سے باخبر رہیں';
      case 'es': return 'Mantente informado sobre nuevas funciones y guías';
      case 'fr': return 'Restez informé des nouvelles fonctionnalités et conseils';
      case 'de': return 'Bleiben Sie über neue Funktionen und Hinweise informiert';
      case 'pt': return 'Mantenha-se informado sobre novos recursos e orientações';
      case 'it': return 'Rimani informato su nuove funzionalità e indicazioni';
      case 'zh': return '及时了解新功能与健康指引';
      case 'ja': return '新機能やガイダンスに関する最新情報を取得';
      case 'ko': return '새로운 기능 및 지침에 대한 최신 정보 유지';
      case 'ar': return 'ابق على اطلاع حول الميزات والإرشادات الجديدة';
      default: return 'Stay informed about new features and guidance';
    }
  }

  String get notificationPreferencesUpdated {
    switch (locale.languageCode) {
      case 'hi': return 'अधिसूचना प्राथमिकताएं अपडेट की गईं।';
      case 'te': return 'నోటిఫికేషన్ ప్రాధాన్యతలు నవీకరించబడ్డాయి.';
      case 'ta': return 'அறிவிப்பு விருப்பங்கள் புதுப்பிக்கப்பட்டன.';
      case 'kn': return 'ಸೂಚನೆ ಆದ್ಯತೆಗಳನ್ನು ನವೀಕರಿಸಲಾಗಿದೆ.';
      case 'ml': return 'നോട്ടിഫിക്കേഷൻ മുൻഗണനകൾ അപ്ഡേറ്റ് ചെയ്തു.';
      case 'bn': return 'বিজ্ঞপ্তি পছন্দসমূহ আপডেট করা হয়েছে।';
      case 'mr': return 'सूचना प्राधान्ये अद्यतनित केली.';
      case 'gu': return 'નોટિફિકેશન પસંદગીઓ અપડેટ થઈ.';
      case 'pa': return 'ਨੋਟੀਫਿਕੇਸ਼ਨ ਤਰਜੀਹਾਂ ਅੱਪਡੇਟ ਕੀਤੀਆਂ ਗਈਆਂ।';
      case 'ur': return 'نوٹیفکیشن کی ترجیحات اپ ڈیٹ ہو گئیں۔';
      case 'es': return 'Preferencias de notificaciones actualizadas.';
      case 'fr': return 'Préférences de notification mises à jour.';
      case 'de': return 'Benachrichtigungseinstellungen aktualisiert.';
      case 'pt': return 'Preferências de notificação atualizadas.';
      case 'it': return 'Preferenze notifiche aggiornate.';
      case 'zh': return '通知偏好设置已更新。';
      case 'ja': return '通知の設定が更新されました。';
      case 'ko': return '알림 환경설정이 업데이트되었습니다.';
      case 'ar': return 'تم تحديث تفضيلات الإشعارات.';
      default: return 'Notification preferences updated.';
    }
  }

  String get failedToSavePreferences {
    switch (locale.languageCode) {
      case 'hi': return 'प्राथमिकताएं सहेजने में विफल।';
      case 'te': return 'ప్రాధాన్యతలను సేవ్ చేయడంలో విఫలమైంది.';
      case 'ta': return 'விருப்பங்களைச் சேமிக்க முடியவில்லை.';
      case 'kn': return 'ಆದ್ಯತೆಗಳನ್ನು ಉಳಿಸಲು ವಿಫಲವಾಗಿದೆ.';
      case 'ml': return 'മുൻഗണനകൾ സംരക്ഷിക്കുന്നതിൽ പരാജയപ്പെട്ടു.';
      case 'bn': return 'পছন্দসমূহ সংরক্ষণ করতে ব্যর্থ হয়েছে।';
      case 'mr': return 'प्राधान्ये जतन करण्यात अयशस्वी.';
      case 'gu': return 'પસંદગીઓ સાચવવામાં નિષ્ફળ.';
      case 'pa': return 'ਤਰਜੀਹਾਂ ਸੰਭਾਲਣ ਵਿੱਚ ਅਸਫਲ।';
      case 'ur': return 'ترجیحات محفوظ کرنے میں ناکام۔';
      case 'es': return 'Error al guardar las preferencias.';
      case 'fr': return 'Échec de l\'enregistrement des préférences.';
      case 'de': return 'Einstellungen konnten nicht gespeichert werden.';
      case 'pt': return 'Falha ao salvar preferências.';
      case 'it': return 'Impossibile salvare le preferenze.';
      case 'zh': return '保存偏好设置失败。';
      case 'ja': return '設定の保存に失敗しました。';
      case 'ko': return '환경설정을 저장하지 못했습니다.';
      case 'ar': return 'فشل في حفظ التفضيلات.';
      default: return 'Failed to save preferences.';
    }
  }

  // ============================================================
  // SETTINGS & PROFILE GETTERS (BATCH 2 - PART 3)
  // ============================================================

  String get languagePreferenceHeader {
    switch (locale.languageCode) {
      case 'hi': return 'भाषा प्राथमिकता';
      case 'te': return 'భాష ప్రాధాన్యత';
      case 'ta': return 'மொழி விருப்பம்';
      case 'kn': return 'ಭಾಷೆಯ ಆದ್ಯತೆ';
      case 'ml': return 'ഭാഷാ മുൻഗണന';
      case 'bn': return 'ভাষার পছন্দ';
      case 'mr': return 'भाषा प्राधान्य';
      case 'gu': return 'ભાષા પસંદગી';
      case 'pa': return 'ਭਾਸ਼ਾ ਦੀ ਤਰਜੀਹ';
      case 'ur': return 'زبان کی ترجیح';
      case 'es': return 'Preferencia de idioma';
      case 'fr': return 'Préférence linguistique';
      case 'de': return 'Spracheinstellung';
      case 'pt': return 'Preferência de idioma';
      case 'it': return 'Preferenza lingua';
      case 'zh': return '语言偏好';
      case 'ja': return '言語の設定';
      case 'ko': return '언어 환경설정';
      case 'ar': return 'تفضيل اللغة';
      default: return 'Language Preference';
    }
  }

  String get languagePreferenceDesc {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion के लिए अपनी पसंदीदा भाषा चुनें। ऐप तुरंत आपकी चुनी गई भाषा में अपडेट हो जाएगा।';
      case 'te': return 'CareCompanion కోసం మీ ప్రాధాన్య భాషను ఎంచుకోండి. యాప్ తక్షణమే మీరు ఎంచుకున్న భాషకు అప్‌డేట్ అవుతుంది.';
      case 'ta': return 'CareCompanion க்கான விருப்பமான மொழியைத் தேர்ந்தெடுக்கவும். நீங்கள் தேர்ந்தெடுத்த மொழிக்கு செயலி உடனடியாக புதுப்பிக்கப்படும்.';
      case 'kn': return 'CareCompanion ಗಾಗಿ ನಿಮ್ಮ ಆದ್ಯತೆಯ ಭಾಷೆಯನ್ನು ಆಯ್ಕೆಮಾಡಿ. ಆ್ಯಪ್ ತಕ್ಷಣವೇ ನೀವು ಆಯ್ಕೆ ಮಾಡಿದ ಭಾಷೆಗೆ ನವೀಕರಿಸಲ್ಪಡುತ್ತದೆ.';
      case 'ml': return 'CareCompanion-ന് നിങ്ങളുടെ മുൻഗണനാ ഭാഷ തിരഞ്ഞെടുക്കുക. ആപ്പ് ഉടൻ തന്നെ നിങ്ങൾ തിരഞ്ഞെടുത്ത ഭാഷയിലേക്ക് മാറും.';
      case 'bn': return 'CareCompanion-এর জন্য আপনার পছন্দসই ভাষা বেছে নিন। অ্যাপটি অবিলম্বে আপনার নির্বাচিত ভাষায় আপডেট হবে।';
      case 'mr': return 'CareCompanion साठी तुमची पसंतीची भाषा निवडा. अॅप तुमच्या निवडलेल्या भाषेत त्वरित अपडेट होईल.';
      case 'gu': return 'CareCompanion માટે તમારી પસંદગીની ભાષા પસંદ કરો. તમારી પસંદ કરેલી ભાષામાં એપ્લિકેશન તુરંત અપડેટ થશે.';
      case 'pa': return 'CareCompanion ਲਈ ਆਪਣੀ ਪਸੰਦੀਦਾ ਭਾਸ਼ਾ ਚੁਣੋ। ਐਪ ਤੁਰੰਤ ਤੁਹਾਡੀ ਚੁਣੀ ਹੋਈ ਭਾਸ਼ਾ ਵਿੱਚ ਅੱਪਡੇਟ ਹੋ ਜਾਵੇਗੀ।';
      case 'ur': return 'CareCompanion کے لیے اپنی ترجیحی زبان منتخب کریں۔ ایپ فوری طور پر آپ کی منتخب کردہ زبان میں اپ ڈیٹ ہو جائے گی۔';
      case 'es': return 'Elige tu idioma preferido para CareCompanion. La aplicación se actualizará inmediatamente a tu idioma seleccionado.';
      case 'fr': return 'Choisissez votre langue préférée pour CareCompanion. L\'application sera immédiatement mise à jour dans la langue sélectionnée.';
      case 'de': return 'Wählen Sie Ihre bevorzugte Sprache für CareCompanion. Die App wird sofort auf die gewählte Sprache aktualisiert.';
      case 'pt': return 'Escolha seu idioma preferido para o CareCompanion. O aplicativo será atualizado imediatamente para o idioma selecionado.';
      case 'it': return 'Scegli la tua lingua preferita per CareCompanion. L\'app si aggiornerà immediatamente alla lingua selezionata.';
      case 'zh': return '选择 CareCompanion 的首选语言。应用将立即更新为您选择的语言。';
      case 'ja': return 'CareCompanion の希望の言語を選択してください。アプリは選択した言語にすぐに更新されます。';
      case 'ko': return 'CareCompanion의 선호 언어를 선택하세요. 앱이 즉시 선택한 언어로 업데이트됩니다.';
      case 'ar': return 'اختر لغتك المفضلة لـ CareCompanion. سيتم تحديث التطبيق على الفور إلى اللغة المحددة.';
      default: return 'Choose your preferred language for CareCompanion. The app will immediately update to your selected language.';
    }
  }

  String get failedToSaveLanguagePreference {
    switch (locale.languageCode) {
      case 'hi': return 'भाषा प्राथमिकता सहेजी नहीं जा सकी।';
      case 'te': return 'భాషా ప్రాధాన్యతను సేవ్ చేయడం సాధ్యపడలేదు.';
      case 'ta': return 'மொழி விருப்பத்தைச் சேமிக்க முடியவில்லை.';
      case 'kn': return 'ಭಾಷೆಯ ಆದ್ಯತೆಯನ್ನು ಉಳಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';
      case 'ml': return 'ഭാഷാ മുൻഗണന സംരക്ഷിക്കാൻ കഴിഞ്ഞില്ല.';
      case 'bn': return 'ভাষার পছন্দ সংরক্ষণ করা যায়নি।';
      case 'mr': return 'भाषा प्राधान्य जतन करता आले नाही.';
      case 'gu': return 'ભાષા પસંદગી સાચવી શકાઈ નથી.';
      case 'pa': return 'ਭਾਸ਼ਾ ਦੀ ਤਰਜੀਹ ਸੰਭਾਲੀ ਨਹੀਂ ਜਾ ਸਕੀ।';
      case 'ur': return 'زبان کی ترجیح محفوظ نہیں کی جا سکی۔';
      case 'es': return 'No se pudo guardar la preferencia de idioma.';
      case 'fr': return 'Impossible d\'enregistrer la préférence linguistique.';
      case 'de': return 'Spracheinstellung konnte nicht gespeichert werden.';
      case 'pt': return 'Não foi possível salvar a preferência de idioma.';
      case 'it': return 'Impossibile salvare la preferenza della lingua.';
      case 'zh': return '无法保存语言偏好设置。';
      case 'ja': return '言語の設定を保存できませんでした。';
      case 'ko': return '언어 환경설정을 저장하지 못했습니다.';
      case 'ar': return 'تعذر حفظ تفضيل اللغة.';
      default: return 'Language preference could not be saved.';
    }
  }

  String get wereHereToHelpHeader {
    switch (locale.languageCode) {
      case 'hi': return 'हम मदद के लिए यहां हैं';
      case 'te': return 'మేము సహాయం చేయడానికి ఇక్కడ ఉన్నాము';
      case 'ta': return 'உங்களுக்கு உதவ நாங்கள் இங்கே இருக்கிறோம்';
      case 'kn': return 'ನಾವು ಸಹಾಯ ಮಾಡಲು ಇಲ್ಲಿದ್ದೇವೆ';
      case 'ml': return 'സഹായിക്കാൻ ഞങ്ങൾ ഇവിടെയുണ്ട്';
      case 'bn': return 'আমরা সাহায্য করতে প্রস্তুত';
      case 'mr': return 'आम्ही मदतीसाठी येथे आहोत';
      case 'gu': return 'અમે મદદ કરવા માટે અહીં છીએ';
      case 'pa': return 'ਅਸੀਂ ਮਦਦ ਲਈ ਇੱਥੇ ਹਾਂ';
      case 'ur': return 'ہم مدد کے لیے یہاں ہیں';
      case 'es': return 'Estamos aquí para ayudarte';
      case 'fr': return 'Nous sommes là pour vous aider';
      case 'de': return 'Wir sind hier, um zu helfen';
      case 'pt': return 'Estamos aqui para ajudar';
      case 'it': return 'Siamo qui per aiutarti';
      case 'zh': return '我们随时为您提供帮助';
      case 'ja': return 'お手伝いいたします';
      case 'ko': return '도와드리겠습니다';
      case 'ar': return 'نحن هنا للمساعدة';
      default: return 'We’re here to help';
    }
  }

  String get wereHereToHelpDesc {
    switch (locale.languageCode) {
      case 'hi': return 'कोई प्रश्न, प्रतिक्रिया या गोपनीयता संबंधी चिंता है? CareCompanion सहायता टीम से संपर्क करें।';
      case 'te': return 'ప్రశ్న, ఫీడ్‌బ్యాక్ లేదా గోప్యతా ఆందోళన ఉందా? CareCompanion మద్దతు బృందాన్ని సంప్రదించండి.';
      case 'ta': return 'கேள்வி, கருத்து அல்லது தனியுரிமை கவலை உள்ளதா? CareCompanion ஆதரவு குழுவை தொடர்பு கொள்ளவும்.';
      case 'kn': return 'ಪ್ರಶ್ನೆ, ಪ್ರತಿಕ್ರಿಯೆ ಅಥವಾ ಗೌಪ್ಯತೆ ಕಳವಳವಿದೆಯೇ? CareCompanion ಬೆಂಬಲ ತಂಡವನ್ನು ಸಂಪರ್ಕಿಸಿ.';
      case 'ml': return 'ചോദ്യമോ ഫീഡ്‌ബാക്കോ സ്വകാര്യതാ ആശങ്കയോ ഉണ്ടോ? CareCompanion പിന്തുണ ടീമുമായി ബന്ധപ്പെടുക.';
      case 'bn': return 'কোন প্রশ্ন, প্রতিক্রিয়া বা গোপনীয়তা সংক্রান্ত উদ্বেগ আছে? CareCompanion সাপোর্ট টিমের সাথে যোগাযোগ করুন।';
      case 'mr': return 'काही प्रश्न, अभिप्राय किंवा गोपनीयता चिंता आहे? CareCompanion सपोर्ट टीमशी संपर्क साधा.';
      case 'gu': return 'કોઈ પ્રશ્ન, પ્રતિસાદ અથવા ગોપનીયતાની ચિંતા છે? CareCompanion સપોર્ટ ટીમનો સંપર્ક કરો.';
      case 'pa': return 'ਕੋਈ ਸਵਾਲ, ਫੀਡਬੈਕ ਜਾਂ ਗੋਪਨੀਯਤਾ ਦੀ ਚਿੰਤਾ ਹੈ? CareCompanion ਸਹਾਇਤਾ ਟੀਮ ਨਾਲ ਸੰਪਰਕ ਕਰੋ।';
      case 'ur': return 'کوئی سوال، رائے، یا پرائیویسی کی تشویش ہے؟ CareCompanion سپورٹ ٹیم سے رابطہ کریں۔';
      case 'es': return '¿Tienes alguna pregunta, comentario o inquietud sobre la privacidad? Ponte en contacto con el equipo de soporte de CareCompanion.';
      case 'fr': return 'Vous avez une question, une remarque ou un problème de confidentialité ? Contactez l\'équipe d\'assistance CareCompanion.';
      case 'de': return 'Haben Sie Fragen, Feedback oder Bedenken zum Datenschutz? Wenden Sie sich an das CareCompanion Support-Team.';
      case 'pt': return 'Tem alguma dúvida, comentário ou preocupação de privacidade? Entre em contato com a equipe de suporte do CareCompanion.';
      case 'it': return 'Hai una domanda, un feedback o un dubbio sulla privacy? Contatta il team di supporto di CareCompanion.';
      case 'zh': return '有疑问、反馈或隐私方面的问题吗？请联系 CareCompanion 支持团队。';
      case 'ja': return 'ご質問、フィードバック、またはプライバシーに関する懸念がありますか？CareCompanion サポートチームにお問い合わせください。';
      case 'ko': return '질문, 피드백 또는 개인정보 보호 문제가 있으신가요? CareCompanion 지원 팀에 문의하세요.';
      case 'ar': return 'هل لديك سؤال أو ملاحظات أو مخاوف بشأن الخصوصية؟ تواصل مع فريق دعم CareCompanion.';
      default: return 'Have a question, feedback, or privacy concern? Reach out to the CareCompanion support team.';
    }
  }

  String get generalSupportSection {
    switch (locale.languageCode) {
      case 'hi': return 'सामान्य सहायता';
      case 'te': return 'సాధారణ మద్దతు';
      case 'ta': return 'பொதுவான ஆதரவு';
      case 'kn': return 'ಸಾಮಾನ್ಯ ಬೆಂಬಲ';
      case 'ml': return 'പൊതുവായ പിന്തുണ';
      case 'bn': return 'সাধারণ সহায়তা';
      case 'mr': return 'सामान्य मदत';
      case 'gu': return 'સામાન્ય સહાય';
      case 'pa': return 'ਆਮ ਸਹਾਇਤਾ';
      case 'ur': return 'عام سپورٹ';
      case 'es': return 'Soporte general';
      case 'fr': return 'Assistance générale';
      case 'de': return 'Allgemeiner Support';
      case 'pt': return 'Suporte geral';
      case 'it': return 'Supporto generale';
      case 'zh': return '常规支持';
      case 'ja': return '一般的なサポート';
      case 'ko': return '일반 지원';
      case 'ar': return 'الدعم العام';
      default: return 'General Support';
    }
  }

  String get generalSupportDesc {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion या इसकी सुविधाओं के उपयोग के बारे में प्रश्नों के लिए।';
      case 'te': return 'CareCompanion లేదా దాని ఫీచర్‌లను ఉపయోగించడం గురించిన ప్రశ్నల కోసం.';
      case 'ta': return 'CareCompanion அல்லது அதன் அம்சங்களைப் பயன்படுத்துவது பற்றிய கேள்விகளுக்கு.';
      case 'kn': return 'CareCompanion ಅಥವಾ ಅದರ ವೈಶಿಷ್ಟ್ಯಗಳನ್ನು ಬಳಸುವ ಕುರಿತು ಪ್ರಶ್ನೆಗಳಿಗೆ.';
      case 'ml': return 'CareCompanion അല്ലെങ്കിൽ അതിന്റെ ഫീച്ചറുകൾ ഉപയോഗിക്കുന്നത് സംബന്ധിച്ച സംശയങ്ങൾക്ക്.';
      case 'bn': return 'CareCompanion বা এর বৈশিষ্ট্যগুলি ব্যবহারের প্রতিক্রিয়া বা প্রশ্নের জন্য।';
      case 'mr': return 'CareCompanion किंवा त्याची वैशिष्ट्ये वापरण्याबद्दलच्या प्रश्नांसाठी.';
      case 'gu': return 'CareCompanion અથવા તેની સુવિધાઓના ઉપયોગ વિશેના પ્રશ્નો માટે.';
      case 'pa': return 'CareCompanion ਜਾਂ ਇਸਦੀਆਂ ਵਿਸ਼ੇਸ਼ਤਾਵਾਂ ਦੀ ਵਰਤੋਂ ਬਾਰੇ ਸਵਾਲਾਂ ਲਈ।';
      case 'ur': return 'CareCompanion یا اس کی خصوصیات کے استعمال سے متعلق سوالات کے لیے۔';
      case 'es': return 'Para preguntas sobre cómo usar CareCompanion o sus funciones.';
      case 'fr': return 'Pour toute question concernant l\'utilisation de CareCompanion ou ses fonctionnalités.';
      case 'de': return 'Für Fragen zur Nutzung von CareCompanion oder seiner Funktionen.';
      case 'pt': return 'Para dúvidas sobre o uso do CareCompanion ou seus recursos.';
      case 'it': return 'Per domande sull\'uso di CareCompanion o delle sue funzionalità.';
      case 'zh': return '关于使用 CareCompanion 或其功能的疑问。';
      case 'ja': return 'CareCompanion またはその機能のご利用に関するご質問はこちら。';
      case 'ko': return 'CareCompanion 또는 그 기능 사용에 대한 질문이 있는 경우.';
      case 'ar': return 'للأسئلة حول استخدام CareCompanion أو ميزاته.';
      default: return 'For questions about using CareCompanion or its features.';
    }
  }

  String get emailSupportAction {
    switch (locale.languageCode) {
      case 'hi': return 'ईमेल सहायता';
      case 'te': return 'ఈమెయిల్ మద్దతు';
      case 'ta': return 'மின்னஞ்சல் ஆதரவு';
      case 'kn': return 'ಇಮೇಲ್ ಬೆಂಬಲ';
      case 'ml': return 'ഇമെയിൽ പിന്തുണ';
      case 'bn': return 'ইমেল সহায়তা';
      case 'mr': return 'ईमेल समर्थन';
      case 'gu': return 'ઇમેઇલ સહાય';
      case 'pa': return 'ਈਮੇਲ ਸਹਾਇਤਾ';
      case 'ur': return 'ای میل سپورٹ';
      case 'es': return 'Correo de soporte';
      case 'fr': return 'Assistance par e-mail';
      case 'de': return 'E-Mail-Support';
      case 'pt': return 'Suporte por e-mail';
      case 'it': return 'Email di supporto';
      case 'zh': return '邮件支持';
      case 'ja': return 'メールサポート';
      case 'ko': return '이메일 지원';
      case 'ar': return 'الدعم عبر البريد';
      default: return 'Email Support';
    }
  }

  String get careCompanionSupportSubject {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion सहायता';
      case 'te': return 'CareCompanion మద్దతు';
      case 'ta': return 'CareCompanion ஆதரவு';
      case 'kn': return 'CareCompanion ಬೆಂಬಲ';
      case 'ml': return 'CareCompanion പിന്തുണ';
      case 'bn': return 'CareCompanion সহায়তা';
      case 'mr': return 'CareCompanion समर्थन';
      case 'gu': return 'CareCompanion સપોર્ટ';
      case 'pa': return 'CareCompanion ਸਹਾਇਤਾ';
      case 'ur': return 'CareCompanion سپورٹ';
      case 'es': return 'Soporte de CareCompanion';
      case 'fr': return 'Assistance CareCompanion';
      case 'de': return 'CareCompanion Unterstützung';
      case 'pt': return 'Suporte CareCompanion';
      case 'it': return 'Supporto CareCompanion';
      case 'zh': return 'CareCompanion 支持';
      case 'ja': return 'CareCompanion サポート';
      case 'ko': return 'CareCompanion 지원';
      case 'ar': return 'دعم CareCompanion';
      default: return 'CareCompanion Support';
    }
  }

  String get feedbackTitle {
    switch (locale.languageCode) {
      case 'hi': return 'प्रतिक्रिया';
      case 'te': return 'ఫీడ్‌బ్యాక్';
      case 'ta': return 'கருத்து';
      case 'kn': return 'ಪ್ರತಿಕ್ರಿಯೆ';
      case 'ml': return 'അഭിപ്രായം';
      case 'bn': return 'মতামত';
      case 'mr': return 'अभिप्राय';
      case 'gu': return 'પ્રતિસાદ';
      case 'pa': return 'ਫੀਡਬੈਕ';
      case 'ur': return 'رائے';
      case 'es': return 'Comentarios';
      case 'fr': return 'Commentaires';
      case 'de': return 'Feedback';
      case 'pt': return 'Comentários';
      case 'it': return 'Feedback';
      case 'zh': return '意见反馈';
      case 'ja': return 'フィードバック';
      case 'ko': return '피드백';
      case 'ar': return 'الملاحظات';
      default: return 'Feedback';
    }
  }

  String get feedbackDesc {
    switch (locale.languageCode) {
      case 'hi': return 'सुझाव साझा करें या बताएं कि हम ऐप को कैसे सुधार सकते हैं।';
      case 'te': return 'సూచనలను పంచుకోండి లేదా యాప్‌ను ఎలా మెరుగుపరచవచ్చో మాకు చెప్పండి.';
      case 'ta': return 'ஆலோசனைகளைப் பகிரவும் அல்லது செயலியை எவ்வாறு மேம்படுத்தலாம் என்று கூறவும்.';
      case 'kn': return 'ಸಲಹೆಗಳನ್ನು ಹಂಚಿಕೊಳ್ಳಿ ಅಥವಾ ಆ್ಯಪ್ ಅನ್ನು ಹೇಗೆ ಸುಧಾರಿಸಬಹುದು ಎಂದು ತಿಳಿಸಿ.';
      case 'ml': return 'നിർദ്ദേശങ്ങൾ പങ്കുവെക്കുക അല്ലെങ്കിൽ ആപ്പ് എങ്ങനെ മെച്ചപ്പെടുത്താം എന്ന് പറയുക.';
      case 'bn': return 'পরামর্শ শেয়ার করুন বা অ্যাপটি কীভাবে উন্নত করা যায় তা জানান।';
      case 'mr': return 'सूचना शेअर करा किंवा आम्ही अॅप कसे सुधारू शकतो ते सांगा.';
      case 'gu': return 'સૂચનો શેર કરો અથવા જણાવો કે અમે એપને કેવી રીતે સુધારી શકીએ છીએ.';
      case 'pa': return 'ਸੁਝਾਅ ਸਾਂਝੇ ਕਰੋ ਜਾਂ ਦੱਸੋ ਕਿ ਅਸੀਂ ਐਪ ਨੂੰ ਕਿਵੇਂ ਸੁਧਾਰ ਸਕਦੇ ਹਾਂ।';
      case 'ur': return 'تجاویز شیئر کریں یا بتائیں کہ ہم ایپ کو کیسے بہتر بنا سکتے ہیں۔';
      case 'es': return 'Comparte sugerencias o dinos cómo podemos mejorar la app.';
      case 'fr': return 'Partagez des suggestions ou dites-nous comment améliorer l\'application.';
      case 'de': return 'Teilen Sie Vorschläge oder sagen Sie uns, wie wir die App verbessern können.';
      case 'pt': return 'Compartilhe sugestões ou diga-nos como podemos melhorar o aplicativo.';
      case 'it': return 'Condividi suggerimenti o dicci come possiamo migliorare l\'app.';
      case 'zh': return '分享建议或告诉我们如何改进该应用。';
      case 'ja': return 'ご提案やアプリの改善方法をお知らせください。';
      case 'ko': return '제안을 공유하거나 앱 개선 방법에 대해 의견을 주세요.';
      case 'ar': return 'شارك الاقتراحات أو أخبرنا كيف يمكننا تحسين التطبيق.';
      default: return 'Share suggestions or tell us how we can improve the app.';
    }
  }

  String get sendFeedbackAction {
    switch (locale.languageCode) {
      case 'hi': return 'प्रतिक्रिया भेजें';
      case 'te': return 'ఫీడ్‌బ్యాక్ పంపండి';
      case 'ta': return 'கருத்து அனுப்பவும்';
      case 'kn': return 'ಪ್ರತಿಕ್ರಿಯೆ ಕಳುಹಿಸಿ';
      case 'ml': return 'അഭിപ്രായം അയക്കുക';
      case 'bn': return 'মতামত পাঠান';
      case 'mr': return 'अभिप्राय पाठवा';
      case 'gu': return 'પ્રતિસાદ મોકલો';
      case 'pa': return 'ਫੀਡਬੈਕ ਭੇਜੋ';
      case 'ur': return 'رائے بھیجیں';
      case 'es': return 'Enviar comentarios';
      case 'fr': return 'Envoyer des commentaires';
      case 'de': return 'Feedback senden';
      case 'pt': return 'Enviar comentários';
      case 'it': return 'Invia feedback';
      case 'zh': return '发送反馈';
      case 'ja': return 'フィードバックを送信';
      case 'ko': return '피드백 보내기';
      case 'ar': return 'إرسال الملاحظات';
      default: return 'Send Feedback';
    }
  }

  String get careCompanionFeedbackSubject {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion प्रतिक्रिया';
      case 'te': return 'CareCompanion ఫీడ్‌బ్యాక్';
      case 'ta': return 'CareCompanion கருத்து';
      case 'kn': return 'CareCompanion ಪ್ರತಿಕ್ರಿಯೆ';
      case 'ml': return 'CareCompanion അഭിപ്രായം';
      case 'bn': return 'CareCompanion মতামত';
      case 'mr': return 'CareCompanion अभिप्राय';
      case 'gu': return 'CareCompanion પ્રતિસાદ';
      case 'pa': return 'CareCompanion ਫੀਡਬੈਕ';
      case 'ur': return 'CareCompanion رائے';
      case 'es': return 'Comentarios de CareCompanion';
      case 'fr': return 'Commentaires CareCompanion';
      case 'de': return 'CareCompanion Feedback';
      case 'pt': return 'Comentários do CareCompanion';
      case 'it': return 'Feedback CareCompanion';
      case 'zh': return 'CareCompanion 反馈';
      case 'ja': return 'CareCompanion フィードバック';
      case 'ko': return 'CareCompanion 피드백';
      case 'ar': return 'ملاحظات CareCompanion';
      default: return 'CareCompanion Feedback';
    }
  }

  String get privacyQuestionsTitle {
    switch (locale.languageCode) {
      case 'hi': return 'गोपनीयता संबंधी प्रश्न';
      case 'te': return 'గోప్యతా ప్రశ్నలు';
      case 'ta': return 'தனியுரிமை கேள்விகள்';
      case 'kn': return 'ಗೌಪ್ಯತೆ ಪ್ರಶ್ನೆಗಳು';
      case 'ml': return 'സ്വകാര്യതാ സംശയങ്ങൾ';
      case 'bn': return 'গোপনীয়তা সংক্রান্ত প্রশ্ন';
      case 'mr': return 'गोपनीयता प्रश्न';
      case 'gu': return 'ગોપનીયતા પ્રશ્નો';
      case 'pa': return 'ਗੋਪਨੀਯਤਾ ਦੇ ਸਵਾਲ';
      case 'ur': return 'رازداری سے متعلق سوالات';
      case 'es': return 'Preguntas de privacidad';
      case 'fr': return 'Questions de confidentialité';
      case 'de': return 'Datenschutzfragen';
      case 'pt': return 'Dúvidas de privacidade';
      case 'it': return 'Domande sulla privacy';
      case 'zh': return '隐私疑问';
      case 'ja': return 'プライバシーに関するご質問';
      case 'ko': return '개인정보 보호 질문';
      case 'ar': return 'أسئلة الخصوصية';
      default: return 'Privacy Questions';
    }
  }

  String get privacyQuestionsDesc {
    switch (locale.languageCode) {
      case 'hi': return 'यदि आपकी जानकारी या गोपनीयता के बारे में प्रश्न हैं तो हमसे संपर्क करें।';
      case 'te': return 'మీ సమాచారం లేదా గోప్యత గురించి ప్రశ్నలు ఉంటే మమ్మల్ని సంప్రదించండి.';
      case 'ta': return 'உங்கள் தகவல் அல்லது தனியுரிமை பற்றி கேள்விகள் இருந்தால் எங்களைத் தொடர்பு கொள்ளவும்.';
      case 'kn': return 'ನಿಮ್ಮ ಮಾಹಿತಿ ಅಥವಾ ಗೌಪ್ಯತೆಯ ಕುರಿತು ಪ್ರಶ್ನೆಗಳಿದ್ದರೆ ನಮ್ಮನ್ನು ಸಂಪರ್ಕಿಸಿ.';
      case 'ml': return 'നിങ്ങളുടെ വിവരങ്ങളെയോ സ്വകാര്യതയെയോ കുറിച്ച് സംശയമുണ്ടെങ്കിൽ ബന്ധപ്പെടുക.';
      case 'bn': return 'আপনার তথ্য বা গোপনীয়তা সম্পর্কিত কোনো প্রশ্ন থাকলে আমাদের সাথে যোগাযোগ করুন।';
      case 'mr': return 'तुमच्या माहिती किंवा गोपनीयतेबद्दल प्रश्न असल्यास आमच्याशी संपर्क साधा.';
      case 'gu': return 'જો તમારી માહિતી અથવા ગોપનીયતા વિશે પ્રશ્નો હોય તો અમારો સંપર્ક કરો.';
      case 'pa': return 'ਜੇਕਰ ਤੁਹਾਡੇ ਕੋਲ ਆਪਣੀ ਜਾਣਕਾਰੀ ਜਾਂ ਗੋਪਨੀਯਤਾ ਬਾਰੇ ਸਵਾਲ ਹਨ ਤਾਂ ਸਾਡੇ ਨਾਲ ਸੰਪਰਕ ਕਰੋ।';
      case 'ur': return 'اگر آپ کو اپنی معلومات یا رازداری کے بارے میں سوالات ہیں تو ہم سے رابطہ کریں۔';
      case 'es': return 'Contáctanos si tienes preguntas sobre tu información o privacidad.';
      case 'fr': return 'Contactez-nous si vous avez des questions sur vos informations ou votre confidentialité.';
      case 'de': return 'Kontaktieren Sie uns, wenn Sie Fragen zu Ihren Daten oder zum Datenschutz haben.';
      case 'pt': return 'Entre em contato se tiver dúvidas sobre suas informações ou privacidade.';
      case 'it': return 'Contattaci se hai domande sulle tue informazioni o sulla privacy.';
      case 'zh': return '如果您对自己的信息或隐私有任何疑问，请与我们联系。';
      case 'ja': return 'お客様の情報やプライバシーについて質問がある場合はお問い合わせください。';
      case 'ko': return '귀하의 정보나 개인정보 보호에 관한 질문이 있으면 문의하세요.';
      case 'ar': return 'اتصل بنا إذا كانت لديك أسئلة حول معلوماتك أو خصوصيتك.';
      default: return 'Contact us if you have questions about your information or privacy.';
    }
  }

  String get contactPrivacySupportAction {
    switch (locale.languageCode) {
      case 'hi': return 'गोपनीयता सहायता से संपर्क करें';
      case 'te': return 'గోప్యతా మద్దతును సంప్రదించండి';
      case 'ta': return 'தனியுரிமை ஆதரவைத் தொடர்பு கொள்ளவும்';
      case 'kn': return 'ಗೌಪ್ಯತೆ ಬೆಂಬಲವನ್ನು ಸಂಪರ್ಕಿಸಿ';
      case 'ml': return 'സ്വകാര്യതാ പിന്തുണയുമായി ബന്ധപ്പെടുക';
      case 'bn': return 'গোপনীয়তা সহায়তায় যোগাযোগ করুন';
      case 'mr': return 'गोपनीयता समर्थनाशी संपर्क साधा';
      case 'gu': return 'ગોપનીયતા સપોર્ટનો સંપર્ક કરો';
      case 'pa': return 'ਗੋਪਨੀਯਤਾ ਸਹਾਇਤਾ ਨਾਲ ਸੰਪਰਕ ਕਰੋ';
      case 'ur': return 'پرائیویسی سپورٹ سے رابطہ کریں';
      case 'es': return 'Contactar a soporte de privacidad';
      case 'fr': return 'Contacter l\'assistance confidentialité';
      case 'de': return 'Datenschutz-Support kontaktieren';
      case 'pt': return 'Contatar suporte de privacidade';
      case 'it': return 'Contatta supporto privacy';
      case 'zh': return '联系隐私支持';
      case 'ja': return 'プライバシーサポートにお問い合わせ';
      case 'ko': return '개인정보 지원 팀에 문의하기';
      case 'ar': return 'الاتصال بدعم الخصوصية';
      default: return 'Contact Privacy Support';
    }
  }

  String get careCompanionPrivacySubject {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion गोपनीयता प्रश्न';
      case 'te': return 'CareCompanion గోప్యతా ప్రశ్న';
      case 'ta': return 'CareCompanion தனியுரிமை கேள்வி';
      case 'kn': return 'CareCompanion ಗೌಪ್ಯತೆ ಪ್ರಶ್ನೆ';
      case 'ml': return 'CareCompanion സ്വകാര്യതാ ചോദ്യം';
      case 'bn': return 'CareCompanion গোপনীয়তা প্রশ্ন';
      case 'mr': return 'CareCompanion गोपनीयता प्रश्न';
      case 'gu': return 'CareCompanion ગોપનીયતા પ્રશ્ન';
      case 'pa': return 'CareCompanion ਗੋਪਨੀਯਤਾ ਪ੍ਰਸ਼ਨ';
      case 'ur': return 'CareCompanion رازداری کا سوال';
      case 'es': return 'Consulta de privacidad de CareCompanion';
      case 'fr': return 'Question de confidentialité CareCompanion';
      case 'de': return 'CareCompanion Datenschutzfrage';
      case 'pt': return 'Dúvida de privacidade CareCompanion';
      case 'it': return 'Domanda sulla privacy CareCompanion';
      case 'zh': return 'CareCompanion 隐私问题';
      case 'ja': return 'CareCompanion プライバシーに関する質問';
      case 'ko': return 'CareCompanion 개인정보 보호 질문';
      case 'ar': return 'سؤال خصوصية CareCompanion';
      default: return 'CareCompanion Privacy Question';
    }
  }

  String get supportEmailSection {
    switch (locale.languageCode) {
      case 'hi': return 'सहायता ईमेल';
      case 'te': return 'మద్దతు ఈమెయిల్';
      case 'ta': return 'ஆதரவு மின்னஞ்சல்';
      case 'kn': return 'ಬೆಂಬಲ ಇಮೇಲ್';
      case 'ml': return 'പിന്തുണ ഇമെയിൽ';
      case 'bn': return 'সহায়তা ইমেল';
      case 'mr': return 'मदत ईमेल';
      case 'gu': return 'સહાય ઇમેઇલ';
      case 'pa': return 'ਸਹਾਇਤਾ ਈਮੇਲ';
      case 'ur': return 'سپورٹ ای میل';
      case 'es': return 'Correo de soporte';
      case 'fr': return 'E-mail d\'assistance';
      case 'de': return 'Support-E-Mail';
      case 'pt': return 'E-mail de suporte';
      case 'it': return 'Email di supporto';
      case 'zh': return '支持电子邮箱';
      case 'ja': return 'サポートメール';
      case 'ko': return '지원 이메일';
      case 'ar': return 'البريد الإلكتروني للدعم';
      default: return 'Support Email';
    }
  }

  String get emailUsLabel {
    switch (locale.languageCode) {
      case 'hi': return 'हमें ईमेल करें';
      case 'te': return 'మాకు ఈమెయిల్ చేయండి';
      case 'ta': return 'எங்களுக்கு மின்னஞ்சல் அனுப்பவும்';
      case 'kn': return 'ನಮಗೆ ಇಮೇಲ್ ಮಾಡಿ';
      case 'ml': return 'ഞങ്ങൾക്ക് ഇമെയിൽ അയക്കുക';
      case 'bn': return 'আমাদের ইমেল করুন';
      case 'mr': return 'आम्हाला ईमेल करा';
      case 'gu': return 'અમને ઇમેઇલ કરો';
      case 'pa': return 'ਸਾਨੂੰ ਈਮੇਲ ਕਰੋ';
      case 'ur': return 'ہمیں ای میل کریں';
      case 'es': return 'Envíanos un correo';
      case 'fr': return 'Envoyez-nous un e-mail';
      case 'de': return 'Schreiben Sie uns eine E-Mail';
      case 'pt': return 'Envie-nos um e-mail';
      case 'it': return 'Inviaci un\'email';
      case 'zh': return '给我们发送邮件';
      case 'ja': return 'メールで問い合わせ';
      case 'ko': return '이메일 보내기';
      case 'ar': return 'راسلنا عبر البريد الإلكتروني';
      default: return 'Email us';
    }
  }

  String get copyEmailTooltip {
    switch (locale.languageCode) {
      case 'hi': return 'ईमेल कॉपी करें';
      case 'te': return 'ఈమెయిల్‌ను కాపీ చేయండి';
      case 'ta': return 'மின்னஞ்சலை நகலெடு';
      case 'kn': return 'ಇಮೇಲ್ ನಕಲಿಸಿ';
      case 'ml': return 'ഇമെയിൽ കോപ്പി ചെയ്യുക';
      case 'bn': return 'ইমেল কপি করুন';
      case 'mr': return 'ईमेल कॉपी करा';
      case 'gu': return 'ઇમેઇલ કોપી કર્યો';
      case 'pa': return 'ਈਮੇਲ ਕਾਪੀ ਕਰੋ';
      case 'ur': return 'ای میل کاپی کریں';
      case 'es': return 'Copiar correo electrónico';
      case 'fr': return 'Copier l\'adresse e-mail';
      case 'de': return 'E-Mail-Adresse kopieren';
      case 'pt': return 'Copiar e-mail';
      case 'it': return 'Copia email';
      case 'zh': return '复制电子邮箱';
      case 'ja': return 'メールアドレスをコピー';
      case 'ko': return '이메일 복사';
      case 'ar': return 'نسخ البريد الإلكتروني';
      default: return 'Copy email';
    }
  }

  String get needImmediateHelpTitle {
    switch (locale.languageCode) {
      case 'hi': return 'तत्काल सहायता की आवश्यकता है?';
      case 'te': return 'తక్షణ సహాయం కావాలా?';
      case 'ta': return 'உடனடி உதவி தேவையா?';
      case 'kn': return 'ತಕ್ಷಣದ ಸಹಾಯ ಬೇಕೇ?';
      case 'ml': return 'ഉടൻ സഹായം ആവശ്യമുണ്ടോ?';
      case 'bn': return 'অবিলম্বে সাহায্যের প্রয়োজন?';
      case 'mr': return 'तात्काळ मदतीची गरज आहे?';
      case 'gu': return 'તત્કાલ મદદની જરૂર છે?';
      case 'pa': return 'ਤੁਰੰਤ ਮਦਦ ਦੀ ਲੋੜ ਹੈ?';
      case 'ur': return 'فوری مدد کی ضرورت ہے؟';
      case 'es': return '¿Necesitas ayuda inmediata?';
      case 'fr': return 'Besoin d\'une aide immédiate ?';
      case 'de': return 'Benötigen Sie sofortige Hilfe?';
      case 'pt': return 'Precisa de ajuda imediata?';
      case 'it': return 'Hai bisogno di aiuto immediato?';
      case 'zh': return '需要立即帮助？';
      case 'ja': return '緊急のヘルプが必要ですか？';
      case 'ko': return '즉각적인 도움이 필요하신가요?';
      case 'ar': return 'هل تحتاج إلى مساعدة فورية؟';
      default: return 'Need immediate help?';
    }
  }

  String get medicalEmergencyNotice {
    switch (locale.languageCode) {
      case 'hi': return 'यदि आप किसी चिकित्सा आपात स्थिति या तत्काल खतरे में हैं, तो स्थानीय आपातकालीन सेवाओं से संपर्क करें या तत्काल चिकित्सा सहायता लें।';
      case 'te': return 'మీరు ఇబ్బందికరమైన వైద్య అత్యవసర పరిస్థితిని లేదా ప్రమాదాన్ని ఎదుర్కొంటుంటే, స్థానిక అత్యవసర సేవలను సంప్రదించండి లేదా తక్షణ వైద్య సంరక్షణను పొందండి.';
      case 'ta': return 'நீங்கள் அவசர மருத்துவ சூழ்நிலையை சந்தித்தால், உள்ளூர் அவசர சேவைகளைத் தொடர்பு கொள்ளவும் அல்லது மருத்துவ உதவியைப் பெறவும்.';
      case 'kn': return 'ನೀವು ವೈದ್ಯಕೀಯ ತುರ್ತು ಪರಿಸ್ಥಿತಿಯನ್ನು ಅನುಭವಿಸುತ್ತಿದ್ದರೆ, ಸ್ಥಳೀಯ ತುರ್ತು ಸೇವೆಗಳನ್ನು ಸಂಪರ್ಕಿಸಿ ಅಥವಾ ತುರ್ತು ವೈದ್ಯಕೀಯ ಆರೈಕೆಯನ್ನು ಪಡೆಯಿರಿ.';
      case 'ml': return 'നിങ്ങൾക്ക് അടിയന്തിര വൈദ്യസഹായം ആവശ്യമെങ്കിൽ പ്രാദേശിക എമർജൻസി സർവീസുമായി ബന്ധപ്പെടുക.';
      case 'bn': return 'আপনি যদি কোনো জরুরি চিকিৎসা পরিস্থিতির সম্মুখীন হন, স্থানীয় জরুরি পরিষেবার সাথে যোগাযোগ করুন বা দ্রুত চিকিৎসা সেবা নিন।';
      case 'mr': return 'तुम्हाला वैद्यकीय आणीबाणी असल्यास, स्थानिक आपत्कालीन सेवांशी संपर्क साधा किंवा त्वरित वैद्यकीय मदत घ्या.';
      case 'gu': return 'જો તમે તબીબી કટોકટી અનુભવી રહ્યા છો, તો સ્થાનિક ઇમરજન્સી સેવાઓનો સંપર્ક કરો અથવા તાત્કાલિક સંભાળ મેળવો.';
      case 'pa': return 'ਜੇਕਰ ਤੁਸੀਂ ਡਾਕਟਰੀ ਸੰਕਟ ਦਾ ਸਾਹਮਣਾ ਕਰ ਰਹੇ ਹੋ, ਤਾਂ ਸਥਾਨਕ ਐਮਰਜੈਂਸੀ ਸੇਵਾਵਾਂ ਨਾਲ ਸੰਪਰਕ ਕਰੋ ਜਾਂ ਤੁਰੰਤ ਮਦਦ ਲਵੋ।';
      case 'ur': return 'اگر آپ کو طبی ہنگامی صورتحال کا سامنا ہے تو، مقامی ہنگامی خدمات سے رابطہ کریں یا فوری طبی دیکھ بھال حاصل کریں۔';
      case 'es': return 'Si experimentas una emergencia médica o estás en peligro inmediato, contacta a los servicios de emergencia locales o busca atención médica urgente.';
      case 'fr': return 'Si vous rencontrez une urgence médicale ou êtes en danger immédiat, contactez les services d\'urgence locaux ou demandez des soins médicaux urgents.';
      case 'de': return 'Wenn Sie einen medizinischen Notfall haben oder in unmittelbarer Gefahr sind, wenden Sie sich an den örtlichen Notdienst oder suchen Sie dringend medizinische Hilfe auf.';
      case 'pt': return 'Se você estiver passando por uma emergência médica ou em perigo imediato, entre em contato com os serviços de emergência locais ou procure atendimento médico urgente.';
      case 'it': return 'Se stai riscontrando un\'emergenza medica o sei in pericolo immediato, contatta i servizi di emergenza locali o cerca assistenza medica urgente.';
      case 'zh': return '如果您遇到医疗紧急情况或处于危险之中，请立即联系当地的紧急救援服务或寻求医疗救助。';
      case 'ja': return '医療上の緊急事態が発生している場合、または危険が迫っている場合は、地元の救急サービスに連絡するか、緊急医療を受けてください。';
      case 'ko': return '의료 응급 상황을 겪고 있거나 위험에 처한 경우 현지 응급 서비스에 연락하거나 즉시 치료를 받으세요.';
      case 'ar': return 'إذا كنت تعاني من حالة طوارئ طبية أو كنت في خطر فوري، اتصل بخدمات الطوارئ المحلية أو اطلب الرعاية الطبية العاجلة.';
      default: return 'If you are experiencing a medical emergency or are in immediate danger, contact local emergency services or seek urgent medical care.';
    }
  }

  String get goToHotlineButton {
    switch (locale.languageCode) {
      case 'hi': return 'हॉटलाइन पर जाएं';
      case 'te': return 'హాట్‌లైన్‌కు వెళ్లండి';
      case 'ta': return 'ஹॉटலைனுக்குச் செல்லவும்';
      case 'kn': return 'ಹಾಟ್‌ಲೈನ್‌ಗೆ ಹೋಗಿ';
      case 'ml': return 'ഹോട്ട്‌ലൈനിലേക്ക് പോകുക';
      case 'bn': return 'হটলাইনে যান';
      case 'mr': return 'हॉटलाइनवर जा';
      case 'gu': return 'હોટલાઇન પર જાઓ';
      case 'pa': return 'ਹੌਟਲਾਈਨ \'ਤੇ ਜਾਓ';
      case 'ur': return 'ہاٹ لائن پر جائیں';
      case 'es': return 'Ir a la línea directa';
      case 'fr': return 'Aller au numéro d\'urgence';
      case 'de': return 'Zur Hotline';
      case 'pt': return 'Ir para a linha direta';
      case 'it': return 'Vai alla linea diretta';
      case 'zh': return '前往求助热线';
      case 'ja': return 'ホットラインへ';
      case 'ko': return '핫라인으로 이동';
      case 'ar': return 'الانتقال إلى الخط الساخن';
      default: return 'Go to Hotline';
    }
  }

  String get contactUsDisclaimer {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion शैक्षिक जानकारी और सहायता संसाधन प्रदान करता है। यह पेशेवर चिकित्सा या मानसिक स्वास्थ्य देखभाल का स्थान नहीं लेता है।';
      case 'te': return 'CareCompanion విద్యా సమాచారం మరియు మద్దతు వనరులను అందిస్తుంది. ఇది వృత్తిపరమైన వైద్య లేదా మానసిక సంరక్షణను భర్తీ చేయదు.';
      case 'ta': return 'CareCompanion கல்வித் தகவல் மற்றும் ஆதரவு ஆதாரங்களை வழங்குகிறது. இது தொழில்முறை மருத்துவ பராமரிப்பை மாற்றாது.';
      case 'kn': return 'CareCompanion ಶೈಕ್ಷಣಿಕ ಮಾಹಿತಿ ಮತ್ತು ಬೆಂಬಲ ಸಂಪನ್ಮೂಲಗಳನ್ನು ಒದಗಿಸುತ್ತದೆ. ಇದು ವೃತ್ತಿಪರ ವೈದ್ಯಕೀಯ ಆರೈಕೆಯನ್ನು ಭರ್ತಿ ಮಾಡುವುದಿಲ್ಲ.';
      case 'ml': return 'CareCompanion വിദ്യാഭ്യാസ വിവരങ്ങളും പിന്തുണയും നൽകുന്നു. ഇത് പ്രൊഫഷണൽ വൈദ്യസഹായത്തിന് പകരമാവില്ല.';
      case 'bn': return 'CareCompanion শিক্ষামূলক তথ্য এবং সহায়তা প্রদান করে। এটি পেশাদার চিকিৎসা সেবা বা মানস চিকিৎসা বিকল্প নয়।';
      case 'mr': return 'CareCompanion शैक्षणिक माहिती आणि सहाय्य संसाधने प्रदान करते. ते व्यावसायिक वैद्यकीय काळजीची जागा घेत नाही.';
      case 'gu': return 'CareCompanion શૈક્ષણિક માહિતી અને સહાયક સંસાધનો પૂરા પાડે છે. તે વ્યાવસાયિક તબીબી સંભાળનું સ્થાન લેતું નથી.';
      case 'pa': return 'CareCompanion ਵਿਦਿਅਕ ਜਾਣਕਾਰੀ ਅਤੇ ਸਹਾਇਤਾ ਸਰੋਤ ਪ੍ਰਦਾਨ ਕਰਦਾ ਹੈ। ਇਹ ਪੇਸ਼ੇਵਰ ਡਾਕਟਰੀ ਦੇਖਭਾਲ ਦਾ ਬਦਲ ਨਹੀਂ ਹੈ।';
      case 'ur': return 'CareCompanion تعلیمی معلومات اور مددگار وسائل فراہم کرتا ہے۔ یہ پیشہ ورانہ طبی دیکھ بھال کا متبادل نہیں ہے۔';
      case 'es': return 'CareCompanion proporciona información educativa y recursos de apoyo. No reemplaza la atención médica o de salud mental profesional.';
      case 'fr': return 'CareCompanion fournit des informations éducatives et des ressources de soutien. Il ne remplace pas les soins médicaux professionnels.';
      case 'de': return 'CareCompanion bietet Bildungsinformationen und Unterstützungsressourcen. Es ersetzt keine professionelle medizinische Versorgung.';
      case 'pt': return 'O CareCompanion fornece informações educacionais e recursos de suporte. Não substitui o atendimento médico profissional.';
      case 'it': return 'CareCompanion fornisce informazioni educative e risorse di supporto. Non sostituisce l\'assistenza medica professionale.';
      case 'zh': return 'CareCompanion 提供教育信息和支持资源。它不能替代专业的医疗或心理健康护理。';
      case 'ja': return 'CareCompanion は教育情報とサポートリソースを提供します。専門的な医療やメンタルケアに代わるものではありません。';
      case 'ko': return 'CareCompanion은 교육 정보 및 지원 리소스를 제공합니다. 전문적인 의료 또는 정신 건강 치료를 대체하지 않습니다.';
      case 'ar': return 'يوفر CareCompanion معلومات تعليمية وموارد دعم. لا يحل محل الرعاية الطبية أو الرعاية النفسية المهنية.';
      default: return 'CareCompanion provides educational information and support resources. It does not replace professional medical or mental health care.';
    }
  }

  String get unableToOpenEmailApp {
    switch (locale.languageCode) {
      case 'hi': return 'आपका ईमेल ऐप खोलने में असमर्थ।';
      case 'te': return 'మీ ఈమెయిల్ యాప్‌ను తెరవడం సాధ్యపడలేదు.';
      case 'ta': return 'உங்கள் மின்னஞ்சல் செயலியைத் திறக்க முடியவில்லை.';
      case 'kn': return 'ನಿಮ್ಮ ಇಮೇಲ್ ಆ್ಯಪ್ ತೆರೆಯಲು ಸಾಧ್ಯವಾಗಿಲ್ಲ.';
      case 'ml': return 'നിങ്ങളുടെ ഇമെയിൽ ആപ്പ് തുറക്കാൻ കഴിഞ്ഞില്ല.';
      case 'bn': return 'আপনার ইমেল অ্যাপ খুলতে অক্ষম।';
      case 'mr': return 'तुमचे ईमेल अॅप उघडण्यात अक्षम.';
      case 'gu': return 'તમારી ઇમેઇલ એપ્લિકેશન ખોલવામાં અસમર્થ.';
      case 'pa': return 'ਤੁਹਾਡੀ ਈਮੇਲ ਐਪ ਖੋਲ੍ਹਣ ਵਿੱਚ ਅਸਮਰੱਥ।';
      case 'ur': return 'آپ کی ای میل ایپ کھولنے میں ناکام۔';
      case 'es': return 'No se pudo abrir tu aplicación de correo electrónico.';
      case 'fr': return 'Impossible d\'ouvrir votre application de messagerie.';
      case 'de': return 'Ihre E-Mail-App konnte nicht geöffnet werden.';
      case 'pt': return 'Não foi possível abrir seu aplicativo de e-mail.';
      case 'it': return 'Impossibile aprire l\'app di posta elettronica.';
      case 'zh': return '无法打开您的电子邮件应用。';
      case 'ja': return 'メールアプリを開くことができません。';
      case 'ko': return '이메일 앱을 열 수 없습니다.';
      case 'ar': return 'عاجز عن فتح تطبيق البريد الإلكتروني الخاص بك.';
      default: return 'Unable to open your email app.';
    }
  }

  String get supportEmailCopied {
    switch (locale.languageCode) {
      case 'hi': return 'सहायता ईमेल कॉपी किया गया।';
      case 'te': return 'సపోర్ట్ ఈమెయిల్ కాపీ చేయబడింది.';
      case 'ta': return 'ஆதரவு மின்னஞ்சல் நகலெடுக்கப்பட்டது.';
      case 'kn': return 'ಬೆಂಬಲ ಇಮೇಲ್ ನಕಲಿಸಲಾಗಿದೆ.';
      case 'ml': return 'പിന്തുണ ഇമെയിൽ കോപ്പി ചെയ്തു.';
      case 'bn': return 'সহায়তা ইমেল কপি করা হয়েছে।';
      case 'mr': return 'मदत ईमेल कॉपी केला.';
      case 'gu': return 'સપોર્ટ ઇમેઇલ કોપી કર્યો.';
      case 'pa': return 'ਸਹਾਇਤਾ ਈਮੇਲ ਕਾਪੀ ਕੀਤੀ ਗਈ।';
      case 'ur': return 'سپورٹ ای میل کاپی ہو گئی۔';
      case 'es': return 'Correo de soporte copiado.';
      case 'fr': return 'E-mail d\'assistance copié.';
      case 'de': return 'Support-E-Mail kopiert.';
      case 'pt': return 'E-mail de suporte copiado.';
      case 'it': return 'Email di supporto copiata.';
      case 'zh': return '支持电子邮箱已复制。';
      case 'ja': return 'サポートメールをコピーしました。';
      case 'ko': return '지원 이메일이 복사되었습니다.';
      case 'ar': return 'تم نسخ البريد الإلكتروني للدعم.';
      default: return 'Support email copied.';
    }
  }

  String get howCanWeHelpHeader {
    switch (locale.languageCode) {
      case 'hi': return 'हम कैसे मदद कर सकते हैं?';
      case 'te': return 'మేము ఎలా సహాయపడగలము?';
      case 'ta': return 'நாங்கள் எவ்வாறு உதவ முடியும்?';
      case 'kn': return 'ನಾವು ಹೇಗೆ ಸಹಾಯ ಮಾಡಬಹುದು?';
      case 'ml': return 'ഞങ്ങൾക്ക് എങ്ങനെ സഹായിക്കാനാകും?';
      case 'bn': return 'আমরা কীভাবে সাহায্য করতে পারি?';
      case 'mr': return 'आम्ही कशी मदत करू शकतो?';
      case 'gu': return 'અમે કેવી રીતે મદદ કરી શકીએ?';
      case 'pa': return 'ਅਸੀਂ ਕਿਵੇਂ ਮਦਦ ਕਰ ਸਕਦੇ ਹਾਂ?';
      case 'ur': return 'ہم کیسے مدد کر سکتے ہیں؟';
      case 'es': return '¿Cómo podemos ayudarte?';
      case 'fr': return 'Comment pouvons-nous vous aider ?';
      case 'de': return 'Wie können wir helfen?';
      case 'pt': return 'Como podemos ajudar?';
      case 'it': return 'Come possiamo aiutarti?';
      case 'zh': return '我们可以提供什么帮助？';
      case 'ja': return 'どのようなご用件でしょうか？';
      case 'ko': return '무엇을 도와드릴까요?';
      case 'ar': return 'كيف يمكننا المساعدة؟';
      default: return 'How can we help?';
    }
  }

  String get howCanWeHelpDesc {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion और इसकी सुविधाओं के बारे में सामान्य प्रश्नों के उत्तर खोजें।';
      case 'te': return 'CareCompanion మరియు దాని ఫీచర్‌ల గురించి సాధారణ ప్రశ్నలకు సమాధానాలను కనుగొనండి.';
      case 'ta': return 'CareCompanion மற்றும் அதன் அம்சங்கள் பற்றிய பொதுவான கேள்விகளுக்கான பதில்களைக் கண்டறியவும்.';
      case 'kn': return 'CareCompanion ಮತ್ತು ಅದರ ವೈಶಿಷ್ಟ್ಯಗಳ ಕುರಿತು ಸಾಮಾನ್ಯ ಪ್ರಶ್ನೆಗಳಿಗೆ ಉತ್ತರಗಳನ್ನು ಹುಡುಕಿ.';
      case 'ml': return 'CareCompanion-നെയും അതിന്റെ സവിശേഷതകളെയും കുറിച്ചുള്ള ചോദ്യങ്ങൾക്ക് ഉത്തരം കണ്ടെത്തുക.';
      case 'bn': return 'CareCompanion এবং এর বৈশিষ্ট্য সম্পর্কিত সাধারণ প্রশ্নের উত্তর খুঁজুন।';
      case 'mr': return 'CareCompanion आणि त्याच्या वैशिष्ट्यांबद्दलच्या प्रश्नांची उत्तरे शोधा.';
      case 'gu': return 'CareCompanion અને તેની સુવિધાઓ વિશેના સામાન્ય પ્રશ્નોના જવાબો શોધો.';
      case 'pa': return 'CareCompanion ਅਤੇ ਇਸਦੀਆਂ ਵਿਸ਼ੇਸ਼ਤਾਵਾਂ ਬਾਰੇ ਆਮ ਸਵਾਲਾਂ ਦੇ ਜਵਾਬ ਲੱਭੋ।';
      case 'ur': return 'CareCompanion اور اس کی خصوصیات کے بارے میں عام سوالات کے جوابات تلاش کریں۔';
      case 'es': return 'Encuentra respuestas a preguntas frecuentes sobre CareCompanion y sus funciones.';
      case 'fr': return 'Trouvez des réponses aux questions fréquentes sur CareCompanion et ses fonctionnalités.';
      case 'de': return 'Finden Sie Antworten auf häufige Fragen zu CareCompanion und seinen Funktionen.';
      case 'pt': return 'Encontre respostas para perguntas frequentes sobre o CareCompanion e seus recursos.';
      case 'it': return 'Trova risposte alle domande frequenti su CareCompanion e le sue funzionalità.';
      case 'zh': return '查找有关 CareCompanion 及其功能的常见问题的解答。';
      case 'ja': return 'CareCompanion とその機能に関するよくある質問の回答をご覧いただけます。';
      case 'ko': return 'CareCompanion 및 해당 기능에 대해 자주 묻는 질문의 답변을 찾아보세요.';
      case 'ar': return 'العثور على إجابات للأسئلة الشائعة حول CareCompanion وميزاته.';
      default: return 'Find answers to common questions about CareCompanion and its features.';
    }
  }

  String get frequentlyAskedQuestionsTitle {
    switch (locale.languageCode) {
      case 'hi': return 'अक्सर पूछे जाने वाले प्रश्न';
      case 'te': return 'తరచుగా అడిగే ప్రశ్నలు';
      case 'ta': return 'அடிக்கடி கேட்கப்படும் கேள்விகள்';
      case 'kn': return 'ಪದೇ ಪದೇ ಕೇಳಲಾಗುವ ಪ್ರಶ್ನೆಗಳು';
      case 'ml': return 'പതിവായി ചോദിക്കുന്ന ചോദ്യങ്ങൾ';
      case 'bn': return 'সচরাচর জিজ্ঞাসিত প্রশ্নাবলী';
      case 'mr': return 'सतत विचारले जाणारे प्रश्न';
      case 'gu': return 'વારંવાર પૂછાતા પ્રશ્નો';
      case 'pa': return 'ਅਕਸਰ ਪੁੱਛੇ ਜਾਂਦੇ ਸਵਾਲ';
      case 'ur': return 'ثرثر پوچھے جانے والے سوالات';
      case 'es': return 'Preguntas frecuentes';
      case 'fr': return 'Foire aux questions';
      case 'de': return 'Häufig gestellte Fragen';
      case 'pt': return 'Perguntas frequentes';
      case 'it': return 'Domande frequenti';
      case 'zh': return '常见问题';
      case 'ja': return 'よくある質問';
      case 'ko': return '자주 묻는 질문';
      case 'ar': return 'الأسئلة الشائعة';
      default: return 'Frequently Asked Questions';
    }
  }

  String get faqQ1 {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion क्या है?';
      case 'te': return 'CareCompanion అంటే ఏమిటి?';
      case 'ta': return 'CareCompanion என்றால் என்ன?';
      case 'kn': return 'CareCompanion ಎಂದರೇನು?';
      case 'ml': return 'CareCompanion എന്നാൽ എന്താണ്?';
      case 'bn': return 'CareCompanion কি?';
      case 'mr': return 'CareCompanion काय आहे?';
      case 'gu': return 'CareCompanion શું છે?';
      case 'pa': return 'CareCompanion ਕੀ ਹੈ?';
      case 'ur': return 'CareCompanion کیا ہے؟';
      case 'es': return '¿Qué es CareCompanion?';
      case 'fr': return 'Qu\'est-ce que CareCompanion ?';
      case 'de': return 'Was ist CareCompanion?';
      case 'pt': return 'O que é o CareCompanion?';
      case 'it': return 'Cos\'è CareCompanion?';
      case 'zh': return '什么是 CareCompanion？';
      case 'ja': return 'CareCompanion とは何ですか？';
      case 'ko': return 'CareCompanion이란 무엇인가요?';
      case 'ar': return 'ما هو CareCompanion؟';
      default: return 'What is CareCompanion?';
    }
  }

  String get faqA1 {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion एक सहायक स्वास्थ्य और भलाई मंच है जिसे स्तन स्वास्थ्य जागरूकता, शैक्षिक संसाधन, मानसिक भलाई सहायता और प्रासंगिक सहायता सेवाओं तक पहुंच प्रदान करने के लिए डिज़ाइन किया गया है।';
      case 'te': return 'CareCompanion అనేది రొమ్ము ఆరోగ్య అవగాహన, విద్యా వనరులు, మానసిక సౌఖ్య మద్దతు మరియు సంబంధిత సేవల ప్రవేశాన్ని అందించడానికి రూపొందించబడిన ఆరోగ్య వేదిక.';
      case 'ta': return 'CareCompanion என்பது மார்பக சுகாதார விழிப்புணர்வு, கல்வி வளங்கள் மற்றும் மனநல ஆதரவை வழங்குவதற்காக வடிவமைக்கப்பட்ட ஆதரவான தளமாகும்.';
      case 'kn': return 'CareCompanion ಎಂಬುದು ಸ್ತನ ಆರೋಗ್ಯ ಅರಿವು, ಶೈಕ್ಷಣಿಕ ಸಂಪನ್ಮೂಲಗಳು ಮತ್ತು ಮಾನಸಿಕ ಆರೋಗ್ಯ ಬೆಂಬಲವನ್ನು ಒದಗಿಸಲು ವಿನ್ಯಾಸಗೊಳಿಸಲಾದ ವೇದಿಕೆಯಾಗಿದೆ.';
      case 'ml': return 'ആരോഗ്യ അവബോധം, മാനസിക പിന്തുണ, പ്രസക്തമായ സേവനങ്ങൾ എന്നിവ നൽകാൻ രൂപകൽപ്പന ചെയ്തിട്ടുള്ള ഒരു പ്ലാറ്റ്‌ഫോമാണ് CareCompanion.';
      case 'bn': return 'CareCompanion হলো একটি স্বাস্থ্য ও মানসিক সুস্থতার প্ল্যাটফর্ম যা স্তন স্বাস্থ্য সচেতনতা এবং সহায়তামূলক পরিষেবা প্রদান করে।';
      case 'mr': return 'CareCompanion हे एक सहाय्यक आरोग्य आणि मानसिक स्वास्थ्य व्यासपीठ आहे जे स्तन आरोग्य जागरूकता आणि शैक्षणिक संसाधने प्रदान करते.';
      case 'gu': return 'CareCompanion એ એક સહાયક આરોગ્ય અને સુખાકારી પ્લેટફોર્મ છે જે સ્તન સ્વાસ્થ્ય જાગૃતિ અને શૈક્ષણિક સંસાધનો પ્રદાન કરે છે.';
      case 'pa': return 'CareCompanion ਇੱਕ ਸਹਾਇਕ ਸਿਹਤ ਅਤੇ ਤੰਦਰੁਸਤੀ ਪਲੇਟਫਾਰਮ ਹੈ ਜੋ ਛਾਤੀ ਦੀ ਸਿਹਤ ਜਾਗਰੂਕਤਾ ਅਤੇ ਵਿਦਿਅਕ ਸਰੋਤ ਪ੍ਰਦਾਨ ਕਰਦਾ ਹੈ।';
      case 'ur': return 'CareCompanion ایک معاون صحت اور تندرستی کا پلیٹ فارم ہے جو چھاتی کی صحت کی آگاہی اور تعلیمی وسائل فراہم کرتا ہے۔';
      case 'es': return 'CareCompanion es una plataforma de apoyo para la salud y el bienestar diseñada para brindar concienciación sobre la salud mamaria, recursos educativos y apoyo para el bienestar mental.';
      case 'fr': return 'CareCompanion est une plateforme de santé et de bien-être conçue pour sensibiliser à la santé des seins, fournir des ressources éducatives et un soutien au bien-être mental.';
      case 'de': return 'CareCompanion ist eine unterstützende Gesundheits- und Wohlbefindensplattform für Brustgesundheitsaufklärung und mentale Unterstützung.';
      case 'pt': return 'CareCompanion é uma plataforma de apoio à saúde e bem-estar projetada para fornecer conscientização sobre a saúde das mamas e recursos educativos.';
      case 'it': return 'CareCompanion è una piattaforma di supporto per la salute e il benessere progettata per sensibilizzare sulla salute del seno e fornire risorse educative.';
      case 'zh': return 'CareCompanion 是一个健康与心理关怀支持平台，旨在提供乳房健康意识、教育资源、心理健康支持及相关服务。';
      case 'ja': return 'CareCompanion は、乳房の健康に関する意識向上、教育リソース、メンタルヘルスのサポートなどを提供するプラットフォームです。';
      case 'ko': return 'CareCompanion은 유방 건강 인지, 교육 리소스, 정신 건강 지원 및 관련 지원 서비스를 제공하도록 설계된 건강 및 웰빙 플랫폼입니다.';
      case 'ar': return 'CareCompanion هي منصة داعمة للصحة والرفاهية تم تصميمها التوعية بصحة الثدي وتوفير الموارد التعليمية والدعم النفسي.';
      default: return 'CareCompanion is a supportive health and wellbeing platform designed to provide breast health awareness, educational resources, mental wellbeing support, and access to relevant support services.';
    }
  }

  String get faqQ2 {
    switch (locale.languageCode) {
      case 'hi': return 'क्या CareCompanion स्तन कैंसर का निदान करता है?';
      case 'te': return 'CareCompanion రొమ్ము క్యాన్సర్‌ను నిర్ధారిస్తుందా?';
      case 'ta': return 'CareCompanion மார்பக புற்றுநோயைக் கண்டறியுமா?';
      case 'kn': return 'CareCompanion ಸ್ತನ ಕ್ಯಾನ್ಸರ್ ಅನ್ನು ಪತ್ತೆಹಚ್ಚುತ್ತದೆಯೇ?';
      case 'ml': return 'CareCompanion സ്തനാർബുദം നിർണ്ണയിക്കുന്നുണ്ടോ?';
      case 'bn': return 'CareCompanion কি স্তন ক্যান্সার নির্ণয় করে?';
      case 'mr': return 'CareCompanion स्तनाच्या कर्करोगाचे निदान करते का?';
      case 'gu': return 'શું CareCompanion સ્તનના કેન્સરનું નિદાન કરે છે?';
      case 'pa': return 'ਕੀ CareCompanion ਛਾਤੀ ਦੇ ਕੈਂਸਰ ਦਾ ਨਿਦਾਨ ਕਰਦਾ ਹੈ?';
      case 'ur': return 'کیا CareCompanion چھاتی کے کینسر کی تشخیص کرتا ہے؟';
      case 'es': return '¿CareCompanion diagnostica el cáncer de mama?';
      case 'fr': return 'CareCompanion diagnostique-t-il le cancer du sein ?';
      case 'de': return 'Diagnostiziert CareCompanion Brustkrebs?';
      case 'pt': return 'O CareCompanion diagnostica o câncer de mama?';
      case 'it': return 'CareCompanion diagnostica il cancro al seno?';
      case 'zh': return 'CareCompanion 会诊断乳腺癌吗？';
      case 'ja': return 'CareCompanion は乳がんの診断を行いますか？';
      case 'ko': return 'CareCompanion이 유방암을 진단하나요?';
      case 'ar': return 'هل يشخص CareCompanion سرطان الثدي؟';
      default: return 'Does CareCompanion diagnose breast cancer?';
    }
  }

  String get faqA2 {
    switch (locale.languageCode) {
      case 'hi': return 'नहीं। CareCompanion स्तन कैंसर या किसी अन्य चिकित्सीय स्थिति का निदान नहीं करता है। प्रश्नावली एक शैक्षिक उपकरण है और इसे चिकित्सीय निदान के रूप में उपयोग नहीं किया जाना चाहिए। यदि आप कोई नया बदलाव देखते हैं, तो किसी योग्य स्वास्थ्य देखभाल पेशेवर से परामर्श लें।';
      case 'te': return 'లేదు. CareCompanion రొమ్ము క్యాన్సర్ లేదా మరే ఇతర వైద్య పరిస్థితిని నిర్ధారించదు. ప్రశ్నాపత్రం అనేది ఒక విద్యా సాధనం. ఏవైనా మార్పులు గమనిస్తే, అర్హత కలిగిన వైద్యుడిని సంప్రదించండి.';
      case 'ta': return 'இல்லை. CareCompanion மார்பகப் புற்றுநோய் அல்லது பிற மருத்துவ நிலைமைகளைக் கண்டறியாது. இது ஒரு கல்வி மட்டுமே. மாற்றங்களைக் கவனித்தால் மருத்துவரை அணுகவும்.';
      case 'kn': return 'ಇಲ್ಲ. CareCompanion ಸ್ತನ ಕ್ಯಾನ್ಸರ್ ಅನ್ನು ಪತ್ತೆಹಚ್ಚುವುದಿಲ್ಲ. ಪ್ರಶ್ನಾವಳಿಯು ಶೈಕ್ಷಣಿಕ ಸಾಧನವಾಗಿದೆ. ನೀವು ಯಾವುದೇ ಬದಲಾವಣೆಯನ್ನು ಗಮನಿಸಿದರೆ, ವೈದ್ಯರನ್ನು ಸಂಪರ್ಕಿಸಿ.';
      case 'ml': return 'ഇല്ല. CareCompanion സ്തനാർബുദമോ മറ്റ് രോഗങ്ങളോ നിർണ്ണയിക്കുന്നില്ല. എന്തെങ്കിലും മാറ്റം ശ്രദ്ധയിൽപ്പെട്ടാൽ ഡോക്ടറെ കാണുക.';
      case 'bn': return 'না। CareCompanion স্তন ক্যান্সার নির্ণয় করে না। এটি একটি শিক্ষামূলক সরঞ্জাম। আপনি কোনো পরিবর্তন লক্ষ্য করলে ডাক্তারের পরামর্শ নিন।';
      case 'mr': return 'नाही. CareCompanion कर्करोगाचे निदान करत नाही. प्रश्नावली हे शैक्षणिक साधन आहे. काही नवीन बदल आढळल्यास डॉक्टरांशी संपर्क साधा.';
      case 'gu': return 'ના. CareCompanion સ્તન કેન્સરનું નિદાન કરતું નથી. તે એક શૈક્ષણિક સાધન છે. તબીબી સલાહ માટે યોગ્ય તબીબનો સંપર્ક કરો.';
      case 'pa': return 'ਨਹੀਂ। CareCompanion ਛਾਤੀ ਦੇ ਕੈਂਸਰ ਦਾ ਨਿਦਾਨ ਨਹੀਂ ਕਰਦਾ। ਇਹ ਇੱਕ ਵਿਦਿਅਕ ਸਾਧਨ ਹੈ। ਡਾਕਟਰ ਦੀ સલાਹ ਲਵੋ।';
      case 'ur': return 'نہیں۔ CareCompanion کینسر کی تشخیص نہیں کرتا ہے۔ سوالنامہ صرف ایک تعلیمی ذریعہ ہے۔ نئی تبدیلی کی صورت میں ڈاکٹر سے رجوع کریں۔';
      case 'es': return 'No. CareCompanion no diagnostica cáncer de mama ni ninguna otra afección médica. El cuestionario es una herramienta educativa y no debe utilizarse como diagnóstico médico. Si notas cambios, consulta a un profesional de la salud.';
      case 'fr': return 'Non. CareCompanion ne diagnostique pas le cancer du sein ni aucune autre condition médicale. Le questionnaire est un outil éducatif. Si vous remarquez un changement, consultez un professionnel de la santé.';
      case 'de': return 'Nein. CareCompanion diagnostiziert keinen Brustkrebs oder andere Erkrankungen. Der Fragebogen ist ein Bildungsinstrument. Wenden Sie sich bei Veränderungen an einen Arzt.';
      case 'pt': return 'Não. O CareCompanion não diagnostica o câncer de mama ou qualquer outra condição médica. O questionário é uma ferramenta educativa. Se notar alterações, consulte um profissional de saúde.';
      case 'it': return 'No. CareCompanion non diagnostica il cancro al seno o qualsiasi altra condizione medica. Il questionario è uno strumento educativo. Se noti cambiamenti, consulta un medico.';
      case 'zh': return '否。CareCompanion 不诊断乳腺癌或任何其他疾病。该问卷是一项教育工具，不能作为医疗诊断。如果您发现任何异常变化，请咨询专业医生。';
      case 'ja': return 'いいえ。CareCompanion は乳がんやその他の病気の診断を行いません。問診は教育的ツールです。気になる変化がある場合は、専門の医師にご相談ください。';
      case 'ko': return '아니요. CareCompanion은 유방암이나 기타 질환을 진단하지 않습니다. 질문지는 교육용 도구입니다. 변화가 우려되는 경우 의사와 상담하세요.';
      case 'ar': return 'لا. لا يشخص CareCompanion سرطان الثدي أو أي حالة طبية أخرى. الاستبيان أداة تعليمية فقط. استشر طبيبًا مختصًا إذا لاحظت أي تغييرات.';
      default: return 'No. CareCompanion does not diagnose breast cancer or any other medical condition. The breast health questionnaire is an educational tool and should not be used as a medical diagnosis. If you notice a new or persistent breast change, consult a qualified healthcare professional.';
    }
  }

  String get faqQ3 {
    switch (locale.languageCode) {
      case 'hi': return 'स्तन स्वास्थ्य प्रश्नावली कैसे काम करती है?';
      case 'te': return 'రొమ్ము ఆరోగ్య ప్రశ్నాపత్రం ఎలా పనిచేస్తుంది?';
      case 'ta': return 'மார்பக சுகாதார வினாடி வினா எவ்வாறு செயல்படுகிறது?';
      case 'kn': return 'ಸ್ತನ ಆರೋಗ್ಯ ಪ್ರಶ್ನಾವಳಿ ಹೇಗೆ ಕೆಲಸ ಮಾಡುತ್ತದೆ?';
      case 'ml': return 'സ്തന ആരോഗ്യ ചോദ്യവലി എങ്ങനെയാണ് പ്രവർത്തിക്കുന്നത്?';
      case 'bn': return 'স্তনের স্বাস্থ্য প্রশ্নাবলী কীভাবে কাজ করে?';
      case 'mr': return 'स्तन आरोग्य प्रश्नावली कशी काम करते?';
      case 'gu': return 'સ્તન સ્વાસ્થ્ય પ્રશ્નાવલી કેવી રીતે કામ કરે છે?';
      case 'pa': return 'ਛਾਤੀ ਦੀ ਸਿਹਤ ਪ੍ਰਸ਼ਨ-ਮਾਲਾ ਕਿਵੇਂ ਕੰਮ ਕਰਦੀ ਹੈ?';
      case 'ur': return 'چھاتی کی صحت کا سوالنامہ کیسے کام کرتا ہے؟';
      case 'es': return '¿Cómo funciona el cuestionario de salud mamaria?';
      case 'fr': return 'Comment fonctionne le questionnaire sur la santé des seins ?';
      case 'de': return 'Wie funktioniert der Fragebogen zur Brustgesundheit?';
      case 'pt': return 'Como funciona o questionário de saúde das mamas?';
      case 'it': return 'Come funziona il questionario sulla salute del seno?';
      case 'zh': return '乳房健康问卷是如何工作的？';
      case 'ja': return '乳房健康問診はどのように機能しますか？';
      case 'ko': return '유방 건강 질문지는 어떻게 작동하나요?';
      case 'ar': return 'كيف يعمل استبيان صحة الثدي؟';
      default: return 'How does the breast health questionnaire work?';
    }
  }

  String get faqA3 {
    switch (locale.languageCode) {
      case 'hi': return 'प्रश्नावली आपकी आयु, लक्षण, पारिवारिक इतिहास और पिछली जांच के बारे में प्रश्न पूछती है। कुछ प्रश्न आपके पिछले उत्तरों के आधार पर दिखाई देते हैं।';
      case 'te': return 'ప్రశ్నాపత్రం మీ వయస్సు, లక్షణాలు, కుటుంబ చరిత్ర మరియు రొమ్ము పరిస్థితుల గురించి ప్రశ్నలు అడుగుతుంది.';
      case 'ta': return 'வினாடி வினா உங்கள் வயது, அறிகுறிகள், குடும்ப வரலாறு மற்றும் பரிசோதனை வரலாறு பற்றிய கேள்விகளக் கேட்கிறது.';
      case 'kn': return 'ಪ್ರಶ್ನಾವಳಿಯು ನಿಮ್ಮ ವಯಸ್ಸು, ರೋಗಲಕ್ಷಣಗಳು, ಕೌಟುಂಬಿಕ ಇತಿಹಾಸ ಮತ್ತು ತಪಾಸಣೆ ಇತಿಹಾಸದ ಕುರಿತು ಕೇಳುತ್ತದೆ.';
      case 'ml': return 'നിങ്ങളുടെ പ്രായം, ലക്ഷണങ്ങൾ, കുടുംബ ചരിത്രം എന്നിവയെക്കുറിച്ചുള്ള ചോദ്യങ്ങൾ ചോദ്യവലി ചോദിക്കുന്നു.';
      case 'bn': return 'প্রশ্নাবলীটি আপনার বয়স, লক্ষণ, পারিবারিক ইতিহাস এবং পূর্ববর্তী পরীক্ষার ইতিহাস সম্পর্কে জিজ্ঞাসা করে।';
      case 'mr': return 'प्रश्नावली तुमच्या वयाबद्दल, लक्षणांबद्दल, कौटुंबिक इतिहासाबद्दल प्रश्न विचारते.';
      case 'gu': return 'પ્રશ્નાવલી તમારી ઉંમર, લક્ષણો, કૌટુંબિક ઇતિહાસ અને સ્ક્રિનિંગ ઇતિહાસ વિશે પ્રશ્નો પૂછે છે.';
      case 'pa': return 'ਪ੍ਰਸ਼ਨ-ਮਾਲਾ ਤੁਹਾਡੀ ਉਮਰ, ਲੱਛਣਾਂ, ਅਤੇ ਪਰਿਵਾਰਕ ਇਤਿਹਾਸ ਬਾਰੇ ਸਵਾਲ ਪੁੱਛਦੀ ਹੈ।';
      case 'ur': return 'سوالنامہ آپ کی عمر، علامات، خاندانی ہسٹری اور اسکریننگ ہسٹری کے بارے میں پوچھتا ہے۔';
      case 'es': return 'El cuestionario realiza preguntas sobre tu edad, síntomas, antecedentes familiares e historial de exámenes. Algunas preguntas aparecen según tus respuestas anteriores.';
      case 'fr': return 'Le questionnaire pose des questions sur votre âge, vos symptômes, vos antécédents familiaux et votre historique de dépistage.';
      case 'de': return 'Der Fragebogen stellt Fragen zu Alter, Symptomen, Familiengeschichte und Vorsorgeuntersuchungen.';
      case 'pt': return 'O questionário faz perguntas sobre sua idade, sintomas, histórico familiar e de exames.';
      case 'it': return 'Il questionario pone domande su età, sintomi, storia familiare e storia dei controlli.';
      case 'zh': return '问卷会询问有关您的年龄、症状、家族病史及检查记录的问题。有些问题根据您之前的回答动态显示。';
      case 'ja': return '問診では、年齢、症状、家族歴、検診歴について質問します。回答に応じて次の質問が変わります。';
      case 'ko': return '질문지는 나이, 증상, 가족력 및 검진 기록에 대해 질문합니다. 이전 답변에 따라 질문이 다르게 나타납니다.';
      case 'ar': return 'يطرح الاستبيان سلسلة من الأسئلة حول عمرك وأعراضك والتاريخ العائلي والفحوصات السابقة.';
      default: return 'The questionnaire asks a series of questions about your age, symptoms, previous breast conditions, family history, pregnancy history, menopause, hormone replacement therapy, and screening history. Some questions appear based on your previous answers.';
    }
  }

  String get faqQ4 {
    switch (locale.languageCode) {
      case 'hi': return 'यदि मुझे कोई चिंताजनक लक्षण दिखे तो मुझे क्या करना चाहिए?';
      case 'te': return 'నాకు ఆందోళనకరమైన లక్షణం ఉంటే నేను ఏమి చేయాలి?';
      case 'ta': return 'எனக்கு கவலையளிக்கும் அறிகுறி இருந்தால் நான் என்ன செய்ய வேண்டும்?';
      case 'kn': return 'ನನಗೆ ಕಳವಳಕಾರಿ ರೋಗಲಕ್ಷಣವಿದ್ದರೆ ನಾನು ಏನು ಮಾಡಬೇಕು?';
      case 'ml': return 'എനിക്ക് ആശങ്കാജനകമായ ലക്ഷണമുണ്ടെങ്കിൽ ഞാൻ എന്ത് ചെയ്യണം?';
      case 'bn': return 'যদি আমার কোনো উদ্বেগের লক্ষণ থাকে তবে আমার কী করা উচিত?';
      case 'mr': return 'मला काही चिंतेचे लक्षण असल्यास मी काय करावे?';
      case 'gu': return 'જો મને કોઈ ચિંતાજનક લક્ષણ હોય તો મારે શું કરવું જોઈએ?';
      case 'pa': return 'ਜੇਕਰ ਮੈਨੂੰ ਕੋਈ ਚਿੰਤਾਜਨਕ ਲੱਛਣ ਹੋਵੇ ਤਾਂ ਮੈਨੂੰ ਕੀ ਕਰਨਾ ਚਾਹੀਦਾ ਹੈ?';
      case 'ur': return 'اگر مجھے کوئی تشویشناک علامت محسوس ہو تو مجھے کیا کرنا چاہیے؟';
      case 'es': return '¿Qué debo hacer si tengo un síntoma preocupante?';
      case 'fr': return 'Que dois-je faire si j\'ai un symptôme préoccupant ?';
      case 'de': return 'Was sollte ich tun, wenn ich ein besorgniserregendes Symptom habe?';
      case 'pt': return 'O que devo fazer se tiver um sintoma preocupante?';
      case 'it': return 'Cosa devo fare se ho un sintomo preoccupante?';
      case 'zh': return '如果有令人担心的症状，我该怎么办？';
      case 'ja': return '気になる症状がある場合はどうすればよいですか？';
      case 'ko': return '우려되는 증상이 있는 경우 어떻게 해야 하나요?';
      case 'ar': return 'ماذا يجب أن أفعل إذا كان لدي عرض مقلق؟';
      default: return 'What should I do if I have a concerning symptom?';
    }
  }

  String get faqA4 {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion लक्षण के कारण का निर्धारण नहीं कर सकता। यदि आप कोई नया या असामान्य बदलाव देखते हैं, तो डॉक्टर से परामर्श लें। आपात स्थिति में तुरंत आपातकालीन सेवा से संपर्क करें।';
      case 'te': return 'CareCompanion లక్షణానికి కారణాన్ని నిర్ధారించలేదు. మార్పులు ఉంటే వైద్యుడిని సంప్రదించండి. అత్యవసర పరిస్థితిలో స్థానిక అత్యవసర సేవను సంప్రదించండి.';
      case 'ta': return 'CareCompanion அறிகுறியின் காரணத்தை தீர்மானிக்க முடியாது. மாறுதல்கள் இருந்தால் மருத்துவரை அணுகவும். அவசரநிலைக்கு அவசர சேவையை அழைக்கவும்.';
      case 'kn': return 'CareCompanion ಕಾರಣವನ್ನು ನಿರ್ಧರಿಸಲು ಸಾಧ್ಯವಿಲ್ಲ. ಬದಲಾವಣೆಗಳಿದ್ದರೆ ವೈದ್ಯರನ್ನು ಭೇಟಿಯಾಗಿ.';
      case 'ml': return 'രോഗലക്ഷണങ്ങളുടെ കാരണം നിർണ്ണയിക്കാൻ ആപ്പിന് കഴിയില്ല. അടിയന്തിര ഘട്ടങ്ങളിൽ ഡോക്ടറെ കാണുക.';
      case 'bn': return 'CareCompanion লক্ষণের কারণ নির্ধারণ করতে পারে না। পরিবর্তনের ক্ষেত্রে ডাক্তার দেখান।';
      case 'mr': return 'CareCompanion लक्षणाचे कारण ठरवू शकत नाही. बदल असल्यास डॉक्टरांशी संपर्क साधा.';
      case 'gu': return 'CareCompanion લક્ષણનું કારણ નક્કી કરી શકતું નથી. ફેરફાર થાય તો ડોક્ટરનો સંપર્ક કરો.';
      case 'pa': return 'CareCompanion ਲੱਛਣ ਦਾ ਕਾਰਨ ਨਿਰਧਾਰਤ ਨਹੀਂ ਕਰ ਸਕਦਾ। ਡਾਕਟਰ ਨਾਲ ਸੰਪਰਕ ਕਰੋ।';
      case 'ur': return 'CareCompanion علامات کی وجہ نہیں بتا سکتا۔ ڈاکٹر سے مشورہ کریں یا ہنگامی سروس سے رابطہ کریں۔';
      case 'es': return 'CareCompanion no puede determinar la causa de un síntoma. Si tienes un cambio inusual o persistente, consulta a un médico. En caso de emergencia, llama al servicio local.';
      case 'fr': return 'CareCompanion ne peut pas déterminer la cause d\'un symptôme. En cas de changement persistant, consultez un médecin. En cas d\'urgence, contactez les secours.';
      case 'de': return 'CareCompanion kann die Ursache nicht feststellen. Suchen Sie einen Arzt auf. Rufen Sie im Notfall den Notdienst an.';
      case 'pt': return 'O CareCompanion não pode determinar a causa de um sintoma. Se houver alterações, consulte um médico. Em emergências, entre em contato com os serviços locais.';
      case 'it': return 'CareCompanion non può determinare la causa di un sintomo. In caso di modifiche, consulta un medico.';
      case 'zh': return 'CareCompanion 无法判断症状的原因。如果您发现持续异常的变化，请预约合格医生进行检查。如遇紧急情况，请立即拨打急救电话。';
      case 'ja': return 'CareCompanion は症状の原因を特定できません。変化がある場合は医師の診察を受けてください。緊急の場合は救急サービスをご利用ください。';
      case 'ko': return 'CareCompanion은 증상의 원인을 결정할 수 없습니다. 지속적인 변화가 있다면 의사와 상담하세요. 응급 상황 시 응급 서비스에 즉시 연락하세요.';
      case 'ar': return 'لا يمكن لـ CareCompanion تحديد سبب الاعراض. استشر طبيبًا عند وجود تغيرات جديدة. في الطوارئ اتصل بخدمة الطوارئ فوراً.';
      default: return 'CareCompanion cannot determine the cause of a symptom. If you have a new, unusual, or persistent breast change, arrange an evaluation with a qualified healthcare professional. For a medical emergency, contact your local emergency service immediately.';
    }
  }

  String get faqQ5 {
    switch (locale.languageCode) {
      case 'hi': return 'मानसिक भलाई अनुभाग क्या है?';
      case 'te': return 'మానసిక సౌఖ్య విభాగం అంటే ఏమిటి?';
      case 'ta': return 'மனநலப் பிரிவு என்றால் என்ன?';
      case 'kn': return 'ಮಾನಸಿಕ ಆರೋಗ್ಯ ವಿಭಾಗ ಎಂದರೇನು?';
      case 'ml': return 'മാനസിക സൗഖ്യ വിഭാഗം എന്നാൽ എന്താണ്?';
      case 'bn': return 'মানসিক সুস্থতা বিভাগ কি?';
      case 'mr': return 'मानसिक आरोग्य विभाग काय आहे?';
      case 'gu': return 'માનસિક સુખાકારી વિભાગ શું છે?';
      case 'pa': return 'ਮਾਨਸਿਕ ਤੰਦਰੁਸਤੀ ਵਿਭਾਗ ਕੀ ਹੈ?';
      case 'ur': return 'ذہنی تندرستی کا شعبہ کیا ہے؟';
      case 'es': return '¿Qué es la sección de Bienestar Mental?';
      case 'fr': return 'Qu\'est-ce que la section Bien-être mental ?';
      case 'de': return 'Was ist der Bereich Mentales Wohlbefinden?';
      case 'pt': return 'O que é a seção de Bem-Estar Mental?';
      case 'it': return 'Cos\'è la sezione Benessere mentale?';
      case 'zh': return '什么是“心理健康”板块？';
      case 'ja': return '「メンタルウェルビーイング」セクションとは何ですか？';
      case 'ko': return '정신적 웰빙 섹션이란 무엇인가요?';
      case 'ar': return 'ما هو قسم الرفاهية الذهنية؟';
      default: return 'What is the Mental Wellbeing section?';
    }
  }

  String get faqA5 {
    switch (locale.languageCode) {
      case 'hi': return 'मानसिक भलाई अनुभाग सहायक गतिविधियां और संसाधन प्रदान करता है, जिसमें मूड चेक-इन, सांस लेने के व्यायाम और तनाव मार्गदर्शन शामिल हैं।';
      case 'te': return 'మానసిక సౌఖ్య విభాగం మూడ్ చెక్-ఇన్‌లు, శ్వాస వ్యాయామాలు మరియు ఒత్తిడి మార్గదర్శకత్వంతో సహా సపోర్టివ్ యాక్టివిటీలను అందిస్తుంది.';
      case 'ta': return 'மனநலப் பிரிவு மனநிலை சோதனைகள், மூச்சுப் பயிற்சிகள் மற்றும் மன அழுத்த வழிகாட்டுதல் உள்ளிட்ட ஆதரவு நடவடிக்கைகளை வழங்குகிறது.';
      case 'kn': return 'ಮಾನಸಿಕ ಆರೋಗ್ಯ ವಿಭಾಗವು ಮೂಡ್ ಚೆಕ್-ಇನ್‌ಗಳು ಮತ್ತು ಉಸಿರಾಟದ ವ್ಯಾಯಾಮಗಳಂತಹ ಬೆಂಬಲ ಚಟುವಟಿಕೆಗಳನ್ನು ಒದಗಿಸುತ್ತದೆ.';
      case 'ml': return 'മൂഡ് ചെക്ക്-ഇന്നുകൾ, ശ്വസന വ്യായാമങ്ങൾ, മാനസിക സമ്മർദ്ദ മാർഗ്ഗനിർദ്ദേശങ്ങൾ എന്നിവ ഈ വിഭാഗം നൽകുന്നു.';
      case 'bn': return 'মানসিক সুস্থতা বিভাগ মুড চেক-ইন, শ্বাসকষ্টের ব্যায়াম এবং স্ট্রেস নির্দেশিকা সহ সহায়তামূলক কার্যক্রম প্রদান করে।';
      case 'mr': return 'मानसिक आरोग्य विभाग मूड चेक-इन्स, श्वासोच्छवासाचे व्यायाम आणि तणाव मार्गदर्शन प्रदान करतो.';
      case 'gu': return 'માનસિક સુખાકારી વિભાગ મૂડ ચેક-ઇન્સ, શ્વાસ લેવાની કસરતો અને તાણ માર્ગદર્શન પૂરું પાડે છે.';
      case 'pa': return 'ਮਾਨਸਿਕ ਤੰਦਰੁਸਤੀ ਵਿਭਾਗ ਮੂਡ ਚੈੱਕ-ਇਨ ਅਤੇ ਸਾਹ ਦੇ ਅਭਿਆਸਾਂ ਸਮੇਤ ਸਹਾਇਕ ਗਤੀਵਿਧੀਆਂ ਪ੍ਰਦਾਨ ਕਰਦਾ ਹੈ।';
      case 'ur': return 'ذہنی تندرستی کا شعبہ موڈ چیک اِنز، سانس کی مشقیں اور تناؤ کی رہنمائی فراہم کرتا ہے۔';
      case 'es': return 'La sección de Bienestar Mental ofrece actividades de apoyo y recursos educativos, incluidos registros de humor y ejercicios de respiración.';
      case 'fr': return 'La section Bien-être mental propose des activités de soutien et des ressources éducatives, notamment le suivi de l\'humeur et des exercices de respiration.';
      case 'de': return 'Der Bereich Mentales Wohlbefinden bietet unterstützende Aktivitäten wie Stimmungs-Check-ins und Atemübungen.';
      case 'pt': return 'A seção de Bem-Estar Mental oferece atividades de apoio, incluindo registros de humor e exercícios de respiração.';
      case 'it': return 'La sezione Benessere mentale offre attività di supporto e risorse educative, inclusi controlli dell\'umore ed esercizi di respirazione.';
      case 'zh': return '心理健康板块提供支持性活动和教育资源，包括情绪打卡、呼吸练习、压力疏导和专业支持信息。';
      case 'ja': return 'メンタルウェルビーイングセクションでは、気分チェックイン、呼吸法、ストレス軽減ガイドなどのコンテンツを提供しています。';
      case 'ko': return '정신적 웰빙 섹션은 기분 체크인, 호흡 운동, 스트레스 지침 등 지원 활동과 교육 리소스를 제공합니다.';
      case 'ar': return 'يوفر قسم الرفاهية الذهنية أنشطة داعمة وموارد تعليمية، بما في ذلك تسجيلات المزاج وتمارين التنفس وتوجيهات التوتر.';
      default: return 'The Mental Wellbeing section provides supportive activities and educational resources, including mood check-ins, breathing exercises, stress guidance, anxiety resources, and information about professional support.';
    }
  }

  String get faqQ6 {
    switch (locale.languageCode) {
      case 'hi': return 'मैं सहायता सेवा से कैसे संपर्क करूं?';
      case 'te': return 'నేను సహాయ సేవను ఎలా సంప్రదించాలి?';
      case 'ta': return 'ஆதரவு சேவையை நான் எவ்வாறு தொடர்பு கொள்வது?';
      case 'kn': return 'ನಾನು ಬೆಂಬಲ ಸೇವೆಯನ್ನು ಹೇಗೆ ಸಂಪರ್ಕಿಸುವುದು?';
      case 'ml': return 'ഞാൻ എങ്ങനെയാണ് പിന്തുണ സേവനവുമായി ബന്ധപ്പെടേണ്ടത്?';
      case 'bn': return 'আমি কীভাবে কোনো সহায়তা পরিষেবার সাথে যোগাযোগ করব?';
      case 'mr': return 'मी मदत सेवा कशी संपर्क करू?';
      case 'gu': return 'હું સહાય સેવાનો સંપર્ક કેવી રીતે કરી શકું?';
      case 'pa': return 'ਮੈਂ ਸਹਾਇਤਾ ਸੇਵਾ ਨਾਲ ਕਿਵੇਂ ਸੰਪਰਕ ਕਰਾਂ?';
      case 'ur': return 'میں سپورٹ سروس سے کیسے رابطہ کروں؟';
      case 'es': return '¿Cómo me pongo en contacto con un servicio de soporte?';
      case 'fr': return 'Comment contacter un service d\'assistance ?';
      case 'de': return 'Wie kontaktiere ich einen Unterstützung Dienst?';
      case 'pt': return 'Como entro em contato com um serviço de suporte?';
      case 'it': return 'Come posso contattare un servizio di supporto?';
      case 'zh': return '如何联系支持服务？';
      case 'ja': return 'サポートサービスに連絡するにはどうすればよいですか？';
      case 'ko': return '지원 서비스에 어떻게 연락하나요?';
      case 'ar': return 'كيف يمكنني الاتصال بخدمة الدعم؟';
      default: return 'How do I contact a support service?';
    }
  }

  String get faqA6 {
    switch (locale.languageCode) {
      case 'hi': return 'निचले नेविगेशन से हॉटलाइन अनुभाग खोलें। सेवा के आधार पर, आप प्रासंगिक सेवा तक पहुँचने के लिए कॉल, विज़िट या नेविगेट बटन का उपयोग कर सकते हैं।';
      case 'te': return 'దిగువ నావిగేషన్ నుండి హాట్‌లైన్ విభాగాన్ని తెరిచి కాలింగ్ లేదా విజిట్ బటన్లను ఉపయోగించండి.';
      case 'ta': return 'கீழ் வழிசெலுத்தலில் இருந்து ஹாட்லைன் பிரிவைத் திறந்து தேவையான பொத்தான்களைப் பயன்படுத்தவும்.';
      case 'kn': return 'ಕೆಳಗಿನ ನ್ಯಾವಿಗೇಷನ್‌ನಿಂದ ಹಾಟ್‌ಲೈನ್ ವಿಭಾಗವನ್ನು ತೆರೆಯಿರಿ.';
      case 'ml': return 'താഴെയുള്ള നാവിഗേഷനിൽ നിന്ന് ഹോട്ട്‌ലൈൻ വിഭാഗം തുറക്കുക.';
      case 'bn': return 'নিচের নেভিগেশন থেকে হটলাইন বিভাগটি খুলুন। পরিষেবা অনুযায়ী বোতাম ব্যবহার করুন।';
      case 'mr': return 'खालील नेव्हिगेशनमधून हॉटलाइन विभाग उघडा आणि कॉल किंवा भेट बटणे वापरा.';
      case 'gu': return 'નીચેના નેવિગેશનમાંથી હોટલાઇન વિભાગ ખોલો.';
      case 'pa': return 'ਹੇਠਲੇ ਨੇਵੀਗੇਸ਼ਨ ਤੋਂ ਹੌਟਲਾਈਨ ਵਿਭਾਗ ਖੋਲ੍ਹੋ।';
      case 'ur': return 'نچلے نیویگیشن سے ہاٹ لائن سیکشن کھولیں۔ خدمات کے مطابق بٹن استعمال کریں۔';
      case 'es': return 'Abre la sección Línea Directa desde la navegación inferior. Puedes usar los botones Llamar, Visitar o Navegar.';
      case 'fr': return 'Ouvrez la section Hotline depuis la navigation inférieure. Vous pouvez utiliser les boutons Appeler, Visiter ou Naviguer.';
      case 'de': return 'Öffnen Sie den Bereich Hotline in der unteren Navigation. Nutzen Sie die Schaltflächen Anrufen, Besuchen oder Navigieren.';
      case 'pt': return 'Abra a seção Linha Direta na navegação inferior. Dependendo do serviço, use os botões Ligar, Visitar ou Navegar.';
      case 'it': return 'Apri la sezione Linea Diretta dalla navigazione in basso. Usa i pulsanti Chiama, Visita o Naviga.';
      case 'zh': return '从底部导航打开“求助热线”板块。根据所需服务，点击呼叫、访问或导航按钮。';
      case 'ja': return '下部ナビゲーションから「ホットライン」セクションを開きます。通話、訪問、ナビゲーションのボタンをご利用ください。';
      case 'ko': return '하단 탐색에서 핫라인 섹션을 엽니다. 서비스에 따라 전화, 방문 또는 길찾기 버튼을 이용하세요.';
      case 'ar': return 'افتح الخط الساخن من التنقل السفلي. حسب الخدمة، يمكنك استخدام أزرار الاتصال أو الزيارة أو التوجيه.';
      default: return 'Open the Hotline section from the bottom navigation. Depending on the service, you can use the Call, Visit, or Navigate buttons to access the relevant service.';
    }
  }

  String get faqQ7 {
    switch (locale.languageCode) {
      case 'hi': return 'क्या मैं अपनी प्रोफ़ाइल जानकारी बदल सकता हूँ?';
      case 'te': return 'నేను నా ప్రొఫైల్ సమాచారాన్ని మార్చవచ్చా?';
      case 'ta': return 'எனது சுயவிவரத் தகவலை மாற்ற முடியுமா?';
      case 'kn': return 'ನನ್ನ ಪ್ರೊಫೈಲ್ ಮಾಹಿತಿಯನ್ನು ಬದಲಾಯಿಸಬಹುದೇ?';
      case 'ml': return 'എനിക്ക് പ്രൊഫൈൽ വിവരങ്ങൾ മാറ്റാൻ കഴിയുമോ?';
      case 'bn': return 'আমি কি আমার প্রোফাইল তথ্য পরিবর্তন করতে পারি?';
      case 'mr': return 'मी माझी प्रोफाइल माहिती बदलू शकतो का?';
      case 'gu': return 'શું હું મારી પ્રોફાઇલ માહિતી બદલી શકું છું?';
      case 'pa': return 'ਕੀ ਮੈਂ ਆਪਣੀ ਪ੍ਰੋਫਾਈਲ ਜਾਣਕਾਰੀ ਬਦਲ ਸਕਦਾ ਹਾਂ?';
      case 'ur': return 'کیا میں اپنی پروفائل کی معلومات تبدیل کر سکتا ہوں؟';
      case 'es': return '¿Puedo cambiar la información de mi perfil?';
      case 'fr': return 'Puis-je modifier mes informations de profil ?';
      case 'de': return 'Kann ich meine Profilinformationen ändern?';
      case 'pt': return 'Posso alterar as informações do meu perfil?';
      case 'it': return 'Posso modificare le informazioni del mio profilo?';
      case 'zh': return '我可以修改个人资料信息吗？';
      case 'ja': return 'プロフィール情報を変更できますか？';
      case 'ko': return '프로필 정보를 변경할 수 있나요?';
      case 'ar': return 'هل يمكنني تغيير معلومات ملفي الشخصي؟';
      default: return 'Can I change my profile information?';
    }
  }

  String get faqA7 {
    switch (locale.languageCode) {
      case 'hi': return 'हां। प्रोफ़ाइल आइकन से सेटिंग्स खोलें और \'प्रोफ़ाइल संपादित करें\' चुनें। आप अपना नाम, आयु, रक्त समूह और ईमेल अपडेट कर सकते हैं।';
      case 'te': return 'అవును. సెట్టింగ్‌ల నుండి ప్రొఫైల్ సవరణను ఎంచుకోండి. మీరు పేరు, వయస్సు, రక్త గ్రూపు మరియు ఈమెయిల్‌ను నవీకరించవచ్చు.';
      case 'ta': return 'ஆம். அமைப்புகளுக்குச் சென்று சுயவிவரத்தைத் திருத்து என்பதைத் தேர்ந்தெடுக்கவும்.';
      case 'kn': return 'ಹೌದು. ಸೆಟ್ಟಿಂಗ್‌ಗಳಿಂದ ಪ್ರೊಫೈಲ್ ತಿದ್ದಿ ಆಯ್ಕೆಮಾಡಿ.';
      case 'ml': return 'അതെ. സെറ്റിംഗ്സിൽ പോയി പ്രൊഫൈൽ എഡിറ്റ് ചെയ്യാം.';
      case 'bn': return 'হ্যাঁ। সেটিংসে গিয়ে প্রোফাইল সম্পাদনা নির্বাচন করুন।';
      case 'mr': return 'होय. सेटिंग्जमध्ये जाऊन प्रोफाइल संपादन निवडा.';
      case 'gu': return 'હા. સેટિંગ્સમાંથી પ્રોફાઇલ સંપાદિત કરો પસંદ કરો.';
      case 'pa': return 'ਹਾਂ। ਸੈਟਿੰਗਾਂ ਤੋਂ ਪ੍ਰੋਫਾਈਲ ਐਡਿਟ ਚੁਣੋ।';
      case 'ur': return 'ہاں۔ سیٹنگز میں جا کر ایڈٹ پروفائل منتخب کریں۔';
      case 'es': return 'Sí. Abre tu perfil desde el icono superior derecho, ve a Ajustes y selecciona Editar perfil. Puedes actualizar tu nombre, edad, grupo sanguíneo y correo.';
      case 'fr': return 'Oui. Ouvrez votre profil, allez dans Paramètres et sélectionnez Modifier le profil.';
      case 'de': return 'Ja. Öffnen Sie Ihr Profil, gehen Sie zu Einstellungen und wählen Sie Profil bearbeiten.';
      case 'pt': return 'Sim. Abra seu perfil no ícone superior direito, vá em Configurações e selecione Editar perfil.';
      case 'it': return 'Sì. Apri il tuo profilo, vai su Impostazioni e seleziona Modifica profilo.';
      case 'zh': return '可以。从右上角个人资料图标打开“设置”，然后选择“编辑个人资料”。您可以更新姓名、年龄、血型和电子邮件。';
      case 'ja': return 'はい。プロフィールアイコンから「設定」に進み、「プロフィール編集」を選択して変更できます。';
      case 'ko': return '네. 프로필 아이콘에서 설정으로 이동하여 프로필 편집을 선택하면 이름, 나이, 혈액형, 이메일을 업데이트할 수 있습니다.';
      case 'ar': return 'نعم. افتح الملف الشخصي واذهب إلى الإعدادات ثم تعديل الملف الشخصي لتحديث البيانات.';
      default: return 'Yes. Open your profile from the top-right profile icon, go to Settings, and select Edit Profile. You can update your name, age, blood group, and email address.';
    }
  }

  String get faqQ8 {
    switch (locale.languageCode) {
      case 'hi': return 'क्या मैं अपनी अधिसूचना प्राथमिकताएं बदल सकता हूँ?';
      case 'te': return 'నేను నా నోటిఫికేషన్ ప్రాధాన్యతలను మార్చవచ్చా?';
      case 'ta': return 'எனது அறிவிப்பு விருப்பங்களை மாற்ற முடியுமா?';
      case 'kn': return 'ನನ್ನ ಸೂಚನೆ ಆದ್ಯತೆಗಳನ್ನು ಬದಲಾಯಿಸಬಹುದೇ?';
      case 'ml': return 'എനിക്ക് നോട്ടിഫിക്കേഷൻ മുൻഗണനകൾ മാറ്റാമോ?';
      case 'bn': return 'আমি কি আমার বিজ্ঞপ্তি পছন্দসমূহ পরিবর্তন করতে পারি?';
      case 'mr': return 'मी माझी सूचना प्राधान्ये बदलू शकतो का?';
      case 'gu': return 'શું હું મારી નોટિફિકેશન પસંદગીઓ બદલી શકું છું?';
      case 'pa': return 'ਕੀ ਮੈਂ ਆਪਣੀਆਂ ਨੋਟੀਫਿਕੇਸ਼ਨ ਤਰਜੀਹਾਂ ਬਦਲ ਸਕਦਾ ਹਾਂ?';
      case 'ur': return 'کیا میں اپنی نوٹیفکیشن ترجیحات تبدیل کر سکتا ہوں؟';
      case 'es': return '¿Puedo cambiar mis preferencias de notificaciones?';
      case 'fr': return 'Puis-je modifier mes préférences de notification ?';
      case 'de': return 'Kann ich meine Benachrichtigungseinstellungen ändern?';
      case 'pt': return 'Posso alterar minhas preferências de notificação?';
      case 'it': return 'Posso modificare le mie preferenze di notifica?';
      case 'zh': return '我可以更改通知偏好设置吗？';
      case 'ja': return '通知の設定を変更できますか？';
      case 'ko': return '알림 환경설정을 변경할 수 있나요?';
      case 'ar': return 'هل يمكنني تغيير تفضيلات الإشعارات الخاصة بي؟';
      default: return 'Can I change my notification preferences?';
    }
  }

  String get faqA8 {
    switch (locale.languageCode) {
      case 'hi': return 'हां। सेटिंग्स → अधिसूचना प्राथमिकताओं पर जाएं। आप ऐप में उपलब्ध श्रेणियों को नियंत्रित कर सकते हैं।';
      case 'te': return 'అవును. సెట్టింగ్‌లు → నోటిఫికేషన్ ప్రాధాన్యతలకు వెళ్లండి.';
      case 'ta': return 'ஆம். அமைப்புகள் → அறிவிப்பு விருப்பங்களுக்குச் செல்லவும்.';
      case 'kn': return 'ಹೌದು. ಸೇಟಿಂಗ್‌ಗಳು → ಸೂಚನೆ ಆದ್ಯತೆಗಳಿಗೆ ಹೋಗಿ.';
      case 'ml': return 'അതെ. ക്രമീകരണങ്ങൾ → നോട്ടിഫിക്കേഷൻ മുൻഗണനകൾ കാണുക.';
      case 'bn': return 'হ্যাঁ। সেটিংস → বিজ্ঞপ্তি পছন্দসমূহে যান।';
      case 'mr': return 'होय. सेटिंग्ज → सूचना प्राधान्ये येथे जा.';
      case 'gu': return 'હા. સેટિંગ્સ → નોટિફિકેશન પસંદગીઓ પર જાઓ.';
      case 'pa': return 'ਹਾਂ। ਸੈਟਿੰਗਾਂ → ਨੋਟੀਫਿਕੇਸ਼ਨ ਤਰਜੀਹਾਂ \'ਤੇ ਜਾਓ।';
      case 'ur': return 'ہاں۔ سیٹنگز → نوٹیفکیشن کی ترجیحات پر جائیں۔';
      case 'es': return 'Sí. Ve a Ajustes → Preferencias de notificaciones. Puedes controlar las categorías de notificación.';
      case 'fr': return 'Oui. Allez dans Paramètres → Préférences de notification.';
      case 'de': return 'Ja. Gehen Sie zu Einstellungen → Benachrichtigungseinstellungen.';
      case 'pt': return 'Sim. Vá em Configurações → Preferências de notificação.';
      case 'it': return 'Sì. Vai su Impostazioni → Preferenze notifiche.';
      case 'zh': return '可以。前往 设置 → 通知偏好设置，您可以开关各项提醒。';
      case 'ja': return 'はい。設定 → 通知の設定 に進むと、通知カテゴリを管理できます。';
      case 'ko': return '네. 설정 → 알림 환경설정으로 이동하여 앱에서 사용 가능한 알림 카테고리를 제어할 수 있습니다.';
      case 'ar': return 'نعم. انتقل إلى الإعدادات ← تفضيلات الإشعارات لتخصيص الفئات.';
      default: return 'Yes. Go to Settings → Notification Preferences. You can control the notification categories available in the app.';
    }
  }

  String get faqQ9 {
    switch (locale.languageCode) {
      case 'hi': return 'मैं भाषा कैसे बदलूं?';
      case 'te': return 'నేను భాషను ఎలా మార్చాలి?';
      case 'ta': return 'மொழியை எவ்வாறு மாற்றுவது?';
      case 'kn': return 'ನಾನು ಭಾಷೆಯನ್ನು ಹೇಗೆ ಬದಲಾಯಿಸುವುದು?';
      case 'ml': return 'ഞാൻ എങ്ങനെ ഭാഷ മാറ്റും?';
      case 'bn': return 'আমি কীভাবে ভাষা পরিবর্তন করব?';
      case 'mr': return 'मी भाषा कशी बदलू?';
      case 'gu': return 'હું ભાષા કેવી રીતે બદલી શકું?';
      case 'pa': return 'ਮੈਂ ਭਾਸ਼ਾ ਕਿਵੇਂ ਬਦਲਾਂ?';
      case 'ur': return 'میں زبان کیسے تبدیل کروں؟';
      case 'es': return '¿Cómo cambio el idioma?';
      case 'fr': return 'Comment changer de langue ?';
      case 'de': return 'Wie ändere ich die Sprache?';
      case 'pt': return 'Como mudo o idioma?';
      case 'it': return 'Come cambio lingua?';
      case 'zh': return '如何切换语言？';
      case 'ja': return '言語を切り替えるにはどうすればよいですか？';
      case 'ko': return '언어를 어떻게 변경하나요?';
      case 'ar': return 'كيف أغير اللغة؟';
      default: return 'How do I change the language?';
    }
  }

  String get faqA9 {
    switch (locale.languageCode) {
      case 'hi': return 'सेटिंग्स → भाषा पर जाएं और अपनी पसंदीदा भाषा चुनें। आपका चयन डिवाइस पर सहेजा जाता है।';
      case 'te': return 'సెట్టింగ్‌లు → భాషకు వెళ్లి మీ ప్రాధాన్య భాషను ఎంచుకోండి.';
      case 'ta': return 'அமைப்புகள் → மொழிக்குச் சென்று உங்கள் விருப்பமான மொழியைத் தேர்ந்தெடுக்கவும்.';
      case 'kn': return 'ಸೇಟಿಂಗ್‌ಗಳು → ಭಾಷೆಗೆ ಹೋಗಿ ನಿಮ್ಮ ಭಾಷೆಯನ್ನು ಆಯ್ಕೆಮಾಡಿ.';
      case 'ml': return 'ക്രമീകരണങ്ങൾ → ഭാഷ കാണുക.';
      case 'bn': return 'সেটিংস → ভাষাতে যান এবং আপনার পছন্দের ভাষা বেছে নিন।';
      case 'mr': return 'सेटिंग्ज → भाषा वर जा आणि तुमची भाषा निवडा.';
      case 'gu': return 'સેટિંગ્સ → ભાષા પર જાઓ અને તમારી ભાષા પસંદ કરો.';
      case 'pa': return 'ਸੈਟਿੰਗਾਂ → ਭਾਸ਼ਾ \'ਤੇ ਜਾਓ ਅਤੇ ਆਪਣੀ ਭਾਸ਼ਾ ਚੁਣੋ।';
      case 'ur': return 'سیٹنگز → زبان پر جائیں اور اپنی پسند کی زبان منتخب کریں۔';
      case 'es': return 'Ve a Ajustes → Idioma y selecciona tu idioma preferido. Se guardará en tu dispositivo.';
      case 'fr': return 'Allez dans Paramètres → Langue et sélectionnez la langue souhaitée.';
      case 'de': return 'Gehen Sie zu Einstellungen → Sprache und wählen Sie Ihre bevorzugte Sprache.';
      case 'pt': return 'Vá em Configurações → Idioma e selecione seu idioma preferido.';
      case 'it': return 'Vai su Impostazioni → Lingua e seleziona la lingua preferita.';
      case 'zh': return '前往 设置 → 语言，然后选择您偏好的语言。选择会自动保存。';
      case 'ja': return '設定 → 言語 に進み、希望の言語を選択してください。';
      case 'ko': return '설정 → 언어로 이동하여 원하는 언어를 선택하세요.';
      case 'ar': return 'انتقل إلى الإعدادات ← اللغة واختر لغتك المفضلة.';
      default: return 'Go to Settings → Language and select your preferred language. Your selection is saved on the device.';
    }
  }

  String get faqQ10 {
    switch (locale.languageCode) {
      case 'hi': return 'क्या स्थान अनुमति आवश्यक है?';
      case 'te': return 'లొకేషన్ అనుమతి అవసరమా?';
      case 'ta': return 'இருப்பிட அனுமதி தேவையா?';
      case 'kn': return 'ಸ್ಥಳ ಅನುಮತಿ ಅಗತ್ಯವಿದೆಯೇ?';
      case 'ml': return 'ലൊക്കേഷൻ അനുമതി ആവശ്യമുണ്ടോ?';
      case 'bn': return 'লোকেশন অনুমতি কি প্রয়োজন?';
      case 'mr': return 'स्थान परवानगी आवश्यक आहे का?';
      case 'gu': return 'શું સ્થાન પરવાનગી જરૂરી છે?';
      case 'pa': return 'ਕੀ ਲੋਕੇਸ਼ਨ ਇਜਾਜ਼ਤ ਜ਼ਰੂਰੀ ਹੈ?';
      case 'ur': return 'کیا لوکیشن کی اجازت درکار ہے؟';
      case 'es': return '¿Es obligatorio el permiso de ubicación?';
      case 'fr': return 'L\'autorisation de localisation est-elle obligatoire ?';
      case 'de': return 'Ist die Standortberechtigung erforderlich?';
      case 'pt': return 'A permissão de localização é obrigatória?';
      case 'it': return 'L\'autorizzazione alla posizione è obbligatoria?';
      case 'zh': return '必须要开启定位权限吗？';
      case 'ja': return '位置情報の権限は必須ですか？';
      case 'ko': return '위치 권한이 필수인가요?';
      case 'ar': return 'هل إذن الموقع مطلوب؟';
      default: return 'Is location permission required?';
    }
  }

  String get faqA10 {
    switch (locale.languageCode) {
      case 'hi': return 'नहीं। स्थान पहुंच वैकल्पिक है। यदि सक्षम किया गया है, तो यह आस-पास की स्वास्थ्य सुविधाओं को खोजने में मदद करता है।';
      case 'te': return 'లేదు. లొకేషన్ యాక్సెస్ ఐచ్ఛికం. ఇది సమీపంలోని ఆరోగ్య సౌకర్యాలను కనుగొనడంలో సహాయపడుతుంది.';
      case 'ta': return 'இல்லை. இருப்பிட அணுகல் விருப்பமானது. அருகிலுள்ள சுகாதார நிலையங்களைக் கண்டறிய இது உதவுகிறது.';
      case 'kn': return 'ಇಲ್ಲ. ಸ್ಥಳ ಪ್ರವೇಶ ಐಚ್ಛಿಕವಾಗಿದೆ.';
      case 'ml': return 'ഇല്ല. ലൊക്കേഷൻ ആക്സസ് നിർബന്ധമല്ല.';
      case 'bn': return 'না। লোকেশন অ্যাক্সেস ঐচ্ছিক। এটি স্বাস্থ্যসেবা কেন্দ্র খোঁজার জন্য সহায়ক হতে পারে।';
      case 'mr': return 'नाही. स्थान प्रवेश ऐच्छिक आहे.';
      case 'gu': return 'ના. સ્થાન ઍક્સેસ મરજિયાત છે.';
      case 'pa': return 'ਨਹੀਂ। ਲੋਕੇਸ਼ਨ ਪਹੁੰਚ ਮਰਜ਼ੀ ਮੁਤਾਬਕ ਹੈ।';
      case 'ur': return 'نہیں۔ لوکیشن تک رسائی اختیاری ہے۔';
      case 'es': return 'No. El acceso a la ubicación es opcional. Si está habilitado, ayuda a encontrar centros de salud cercanos.';
      case 'fr': return 'Non. L\'accès à la localisation est facultatif. Il aide à trouver des établissements de santé proches.';
      case 'de': return 'Nein. Der Standortzugriff ist optional. Er hilft beim Finden von Gesundheitseinrichtungen.';
      case 'pt': return 'Não. O acesso à localização é opcional. Ajuda a encontrar estabelecimentos de saúde próximos.';
      case 'it': return 'No. L\'accesso alla posizione è facoltativo. Aiuta a trovare le strutture sanitarie vicine.';
      case 'zh': return '不强制。定位功能为可选项。开启后有助于查找附近的医疗设施与相关服务。可在设备设置中管理。';
      case 'ja': return 'いいえ。位置情報へのアクセスは任意です。有効にすると近くの医療機関の検索に役立ちます。';
      case 'ko': return '아니요. 위치 접근은 선택 사항입니다. 활성화하면 근처 의료 시설을 찾는 데 도움이 됩니다.';
      case 'ar': return 'لا. الوصول إلى الموقع اختياري. يساعد في العثور على المرافق الصحية القريبة عند تمكينه.';
      default: return 'No. Location access is optional. If enabled, it can help with finding nearby healthcare facilities and relevant services. You can manage location permissions through your device settings.';
    }
  }

  String get faqQ11 {
    switch (locale.languageCode) {
      case 'hi': return 'मैं लॉग आउट कैसे करूं?';
      case 'te': return 'నేను లాగ్ అవుట్ ఎలా చేయాలి?';
      case 'ta': return 'வெளியேறுவது எப்படி?';
      case 'kn': return 'ನಾನು ಲಾಗ್ ಔಟ್ ಮಾಡುವುದು ಹೇಗೆ?';
      case 'ml': return 'ഞാൻ എങ്ങനെ ലോഗ് ഔട്ട് ചെയ്യും?';
      case 'bn': return 'আমি কীভাবে লগ আউট করব?';
      case 'mr': return 'मी लॉग आउट कसे करू?';
      case 'gu': return 'હું લોગ આઉટ કેવી રીતે કરું?';
      case 'pa': return 'ਮੈਂ ਲੌਗ ਆਊਟ ਕਿਵੇਂ ਕਰਾਂ?';
      case 'ur': return 'میں لاگ آؤٹ کیسے کروں؟';
      case 'es': return '¿Cómo cierro sesión?';
      case 'fr': return 'Comment se déconnecter ?';
      case 'de': return 'Wie melde ich mich ab?';
      case 'pt': return 'Como faço para sair?';
      case 'it': return 'Come faccio a disconnettermi?';
      case 'zh': return '如何退出登录？';
      case 'ja': return 'ログアウトするにはどうすればよいですか？';
      case 'ko': return '로그아웃은 어떻게 하나요?';
      case 'ar': return 'كيف أسجل الخروج؟';
      default: return 'How do I log out?';
    }
  }

  String get faqA11 {
    switch (locale.languageCode) {
      case 'hi': return 'अपनी प्रोफ़ाइल आइकन से सेटिंग्स खोलें और लॉगआउट चुनें। आपका सत्र समाप्त होने से पहले पुष्टि मांगी जाएगी।';
      case 'te': return 'సెట్టింగ్‌లు తెరిచి లాగ్ అవుట్ ఎంచుకోండి.';
      case 'ta': return 'அமைப்புகளைத் திறந்து வெளியேறு என்பதைத் தேர்ந்தெடுக்கவும்.';
      case 'kn': return 'ಸೇಟಿಂಗ್‌ಗಳನ್ನು ತೆರೆದು ಲಾಗ್ ಔಟ್ ಆಯ್ಕೆಮಾಡಿ.';
      case 'ml': return 'സെറ്റിംഗ്സ് തുറന്ന് ലോഗ് ഔട്ട് തിരഞ്ഞെടുക്കുക.';
      case 'bn': return 'সেটিংস খুলে লগআউট নির্বাচন করুন।';
      case 'mr': return 'सेटिंग्ज उघडा आणि लॉगआउट निवडा.';
      case 'gu': return 'સેટિંગ્સ ખોલો અને લોગઆઉટ પસંદ કરો.';
      case 'pa': return 'ਸੈਟਿੰਗਾਂ ਖੋਲ੍ਹੋ ਅਤੇ ਲੌਗਆਊਟ ਚੁਣੋ।';
      case 'ur': return 'سیٹنگز کھولیں اور لاگ آؤٹ منتخب کریں۔';
      case 'es': return 'Abre Ajustes desde tu perfil y selecciona Cerrar sesión. Se te pedirá confirmar.';
      case 'fr': return 'Ouvrez les Paramètres et sélectionnez Déconnexion. Une confirmation sera demandée.';
      case 'de': return 'Öffnen Sie die Einstellungen und wählen Sie Abmelden.';
      case 'pt': return 'Abra as Configurações no seu perfil e selecione Sair.';
      case 'it': return 'Apri le Impostazioni dal tuo profilo e seleziona Disconnetti.';
      case 'zh': return '从个人资料进入“设置”，点击“退出登录”。系统会在结束会话前提示确认。';
      case 'ja': return 'プロフィールから「設定」を開き、「ログアウト」を選択してください。';
      case 'ko': return '프로필에서 설정을 열고 로그아웃을 선택하세요. 세션이 종료되기 전에 확인을 요청합니다.';
      case 'ar': return 'افتح الإعدادات واختر تسجيل الخروج. سيُطلب منك التأكيد.';
      default: return 'Open Settings from your profile icon and select Logout. You will be asked to confirm before your session is ended.';
    }
  }

  String get needEmergencyHelpTitle {
    switch (locale.languageCode) {
      case 'hi': return 'आपातकालीन सहायता की आवश्यकता है?';
      case 'te': return 'అత్యవసర సహాయం కావాలా?';
      case 'ta': return 'அவசர உதவி தேவையா?';
      case 'kn': return 'ತುರ್ತು ಸಹಾಯ ಬೇಕೇ?';
      case 'ml': return 'അടിയന്തിര സഹായം ആവശ്യമുണ്ടോ?';
      case 'bn': return 'জরুরি সাহায্যের প্রয়োজন?';
      case 'mr': return 'आपत्कालीन मदतीची गरज आहे?';
      case 'gu': return 'ઇમરજન્સી મદદની જરૂર છે?';
      case 'pa': return 'ਐਮਰਜੈਂਸੀ ਮਦਦ ਦੀ ਲੋੜ ਹੈ?';
      case 'ur': return 'ہنگامی مدد کی ضرورت ہے؟';
      case 'es': return '¿Necesitas ayuda de emergencia?';
      case 'fr': return 'Besoin d\'aide d\'urgence ?';
      case 'de': return 'Benötigen Sie Notfallhilfe?';
      case 'pt': return 'Precisa de ajuda de emergência?';
      case 'it': return 'Hai bisogno di aiuto di emergenza?';
      case 'zh': return '需要紧急求助？';
      case 'ja': return '緊急のヘルプが必要ですか？';
      case 'ko': return '응급 도움이 필요하신가요?';
      case 'ar': return 'هل تحتاج إلى مساعدة طوارئ؟';
      default: return 'Need emergency help?';
    }
  }

  String get emergencyMedicalNoticeHelpCenter {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion एक आपातकालीन चिकित्सा सेवा नहीं है। जब तत्काल चिकित्सा ध्यान देने की आवश्यकता हो तो स्थानीय आपातकालीन सेवा से संपर्क करें।';
      case 'te': return 'CareCompanion అత్యవసర వైద్య సేవ కాదు. తక్షణ సంరక్షణ అవసరమైనప్పుడు అత్యవసర సేవను సంప్రదించండి.';
      case 'ta': return 'CareCompanion அவசர மருத்துவ சேவை அல்ல. உடனடியாக மருத்துவ உதவி தேவைப்படும் போது அவசர சேவையை அழைக்கவும்.';
      case 'kn': return 'CareCompanion ತುರ್ತು ವೈದ್ಯಕೀಯ ಸೇವೆಯಲ್ಲ. ತಕ್ಷಣದ ಅಗತ್ಯವಿದ್ದರೆ ತುರ್ತು ಸೇವೆಗೆ ಕರೆ ಮಾಡಿ.';
      case 'ml': return 'CareCompanion ഒരു അടിയന്തിര വൈദ്യസഹായ സേവനമല്ല.';
      case 'bn': return 'CareCompanion জরুরি চিকিৎসা সেবা নয়। জরুরি পরিস্থিতিতে চিকিৎসকের পরামর্শ নিন।';
      case 'mr': return 'CareCompanion आपत्कालीन वैद्यकीय सेवा नाही.';
      case 'gu': return 'CareCompanion ઇમરજન્સી મેડિકલ સેવા નથી.';
      case 'pa': return 'CareCompanion ਐਮਰਜੈਂਸੀ ਮੈਡੀਕਲ ਸੇਵਾ ਨਹੀਂ ਹੈ।';
      case 'ur': return 'CareCompanion ہنگامی طبی سروس نہیں ہے۔';
      case 'es': return 'CareCompanion no es un servicio médico de emergencia. Contacta a tu servicio local si necesitas atención urgente.';
      case 'fr': return 'CareCompanion n\'est pas un service médical d\'urgence.';
      case 'de': return 'CareCompanion ist kein medizinischer Notdienst.';
      case 'pt': return 'O CareCompanion não é um serviço médico de emergência.';
      case 'it': return 'CareCompanion non è un servizio medico di emergenza.';
      case 'zh': return 'CareCompanion 不是紧急医疗服务机构。当需要立即就医时，请联系当地急救部门。';
      case 'ja': return 'CareCompanion は救急医療サービスではありません。緊急時のお問い合わせは地元の救急機関へ。';
      case 'ko': return 'CareCompanion은 응급 의료 서비스가 아닙니다. 즉각적인 도움이 필요할 때 응급 서비스에 연락하세요.';
      case 'ar': return 'CareCompanion ليس خدمة طوارئ طبية. اتصل بالطوارئ المحلية عند الحاجة إلى رعاية عاجلة.';
      default: return 'CareCompanion is not an emergency medical service. Contact your local emergency service or go to the nearest emergency department when immediate medical attention is required.';
    }
  }

  String get stillNeedHelpTitle {
    switch (locale.languageCode) {
      case 'hi': return 'फिर भी मदद चाहिए?';
      case 'te': return 'ఇంకా సహాయం కావాలా?';
      case 'ta': return 'இன்னும் உதவி தேவையா?';
      case 'kn': return 'ಇನ್ನೂ ಸಹಾಯ ಬೇಕೇ?';
      case 'ml': return 'ഇപ്പോഴും സഹായം ആവശ്യമുണ്ടോ?';
      case 'bn': return 'এখনও সাহায্যের প্রয়োজন?';
      case 'mr': return 'अजूनही मदतीची गरज आहे?';
      case 'gu': return 'હજી મદદની જરૂર છે?';
      case 'pa': return 'ਹਜੇ ਵੀ ਮਦਦ ਚਾਹੀਦੀ ਹੈ?';
      case 'ur': return 'ابھی بھی مدد کی ضرورت ہے؟';
      case 'es': return '¿Aún necesitas ayuda?';
      case 'fr': return 'Toujours besoin d\'aide ?';
      case 'de': return 'Brauchen Sie immer noch Hilfe?';
      case 'pt': return 'Ainda precisa de ajuda?';
      case 'it': return 'Hai ancora bisogno di aiuto?';
      case 'zh': return '仍需要帮助？';
      case 'ja': return 'まだヘルプが必要ですか？';
      case 'ko': return '아직 도움이 필요하신가요?';
      case 'ar': return 'هل ما زلت بحاجة إلى مساعدة؟';
      default: return 'Still need help?';
    }
  }

  String get visitContactUsMessage {
    switch (locale.languageCode) {
      case 'hi': return 'यदि आपके कोई प्रश्न हैं तो सेटिंग्स में संपर्क करें पर जाएं।';
      case 'te': return 'ప్రశ్నలు ఉంటే సెట్టింగ్‌లలో మమ్మల్ని సంప్రదించండి ని దర్శించండి.';
      case 'ta': return 'கேள்விகள் இருந்தால் அமைப்புகளில் எங்களைத் தொடர்பு கொள்ளவும் பகுதிக்குச் செல்லவும்.';
      case 'kn': return 'ಪ್ರಶ್ನೆಗಳಿದ್ದರೆ ಸೇಟಿಂಗ್‌ಗಳಲ್ಲಿ ನಮ್ಮನ್ನು ಸಂಪರ್ಕಿಸಿ ಗೆ ಹೋಗಿ.';
      case 'ml': return 'സംശയങ്ങളുണ്ടെങ്കിൽ ക്രമീകരണത്തിലെ ഞങ്ങളെ ബന്ധപ്പെടുക സന്ദർശിക്കുക.';
      case 'bn': return 'প্রশ্ন থাকলে সেটিংসে আমাদের সাথে যোগাযোগ করুন অংশে যান।';
      case 'mr': return 'प्रश्नांसाठी सेटिंग्जमधील आमच्याशी संपर्क साधा वर जा.';
      case 'gu': return 'જો પ્રશ્નો હોય તો સેટિંગ્સમાં અમારો સંપર્ક કરો ની મુલાકાત લો.';
      case 'pa': return 'ਸਵਾਲ ਹੋਣ \'ਤੇ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਸਾਡੇ ਨਾਲ ਸੰਪਰਕ ਕਰੋ \'ਤੇ ਜਾਓ।';
      case 'ur': return 'سوالات کی صورت میں سیٹنگز میں ہم سے رابطہ کریں پر جائیں۔';
      case 'es': return 'Visita Contacto en Ajustes si tienes preguntas o necesitas apoyo adicional.';
      case 'fr': return 'Consultez Contactez-nous dans les Paramètres si vous avez des questions.';
      case 'de': return 'Besuchen Sie Kontakt unter Einstellungen, wenn Sie Fragen haben.';
      case 'pt': return 'Visite Fale Conosco em Configurações se tiver dúvidas.';
      case 'it': return 'Visita Contattaci in Impostazioni per ulteriori informazioni.';
      case 'zh': return '如果您有疑问或需要更多支持，请访问设置中的“联系我们”。';
      case 'ja': return '質問がある場合は、設定の「お問い合わせ」をご利用ください。';
      case 'ko': return '질문이 있거나 추가 도움이 필요한 경우 설정의 문의하기를 방문하세요.';
      case 'ar': return 'قم بزيارة اتصل بنا في الإعدادات إذا كانت لديك أسئلة.';
      default: return 'Visit Contact Us in Settings if you have questions or need additional support.';
    }
  }

  String get backToSettingsButton {
    switch (locale.languageCode) {
      case 'hi': return 'सेटिंग्स पर वापस जाएं';
      case 'te': return 'సెట్టింగ్‌లకు తిరిగి వెళ్లండి';
      case 'ta': return 'மீண்டும் அமைப்புகளுக்குச் செல்லவும்';
      case 'kn': return 'ಸೇಟಿಂಗ್‌ಗಳಿಗೆ ಹಿಂತಿರುಗಿ';
      case 'ml': return 'ക്രമീകരണങ്ങളിലേക്ക് മടങ്ങുക';
      case 'bn': return 'সেটিংসে ফিরে যান';
      case 'mr': return 'सेटिंग्जवर परत जा';
      case 'gu': return 'પાછા સેટિંગ્સ પર જાઓ';
      case 'pa': return 'ਵਾਪਸ ਸੈਟਿੰਗਾਂ \'ਤੇ ਜਾਓ';
      case 'ur': return 'سیٹنگز پر واپس جائیں';
      case 'es': return 'Volver a Ajustes';
      case 'fr': return 'Retour aux Paramètres';
      case 'de': return 'Zurück zu den Einstellungen';
      case 'pt': return 'Voltar para Configurações';
      case 'it': return 'Torna a Impostazioni';
      case 'zh': return '返回设置';
      case 'ja': return '設定に戻る';
      case 'ko': return '설정으로 돌아가기';
      case 'ar': return 'العودة إلى الإعدادات';
      default: return 'Back to Settings';
    }
  }

  // ============================================================
  // SETTINGS & PROFILE GETTERS (BATCH 2 - PART 4)
  // ============================================================

  String get yourPrivacyHeader {
    switch (locale.languageCode) {
      case 'hi': return 'आपकी गोपनीयता';
      case 'te': return 'మీ గోప్యత';
      case 'ta': return 'உங்கள் தனியுரிமை';
      case 'kn': return 'ನಿಮ್ಮ ಗೌಪ್ಯತೆ';
      case 'ml': return 'നിങ്ങളുടെ സ്വകാര്യത';
      case 'bn': return 'আপনার গোপনীয়তা';
      case 'mr': return 'तुमची गोपनीयता';
      case 'gu': return 'તમારી ગોપનીયતા';
      case 'pa': return 'ਤੁਹਾਡੀ ਗੋਪਨੀਯਤਾ';
      case 'ur': return 'آپ کی رازداری';
      case 'es': return 'Tu privacidad';
      case 'fr': return 'Votre confidentialité';
      case 'de': return 'Ihre Privatsphäre';
      case 'pt': return 'Sua privacidade';
      case 'it': return 'La tua privacy';
      case 'zh': return '您的隐私';
      case 'ja': return 'プライバシーについて';
      case 'ko': return '개인정보 보호';
      case 'ar': return 'خصوصيتك';
      default: return 'Your Privacy';
    }
  }

  String get yourPrivacyDesc {
    switch (locale.languageCode) {
      case 'hi': return 'यह नीति बताती है कि CareCompanion किस जानकारी को संभालता है और इसका उपयोग कैसे किया जाता है।';
      case 'te': return 'CareCompanion ఏ సమాచారాన్ని హ్యాండిల్ చేస్తుందో మరియు దానిని ఎలా ఉపయోగిస్తుందో ఈ విధానం వివరిస్తుంది.';
      case 'ta': return 'CareCompanion எந்தத் தகவலைக் கையாள்கிறது மற்றும் அது எவ்வாறு பயன்படுத்தப்படுகிறது என்பதை இந்தக் கொள்கை விளக்குகிறது.';
      case 'kn': return 'CareCompanion ಯಾವ ಮಾಹಿತಿಯನ್ನು ನಿರ್ವಹಿಸುತ್ತದೆ ಮತ್ತು ಅದನ್ನು ಹೇಗೆ ಬಳಸಲಾಗುತ್ತದೆ ಎಂಬುದನ್ನು ಈ ನೀತಿಯು ವಿವರಿಸುತ್ತದೆ.';
      case 'ml': return 'CareCompanion കൈകാര്യം ചെയ്യുന്ന വിവരങ്ങളും അത് എങ്ങനെ ഉപയോഗിക്കുന്നുവെന്നും ഈ നയം വിശദീകരിക്കുന്നു.';
      case 'bn': return 'এই নীতিটি ব্যাখ্যা করে CareCompanion কী তথ্য প্রক্রিয়াকরণ করে এবং কীভাবে ব্যবহার করা হয়।';
      case 'mr': return 'हे धोरण CareCompanion कोणती माहिती हाताळते आणि ती कशी वापरली जाते हे स्पष्ट करते.';
      case 'gu': return 'આ નીતિ સમજાવે છે કે CareCompanion કઈ માહિતીનું સંચાલન કરે છે અને તેનો ઉપયોગ કેવી રીતે થાય છે.';
      case 'pa': return 'ਇਹ ਨੀਤੀ ਦੱਸਦੀ ਹੈ ਕਿ CareCompanion ਕਿਹੜੀ ਜਾਣਕਾਰੀ ਨੂੰ ਸੰਭਾਲਦਾ ਹੈ ਅਤੇ ਇਸਨੂੰ ਕਿਵੇਂ ਵਰਤਿਆ ਜਾਂਦਾ ਹੈ।';
      case 'ur': return 'یہ پالیسی بتاتی ہے کہ CareCompanion کون سی معلومات سنبھالتا ہے اور اسے کیسے استعمال کیا جاتا ہے۔';
      case 'es': return 'Esta política explica qué información maneja CareCompanion y cómo se utiliza dentro de la app.';
      case 'fr': return 'Cette politique explique quelles informations CareCompanion traite et comment elles sont utilisées.';
      case 'de': return 'Diese Richtlinie erklärt, welche Informationen CareCompanion verarbeitet und wie sie verwendet werden.';
      case 'pt': return 'Esta política explica quais informações o CareCompanion manipula e como são usadas.';
      case 'it': return 'Questa informativa spiega quali informazioni gestisce CareCompanion e come vengono utilizzate.';
      case 'zh': return '本政策说明 CareCompanion 处理哪些信息以及如何在应用中使用这些信息。';
      case 'ja': return 'このポリシーは、CareCompanion が扱う情報とその利用方法について説明します。';
      case 'ko': return '이 방침은 CareCompanion이 처리하는 정보와 앱 내에서 사용되는 방식을 설명합니다.';
      case 'ar': return 'تشرح هذه السياسة المعلومات التي يتعامل معها CareCompanion وكيفية استخدامها.';
      default: return 'This policy explains what information CareCompanion handles and how it is used within the app.';
    }
  }

  String get privacySec1Title {
    switch (locale.languageCode) {
      case 'hi': return '1. हम जो जानकारी एकत्र करते हैं';
      case 'te': return '1. మేము సేకరించే సమాచారం';
      case 'ta': return '1. நாங்கள் சேகரிக்கும் தகவல்';
      case 'kn': return '1. ನಾವು ಸಂಗ್ರಹಿಸುವ ಮಾಹಿತಿ';
      case 'ml': return '1. ഞങ്ങൾ ശേഖരിക്കുന്ന വിവരങ്ങൾ';
      case 'bn': return '১. আমাদের সংগৃহীত তথ্য';
      case 'mr': return '1. आम्ही गोळा करतो ती माहिती';
      case 'gu': return '1. અમે જે માહિતી એકત્રિત કરીએ છીએ';
      case 'pa': return '1. ਜਾਣਕਾਰੀ ਜੋ ਅਸੀਂ ਇਕੱਠੀ ਕਰਦੇ ਹਾਂ';
      case 'ur': return '1. وہ معلومات جو ہم اکٹھا کرتے ہیں';
      case 'es': return 'Información que recopilamos';
      case 'fr': return 'Informations que nous collectons';
      case 'de': return 'Informationen, die wir sammeln';
      case 'pt': return 'Informações que coletamos';
      case 'it': return 'Informazioni che raccogliamo';
      case 'zh': return '我们收集的信息';
      case 'ja': return '収集する情報';
      case 'ko': return '수집하는 정보';
      case 'ar': return 'المعلومات التي نجمعها';
      default: return 'Information We Collect';
    }
  }

  String get privacySec1Content {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion आपके द्वारा प्रदान की गई जानकारी एकत्र कर सकता है, जैसे आपका नाम, आयु, रक्त समूह और ईमेल। ऐप मूल्यांकन और चेकिन जानकारी भी संग्रहीत कर सकता है।';
      case 'te': return 'CareCompanion మీరు అందించే పేరు, వయస్సు, రక్త గ్రూపు మరియు ఈమెయిల్ సమాచారాన్ని సేకరించవచ్చు.';
      case 'ta': return 'CareCompanion உங்கள் பெயர், வயது, இரத்த வகை போன்ற விவரங்களைச் சேகரிக்கலாம்.';
      case 'kn': return 'CareCompanion ನೀವು ನೀಡುವ ಹೆಸರು, ವಯಸ್ಸು, ರಕ್ತದ ಗುಂಪಿನ ಮಾಹಿತಿಯನ್ನು ಸಂಗ್ರಹಿಸಬಹುದು.';
      case 'ml': return 'നിങ്ങളുടെ പേര്, പ്രായം, ഗ്രൂപ്പ് എന്നിവ ആപ്പ് ശേഖരിച്ചേക്കാം.';
      case 'bn': return 'CareCompanion নাম, বয়স, রক্তের গ্রুপ সহ প্রদান করা তথ্য সংগ্রহ করতে পারে।';
      case 'mr': return 'CareCompanion तुम्ही दिलेली माहिती गोळा करू शकते.';
      case 'gu': return 'CareCompanion તમારા દ્વારા આપવામાં આવેલી માહિતી એકત્રિત કરી શકે છે.';
      case 'pa': return 'CareCompanion ਤੁਹਾਡੇ ਦੁਆਰਾ ਦਿੱਤੀ ਗਈ ਜਾਣਕਾਰੀ ਇਕੱਠੀ ਕਰ ਸਕਦਾ ਹੈ।';
      case 'ur': return 'CareCompanion آپ کی فراہم کردہ معلومات کو جمع کر سکتا ہے۔';
      case 'es': return 'CareCompanion puede recopilar la información que proporcionas al usar la app, incluyendo nombre, edad, grupo sanguíneo y correo opcional.';
      case 'fr': return 'CareCompanion peut collecter les informations que vous fournissez, notamment votre nom, âge, groupe sanguin et e-mail.';
      case 'de': return 'CareCompanion kann Angaben wie Name, Alter, Blutgruppe und E-Mail erfassen.';
      case 'pt': return 'O CareCompanion pode coletar informações que você fornece, incluindo nome, idade, grupo sanguíneo e e-mail.';
      case 'it': return 'CareCompanion può raccogliere le informazioni fornite, inclusi nome, età, gruppo sanguigno ed email.';
      case 'zh': return 'CareCompanion 可能会收集您在使用应用时提供的信息，包括您的姓名、年龄、血型和可选的电子邮箱。应用还可能存储您在自检或心理打卡中输入的信息。';
      case 'ja': return 'CareCompanion は氏名、年齢、血液型、メールアドレスなどの情報を収集する場合があります。';
      case 'ko': return 'CareCompanion은 이름, 나이, 혈액형, 이메일을 포함하여 사용자가 제공하는 정보를 수집할 수 있습니다.';
      case 'ar': return 'قد يجمع CareCompanion المعلومات التي تقدمها مثل الاسم والعمر وفصيلة الدم والبريد الإلكتروني.';
      default: return 'CareCompanion may collect information that you provide when using the app, including your name, age, blood group, and optional email address. The app may also store information that you choose to provide through features such as breast health assessments and mental wellbeing check-ins.';
    }
  }

  String get privacySec2Title {
    switch (locale.languageCode) {
      case 'hi': return '2. हम आपकी जानकारी का उपयोग कैसे करते हैं';
      case 'te': return '2. మేము మీ సమాచారాన్ని ఎలా ఉపయోగిస్తాము';
      case 'ta': return '2. உங்கள் தகவலை நாங்கள் எவ்வாறு பயன்படுத்துகிறோம்';
      case 'kn': return '2. ನಿಮ್ಮ ಮಾಹಿತಿಯನ್ನು ನಾವು ಹೇಗೆ ಬಳಸುತ್ತೇವೆ';
      case 'ml': return '2. ഞങ്ങൾ വിവരങ്ങൾ എങ്ങനെ ഉപയോഗിക്കുന്നു';
      case 'bn': return '২. আমরা কীভাবে আপনার তথ্য ব্যবহার করি';
      case 'mr': return '2. आम्ही तुमची माहिती कशी वापरतो';
      case 'gu': return '2. અમે તમારી માહિતીનો ઉપયોગ કેવી રીતે કરીએ છીએ';
      case 'pa': return '2. ਅਸੀਂ ਤੁਹਾਡੀ ਜਾਣਕਾਰੀ ਦੀ ਵਰਤੋਂ ਕਿਵੇਂ ਕਰਦੇ ਹਾਂ';
      case 'ur': return '2. ہم آپ کی معلومات کیسے استعمال کرتے ہیں';
      case 'es': return 'Cómo usamos tu información';
      case 'fr': return 'Comment nous utilisons vos informations';
      case 'de': return 'Wie wir Ihre Informationen verwenden';
      case 'pt': return 'Como usamos suas informações';
      case 'it': return 'Come utilizziamo le tue informazioni';
      case 'zh': return '我们如何使用您的信息';
      case 'ja': return '情報の利用目的';
      case 'ko': return '정보 이용 목적';
      case 'ar': return 'كيف نستخدم معلوماتك';
      default: return 'How We Use Your Information';
    }
  }

  String get privacySec2Content {
    switch (locale.languageCode) {
      case 'hi': return 'प्रदान की गई जानकारी का उपयोग आपके CareCompanion अनुभव को सहायता और व्यक्तिगत बनाने के लिए किया जाता है।';
      case 'te': return 'మీ అనుభవాన్ని పర్సనలైజ్ చేయడానికి మరియు సహాయపడటానికి ఈ సమాచారం ఉపయోగించబడుతుంది.';
      case 'ta': return 'உங்கள் அனுபவத்தை தனிப்பயனாக்கவும் ஆதரிக்கவும் தகவல் பயன்படுத்தப்படுகிறது.';
      case 'kn': return 'ನಿಮ್ಮ ಅನುಭವವನ್ನು ಬೆಂಬಲಿಸಲು ಮತ್ತು ವೈಯಕ್ತೀಕರಿಸಲು ಮಾಹಿತಿಯನ್ನು ಬಳಸಲಾಗುತ್ತದೆ.';
      case 'ml': return 'നിങ്ങളുടെ അനുഭവങ്ങൾ വ്യക്തിഗതമാക്കാൻ വിവരങ്ങൾ ഉപയോഗിക്കുന്നു.';
      case 'bn': return 'আপনার অভিজ্ঞতাকে ব্যক্তিগতকৃত করতে এই তথ্য ব্যবহার করা হয়।';
      case 'mr': return 'तुमचा अनुभव वैयक्तिकृत करण्यासाठी माहिती वापरली जाते.';
      case 'gu': return 'તમારા અનુભવને વ્યક્તિગત કરવા માટે આ માહિતીનો ઉપયોગ થાય છે.';
      case 'pa': return 'ਤੁਹਾਡੇ ਅਨੁਭਵ ਨੂੰ ਵਿਅਕਤੀਗਤ ਬਣਾਉਣ ਲਈ ਇਹ ਜਾਣਕਾਰੀ ਵਰਤੀ ਜਾਂਦੀ ਹੈ।';
      case 'ur': return 'معلومات کا استعمال آپ کے تجربے کو ذاتی بنانے کے لیے کیا جاتا ہے۔';
      case 'es': return 'La información que proporcionas se utiliza para respaldar y personalizar tu experiencia en CareCompanion.';
      case 'fr': return 'Les informations fournies sont utilisées pour personnaliser votre expérience CareCompanion.';
      case 'de': return 'Die Informationen werden verwendet, um Ihr CareCompanion-Erlebnis zu personalisieren.';
      case 'pt': return 'As informações fornecidas são usadas para personalizar sua experiência no CareCompanion.';
      case 'it': return 'Le informazioni fornite vengono utilizzate per personalizzare la tua esperienza su CareCompanion.';
      case 'zh': return '您提供的信息用于支持和个性化您的 CareCompanion 体验。例如，个人资料信息用于展示账户明细，健康打卡信息用于在应用内提供教育指导。';
      case 'ja': return '提供された情報は、CareCompanion での体験をサポートおよびパーソナライズするために使用されます。';
      case 'ko': return '제공된 정보는 CareCompanion 경험을 지원하고 맞춤화하는 데 사용됩니다.';
      case 'ar': return 'تُستخدم المعلومات لدعم وتخصيص تجربتك في CareCompanion.';
      default: return 'The information you provide is used to support and personalize your CareCompanion experience. For example, profile information can be used to display your account details, while information you provide through wellbeing and breast health features can be used to provide educational guidance within the app.';
    }
  }

  String get privacySec3Title {
    switch (locale.languageCode) {
      case 'hi': return '3. स्वास्थ्य और भलाई संबंधी जानकारी';
      case 'te': return '3. ఆరోగ్యం & సౌఖ్య సమాచారం';
      case 'ta': return '3. சுகாதாரம் & மனநல தகவல்';
      case 'kn': return '3. ಆರೋಗ್ಯ ಮತ್ತು ಕ್ಷೇಮ ಮಾಹಿತಿ';
      case 'ml': return '3. ആരോഗ്യ വിവരങ്ങൾ';
      case 'bn': return '৩. স্বাস্থ্য ও মানসিক সুস্থতার তথ্য';
      case 'mr': return '3. आरोग्य आणि कल्याण माहिती';
      case 'gu': return '3. આરોગ્ય અને સુખાકારી માહિતી';
      case 'pa': return '3. ਸਿਹਤ ਅਤੇ ਤੰਦਰੁਸਤੀ ਜਾਣਕਾਰੀ';
      case 'ur': return '3. صحت اور تندرستی کی معلومات';
      case 'es': return 'Información de salud y bienestar';
      case 'fr': return 'Informations de santé et bien-être';
      case 'de': return 'Gesundheits- & Wohlbefindensdaten';
      case 'pt': return 'Informações de saúde e bem-estar';
      case 'it': return 'Informazioni su salute e benessere';
      case 'zh': return '健康与福祉信息';
      case 'ja': return '健康とウェルビーイングに関する情報';
      case 'ko': return '건강 및 웰빙 정보';
      case 'ar': return 'معلومات الصحة والرفاهية';
      default: return 'Health & Wellbeing Information';
    }
  }

  String get privacySec3Content {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion एक शैक्षिक मंच है और चिकित्सा निदान प्रदान करने के लिए इस जानकारी का उपयोग नहीं करता है।';
      case 'te': return 'CareCompanion ఒక విద్యా వేదిక మరియు వైద్య నిర్ధారణ ఇవ్వదు.';
      case 'ta': return 'CareCompanion என்பது ஒரு கல்வித் தளம் மற்றும் மருத்துவக் கண்டறிதலை வழங்காது.';
      case 'kn': return 'CareCompanion ಶೈಕ್ಷಣಿಕ ವೇದಿಕೆಯಾಗಿದ್ದು ವೈದ್ಯಕೀಯ ರೋಗನಿರ್ಣಯವನ್ನು ನೀಡುವುದಿಲ್ಲ.';
      case 'ml': return 'ആപ്പ് വൈദ്യശാസ്ത്രപരമായ രോഗനിർണ്ണയം നൽകുന്നില്ല.';
      case 'bn': return 'CareCompanion একটি শিক্ষামূলক প্ল্যাটফর্ম এবং চিকিৎসা নির্ণয় করে না।';
      case 'mr': return 'CareCompanion हे शैक्षणिक व्यासपीठ आहे.';
      case 'gu': return 'CareCompanion શૈક્ષણિક પ્લેટફોર્મ છે.';
      case 'pa': return 'CareCompanion ਡਾਕਟਰੀ ਨਿਦਾਨ ਪ੍ਰਦਾਨ ਨਹੀਂ ਕਰਦਾ।';
      case 'ur': return 'CareCompanion ایک تعلیمی پلیٹ فارم ہے اور طبی تشخیص نہیں کرتا۔';
      case 'es': return 'CareCompanion es una plataforma educativa y de apoyo y no utiliza esta información para proporcionar un diagnóstico médico.';
      case 'fr': return 'CareCompanion est une plateforme éducative et n\'utilise pas ces informations pour établir un diagnostic médical.';
      case 'de': return 'CareCompanion ist eine Bildungsplattform und nutzt Daten nicht für medizinische Diagnosen.';
      case 'pt': return 'O CareCompanion é uma plataforma educativa e não usa essas informações para diagnóstico médico.';
      case 'it': return 'CareCompanion è una piattaforma educativa e non utilizza queste informazioni per fornire una diagnosi.';
      case 'zh': return '某些功能允许您输入有关健康、症状或体验的信息。由您决定是否提供。CareCompanion 是一个教育支持平台，不会利用此信息做出医疗诊断。';
      case 'ja': return 'CareCompanion は教育プラットフォームであり、医学的診断目的でこの情報を使用することはありません。';
      case 'ko': return 'CareCompanion은 교육용 플랫폼으로 이 정보를 사용하여 의료 진단을 제공하지 않습니다.';
      case 'ar': return 'CareCompanion منصة تعليمية ولا تستخدم هذه المعلومات للتشخيص الطبي.';
      default: return 'Some CareCompanion features allow you to enter information about your breast health, wellbeing, symptoms, or other personal experiences. You choose whether to provide this information. CareCompanion is an educational and supportive platform and does not use this information to provide a medical diagnosis.';
    }
  }

  String get privacySec4Title {
    switch (locale.languageCode) {
      case 'hi': return '4. आपका डेटा कैसे संग्रहीत किया जाता है';
      case 'te': return '4. మీ డేటా ఎలా నిల్వ చేయబడుతుంది';
      case 'ta': return '4. உங்கள் தரவு எவ்வாறு சேமிக்கப்படுகிறது';
      case 'kn': return '4. ನಿಮ್ಮ ಡೇಟಾವನ್ನು ಹೇಗೆ ಸಂಗ್ರಹಿಸಲಾಗುತ್ತದೆ';
      case 'ml': return '4. വിവരങ്ങൾ സൂക്ഷിക്കുന്നത് എങ്ങനെ';
      case 'bn': return '৪. আপনার তথ্য কীভাবে সংরক্ষিত হয়';
      case 'mr': return '4. तुमचा डेटा कसा साठवला जातो';
      case 'gu': return '4. તમારો ડેટા કેવી રીતે સંગ્રહિત થાય છે';
      case 'pa': return '4. ਤੁਹਾਡਾ ਡਾਟਾ ਕਿਵੇਂ ਸਟੋਰ ਕੀਤਾ ਜਾਂਦਾ ਹੈ';
      case 'ur': return '4. آپ کا ڈیٹا کیسے اسٹور کیا جاتا ہے';
      case 'es': return 'Cómo se almacenan tus datos';
      case 'fr': return 'Comment vos données sont stockées';
      case 'de': return 'Wie Ihre Daten gespeichert werden';
      case 'pt': return 'Como seus dados são armazenados';
      case 'it': return 'Come vengono archiviati i tuoi dati';
      case 'zh': return '您的数据如何存储';
      case 'ja': return 'データの保管方法';
      case 'ko': return '데이터 저장 방식';
      case 'ar': return 'كيفية تخزين بياناتك';
      default: return 'How Your Data Is Stored';
    }
  }

  String get privacySec4Content {
    switch (locale.languageCode) {
      case 'hi': return 'खाता और एप्लिकेशन डेटा Supabase बैकएंड सेवाओं का उपयोग करके सुरक्षित रूप से संग्रहीत किया जा सकता है।';
      case 'te': return 'ఖాతా డేటా Supabase సర్వీస్ ద్వారా భద్రంగా నిల్వ చేయబడుతుంది.';
      case 'ta': return 'கணக்குத் தரவு பாதுகாப்பாகச் சேமிக்கப்படுகிறது.';
      case 'kn': return 'ಖಾತೆ ಡೇಟಾವನ್ನು ಸುರಕ್ಷಿತವಾಗಿ ಸಂಗ್ರಹಿಸಲಾಗುತ್ತದೆ.';
      case 'ml': return 'വിവരങ്ങൾ സുരക്ഷിതമായി സൂക്ഷിക്കുന്നു.';
      case 'bn': return 'Supabase ব্যাকএন্ড পরিষেবা ব্যবহার করে ডেটা সংগৃহীত হয়।';
      case 'mr': return 'डेटा सुरक्षितपणे साठवला जातो.';
      case 'gu': return 'ડેટા સુરક્ષિત રીતે સંગ્રહિત થાય છે.';
      case 'pa': return 'ਡਾਟਾ ਸੁਰੱਖਿਅਤ ਢੰਗ ਨਾਲ ਸਟੋਰ ਕੀਤਾ ਜਾਂਦਾ ਹੈ।';
      case 'ur': return 'ڈیٹا محفوظ طریقے سے اسٹور کیا جاتا ہے۔';
      case 'es': return 'Los datos de la cuenta y la aplicación se almacenan utilizando servicios backend como Supabase.';
      case 'fr': return 'Les données du compte sont stockées via des services backend comme Supabase.';
      case 'de': return 'Konto- und Anwendungsdaten können über Backend-Dienste wie Supabase gespeichert werden.';
      case 'pt': return 'Os dados da conta são armazenados usando serviços como o Supabase.';
      case 'it': return 'I dati dell\'account possono essere archiviati utilizzando i servizi backend Supabase.';
      case 'zh': return '账户和应用数据可能会通过 CareCompanion 使用的 Supabase 后端服务安全存储。数据访问受严格的身份验证和数据库访问控制。';
      case 'ja': return 'アカウントおよびアプリのデータは Supabase バックエンドを使用して保管されます。';
      case 'ko': return '계정 및 애플리케이션 데이터는 Supabase 백엔드 서비스를 사용하여 저장될 수 있습니다.';
      case 'ar': return 'قد يتم تخزين بيانات الحساب والتطبيق باستخدام خدمات Supabase الخلفية.';
      default: return 'Account and application data may be stored using Supabase, the backend service used by CareCompanion. Access to stored information is intended to be limited according to the application\'s authentication and database access controls.';
    }
  }

  String get privacySec5Title {
    switch (locale.languageCode) {
      case 'hi': return '5. सूचना साझा करना';
      case 'te': return '5. సమాచార భాగస్వామ్యం';
      case 'ta': return '5. தகவல் பகிர்வு';
      case 'kn': return '5. ಮಾಹಿತಿ ಹಂಚಿಕೆ';
      case 'ml': return '5. വിവരങ്ങൾ പങ്കിടൽ';
      case 'bn': return '৫. তথ্য শেয়ারিং';
      case 'mr': return '5. माहिती शेअर करणे';
      case 'gu': return '5. માહિતી શેરિંગ';
      case 'pa': return '5. ਜਾਣਕਾਰੀ ਸਾਂਝੀ ਕਰਨਾ';
      case 'ur': return '5. معلومات کی شیئرنگ';
      case 'es': return 'Uso compartido de información';
      case 'fr': return 'Partage d\'informations';
      case 'de': return 'Weitergabe von Informationen';
      case 'pt': return 'Compartilhamento de informações';
      case 'it': return 'Condivisione delle informazioni';
      case 'zh': return '信息共享';
      case 'ja': return '情報の共有';
      case 'ko': return '정보 공유';
      case 'ar': return 'مشاركة المعلومات';
      default: return 'Information Sharing';
    }
  }

  String get privacySec5Content {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion जानबूझकर आपकी व्यक्तिगत जानकारी को ऐप के माध्यम से सार्वजनिक रूप से दृश्यमान नहीं बनाता है।';
      case 'te': return 'CareCompanion మీ వ్యక్తిగత సమాచారాన్ని బహిరంగంగా ప్రదర్శించదు.';
      case 'ta': return 'CareCompanion உங்கள் தகவலைப் பகிரங்கமாக வெளிப்படுத்தாது.';
      case 'kn': return 'CareCompanion ನಿಮ್ಮ ವೈಯಕ್ತಿಕ ಮಾಹಿತಿಯನ್ನು ಬಹಿರಂಗಪಡಿಸುವುದಿಲ್ಲ.';
      case 'ml': return 'ആപ്പ് നിങ്ങളുടെ വിവരങ്ങൾ പരസ്യമാക്കില്ല.';
      case 'bn': return 'CareCompanion আপনার ব্যক্তিগত তথ্য প্রকাশ করে না।';
      case 'mr': return 'CareCompanion तुमची वैयक्तिक माहिती सार्वजनिक करत नाही.';
      case 'gu': return 'CareCompanion તમારી વ્યક્તિગત માહિતી જાહેર કરતું નથી.';
      case 'pa': return 'CareCompanion ਤੁਹਾਡੀ ਜਾਣਕਾਰੀ ਨੂੰ ਜਨਤਕ ਨਹੀਂ ਕਰਦਾ।';
      case 'ur': return 'CareCompanion آپ کی ذاتی معلومات کو عام نہیں کرتا۔';
      case 'es': return 'CareCompanion no hace visible públicamente tu información personal intencionadamente a través de la app.';
      case 'fr': return 'CareCompanion ne rend pas publiquement visibles vos informations personnelles via l\'application.';
      case 'de': return 'CareCompanion macht Ihre persönlichen Daten nicht öffentlich sichtbar.';
      case 'pt': return 'O CareCompanion não torna suas informações pessoais visíveis publicamente.';
      case 'it': return 'CareCompanion non rende pubblicamente visibili le tue informazioni personali.';
      case 'zh': return 'CareCompanion 不会公开发布您的个人信息。仅处理为运行应用程序所需的技术服务，例如后端基础架构。';
      case 'ja': return 'CareCompanion がお客様の個人情報を公開することはありません。';
      case 'ko': return 'CareCompanion은 사용자의 개인 정보를 공개하지 않습니다.';
      case 'ar': return 'لا يجعل CareCompanion معلوماتك الشخصية مرئية للعلن عمداً.';
      default: return 'CareCompanion does not intentionally make your personal information publicly visible through the app. Information may be processed by the technical services required to operate the application, such as its backend infrastructure.';
    }
  }

  String get privacySec6Title {
    switch (locale.languageCode) {
      case 'hi': return '6. स्थान संबंधी जानकारी';
      case 'te': return '6. లొకేషన్ సమాచారం';
      case 'ta': return '6. இருப்பிடத் தகவல்';
      case 'kn': return '6. ಸ್ಥಳದ ಮಾಹಿತಿ';
      case 'ml': return '6. ലൊക്കേഷൻ വിവരങ്ങൾ';
      case 'bn': return '৬. লোকেশন সংক্রান্ত তথ্য';
      case 'mr': return '6. स्थान माहिती';
      case 'gu': return '6. સ્થાનની માહિતી';
      case 'pa': return '6. ਲੋਕੇਸ਼ਨ ਦੀ ਜਾਣਕਾਰੀ';
      case 'ur': return '6. لوکیشن کی معلومات';
      case 'es': return 'Información de ubicación';
      case 'fr': return 'Informations de localisation';
      case 'de': return 'Standortinformationen';
      case 'pt': return 'Informações de localização';
      case 'it': return 'Informazioni sulla posizione';
      case 'zh': return '位置信息';
      case 'ja': return '位置情報';
      case 'ko': return '위치 정보';
      case 'ar': return 'معلومات الموقع';
      default: return 'Location Information';
    }
  }

  String get privacySec6Content {
    switch (locale.languageCode) {
      case 'hi': return 'स्थान पहुँच वैकल्पिक है। इसका उपयोग आस-पास की स्वास्थ्य सुविधाओं और सेवाओं को खोजने में मदद करने के लिए किया जा सकता है।';
      case 'te': return 'లొకేషన్ యాక్సెస్ ఐచ్ఛికం. ఇది సమీపంలోని ఆరోగ్య కేంద్రాలను కనుగొనడంలో సహాయపడుతుంది.';
      case 'ta': return 'இருப்பிட அணுகல் விருப்பமானது.';
      case 'kn': return 'ಸ್ಥಳ ಪ್ರವೇಶ ಐಚ್ಛಿಕವಾಗಿದೆ.';
      case 'ml': return 'ലൊക്കേഷൻ വിവരങ്ങൾ നിർബന്ധമല്ല.';
      case 'bn': return 'লোকেশন অ্যাক্সেস ঐচ্ছিক।';
      case 'mr': return 'स्थान प्रवेश ऐच्छिक आहे.';
      case 'gu': return 'સ્થાન ઍક્સેસ મરજિયાત છે.';
      case 'pa': return 'ਲੋਕੇਸ਼ਨ ਪਹੁੰਚ ਮਰਜ਼ੀ ਮੁਤਾਬਕ ਹੈ।';
      case 'ur': return 'لوکیشن تک رسائی اختیاری ہے۔';
      case 'es': return 'El acceso a la ubicación es opcional. Se utiliza para identificar centros de salud cercanos.';
      case 'fr': return 'L\'accès à la localisation est facultatif et sert à trouver des établissements proches.';
      case 'de': return 'Der Standortzugriff ist optional und hilft bei der Apothekensuche.';
      case 'pt': return 'O acesso à localização é opcional e ajuda a encontrar centros de saúde.';
      case 'it': return 'L\'accesso alla posizione è facoltativo e serve per identificare le strutture vicine.';
      case 'zh': return '定位为可选权限。若启用，位置信息将用于协助查找附近的医疗设施或紧急中心。可在设备设置中管理。';
      case 'ja': return '位置情報は任意です。有効にすると近くの医療機関の検索に使用されます。';
      case 'ko': return '위치 접근은 선택 사항이며 근처 의료 시설을 찾는 데 사용됩니다.';
      case 'ar': return 'الوصول إلى الموقع اختياري ويساعد في تحديد المرافق الصحية القريبة.';
      default: return 'Location access is optional. If you choose to enable location permissions, location information may be used to help identify nearby healthcare facilities, emergency centers, or other relevant services. You can manage location permissions through your device settings.';
    }
  }

  String get privacySec7Title {
    switch (locale.languageCode) {
      case 'hi': return '7. अधिसूचनाएं';
      case 'te': return '7. నోటిఫికేషన్‌లు';
      case 'ta': return '7. அறிவிப்புகள்';
      case 'kn': return '7. ಸೂಚನೆಗಳು';
      case 'ml': return '7. അറിയിപ്പുകൾ';
      case 'zh': return '随着 CareCompanion 的日常发展及其功能的更新，本隐私政策可能会进行更新。';
      case 'ja': return '本プライバシーポリシーは、アプリの機能追加等に伴い更新される場合があります。';
      case 'ko': return '본 개인정보 처리방침은 CareCompanion의 기능 변화에 따라 업데이트될 수 있습니다.';
      case 'ar': return 'قد يتم تحديث سياسة الخصوصية هذه معพัฒนา CareCompanion وتغيير ميزاته.';
      default: return 'This Privacy Policy may be updated as CareCompanion develops and its features change. Any updated version should be made available within the application.';
    }
  }

  String get privacySec12ContentDup {
    switch (locale.languageCode) {
      case 'hi': return 'यदि आपके पास गोपनीयता के बारे में प्रश्न हैं, तो कृपया सेटिंग्स में उपलब्ध हमसे संपर्क करें अनुभाग का उपयोग करें।';
      case 'te': return 'గోప్యత గురించి మీకు ప్రశ్నలు ఉంటే, దయచేసి సెట్టింగ్‌లలోని మమ్మల్ని సంప్రదించండి విభాగాన్ని ఉపయోగించండి.';
      case 'ta': return 'தனியுரிமை குறித்து கேள்விகள் இருந்தால், அமைப்புகளில் உள்ள எங்களைத் தொடர்பு கொள்ளவும் பகுதியைப் பயன்படுத்தவும்.';
      case 'kn': return 'ಗೌಪ್ಯತೆ ಕುರಿತು ಪ್ರಶ್ನೆಗಳಿದ್ದರೆ, ದಯವಿಟ್ಟು ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಲಭ್ಯವಿರುವ ನಮ್ಮನ್ನು ಸಂಪರ್ಕಿಸಿ ಬಳಸಿ.';
      case 'ml': return 'സ്വകാര്യത സംബന്ധിച്ച് ചോദ്യങ്ങളുണ്ടെങ്കിൽ, ക്രമീകരണങ്ങളിലെ ഞങ്ങളെ ബന്ധപ്പെടുക ഉപയോഗിക്കുക.';
      case 'bn': return 'গোপনীয়তা সম্পর্কে প্রশ্ন থাকলে সেটিংসে যোগাযোগের মাধ্যম ব্যবহার করুন।';
      case 'mr': return 'गोपनीयतेबाबत प्रश्न असल्यास कृपया सेटिंग्जमधील आमच्याशी संपर्क साधा विभाग वापरा.';
      case 'gu': return 'ગોપનીયતા વિશે પ્રશ્નો હોય તો કૃપા કરીને સેટિંગ્સમાં અમારો સંપર્ક કરો વિભાગનો ઉપયોગ કરો.';
      case 'pa': return 'ਜੇਕਰ ਪ੍ਰਾਈਵੇਸੀ ਬਾਰੇ ਸਵਾਲ ਹਨ, ਤਾਂ ਕਿਰਪਾ ਕਰਕੇ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਸਾਡੇ ਨਾਲ ਸੰਪਰਕ ਕਰੋ ਵਰਤੋ।';
      case 'ur': return 'اگر پرائیویسی کے بارے میں سوالات ہیں، تو براہ کرم سیٹنگز میں ہم سے رابطہ کریں استعمال کریں۔';
      case 'es': return 'Si tiene preguntas sobre la privacidad, utilice la sección Contáctenos disponible en Ajustes.';
      case 'fr': return 'Pour toute question sur la confidentialité, veuillez utiliser la section Contactez-nous dans les Paramètres.';
      case 'de': return 'Wenn Sie Fragen zum Datenschutz haben, nutzen Sie bitte den Bereich Kontakt in den Einstellungen.';
      case 'pt': return 'Se você tiver dúvidas sobre privacidade, use a seção Fale Conosco disponível nas Configurações.';
      case 'it': return 'Per domande sulla privacy, utilizza la sezione Contattaci disponibile nelle Impostazioni.';
      case 'zh': return '如果您对隐私有疑问，请使用“设置”中的“联系我们”部分。';
      case 'ja': return 'プライバシーに関するご質問は、設定の「お問い合わせ」をご利用ください。';
      case 'ko': return '개인정보 관련 문의는 설정의 문의하기 섹션을 이용해 주세요.';
      case 'ar': return 'إذا كانت لديك أسئلة حول الخصوصية، يرجى استخدام قسم اتصل بنا المتاح في الإعدادات.';
      default: return 'If you have questions or concerns about privacy or the information handled by CareCompanion, please use the Contact Us section available in Settings.';
    }
  }

  String get privacySec8Content {
    switch (locale.languageCode) {
      case 'hi': return 'आप चुन सकते हैं कि ऐप को कौन सी जानकारी प्रदान करनी है और प्रोफ़ाइल संपादित करें के माध्यम से इसे कभी भी अपडेट कर सकते हैं।';
      case 'te': return 'మీరు ఏ సమాచారాన్ని అందించాలో ఎంచుకోవచ్చు మరియు ప్రొఫైల్‌ను ఎడిట్ చేయడం ద్వారా దాన్ని మార్చవచ్చు।';
      case 'ta': return 'எந்தத் தகவலை வழங்குவது என்பதை நீங்கள் தேர்வுசெய்யலாம் மற்றும் சுயவிவரத்தைத் திருத்துவதன் மூலம் அதை மாற்றலாம்।';
      case 'kn': return 'ಯಾವ ಮಾಹಿತಿಯನ್ನು ಒದಗಿಸಬೇಕೆಂದು ನೀವು ಆಯ್ಕೆ ಮಾಡಬಹುದು ಮತ್ತು ಪ್ರೊಫೈಲ್ ಸಂಪಾದಿಸಿ ಮೂಲಕ ಅದನ್ನು ಬದಲಾಯಿಸಬಹುದು।';
      case 'ml': return 'ഏത് വിവരമാണ് നൽകേണ്ടതെന്ന് നിങ്ങൾക്ക് തീരുമാനിക്കാം, പ്രൊഫൈൽ തിരുത്തലിലൂടെ മാറ്റ വരുത്താം।';
      case 'bn': return 'আপনি কী তথ্য প্রদান করবেন তা সিদ্ধান্ত নিতে পারেন।';
      case 'mr': return 'माहिती सुधारण्याचे पर्याय तुमच्याकडे आहेत.';
      case 'gu': return 'તમે કઈ માહિતી આપવી તે પસંદ કરી શકો છો.';
      case 'pa': return 'ਤੁਸੀਂ ਚੁਣ ਸਕਦੇ ਹੋ ਕਿ ਕਿਹੜੀ ਜਾਣਕਾਰੀ ਦੇਣੀ ਹੈ।';
      case 'ur': return 'آپ یہ منتخب کر سکتے ہیں کہ کون سی معلومات فراہم کرنی ہے۔';
      case 'es': return 'Puedes elegir qué información proporcionar y cambiarla a través de Editar perfil.';
      case 'fr': return 'Vous pouvez choisir les informations à fournir et les modifier via Modifier le profil.';
      case 'de': return 'Sie können wählen, welche Daten Sie eingeben, und diese im Profil ändern.';
      case 'pt': return 'Você pode escolher quais informações fornecer e alterá-las em Editar perfil.';
      case 'it': return 'Puoi scegliere quali informazioni fornire e modificarle tramite Modifica profilo.';
      case 'zh': return '您可以自由选择向 CareCompanion 提供哪些信息，随时在“编辑个人资料”中更新。定位等可选功能可随时拒绝。';
      case 'ja': return '提供する情報を選択し、プロフィール編集で変更できます。';
      case 'ko': return '제공할 정보를 선택하고 프로필 편집을 통해 변경할 수 있습니다.';
      case 'ar': return 'يمكنك اختيار المعلومات التي ستوفرها وتعديلها من تعديل الملف الشخصي.';
      default: return 'You can choose what information to provide to CareCompanion and can change profile information through Edit Profile. Optional features such as location access can be declined.';
    }
  }

  String get privacySec9Title {
    switch (locale.languageCode) {
      case 'hi': return '9. डेटा सुरक्षा';
      case 'te': return '9. డేటా భద్రత';
      case 'ta': return '9. தரவு பாதுகாப்பு';
      case 'kn': return '9. ಡೇಟಾ ಸುರಕ್ಷತೆ';
      case 'ml': return '9. ഡാറ്റാ സുരക്ഷ';
      case 'bn': return '৯. ডেটা সুরক্ষা';
      case 'mr': return '9. डेटा सुरक्षा';
      case 'gu': return '9. ડેટા સુરક્ષા';
      case 'pa': return '9. ਡਾਟਾ ਸੁਰੱਖਿਆ';
      case 'ur': return '9. ڈیٹا سیکیورٹی';
      case 'es': return 'Seguridad de los datos';
      case 'fr': return 'Sécurité des données';
      case 'de': return 'Datensicherheit';
      case 'pt': return 'Segurança dos dados';
      case 'it': return 'Sicurezza dei dati';
      case 'zh': return '数据安全';
      case 'ja': return 'データセキュリティ';
      case 'ko': return '데이터 보안';
      case 'ar': return 'أمان البيانات';
      default: return 'Data Security';
    }
  }

  String get privacySec9Content {
    switch (locale.languageCode) {
      case 'hi': return 'हम ऐप द्वारा संभाली जाने वाली जानकारी की सुरक्षा के लिए उचित उपाय करते हैं। हालांकि, कोई भी इलेक्ट्रॉनिक विधि 100% सुरक्षित नहीं हो सकती।';
      case 'te': return 'సమాచారాన్ని రక్షించడానికి మేము తగిన చర్యలు తీసుకుంటాము.';
      case 'ta': return 'தரவைப் பாதுகாக்க நாங்கள் தகுந்த நடவடிக்கைகளை எடுக்கிறோம்.';
      case 'kn': return 'ಡೇಟಾವನ್ನು ರಕ್ಷಿಸಲು ಸೂಕ್ತ ಕ್ರಮಗಳನ್ನು ತೆಗೆದುಕೊಳ್ಳಲಾಗುತ್ತದೆ.';
      case 'ml': return 'വിവരങ്ങൾ സംരക്ഷിക്കാൻ ആവശ്യമായ സുരക്ഷ നൽകുന്നു.';
      case 'bn': return 'আমরা তথ্য সুরক্ষার জন্য যথাযথ ব্যবস্থা গ্রহণ করি।';
      case 'mr': return 'आम्ही डेटा सुरक्षेसाठी योग्य उपाययोजना करतो.';
      case 'gu': return 'અમે ડેટા સુરક્ષા માટે યોગ્ય પગલાં લઈએ છીએ.';
      case 'pa': return 'ਅਸੀਂ ਡਾਟਾ ਸੁਰੱਖਿਆ ਲਈ ਯੋਗ ਕਦਮ ਚੁੱਕਦੇ ਹਾਂ।';
      case 'ur': return 'ہم ڈیٹا کی حفاظت کے لیے مناسب اقدامات کرتے ہیں۔';
      case 'es': return 'Tomamos medidas razonables para proteger la información. Sin embargo, ningún método de almacenamiento electrónico es completamente seguro.';
      case 'fr': return 'Nous prenons des mesures raisonnables pour protéger vos données. Cependant, aucune méthode n\'est totalement sécurisée.';
      case 'de': return 'Wir ergreifen angemessene Maßnahmen zum Schutz der Daten. Dennoch ist keine Methode zu 100% sicher.';
      case 'pt': return 'Tomamos medidas razoáveis para proteger as informações. No entanto, nenhum método eletrônico é totalmente seguro.';
      case 'it': return 'Adottiamo misure ragionevoli per proteggere le informazioni trattate dall\'applicazione.';
      case 'zh': return '我们采取合理措施保护应用处理的信息。但是，没有任何电子存储或传输方法可以保证绝对安全。';
      case 'ja': return 'お客様の情報を保護するために合理的処置を講じていますが、完全な安全性を保証するものではありません。';
      case 'ko': return '정보를 보호하기 위해 합리적인 조치를 취합니다. 하지만 어떤 전자적 저장 방법도 완전히 안전하다고 보장할 수는 없습니다.';
      case 'ar': return 'نتخذ تدابير معقولة لحماية المعلومات، ولكن لا يمكن ضمان أمان التخزين الإلكتروني بنسبة 100٪.';
      default: return 'We take reasonable measures to protect information handled by the application. However, no method of electronic storage or transmission can be guaranteed to be completely secure.';
    }
  }

  String get privacySec10Title {
    switch (locale.languageCode) {
      case 'hi': return '10. चिकित्सा अस्वीकरण';
      case 'te': return '10. వైద్య ప్రకటన';
      case 'ta': return '10. மருத்துவ மறுப்பு';
      case 'kn': return '10. ವೈದ್ಯಕೀಯ ಹಕ್ಕುತ್ಯಾಗ';
      case 'ml': return '10. മെഡിക്കൽ നിഷേധം';
      case 'bn': return '১০. চিকিৎসা সংক্রান্ত ঘোষণা';
      case 'mr': return '10. वैद्यकीय अस्वीकरण';
      case 'gu': return '10. તબીબી ડિસ્ક્લેમર';
      case 'pa': return '10. ਡਾਕਟਰੀ ਬੇਦਾਅਵਾ';
      case 'ur': return '10. طبی ڈسکلیمر';
      case 'es': return 'Aviso médico legal';
      case 'fr': return 'Avertissement médical';
      case 'de': return 'Medizinischer Haftungsausschluss';
      case 'pt': return 'Isenção de responsabilidade médica';
      case 'it': return 'Esclusione di responsabilità medica';
      case 'zh': return '医疗免责声明';
      case 'ja': return '医療免責事項';
      case 'ko': return '의료 면책 조항';
      case 'ar': return 'إخلاء المسؤولية الطبي';
      default: return 'Medical Disclaimer';
    }
  }

  String get privacySec10Content {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion निदान या इलाज नहीं करता है। जानकारी केवल शैक्षिक उद्देश्यों के लिए है। किसी भी स्वास्थ्य समस्या के लिए डॉक्टर से सलाह लें।';
      case 'te': return 'CareCompanion వైద్య చికిత్స ఇవ్వదు. సమాచారం కేవలం విద్యా ప్రయోజనాల కోసం మాత్రమే.';
      case 'ta': return 'CareCompanion மருத்துவ சிகிச்சை அளிப்பதில்லை. தகவல் கல்வி நோக்கங்களுக்காக மட்டுமே.';
      case 'kn': return 'CareCompanion ರೋಗನಿರ್ಣಯ ಮಾಡುವುದಿಲ್ಲ. ಮಾಹಿತಿ ಶೈಕ್ಷಣಿಕ ಉದ್ದೇಶಗಳಿಗಾಗಿ ಮಾತ್ರ.';
      case 'ml': return 'ആപ്പ് മെഡിക്കൽ ചികിത്സ നൽകുന്നില്ല.';
      case 'bn': return 'CareCompanion কোনো চিকিৎসা নির্ণয় করে না। তথ্য কেবল শিক্ষামূলক।';
      case 'mr': return 'CareCompanion कोणतेही वैद्यकीय निदान करत नाही.';
      case 'gu': return 'CareCompanion તબીબી નિદાન કરતું નથી.';
      case 'pa': return 'CareCompanion ਕੋਈ ਡਾਕਟਰੀ ਨਿਦਾਨ ਨਹੀਂ ਕਰਦਾ।';
      case 'ur': return 'CareCompanion طبی تشخیص نہیں کرتا ہے۔';
      case 'es': return 'CareCompanion no diagnostica ni trata afecciones médicas. La información se ofrece solo con fines educativos e informativos.';
      case 'fr': return 'CareCompanion ne diagnostique ni ne traite les maladies. Les informations sont fournies à titre éducatif uniquement.';
      case 'de': return 'CareCompanion diagnostiziert oder behandelt keine Krankheiten. Informationen dienen nur zu Bildungszwecken.';
      case 'pt': return 'O CareCompanion não diagnostica nem trata condições médicas. As informações são apenas para fins educacionais.';
      case 'it': return 'CareCompanion non diagnostica né cura condizioni mediche. Le informazioni sono a scopo educativo.';
      case 'zh': return 'CareCompanion 不诊断、治疗、治愈或预防任何疾病。应用提供的所有评估结果与信息仅供教育及支持参考。症状持续请务必就医。';
      case 'ja': return 'CareCompanion は病気の診断や治療を行いません。情報は教育およびサポート目的でのみ提供されます。';
      case 'ko': return 'CareCompanion은 질병을 진단하거나 치료하지 않습니다. 모든 정보는 교육 및 지원 목적으로만 제공됩니다.';
      case 'ar': return 'لا يشخص CareCompanion الأمراض الطبية أو يعالجها. المعلومات المقدمة للأغراض التعليمية فقط.';
      default: return 'CareCompanion does not diagnose, treat, cure, or prevent medical conditions. Information and assessment results provided by the app are intended for educational and supportive purposes only. If you have concerning or persistent symptoms, consult a qualified healthcare professional.';
    }
  }

  String get privacySec11Title {
    switch (locale.languageCode) {
      case 'hi': return '11. इस नीति में परिवर्तन';
      case 'te': return '11. ఈ విధానంలో మార్పులు';
      case 'ta': return '11. இந்தக் கொள்கையில் மாற்றங்கள்';
      case 'kn': return '11. ಈ ನೀತಿಯಲ್ಲಿನ ಬದಲಾವಣೆಗಳು';
      case 'ml': return '11. നയത്തിലെ മാറ്റങ്ങൾ';
      case 'bn': return '১১. এই নীতিতে পরিবর্তন';
      case 'mr': return '11. या धोरणातील बदल';
      case 'gu': return '11. આ નીતિમાં ફેરફારો';
      case 'pa': return '11. ਇਸ ਨੀਤੀ ਵਿੱਚ ਤਬਦੀਲੀਆਂ';
      case 'ur': return '11. اس پالیسی میں تبدیلیاں';
      case 'es': return 'Cambios a esta política';
      case 'fr': return 'Modifications de cette politique';
      case 'de': return 'Änderungen dieser Richtlinie';
      case 'pt': return 'Alterações nesta política';
      case 'it': return 'Modifiche a questa informativa';
      case 'zh': return '本政策的变更';
      case 'ja': return '本ポリシーの変更';
      case 'ko': return '정책 변경';
      case 'ar': return 'التغييرات في هذه السياسة';
      default: return 'Changes to This Policy';
    }
  }

  String get privacySec11Content {
    switch (locale.languageCode) {
      case 'hi': return 'ऐप के विकसित होने पर यह गोपनीयता नीति अपडेट की जा सकती है। अपडेट किए गए संस्करण ऐप के भीतर उपलब्ध कराए जाएंगे।';
      case 'te': return 'CareCompanion అభివృద్ధి చెందుతున్నప్పుడు ఈ విధానం నవీకరించబడవచ్చు.';
      case 'ta': return 'இந்தக் கொள்கை அவ்வப்போது புதுப்பிக்கப்படலாம்.';
      case 'kn': return 'ಈ ನೀತಿಯನ್ನು ನವೀಕರಿಸಬಹುದು.';
      case 'ml': return 'നയങ്ങൾ കാലാനുസൃതമായി മാറ്റാം.';
      case 'bn': return 'অ্যাপের আপডেটের সাথে এই নীতি পরিবর্তিত হতে পারে।';
      case 'mr': return 'हे धोरण अद्यतनित केले जाऊ शकते.';
      case 'gu': return 'આ નીતિ અપડેટ થઈ શકે છે.';
      case 'pa': return 'ਇਸ ਨੀਤੀ ਨੂੰ ਅੱਪਡੇਟ ਕੀਤਾ ਜਾ ਸਕਦਾ ਹੈ।';
      case 'ur': return 'اس پالیسی میں وقت کے ساتھ تبدیلی کی جا سکتی ہے۔';
      case 'es': return 'Esta Política de Privacidad se actualizará a medida que CareCompanion se desarrolle.';
      case 'fr': return 'Cette politique de confidentialité peut être mise à jour à mesure que l\'application évolue.';
      case 'de': return 'Diese Datenschutzrichtlinie kann bei Weiterentwicklungen angepasst werden.';
      case 'pt': return 'Esta Política de Privacidade pode ser atualizada conforme o CareCompanion evolui.';
      case 'it': return 'Questa Informativa sulla privacy può essere aggiornata con lo sviluppo dell\'applicazione.';
      case 'zh': return '随着 CareCompanion 的不断完善，本隐私政策可能会进行更新。更新后的版本将在应用内发布。';
      case 'ja': return 'アプリの開発に伴い、プライバシーポリシーが更新される場合があります。';
      case 'ko': return '앱 개발에 따라 본 개인정보 처리방침이 업데이트될 수 있습니다.';
      case 'ar': return 'قد يتم تحديث سياسة الخصوصية هذه مع تطوير التطبيق.';
      default: return 'This Privacy Policy may be updated as CareCompanion develops and its features change. Any updated version should be made available within the application.';
    }
  }

  String get privacySec12Title {
    switch (locale.languageCode) {
      case 'hi': return '12. संपर्क करें';
      case 'te': return '12. మమ్మల్ని సంప్రదించండి';
      case 'ta': return '12. எங்களைத் தொடர்பு கொள்ளவும்';
      case 'kn': return '12. ನಮ್ಮನ್ನು ಸಂಪರ್ಕಿಸಿ';
      case 'ml': return '12. ഞങ്ങളെ ബന്ധപ്പെടുക';
      case 'bn': return '১২. যোগাযোগ করুন';
      case 'mr': return '12. संपर्क साधा';
      case 'gu': return '12. અમારો સંપર્ક કરો';
      case 'pa': return '12. ਸੰਪਰਕ ਕਰੋ';
      case 'ur': return '12. رابطہ کریں';
      case 'es': return 'Contacto';
      case 'fr': return 'Contactez-nous';
      case 'de': return 'Kontakt';
      case 'pt': return 'Fale conosco';
      case 'it': return 'Contattaci';
      case 'zh': return '联系我们';
      case 'ja': return 'お問い合わせ';
      case 'ko': return '문의하기';
      case 'ar': return 'اتصل بنا';
      default: return 'Contact Us';
    }
  }

  String get privacySec12Content {
    switch (locale.languageCode) {
      case 'hi': return 'यदि आपके गोपनीयता के बारे में प्रश्न हैं, तो कृपया सेटिंग्स में उपलब्ध संपर्क करें अनुभाग का उपयोग करें।';
      case 'te': return 'గోప్యత గురించి ప్రశ్నలు ఉంటే సెట్టింగ్‌లలోని సంప్రదించండి విభాగాన్ని ఉపయోగించండి.';
      case 'ta': return 'தனியுரிமை பற்றிய கேள்விகளுக்கு எங்களைத் தொடர்பு கொள்ளவும் பகுதியைப் பயன்படுத்தவும்.';
      case 'kn': return 'ಗೌಪ್ಯತೆಯ ಬಗ್ಗೆ ಪ್ರಶ್ನೆಗಳಿದ್ದರೆ ನಮ್ಮನ್ನು ಸಂಪರ್ಕಿಸಿ ವಿಭಾಗವನ್ನು ಬಳಸಿ.';
      case 'ml': return 'സംശയങ്ങൾക്ക് ഞങ്ങളെ ബന്ധപ്പെടുക കാണുക.';
      case 'bn': return 'গোপনীয়তা সম্পর্কিত প্রশ্নের জন্য সেটিংসে যোগাযোগ করুন অংশটি ব্যবহার করুন।';
      case 'mr': return 'प्रश्नांसाठी संपर्क साधा विभाग वापरा.';
      case 'gu': return 'પ્રશ્નો માટે અમારો સંપર્ક કરો વિભાગનો ઉપયોગ કરો.';
      case 'pa': return 'ਸਵਾਲਾਂ ਲਈ ਸੰਪਰਕ ਕਰੋ ਵਿਭਾਗ ਵਰਤੋਂ।';
      case 'ur': return 'سوالات کی صورت میں سیٹنگز میں رابطہ کریں کا استعمال کریں۔';
      case 'es': return 'Si tienes preguntas sobre la privacidad, utiliza la sección Contacto en Ajustes.';
      case 'fr': return 'Si vous avez des questions sur la confidentialité, utilisez la section Contactez-nous dans les Paramètres.';
      case 'de': return 'Wenn Sie Fragen zum Datenschutz haben, nutzen Sie den Bereich Kontakt unter Einstellungen.';
      case 'pt': return 'Se você tiver dúvidas sobre privacidade, use a seção Fale Conosco em Configurações.';
      case 'it': return 'Per domande sulla privacy, utilizza la sezione Contattaci in Impostazioni.';
      case 'zh': return '如果您对隐私有任何疑问，请使用设置中的“联系我们”功能。';
      case 'ja': return 'プライバシーに関するご質問は、設定の「お問い合わせ」よりご連絡ください。';
      case 'ko': return '개인정보 보호에 대한 질문이 있으시면 설정의 문의하기 섹션을 이용하세요.';
      case 'ar': return 'إذا كانت لديك أسئلة حول الخصوصية، يرجى استخدام قسم اتصل بنا في الإعدادات.';
      default: return 'If you have questions or concerns about privacy or the information handled by CareCompanion, please use the Contact Us section available in Settings.';
    }
  }

  String get privacySecMattersTitle {
    switch (locale.languageCode) {
      case 'hi': return 'गोपनीयता मायने रखती है';
      case 'te': return 'గోప్యత ముఖ్యం';
      case 'ta': return 'தனியுரிமை முக்கியமானது';
      case 'kn': return 'ಗೌಪ್ಯತೆ ಮುಖ್ಯವಾಗಿದೆ';
      case 'ml': return 'സ്വകാര്യത പ്രധാനമാണ്';
      case 'bn': return 'গোপনীয়তা গুরুত্বপূর্ণ';
      case 'mr': return 'गोपनीयता महत्त्वाची आहे';
      case 'gu': return 'ગોપનીયતા મહત્વપૂર્ણ છે';
      case 'pa': return 'ਗੋਪਨੀਯਤਾ ਮਹੱਤਵਪੂਰਨ ਹੈ';
      case 'ur': return 'رازداری اہم ہے';
      case 'es': return 'La privacidad importa';
      case 'fr': return 'La confidentialité compte';
      case 'de': return 'Datenschutz ist wichtig';
      case 'pt': return 'A privacidade importa';
      case 'it': return 'La privacy è importante';
      case 'zh': return '隐私至关重要';
      case 'ja': return 'プライバシーを尊重します';
      case 'ko': return '개인정보 보호는 중요합니다';
      case 'ar': return 'الخصوصية تهمنا';
      default: return 'Privacy matters';
    }
  }

  String get privacySecMattersDesc {
    switch (locale.languageCode) {
      case 'hi': return 'कृपया केवल वही जानकारी प्रदान करें जिसे आप एप्लिकेशन में संग्रहीत करने में सहज हों।';
      case 'te': return 'యాప్‌లో నిల్వ చేయడానికి మీరు సౌకర్యవంతంగా భావించే సమాచారాన్ని మాత్రమే అందించండి.';
      case 'ta': return 'செயலியில் சேமிக்க வசதியாக இருக்கும் தகவலை மட்டும் வழங்கவும்.';
      case 'kn': return 'ಅಪ್ಲಿಕೇಶನ್‌ನಲ್ಲಿ ಸಂಗ್ರಹಿಸಲು ನಿಮಗೆ ಕಂಫರ್ಟ್ ಇರುವ ಮಾಹಿತಿಯನ್ನು ಮಾತ್ರ ನೀಡಿ.';
      case 'ml': return 'നിങ്ങൾക്ക് സൊകര്യപ്രദമായ വിവരങ്ങൾ മാത്രം നൽകുക.';
      case 'bn': return 'অনুগ্রহ করে শুধুমাত্র সেই তথ্য প্রদান করুন যা আপনি সংরক্ষণ করতে স্বাচ্ছন্দ্যবোধ করেন।';
      case 'mr': return 'कृपया फक्त तीच माहिती द्या जी तुम्ही जतन करण्यास तयार आहात.';
      case 'gu': return 'કૃપા કરીને ફક્ત તે જ માહિતી આપો જે સંગ્રહિત કરવામાં તમને અનુકૂળ હોય.';
      case 'pa': return 'ਕਿਰਪਾ ਕਰਕੇ ਸਿਰਫ਼ ਉਹ ਜਾਣਕਾਰੀ ਦਿਓ ਜੋ ਸਟੋਰ ਕਰਨ ਵਿੱਚ ਤੁਸੀਂ ਆਰਾਮਦਾਇਕ ਹੋ।';
      case 'ur': return 'براہ کرم صرف وہی معلومات فراہم کریں جسے آپ محفوظ کرنے میں آرام دہ محسوس کرتے ہیں۔';
      case 'es': return 'Proporciona solo la información que te sientas cómodo almacenando en la aplicación.';
      case 'fr': return 'Veuillez ne fournir que les informations que vous acceptez de stocker dans l\'application.';
      case 'de': return 'Geben Sie nur Informationen an, deren Speicherung für Sie angenehm ist.';
      case 'pt': return 'Por favor, forneça apenas as informações que você se sinta confortável em armazenar no aplicativo.';
      case 'it': return 'Fornisci solo le informazioni che desideri memorizzare nell\'applicazione.';
      case 'zh': return '请仅提供您能接受存储在应用中的个人信息。';
      case 'ja': return 'アプリに保存しても差し支えない情報のみをご入力ください。';
      case 'ko': return '앱에 저장하는 데 동의하는 정보만 제공해 주세요.';
      case 'ar': return 'يرجى تقديم المعلومات التي ترتاح لتخزينها في التطبيق فقط.';
      default: return 'Please only provide information that you are comfortable storing in the application.';
    }
  }

  String get lastUpdatedDate {
    switch (locale.languageCode) {
      case 'hi': return 'अंतिम अपडेट: सितंबर 2026';
      case 'te': return 'చివరిగా నవీకరించబడింది: సెప్టెంబర్ 2026';
      case 'ta': return 'கடைசியாக புதுப்பிக்கப்பட்டது: செப்டம்பர் 2026';
      case 'kn': return 'ಕೊನೆಯದಾಗಿ ನವೀಕರಿಸಲಾಗಿದೆ: ಸೆಪ್ಟೆಂಬರ್ 2026';
      case 'ml': return 'അവസാനം അപ്ഡേറ്റ് ചെയ്തത്: സെപ്റ്റംബർ 2026';
      case 'bn': return 'সর্বশেষ আপডেট: সেপ্টেম্বর ২০২৬';
      case 'mr': return 'अंतिम अद्यतन: सप्टेंबर 2026';
      case 'gu': return 'છેલ્લે અપડેટ કર્યું: સપ્ટેમ્બર 2026';
      case 'pa': return 'ਆਖਰੀ ਅੱਪਡੇਟ: ਸਤੰਬਰ 2026';
      case 'ur': return 'آخری اپ ڈیٹ: ستمبر 2026';
      case 'es': return 'Última actualización: septiembre de 2026';
      case 'fr': return 'Dernière mise à jour : septembre 2026';
      case 'de': return 'Zuletzt aktualisiert: September 2026';
      case 'pt': return 'Última atualização: setembro de 2026';
      case 'it': return 'Ultimo aggiornamento: settembre 2026';
      case 'zh': return '最近更新：2026 年 9 月';
      case 'ja': return '最終更新日：2026年9月';
      case 'ko': return '최종 업데이트: 2026년 9월';
      case 'ar': return 'آخر تحديث: سبتمبر 2026';
      default: return 'Last updated: September 2026';
    }
  }

  String get pleaseReadTermsDesc {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion का उपयोग करने से पहले कृपया इन शर्तों को पढ़ें।';
      case 'te': return 'CareCompanion ని ఉపయోగించే ముందు దయచేసి ఈ నిబంధనలను చదవండి.';
      case 'ta': return 'CareCompanion ஐப் பயன்படுத்துவதற்கு முன்பு இந்த விதிமுறைகளைப் படிக்கவும்.';
      case 'kn': return 'CareCompanion ಬಳಸುವ ಮೊದಲು ದಯವಿಟ್ಟು ಈ ನಿಯಮಗಳನ್ನು ಓದಿ.';
      case 'ml': return 'CareCompanion ഉപയോഗിക്കുന്നതിന് മുമ്പ് ഈ നിബന്ധനകൾ വായിക്കുക.';
      case 'bn': return 'CareCompanion ব্যবহার করার আগে অনুগ্রহ করে এই শর্তাবলী পড়ুন।';
      case 'mr': return 'CareCompanion वापरण्यापूर्वी कृपया या अटी वाचा.';
      case 'gu': return 'CareCompanion નો ઉપયોગ કરતા પહેલા કૃપા કરીને આ શરતો વાંચો.';
      case 'pa': return 'CareCompanion ਦੀ ਵਰਤੋਂ ਕਰਨ ਤੋਂ ਪਹਿਲਾਂ ਕਿਰਪਾ ਕਰਕੇ ਇਹ ਸ਼ਰਤਾਂ ਪੜ੍ਹੋ।';
      case 'ur': return 'CareCompanion کو استعمال کرنے سے پہلے براہ کرم یہ شرائط پڑھیں۔';
      case 'es': return 'Por favor lee estos términos antes de usar CareCompanion.';
      case 'fr': return 'Veuillez lire ces conditions avant d\'utiliser CareCompanion.';
      case 'de': return 'Bitte lesen Sie diese Bedingungen, bevor Sie CareCompanion nutzen.';
      case 'pt': return 'Leia estes termos antes de usar o CareCompanion.';
      case 'it': return 'Si prega di leggere questi termini prima di utilizzare CareCompanion.';
      case 'zh': return '在使用 CareCompanion 之前，请认真阅读以下服务条款。';
      case 'ja': return 'CareCompanion をご利用になる前に、これらの規約をお読みください。';
      case 'ko': return 'CareCompanion을 사용하기 전에 이 약관을 읽어보세요.';
      case 'ar': return 'يرجى قراءة هذه الشروط قبل استخدام CareCompanion.';
      default: return 'Please read these terms before using CareCompanion.';
    }
  }

  String get termsSec1Title {
    switch (locale.languageCode) {
      case 'hi': return '1. शर्तों की स्वीकृति';
      case 'te': return '1. నిబంధనల ఆమోదం';
      case 'ta': return '1. விதிமுறைகளை ஏற்றுக்கொள்வது';
      case 'kn': return '1. ನಿಯಮಗಳ ಸ್ವೀಕಾರ';
      case 'ml': return '1. നിബന്ധനകൾ അംഗീകരിക്കൽ';
      case 'bn': return '১. শর্তাবলীর স্বীকৃতি';
      case 'mr': return '1. अटींची हमी';
      case 'gu': return '1. શરતોનો સ્વીકાર';
      case 'pa': return '1. ਸ਼ਰਤਾਂ ਦੀ ਪ੍ਰਵਾਨਗੀ';
      case 'ur': return '1. شرائط کی قبولیت';
      case 'es': return 'Aceptación de los términos';
      case 'fr': return 'Acceptation des conditions';
      case 'de': return 'Annahme der Bedingungen';
      case 'pt': return 'Aceitação dos termos';
      case 'it': return 'Accettazione dei termini';
      case 'zh': return '条款的接受';
      case 'ja': return '規約への同意';
      case 'ko': return '약관의 동의';
      case 'ar': return 'قبول الشروط';
      default: return 'Acceptance of Terms';
    }
  }

  String get termsSec1Content {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion का उपयोग करके, आप इन सेवा शर्तों के अनुसार जिम्मेदारी से आवेदन का उपयोग करने के लिए सहमत होते हैं।';
      case 'te': return 'CareCompanion ని ఉపయోగించడం ద్వారా, మీరు ఈ సేవా నిబంధనలకు కట్టుబడి ఉండటానికి అంగీకరిస్తున్నారు.';
      case 'ta': return 'CareCompanion ஐப் பயன்படுத்துவதன் மூலம், இந்த சேவை விதிமுறைகளை ஏற்கிறீர்கள்.';
      case 'kn': return 'CareCompanion ಬಳಸುವ ಮೂಲಕ, ನೀವು ಈ ಸೇವಾ ನಿಯಮಗಳನ್ನು ಒಪ್ಪಿಕೊಳ್ಳುತ್ತೀರಿ.';
      case 'ml': return 'ആപ്പ് ഉപയോഗിക്കുന്നതിലൂടെ നിങ്ങൾ ഈ നിബന്ധനകൾ അംഗീകരിക്കുന്നു.';
      case 'bn': return 'CareCompanion ব্যবহার করে আপনি সেবার শর্তাবলী মেনে চলতে সম্মত হন।';
      case 'mr': return 'CareCompanion वापरून तुम्ही या सेवा अटींना सहमती देता.';
      case 'gu': return 'CareCompanion નો ઉપયોગ કરીને તમે સેવાની શરતો સ્વીકારો છો.';
      case 'pa': return 'CareCompanion ਦੀ ਵਰਤੋਂ ਕਰਕੇ ਤੁਸੀਂ ਸ਼ਰਤਾਂ ਨੂੰ ਮੰਨਦੇ ਹੋ।';
      case 'ur': return 'CareCompanion کے استعمال کے ذریعے آپ سروس کی شرائط سے اتفاق کرتے ہیں۔';
      case 'es': return 'Al usar CareCompanion, aceptas utilizar la aplicación de manera responsable de acuerdo con estos Términos de servicio.';
      case 'fr': return 'En utilisant CareCompanion, vous acceptez d\'utiliser l\'application conformément à ces conditions.';
      case 'de': return 'Durch die Nutzung von CareCompanion stimmen Sie den Nutzungsbedingungen zu.';
      case 'pt': return 'Ao usar o CareCompanion, você concorda em usar o aplicativo de acordo com estes Termos de serviço.';
      case 'it': return 'Utilizzando CareCompanion, accetti di utilizzare l\'applicazione in conformità con questi Termini di servizio.';
      case 'zh': return '使用 CareCompanion 即表示您同意有责任地使用本应用，并遵守本服务条款。如果您不同意，请勿使用本应用。';
      case 'ja': return 'CareCompanion を利用することで、本利用規約に同意したものとみなされます。';
      case 'ko': return 'CareCompanion을 사용함으로써 귀하는 본 서비스 약관에 동의하게 됩니다.';
      case 'ar': return 'باستخدام CareCompanion، فإنك توافق على استخدام التطبيق وفقًا لشروط الخدمة هذه.';
      default: return 'By using CareCompanion, you agree to use the application responsibly and in accordance with these Terms of Service. If you do not agree with these terms, please do not use the application.';
    }
  }

  String get termsSec2Title {
    switch (locale.languageCode) {
      case 'hi': return '2. CareCompanion का उद्देश्य';
      case 'te': return '2. CareCompanion యొక్క ఉద్దేశ్యం';
      case 'ta': return '2. CareCompanion இன் நோக்கம்';
      case 'kn': return '2. CareCompanion ನ ಉದ್ದೇಶ';
      case 'ml': return '2. ലക്ഷ്യം';
      case 'bn': return '২. CareCompanion-এর উদ্দেশ্য';
      case 'mr': return '2. CareCompanion चे उद्दिष्ट';
      case 'gu': return '2. CareCompanion નો હેતુ';
      case 'pa': return '2. CareCompanion ਦਾ ਮਨੋਰਥ';
      case 'ur': return '2. CareCompanion کا مقصد';
      case 'es': return 'Propósito de CareCompanion';
      case 'fr': return 'Objectif de CareCompanion';
      case 'de': return 'Zweck von CareCompanion';
      case 'pt': return 'Objetivo do CareCompanion';
      case 'it': return 'Scopo di CareCompanion';
      case 'zh': return 'CareCompanion 的宗旨';
      case 'ja': return 'CareCompanion の目的';
      case 'ko': return 'CareCompanion의 목적';
      case 'ar': return 'الغرض من CareCompanion';
      default: return 'Purpose of CareCompanion';
    }
  }

  String get termsSec2Content {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion को शैक्षिक जानकारी, भलाई सहायता और सहायता सेवाओं तक पहुंच प्रदान करने के लिए डिज़ाइन किया गया है।';
      case 'te': return 'CareCompanion శైక్షణిక సమాచారం మరియు ఆరోగ్య వనరులను అందించడానికి రూపొందించబడింది.';
      case 'ta': return 'CareCompanion கல்வித் தகவல் மற்றும் சுகாதார வளங்களை வழங்க வடிவமைக்கப்பட்டுள்ளது.';
      case 'kn': return 'CareCompanion ಶೈಕ್ಷಣಿಕ ಮಾಹಿತಿ ಮತ್ತು ಸಂಪನ್ಮೂಲಗಳನ್ನು ಒದಗಿಸಲು ವಿನ್ಯಾಸಗೊಳಿಸಲಾಗಿದೆ.';
      case 'ml': return 'വിദ്യാഭ്യാസപരമായ വിവരങ്ങളും സേവനങ്ങളും നൽകാൻ ആപ്പ് രൂപകൽപ്പന ചെയ്തിരിക്കുന്നു.';
      case 'bn': return 'CareCompanion শিক্ষামূলক তথ্য এবং স্বাস্থ্য পরিষেবা প্রদানের জন্য তৈরি।';
      case 'mr': return 'CareCompanion शैक्षणिक माहिती देण्यासाठी डिझाइन केले आहे.';
      case 'gu': return 'CareCompanion શૈક્ષણિક માહિતી આપવા માટે બનાવવામાં આવ્યું છે.';
      case 'pa': return 'CareCompanion ਵਿਦਿਅਕ ਜਾਣਕਾਰੀ ਦੇਣ ਲਈ ਬਣਾਇਆ ਗਿਆ ਹੈ।';
      case 'ur': return 'CareCompanion تعلیمی معلومات اور وسائل فراہم کرنے کے لیے بنایا گیا ہے۔';
      case 'es': return 'CareCompanion está diseñado para proporcionar información educativa y acceso a servicios de apoyo.';
      case 'fr': return 'CareCompanion est conçu pour fournir des informations éducatives et un accès à des services d\'assistance.';
      case 'de': return 'CareCompanion bietet Bildungsinformationen und Zugang zu Unterstützungsdiensten.';
      case 'pt': return 'O CareCompanion foi desenvolvido para fornecer informações educacionais e acesso a serviços de suporte.';
      case 'it': return 'CareCompanion è progettato per fornire informazioni educative e accesso a servizi di supporto.';
      case 'zh': return 'CareCompanion 旨在提供健康教育信息、心理关怀与支持资源。该应用不能替代专业的医疗护理。';
      case 'ja': return 'CareCompanion は教育情報やウェルビーイング支援を提供するために設計されています。';
      case 'ko': return 'CareCompanion은 교육 정보, 웰빙 지원 및 지원 서비스에 대한 접근성을 제공하도록 설계되었습니다.';
      case 'ar': return 'تم تصميم CareCompanion لتوفير معلومات تعليمية وموارد دعم صحي.';
      default: return 'CareCompanion is designed to provide educational information, wellbeing support, health awareness resources, and access to support services. The application is not a replacement for professional medical care.';
    }
  }

  String get termsSec3Title {
    switch (locale.languageCode) {
      case 'hi': return '3. कोई चिकित्सीय निदान नहीं';
      case 'te': return '3. వైద్య నిర్ధారణ లేదు';
      case 'ta': return '3. மருத்துவக் கண்டறிதல் இல்லை';
      case 'kn': return '3. ವೈದ್ಯಕೀಯ ರೋಗನಿರ್ಣಯವಿಲ್ಲ';
      case 'ml': return '3. മെഡിക്കൽ രോഗനിർണ്ണയമില്ല';
      case 'bn': return '৩. কোনো চিকিৎসা নির্ণয় করা হয় না';
      case 'mr': return '3. वैद्यकीय निदान नाही';
      case 'gu': return '3. તબીબી નિદાન નથી';
      case 'pa': return '3. ਕੋਈ ਡਾਕਟਰੀ ਨਿਦਾਨ ਨਹੀਂ';
      case 'ur': return '3. کوئی طبی تشخیص نہیں';
      case 'es': return 'Sin diagnóstico médico';
      case 'fr': return 'Pas de diagnostic médical';
      case 'de': return 'Keine medizinische Diagnose';
      case 'pt': return 'Nenhum diagnóstico médico';
      case 'it': return 'Nessuna diagnosi medica';
      case 'zh': return '非医疗诊断';
      case 'ja': return '医学的診断の非提供';
      case 'ko': return '의료 진단 미제공';
      case 'ar': return 'لا يوجد تشخيص طبي';
      default: return 'No Medical Diagnosis';
    }
  }

  String get termsSec3Content {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion चिकित्सीय स्थितियों का निदान नहीं करता है और न ही चिकित्सीय उपचार प्रदान करता है।';
      case 'te': return 'CareCompanion రొగ్గాలను నిర్ధారించదు లేదా వైద్య చికిత్స అందించదు.';
      case 'ta': return 'CareCompanion மருத்துவ நிலையைக் கண்டறியாது.';
      case 'kn': return 'CareCompanion ರೋಗನಿರ್ಣಯ ಮಾಡುವುದಿಲ್ಲ.';
      case 'ml': return 'ആപ്പ് വൈദ്യശാസ്ത്രപരമായ രോഗനിർണ്ണയം നൽകുന്നില്ല.';
      case 'bn': return 'CareCompanion কোনো চিকিৎসা নির্ণয় বা চিকিৎসা প্রদান করে না।';
      case 'mr': return 'CareCompanion वैद्यकीय निदान करत नाही.';
      case 'gu': return 'CareCompanion નિદાન કરતું નથી.';
      case 'pa': return 'CareCompanion ਨਿਦਾਨ ਨਹੀਂ ਕਰਦਾ।';
      case 'ur': return 'CareCompanion طبی تشخیص یا علاج نہیں کرتا۔';
      case 'es': return 'CareCompanion no diagnostica afecciones médicas ni proporciona tratamiento médico.';
      case 'fr': return 'CareCompanion ne diagnostique pas les maladies et ne fournit pas de traitement médical.';
      case 'de': return 'CareCompanion diagnostiziert keine Krankheiten und bietet keine medizinische Behandlung an.';
      case 'pt': return 'O CareCompanion não diagnostica condições médicas nem fornece tratamento médico.';
      case 'it': return 'CareCompanion non diagnostica condizioni mediche e non fornisce trattamenti medici.';
      case 'zh': return 'CareCompanion 不会对其任何评估结果提供诊疗或医疗服务。自检问卷、心理关怀及科普文章均仅供教育参考。';
      case 'ja': return 'CareCompanion は病気の診断や医療行為を行いません。';
      case 'ko': return 'CareCompanion은 질병을 진단하거나 치료를 제공하지 않습니다.';
      case 'ar': return 'لا يشخص CareCompanion الحالات الطبية ولا يقدم العلاج الطبي.';
      default: return 'CareCompanion does not diagnose medical conditions and does not provide medical treatment. Information provided through breast health assessments, wellbeing features, articles, and other resources is intended for educational and supportive purposes.';
    }
  }

  String get termsSec4Title {
    switch (locale.languageCode) {
      case 'hi': return '4. आपातकालीन स्थितियां';
      case 'te': return '4. అత్యవసర పరిస్థితులు';
      case 'ta': return '4. அவசர நிலைகள்';
      case 'kn': return '4. ತುರ್ತು ಪರಿಸ್ಥಿತಿಗಳು';
      case 'ml': return '4. അടിയന്തിര സാഹചര്യങ്ങൾ';
      case 'bn': return '৪. জরুরি পরিস্থিতি';
      case 'mr': return '4. आपत्कालीन परिस्थिती';
      case 'gu': return '4. કટોકટીની પરિસ્થિતિઓ';
      case 'pa': return '4. ਐਮਰਜੈਂਸੀ ਹਾਲਾਤ';
      case 'ur': return '4. ہنگامی صورتحال';
      case 'es': return 'Situaciones de emergencia';
      case 'fr': return 'Situations d\'urgence';
      case 'de': return 'Notfallsituationen';
      case 'pt': return 'Situações de emergência';
      case 'it': return 'Situazioni di emergenza';
      case 'zh': return '紧急情况';
      case 'ja': return '緊急事態';
      case 'ko': return '응급 상황';
      case 'ar': return 'حالات الطوارئ';
      default: return 'Emergency Situations';
    }
  }

  String get termsSec4Content {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion आपातकालीन चिकित्सा सेवा नहीं है। आपात स्थिति में स्थानीय आपातकालीन सेवाओं से संपर्क करें।';
      case 'te': return 'CareCompanion అత్యవసర వైద్య సేవ కాదు. అత్యవసరంలో అత్యవసర సేవలను సంప్రదించండి.';
      case 'ta': return 'CareCompanion அவசர சேவை அல்ல.';
      case 'kn': return 'CareCompanion ತುರ್ತು ಸೇವೆಯಲ್ಲ.';
      case 'ml': return 'ആപ്പ് എമർജൻസി സർവീസല്ല.';
      case 'bn': return 'CareCompanion জরুরি চিকিৎসা সেবা নয়।';
      case 'mr': return 'CareCompanion आपत्कालीन सेवा नाही.';
      case 'gu': return 'CareCompanion ઇમરજન્સી સેવા નથી.';
      case 'pa': return 'CareCompanion ਐਮਰਜੈਂਸੀ ਸੇਵਾ ਨਹੀਂ ਹੈ।';
      case 'ur': return 'CareCompanion ہنگامی طبی سروس نہیں ہے۔';
      case 'es': return 'CareCompanion no es un servicio médico de emergencia. En caso de emergencia, llama al servicio local.';
      case 'fr': return 'CareCompanion n\'est pas un service d\'urgence médicale.';
      case 'de': return 'CareCompanion ist kein medizinischer Notdienst.';
      case 'pt': return 'O CareCompanion não é um serviço médico de emergência.';
      case 'it': return 'CareCompanion non è un servizio medico di emergenza.';
      case 'zh': return 'CareCompanion 不是急救医疗机构。遇到突发紧急状况，请拨打当地急救电话或前往就近医院。';
      case 'ja': return 'CareCompanion は緊急医療サービスではありません。緊急時は救急車または医師を呼んでください。';
      case 'ko': return 'CareCompanion은 응급 의료 서비스가 아닙니다. 응급 상황 시 즉시 응급 서비스에 연락하세요.';
      case 'ar': return 'CareCompanion ليس خدمة طوارئ طبية. اتصل بالطوارئ في الحالات العاجلة.';
      default: return 'CareCompanion is not an emergency medical service. If you are experiencing a medical emergency, contact your local emergency service or seek immediate assistance from a qualified healthcare professional.';
    }
  }

  String get termsSec5Title {
    switch (locale.languageCode) {
      case 'hi': return '5. स्वास्थ्य संबंधी जानकारी का उपयोग';
      case 'te': return '5. ఆరోగ్య సమాచార వినియోగం';
      case 'ta': return '5. சுகாதாரத் தகவலைப் பயன்படுத்துதல்';
      case 'kn': return '5. ಆರೋಗ್ಯ ಮಾಹಿತಿಯ ಬಳಕೆ';
      case 'ml': return '5. വിവരങ്ങളുടെ ഉപയോഗം';
      case 'bn': return '৫. স্বাস্থ্য তথ্যের ব্যবহার';
      case 'mr': return '5. आरोग्य माहितीचा वापर';
      case 'gu': return '5. આરોગ્ય માહિતીનો ઉપયોગ';
      case 'pa': return '5. ਸਿਹਤ ਜਾਣਕਾਰੀ ਦੀ ਵਰਤੋਂ';
      case 'ur': return '5. صحت کی معلومات کا استعمال';
      case 'es': return 'Uso de la información de salud';
      case 'fr': return 'Utilisation des informations de santé';
      case 'de': return 'Nutzung von Gesundheitsdaten';
      case 'pt': return 'Uso de informações de saúde';
      case 'it': return 'Uso delle informazioni sulla salute';
      case 'zh': return '健康信息的使用';
      case 'ja': return '健康情報の利用';
      case 'ko': return '건강 정보 사용';
      case 'ar': return 'استخدام المعلومات الصحية';
      default: return 'Use of Health Information';
    }
  }

  String get termsSec5Content {
    switch (locale.languageCode) {
      case 'hi': return 'कुछ सुविधाएं आपको अपने स्वास्थ्य के बारे में जानकारी प्रदान करने की अनुमति देती हैं। आप क्या दर्ज करना चाहते हैं यह तय करने के लिए आप जिम्मेदार हैं।';
      case 'te': return 'యాప్‌లోకి ఏ సమాచారాన్ని నమోదు చేయాలో ఎంచుకోవడానికి మీరే బాధ్యులు.';
      case 'ta': return 'என்ன தகவலை உள்ளிடுவது என்பதை தீர்மானிக்க நீங்கள் பொறுப்பாவீர்கள்.';
      case 'kn': return 'ಯಾವ ಮಾಹಿತಿಯನ್ನು ನಮೂದಿಸಬೇಕು ಎಂದು ನಿರ್ಧರಿಸಲು ನೀವೇ ಜವಾಬ್ದಾರರು.';
      case 'ml': return 'വിവരങ്ങൾ നൽകാൻ നിങ്ങൾ ഉത്തരവാദിയാണ്.';
      case 'bn': return 'অ্যাপে কী তথ্য প্রবেশ করাবেন তা নির্ধারণ করার দায়িত্ব আপনার।';
      case 'mr': return 'काय माहिती प्रविष्ट करायची हे ठरवण्यास तुम्ही जबाबदार आहात.';
      case 'gu': return 'તમે કઈ માહિતી દાખલ કરવી તે નક્કી કરવા માટે જવાબદાર છો.';
      case 'pa': return 'ਜਾਣਕਾਰੀ ਦਰਜ ਕਰਨ ਲਈ ਤੁਸੀਂ ਜ਼ਿੰਮੇਵਾਰ ਹੋ।';
      case 'ur': return 'آپ یہ فیصلہ کرنے کے ذمہ دار ہیں کہ کون سی معلومات درج کرنی ہے۔';
      case 'es': return 'Algunas funciones te permiten proporcionar información sobre tu salud. Eres responsable de decidir qué información ingresar.';
      case 'fr': return 'Vous êtes responsable des informations de santé que vous choisissez de saisir dans l\'application.';
      case 'de': return 'Sie sind dafür verantwortlich, welche Informationen Sie in die Anwendung eingeben.';
      case 'pt': return 'Você é responsável por decidir quais informações de saúde insere no aplicativo.';
      case 'it': return 'Sei responsabile delle informazioni sulla salute che decidi di inserire nell\'applicazione.';
      case 'zh': return '部分功能允许您录入个人健康、症状及心态信息。您需自行决定录入哪些内容并对其负责。';
      case 'ja': return 'アプリに入力する健康情報の決定責任はユーザーにあります。';
      case 'ko': return '귀하는 애플리케이션에 입력할 정보를 결정할 책임이 있습니다.';
      case 'ar': return 'أنت مسؤول عن تحديد المعلومات التي تختار إدخالها في التطبيق.';
      default: return 'Some features allow you to provide information about your health, symptoms, wellbeing, and personal circumstances. You are responsible for deciding what information you choose to enter into the application.';
    }
  }

  String get termsSec6Title {
    switch (locale.languageCode) {
      case 'hi': return '6. खाता जानकारी';
      case 'te': return '6. ఖాతా సమాచారం';
      case 'ta': return '6. கணக்கு தகவல்';
      case 'kn': return '6. ಖಾತೆ ಮಾಹಿತಿ';
      case 'ml': return '6. അക്കൗണ്ട് വിവരങ്ങൾ';
      case 'bn': return '৬. অ্যাকাউন্ট তথ্য';
      case 'mr': return '6. खाते माहिती';
      case 'gu': return '6. ખાતાની માહિતી';
      case 'pa': return '6. ਖਾਤਾ ਜਾਣਕਾਰੀ';
      case 'ur': return '6. اکاؤنٹ کی معلومات';
      case 'es': return 'Información de la cuenta';
      case 'fr': return 'Informations du compte';
      case 'de': return 'Konto-Informationen';
      case 'pt': return 'Informações da conta';
      case 'it': return 'Informazioni sull\'account';
      case 'zh': return '账户信息';
      case 'ja': return 'アカウント情報';
      case 'ko': return '계정 정보';
      case 'ar': return 'معلومات الحساب';
      default: return 'Account Information';
    }
  }

  String get termsSec6Content {
    switch (locale.languageCode) {
      case 'hi': return 'आप सटीक जानकारी प्रदान करने और अपने खाते की पहुंच को सुरक्षित रखने के लिए जिम्मेदार हैं।';
      case 'te': return 'ఖాతాను రక్షించుకోవడానికి మరియు సరైన వివరాలను అందించడానికి మీరే బాధ్యులు.';
      case 'ta': return 'துல்லியமான தகவலை வழங்க நீங்கள் பொறுப்பாவீர்கள்.';
      case 'kn': return 'ನಿಖರವಾದ ಮಾಹಿತಿಯನ್ನು ಒದಗಿಸಲು ನೀವು ಜವಾಬ್ದಾರರಾಗಿದ್ದೀರಿ.';
      case 'ml': return 'കൃത്യമായ വിവരങ്ങൾ നൽകാൻ നിങ്ങൾ ബാധ്യസ്ഥനാണ്.';
      case 'bn': return 'সঠিক তথ্য প্রদান ও অ্যাকাউন্ট সুরক্ষিত রাখার দায়িত্ব আপনার।';
      case 'mr': return 'माहिती अचूक ठेवण्यास तुम्ही जबाबदार आहात.';
      case 'gu': return 'માહિતી સચોટ રાખવા માટે તમે જવાબદાર છો.';
      case 'pa': return 'ਸਹੀ ਜਾਣਕਾਰੀ ਦੇਣ ਲਈ ਤੁਸੀਂ ਜ਼ਿੰਮੇਵਾਰ ਹੋ।';
      case 'ur': return 'آپ اپنے اکاؤنٹ کی معلومات کی درستگی کے ذمہ دار ہیں۔';
      case 'es': return 'Eres responsable de proporcionar información precisa y mantener segura la cuenta.';
      case 'fr': return 'Vous êtes responsable de la précision des informations fournies et de la sécurité de votre compte.';
      case 'de': return 'Sie sind dafür verantwortlich, genaue Angaben zu machen und Ihr Konto zu sichern.';
      case 'pt': return 'Você é responsável por fornecer informações precisas e manter sua conta segura.';
      case 'it': return 'Sei responsabile di fornire informazioni accurate e di mantenere sicuro il tuo account.';
      case 'zh': return '您有责任在设置个人资料时提供准确真实的信息，并妥善保管您的登录与访问凭证。';
      case 'ja': return '正確な情報を提供し、 account の安全を確保する責任があります。';
      case 'ko': return '귀하는 정확한 정보를 제공하고 계정 접근을 안전하게 유지할 책임이 있습니다.';
      case 'ar': return 'أنت مسؤول عن تقديم معلومات دقيقة والحفاظ على أمان حسابك.';
      default: return 'You are responsible for providing accurate information when setting up your profile and for keeping your account access secure. You should notify the appropriate support channel if you believe your account has been accessed without authorization.';
    }
  }

  String get termsSec7Title {
    switch (locale.languageCode) {
      case 'hi': return '7. स्वीकार्य उपयोग';
      case 'te': return '7. ఆమోదయోగ్యమైన వినియోగం';
      case 'ta': return '7. ஏற்றுக்கொள்ளத்தக்க பயன்பாடு';
      case 'kn': return '7. ಸ್ವೀಕಾರಾರ್ಹ ಬಳಕೆ';
      case 'ml': return '7. അനുവദനീയമായ ഉപയോഗം';
      case 'bn': return '৭. গ্রহণযোগ্য ব্যবহার';
      case 'mr': return '7. स्वीकार्य वापर';
      case 'gu': return '7. સ્વીકાર્ય ઉપયોગ';
      case 'pa': return '7. ਪ੍ਰਵਾਨਯੋਗ ਵਰਤੋਂ';
      case 'ur': return '7. قابل قبول استعمال';
      case 'es': return 'Uso aceptable';
      case 'fr': return 'Utilisation acceptable';
      case 'de': return 'Zulässige Nutzung';
      case 'pt': return 'Uso aceitável';
      case 'it': return 'Uso accettabile';
      case 'zh': return '合规使用';
      case 'ja': return '許容される利用';
      case 'ko': return '허용되는 사용';
      case 'ar': return 'الاستخدام المقبول';
      default: return 'Acceptable Use';
    }
  }

  String get termsSec7Content {
    switch (locale.languageCode) {
      case 'hi': return 'आप आवेदन का दुरुपयोग न करने, इसके संचालन में हस्तक्षेप न करने या गैरकानूनी उद्देश्यों के लिए इसका उपयोग न करने के लिए सहमत हैं।';
      case 'te': return 'యాప్‌ను దుర్వినియోగం చేయకూడదని మీరు అంగీకరిస్తున్నారు.';
      case 'ta': return 'செயலியை தவறாக பயன்படுத்தக்கூடாது என ஒப்புக்கொள்கிறீர்கள்.';
      case 'kn': return 'ಅಪ್ಲಿಕೇಶನ್ ಅನ್ನು ದುರ್ಬಳಕೆ ಮಾಡಬಾರದು ಎಂದು ಒಪ್ಪಿಕೊಳ್ಳುತ್ತೀರಿ.';
      case 'ml': return 'ആപ്പ് ദുരുപയോഗം ചെയ്യരുത്.';
      case 'bn': return 'আপনি অ্যাপটির অপব্যবহার না করতে সম্মত হন।';
      case 'mr': return 'तुम्ही अॅपचा गैरवापर न करण्यास सहमत आहात.';
      case 'gu': return 'તમે એપનો ગેરઉપયોગ ન કરવા સંમત થાઓ છો.';
      case 'pa': return 'ਤੁਸੀਂ ਐਪ ਦੀ ਦੁਰਵਰਤੋਂ ਨਾ ਕਰਨ ਲਈ ਸਹਿਮਤ ਹੋ।';
      case 'ur': return 'آپ ایپ کا غلط استعمال نہ کرنے پر متفق ہیں۔';
      case 'es': return 'Aceptas no hacer un uso indebido de la aplicación ni interferir con su funcionamiento.';
      case 'fr': return 'Vous acceptez de ne pas utiliser l\'application de manière abusive ou illégale.';
      case 'de': return 'Sie stimmen zu, die Anwendung nicht zu missbrauchen oder illegal zu nutzen.';
      case 'pt': return 'Você concorda em não usar indevidamente o aplicativo nem interferir em seu funcionamento.';
      case 'it': return 'Accetti di non abusare dell\'applicazione e di non interferire con il suo funzionamento.';
      case 'zh': return '您同意不滥用本应用，不干扰其正常运行，不尝试未经授权的访问，亦不将其用于任何非法目的。';
      case 'ja': return '不正使用や不法目的でアプリを利用しないことに同意します。';
      case 'ko': return '귀하는 애플리케이션을 남용하거나 운영을 방해하지 않는 데 동의합니다.';
      case 'ar': return 'توفاق على عدم إساءة استخدام التطبيق أو التدخل في تشغيله.';
      default: return 'You agree not to misuse the application, interfere with its operation, attempt unauthorized access, or use the application for unlawful purposes.';
    }
  }

  String get termsSec8Title {
    switch (locale.languageCode) {
      case 'hi': return '8. तृतीय पक्ष सेवाएं';
      case 'te': return '8. మూడవ పక్ష సేవలు';
      case 'ta': return '8. மூன்றாம் தரப்பு சேவைகள்';
      case 'kn': return '8. మూರನೇ ವ್ಯಕ್ತಿಯ ಸೇವೆಗಳು';
      case 'ml': return '8. മൂന്നാം കക്ഷി സേവനങ്ങൾ';
      case 'bn': return '৮. তৃতীয় পক্ষের পরিষেবা';
      case 'mr': return '8. तृतीय पक्ष सेवा';
      case 'gu': return '8. તૃતીય પક્ષ સેવાઓ';
      case 'pa': return '8. ਤੀਜੀ ਧਿਰ ਦੀਆਂ ਸੇਵਾਵਾਂ';
      case 'ur': return '8. تھرڈ پارٹی سروسز';
      case 'es': return 'Servicios de terceros';
      case 'fr': return 'Services tiers';
      case 'de': return 'Dienste von Drittanbietern';
      case 'pt': return 'Serviços de terceiros';
      case 'it': return 'Servizi di terze parti';
      case 'zh': return '第三方服务';
      case 'ja': return 'サードパーティサービス';
      case 'ko': return '제3자 서비스';
      case 'ar': return 'خدمات الطرف الثالث';
      default: return 'Third-Party Services';
    }
  }

  String get termsSec8Content {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion कुछ सुविधाओं के लिए तृतीय-पक्ष सेवाओं (जैसे बैकएंड स्टोरेज, मैप्स) पर भरोसा कर सकता है।';
      case 'te': return 'CareCompanion మూడవ పక్ష సేవలపై ఆధారపడవచ్చు.';
      case 'ta': return 'மூன்றாம் தரப்பு சேவைகள் பயன்படுத்தப்படலாம்.';
      case 'kn': return 'ಮೂರನೇ ವ್ಯಕ್ತಿಯ ಸೇವೆಗಳನ್ನು ಬಳಸಬಹುದು.';
      case 'ml': return 'മൂന്നാം കക്ഷി സേവനങ്ങൾ ഉൾപ്പെടുത്തിയിട്ടുണ്ട്.';
      case 'bn': return 'CareCompanion ব্যাকএন্ড ইত্যাদি পরিষেবার জন্য তৃতীয় পক্ষের ওপর নির্ভর করতে পারে।';
      case 'mr': return 'तृतीय पक्ष सेवा वापरल्या जाऊ शकतात.';
      case 'gu': return 'તૃતીય પક્ષ સેવાઓનો ઉપયોગ થઈ શકે છે.';
      case 'pa': return 'ਤੀਜੀ ਧਿਰ ਦੀਆਂ ਸੇਵਾਵਾਂ ਵਰਤੀਆਂ ਜਾ ਸਕਦੀਆਂ ਹਨ।';
      case 'ur': return 'تھرڈ پارٹی سروسز پر انحصار کیا جا سکتا ہے۔';
      case 'es': return 'CareCompanion puede depender de servicios de terceros para almacenamiento, mapas o comunicaciones.';
      case 'fr': return 'CareCompanion peut s\'appuyer sur des services tiers pour certaines fonctionnalités.';
      case 'de': return 'CareCompanion kann für bestimmte Funktionen auf Drittanbieterdienste zugreifen.';
      case 'pt': return 'O CareCompanion pode contar com serviços de terceiros para fornecer certas funcionalidades.';
      case 'it': return 'CareCompanion può affidarsi a servizi di terze parti per determinate funzionalità.';
      case 'zh': return 'CareCompanion 可能会依赖第三方服务（如后端云存储、地图或通信组件）。使用这些服务时同时受其各自条款的约束。';
      case 'ja': return '一部の機能でサードパーティ製 infrastructure を使用する場合があります。';
      case 'ko': return 'CareCompanion은 특정 기능을 제공하기 위해 제3자 서비스에 의존할 수 있습니다.';
      case 'ar': return 'قد يعتمد CareCompanion على خدمات أطراف ثالثة لتوفير وظائف معينة.';
      default: return 'CareCompanion may rely on third-party services to provide certain functionality, such as backend storage, maps, websites, or communication services. Use of those services may also be subject to their respective terms and policies.';
    }
  }

  String get termsSec9Title {
    switch (locale.languageCode) {
      case 'hi': return '9. बाहरी संसाधन';
      case 'te': return '9. బాహ్య వనరులు';
      case 'ta': return '9. பாஹ்ய வளங்கள்';
      case 'kn': return '9. ಬಾಹ್ಯ ಸಂಪನ್ಮೂಲಗಳು';
      case 'ml': return '9. ബാഹ്യ വിഭവങ്ങൾ';
      case 'bn': return '৯. বাহ্যিক সম্পদ';
      case 'mr': return '9. बाह्य संसाधने';
      case 'gu': return '9. બાહ્ય સંસાધનો';
      case 'pa': return '9. ਬਾਹਰੀ ਸਰੋਤ';
      case 'ur': return '9. بیرونی وسائل';
      case 'es': return 'Recursos externos';
      case 'fr': return 'Ressources externes';
      case 'de': return 'Externe Ressourcen';
      case 'pt': return 'Recursos externos';
      case 'it': return 'Risorse esterne';
      case 'zh': return '外部资源与链接';
      case 'ja': return '外部リソース';
      case 'ko': return '외부 리소스';
      case 'ar': return 'الموارد الخارجية';
      default: return 'External Resources';
    }
  }

  String get termsSec9Content {
    switch (locale.languageCode) {
      case 'hi': return 'अस्पतालों और हॉटलाइनों के लिंक केवल सुविधा के लिए दिए गए हैं। उपयोगकर्ताओं को आवश्यकता पड़ने पर विवरण सत्यापित करना चाहिए।';
      case 'te': return 'హాట్‌లైన్‌లు మరియు ఆసుపత్రుల వివరాలు సౌలభ్యం కోసం మాత్రమే ఇవ్వబడ్డాయి.';
      case 'ta': return 'வெளிப்புற தகவல்கள் வசதிக்காக மட்டுமே வழங்கப்படுகின்றன.';
      case 'kn': return 'ಬಾಹ್ಯ ಸಂಪನ್ಮೂಲಗಳು ಅನುಕೂಲಕ್ಕಾಗಿ ಮಾತ್ರ ಒದಗಿಸಲಾಗಿದೆ.';
      case 'ml': return 'വിവരങ്ങൾ നിങ്ങളുടെ സൗകര്യത്തിനാണ് നൽകിയിരിക്കുന്നത്.';
      case 'bn': return 'জরুরি সেবা এবং হাসপাতালের লিঙ্কগুলি সুবিধার জন্য প্রদান করা হয়েছে।';
      case 'mr': return 'बाह्य दुवे सोयीसाठी दिले आहेत.';
      case 'gu': return 'બાહ્ય સંસાધનો સુવિધા માટે આપવામાં આવે છે.';
      case 'pa': return 'ਬਾਹਰੀ ਲਿੰਕ ਸਿਰਫ਼ ਸੁਵਿਧਾ ਲਈ ਹਨ।';
      case 'ur': return 'بیرونی لنکس صرف سہولت کے لیے فراہم کیے گئے ہیں۔';
      case 'es': return 'Los enlaces e información sobre proveedores de salud o líneas de ayuda se ofrecen por conveniencia.';
      case 'fr': return 'Les liens vers des services externes ou des numéros d\'urgence sont fournis à titre pratique.';
      case 'de': return 'Links zu medizinischen Anbietern oder Hotlines dienen lediglich der Information.';
      case 'pt': return 'Links para prestadores de serviços de saúde e linhas diretas são fornecidos para conveniência.';
      case 'it': return 'I link a fornitori di assistenza sanitaria e linee dirette sono forniti per comodità.';
      case 'zh': return '应用中提供的医疗机构、热线、医院等外部组织的信息仅为方便用户查找。外部机构信息可能随时变更，请自行核实。';
      case 'ja': return '医療機関やホットラインに関する情報は便宜上提供されているものです。';
      case 'ko': return '외부 기관에 대한 링크 및 정보는 편의를 위해 제공됩니다.';
      case 'ar': return 'يتم توفير الروابط والمعلومات حول مقدمي الرعاية الصحية للراحة فقط.';
      default: return 'Links and information about healthcare providers, hotlines, hospitals, blood donation services, and other organizations are provided for convenience. Availability and information provided by external organizations may change, and users should verify details when necessary.';
    }
  }

  String get termsSec10Title {
    switch (locale.languageCode) {
      case 'hi': return '10. जिम्मेदारी की सीमा';
      case 'te': return '10. బాధ్యత పరిమితి';
      case 'ta': return '10. பொறுப்பு வரம்பு';
      case 'kn': return '10. ಜವಾಬ್ದಾರಿಯ ಮಿತಿ';
      case 'ml': return '10. ഉത്തരവാദിത്ത പരിധി';
      case 'bn': return '১০. দায়বদ্ধতার সীমাবদ্ধতা';
      case 'mr': return '10. जबाबदारीची मर्यादा';
      case 'gu': return '10. જવાબદારીની મર્યાદા';
      case 'pa': return '10. ਜ਼ਿੰਮੇਵਾਰੀ ਦੀ ਸੀਮਾ';
      case 'ur': return '10. ذمہ داری کی حد';
      case 'es': return 'Limitación de responsabilidad';
      case 'fr': return 'Limitation de responsabilité';
      case 'de': return 'Haftungsbeschränkung';
      case 'pt': return 'Limitação de responsabilidade';
      case 'it': return 'Limitazione di responsabilità';
      case 'zh': return '责任限制';
      case 'ja': return '責任の制限';
      case 'ko': return '책임의 한계';
      case 'ar': return 'حدود المسؤولية';
      default: return 'Limitation of Responsibility';
    }
  }

  String get termsSec10Content {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion एक सहायक मंच के रूप में प्रदान किया जाता है। हम गारंटी नहीं देते कि सभी जानकारी हमेशा पूर्ण या वर्तमान होगी।';
      case 'te': return 'సమాచారం ఎల్లప్పుడూ సంపూర్ణంగా ఉంటుందని మేము హామీ ఇవ్వము.';
      case 'ta': return 'அனைத்து தகவல்களும் எப்போதும் முழுமையாக இருக்கும் என்பதற்கு நாங்கள் உத்தரவாதம் அளிக்கவில்லை.';
      case 'kn': return 'ಎಲ್ಲಾ ಮಾಹಿತಿಯು ಯಾವಾಗಲೂ ಸಂಪೂರ್ಣವಾಗಿರುತ್ತದೆ ಎಂದು ನಾವು ಖಾತರಿಪಡಿಸುವುದಿಲ್ಲ.';
      case 'ml': return 'വിവരങ്ങൾ കൃത്യമായിരിക്കണമെന്ന് നിർബന്ധമില്ല.';
      case 'bn': return 'সমস্ত তথ্য সর্বদা সঠিক বা সম্পূর্ণ থাকবে বলে আমরা নিশ্চিত করি না।';
      case 'mr': return 'माहिती नेहमी संपूर्ण असेल याची आम्ही हमी देत नाही.';
      case 'gu': return 'તમામ માહિતી હંમેશા સંપૂર્ણ હશે તેની અમે ખાતરી આપતા નથી.';
      case 'pa': return 'ਸਾਰੀ ਜਾਣਕਾਰੀ ਹਮੇਸ਼ਾ ਪੂਰੀ ਹੋਣ ਦੀ ਗਾਰੰਟੀ ਨਹੀਂ ਹੈ।';
      case 'ur': return 'ہم گارنٹی نہیں دیتے کہ تمام معلومات ہمیشہ مکمل یا اپ ڈیٹ ہوں گی۔';
      case 'es': return 'CareCompanion se ofrece como plataforma de apoyo. No garantizamos que toda la información sea siempre completa o adecuada para cada situación.';
      case 'fr': return 'CareCompanion est fourni comme plateforme d\'aide. Nous ne garantissons pas que les informations soient toujours complètes.';
      case 'de': return 'CareCompanion wird als Unterstützung bereitgestellt. Wir garantieren nicht die Vollständigkeit aller Angaben.';
      case 'pt': return 'O CareCompanion é fornecido como uma plataforma de suporte. Não garantimos que as informações estejam sempre completas.';
      case 'it': return 'CareCompanion è fornito come piattaforma di supporto. Non garantiamo che tutte le informazioni siano sempre complete.';
      case 'zh': return 'CareCompanion 是一个教育与辅助平台。我们无法保证所有信息在任何具体情况下均绝对完备、最新或适用。医疗决定请务必咨询专业医生。';
      case 'ja': return '本アプリの提供する情報が常に完全であることを保証するものではありません。';
      case 'ko': return 'CareCompanion은 지원 플랫폼으로 제공됩니다. 모든 정보가 항상 완전하다고 보장하지는 않습니다.';
      case 'ar': return 'يتم توفير CareCompanion كمنصة دعم. لا نضمن أن تكون جميع المعلومات كاملة دائمًا.';
      default: return 'CareCompanion is provided as a supportive and educational platform. We do not guarantee that all information will always be complete, current, or suitable for every individual situation. Medical decisions should be made with an appropriately qualified healthcare professional.';
    }
  }

  String get termsSec11Title {
    switch (locale.languageCode) {
      case 'hi': return '11. सेवा में परिवर्तन';
      case 'te': return '11. సేవలో మార్పులు';
      case 'ta': return '11. சேவையில் மாற்றங்கள்';
      case 'kn': return '11. ಸೇವೆಯಲ್ಲಿನ ಬದಲಾವಣೆಗಳು';
      case 'ml': return '11. സേവനത്തിലെ മാറ്റങ്ങൾ';
      case 'bn': return '১১. পরিষেবায় পরিবর্তন';
      case 'mr': return '11. सेवेतील बदल';
      case 'gu': return '11. સેવામાં ફેરફારો';
      case 'pa': return '11. ਸੇਵਾ ਵਿੱਚ ਤਬਦੀਲੀਆਂ';
      case 'ur': return '11. سروس میں تبدیلیاں';
      case 'es': return 'Cambios en el servicio';
      case 'fr': return 'Modifications du service';
      case 'de': return 'Änderungen am Dienst';
      case 'pt': return 'Alterações no serviço';
      case 'it': return 'Modifiche al servizio';
      case 'zh': return '服务变更';
      case 'ja': return 'サービス内容の変更';
      case 'ko': return '서비스 변경';
      case 'ar': return 'التغييرات في الخدمة';
      default: return 'Changes to the Service';
    }
  }

  String get termsSec11Content {
    switch (locale.languageCode) {
      case 'hi': return 'समय के साथ CareCompanion को अपडेट, संशोधित या विस्तारित किया जा सकता है।';
      case 'te': return 'CareCompanion కాలానుగుణంగా అప్‌డేట్ చేయబడవచ్చు.';
      case 'ta': return 'செயலி புதுப்பிக்கப்படலாம்.';
      case 'kn': return 'ಆ್ಯಪ್ ನವೀಕರಿಸಲ್ಪಡಬಹುದು.';
      case 'ml': return 'ആപ്പ് കാലാനുസൃതമായി വികസിപ്പിക്കും.';
      case 'bn': return 'সময় সময় CareCompanion আপডেট বা পরিবর্তিত হতে পারে।';
      case 'mr': return 'CareCompanion वेळोवेळी अद्यतनित केले जाऊ शकते.';
      case 'gu': return 'CareCompanion સમય જતાં અપડેટ થઈ શકે છે.';
      case 'pa': return 'CareCompanion ਸਮੇਂ ਦੇ ਨਾਲ ਅੱਪਡੇਟ ਕੀਤਾ ਜਾ ਸਕਦਾ ਹੈ।';
      case 'ur': return 'وقت کے ساتھ ساتھ CareCompanion کو اپ ڈیٹ کیا جا سکتا ہے۔';
      case 'es': return 'CareCompanion puede actualizarse, modificarse o ampliarse con el tiempo.';
      case 'fr': return 'CareCompanion peut être mis à jour ou modifié au fil du temps.';
      case 'de': return 'CareCompanion kann im Laufe der Zeit aktualisiert oder erweitert werden.';
      case 'pt': return 'O CareCompanion pode ser atualizado ou modificado com o tempo.';
      case 'it': return 'CareCompanion può essere aggiornato o modificato nel tempo.';
      case 'zh': return '随着应用的发展，CareCompanion 的功能与内容可能会随时间更新、修改或扩充。';
      case 'ja': return '本アプリは時間の経過とともに機能の追加や変更が行われる場合があります。';
      case 'ko': return 'CareCompanion은 시간이 지남에 따라 업데이트되거나 확장될 수 있습니다.';
      case 'ar': return 'قد يتم تحديث CareCompanion أو تعديله وتوسيعه عبر الوقت.';
      default: return 'CareCompanion may be updated, modified, or expanded over time. Features and content may change as the application develops.';
    }
  }

  String get termsSec12Title {
    switch (locale.languageCode) {
      case 'hi': return '12. इन शर्तों में परिवर्तन';
      case 'te': return '12. ఈ నిబంధనలలో మార్పులు';
      case 'ta': return '12. இந்த விதிமுறைகளில் மாற்றங்கள்';
      case 'kn': return '12. ಈ ನಿಯಮಗಳಲ್ಲಿನ ಬದಲಾವಣೆಗಳು';
      case 'ml': return '12. നിബന്ധനകളിലെ മാറ്റങ്ങൾ';
      case 'bn': return '১২. এই শর্তাবলীতে পরিবর্তন';
      case 'mr': return '12. या अटींमधील बदल';
      case 'gu': return '12. આ શરતોમાં ફેરફારો';
      case 'pa': return '12. ਇਹਨਾਂ ਸ਼ਰਤਾਂ ਵਿੱਚ ਤਬਦੀਲੀਆਂ';
      case 'ur': return '12. ان شرائط میں تبدیلیاں';
      case 'es': return 'Cambios a estos términos';
      case 'fr': return 'Modifications de ces conditions';
      case 'de': return 'Änderungen dieser Bedingungen';
      case 'pt': return 'Alterações nestes termos';
      case 'it': return 'Modifiche a questi termini';
      case 'zh': return '本条款的变更';
      case 'ja': return '利用規約の変更';
      case 'ko': return '약관의 변경';
      case 'ar': return 'التغييرات في هذه الشروط';
      default: return 'Changes to These Terms';
    }
  }

  String get termsSec12Content {
    switch (locale.languageCode) {
      case 'hi': return 'आवश्यकता पड़ने पर इन सेवा शर्तों को अपडेट किया जा सकता है। ऐप का उपयोग जारी रखना नई शर्तों की स्वीकृति माना जाएगा।';
      case 'te': return 'అవసరమైనప్పుడు ఈ నిబంధనలు నవీకరించబడవచ్చు.';
      case 'ta': return 'தேவைப்படும் போது இந்த விதிமுறைகள் புதுப்பிக்கப்படலாம்.';
      case 'kn': return 'ಅಗತ್ಯವಿದ್ದಾಗ ನಿಯಮಗಳನ್ನು ನವೀಕರಿಸಬಹುದು.';
      case 'ml': return 'നിബന്ധനകൾ പുതുക്കാം.';
      case 'bn': return 'প্রয়োজনে সেবার শর্তাবলী পরিবর্তিত হতে পারে।';
      case 'mr': return 'गरज भासल्यास अटी अद्यतनित केल्या जाऊ शकतात.';
      case 'gu': return 'જરૂર પડે ત્યારે આ શરતો અપડેટ થઈ શકે છે.';
      case 'pa': return 'ਲੋੜ ਪੈਣ \'ਤੇ ਇਹ ਸ਼ਰਤਾਂ ਅੱਪਡੇਟ ਕੀਤੀਆਂ ਜਾ ਸਕਦੀਆਂ ਹਨ।';
      case 'ur': return 'ضرورت پڑنے پر ان شرائط میں ترمیم کی جا سکتی ہے۔';
      case 'es': return 'Estos Términos de Servicio se actualizarán cuando sea necesario. El uso continuado implica la aceptación de los nuevos términos.';
      case 'fr': return 'Ces conditions peuvent être mises à jour. L\'utilisation continue vaut acceptation des nouvelles conditions.';
      case 'de': return 'Diese Bedingungen können geändert werden. Die weitere Nutzung gilt als Zustimmung.';
      case 'pt': return 'Estes Termos de serviço podem ser atualizados quando necessário.';
      case 'it': return 'Questi Termini di servizio possono essere aggiornati se necessario.';
      case 'zh': return '本服务条款可在必要时进行修订。在更新版本生效后继续使用 CareCompanion 即视为接受新条款。';
      case 'ja': return '必要に応じて利用規約を変更する場合があります。継続利用により変更後の規約に同意したものとみなされます。';
      case 'ko': return '본 약관은 필요 시 업데이트될 수 있습니다. 계속 사용하는 것은 업데이트된 약관에 대한 동의를 의미합니다.';
      case 'ar': return 'قد يتم تحديث شروط الخدمة هذه عند الحاجة.';
      default: return 'These Terms of Service may be updated when necessary. Continued use of CareCompanion after an updated version is made available indicates acceptance of the updated terms.';
    }
  }

  String get termsSec13Title {
    switch (locale.languageCode) {
      case 'hi': return '13. संपर्क';
      case 'te': return '13. సంప్రదించండి';
      case 'ta': return '13. தொடர்பு';
      case 'kn': return '13. ಸಂಪರ್ಕ';
      case 'ml': return '13. ബന്ധപ്പെടുക';
      case 'bn': return '১৩. যোগাযোগ';
      case 'mr': return '13. संपर्क';
      case 'gu': return '13. સંપર્ક';
      case 'pa': return '13. ਸੰਪਰਕ';
      case 'ur': return '13. رابطہ';
      case 'es': return 'Contacto';
      case 'fr': return 'Contact';
      case 'de': return 'Kontakt';
      case 'pt': return 'Contato';
      case 'it': return 'Contatto';
      case 'zh': return '联系方式';
      case 'ja': return 'お問い合わせ';
      case 'ko': return '문의';
      case 'ar': return 'الاتصال';
      default: return 'Contact';
    }
  }

  String get termsSec13Content {
    switch (locale.languageCode) {
      case 'hi': return 'यदि इन सेवा शर्तों के बारे में आपके कोई प्रश्न हैं, तो कृपया सेटिंग्स में उपलब्ध संपर्क करें अनुभाग का उपयोग करें।';
      case 'te': return 'సేవా నిబంధనల గురించి ప్రశ్నలు ఉంటే సెట్టింగ్‌లలోని సంప్రదించండి విభాగాన్ని ఉపయోగించండి.';
      case 'ta': return 'விதிமுறைகள் பற்றிய கேள்விகளுக்கு எங்களைத் தொடர்பு கொள்ளவும் பகுதியைப் பயன்படுத்தவும்.';
      case 'kn': return 'ನಿಯಮಗಳ ಬಗ್ಗೆ ಪ್ರಶ್ನೆಗಳಿದ್ದರೆ ನಮ್ಮನ್ನು ಸಂಪರ್ಕಿಸಿ ವಿಭಾಗವನ್ನು ಬಳಸಿ.';
      case 'ml': return 'സംശയങ്ങൾക്ക് ഞങ്ങളെ ബന്ധപ്പെടുക ഉപയോഗിക്കുക.';
      case 'bn': return 'শর্তাবলী সম্পর্কিত তথ্যের জন্য সেটিংসে যোগাযোগ করুন অংশে যান।';
      case 'mr': return 'अटींबद्दल प्रश्नांसाठी संपर्क साधा विभाग वापरा.';
      case 'gu': return 'શરતો વિશેના પ્રશ્નો માટે અમારો સંપર્ક કરો વિભાગનો ઉપયોગ કરો.';
      case 'pa': return 'ਸ਼ਰਤਾਂ ਬਾਰੇ ਸਵਾਲਾਂ ਲਈ ਸੰਪਰਕ ਕਰੋ ਵਰਤੋਂ।';
      case 'ur': return 'شرائط کے بارے میں سوالات کی صورت میں ہم سے رابطہ کریں۔';
      case 'es': return 'Si tienes preguntas sobre estos Términos de servicio, utiliza la sección Contacto en Ajustes.';
      case 'fr': return 'Pour toute question concernant ces conditions, utilisez la section Contactez-nous dans les Paramètres.';
      case 'de': return 'Bei Fragen zu diesen Nutzungsbedingungen nutzen Sie bitte den Bereich Kontakt unter Einstellungen.';
      case 'pt': return 'Se você tiver dúvidas sobre estes Termos de serviço, use a seção Fale Conosco em Configurações.';
      case 'it': return 'Per domande su questi Termini di servizio, utilizza la sezione Contattaci in Impostazioni.';
      case 'zh': return '如果您对本服务条款存有任何疑问，请使用 CareCompanion 设置中的“联系我们”功能。';
      case 'ja': return '本規約についてのご質問は、設定の「お問い合わせ」よりご連絡ください。';
      case 'ko': return '본 약관에 관한 질문이 있으시면 설정의 문의하기 섹션을 이용하세요.';
      case 'ar': return 'إذا كانت لديك أسئلة حول شروط الخدمة هذه، يرجى استخدام قسم اتصل بنا في الإعدادات.';
      default: return 'If you have questions about these Terms of Service, please use the Contact Us section available in the CareCompanion Settings.';
    }
  }

  String get termsUseCareCompanionResponsiblyTitle {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion का जिम्मेदारी से उपयोग करें';
      case 'te': return 'CareCompanion ని జవాబుదారీతనంతో ఉపయోగించండి';
      case 'ta': return 'CareCompanion ஐ பொறுப்புடன் பயன்படுத்தவும்';
      case 'kn': return 'CareCompanion ಅನ್ನು ಜವಾಬ್ದಾರಿಯಿಂದ ಬಳಸಿ';
      case 'ml': return 'ആപ്പ് ഉത്തരവാദിത്തത്തോടെ ഉപയോഗിക്കുക';
      case 'bn': return 'CareCompanion দায়িত্বশীলভাবে ব্যবহার করুন';
      case 'mr': return 'CareCompanion जबाबदारीने वापरा';
      case 'gu': return 'CareCompanion નો જવાબદારીપૂર્વક ઉપયોગ કરો';
      case 'pa': return 'CareCompanion ਦੀ ਵਰਤੋਂ ਜ਼ਿੰਮੇਵਾਰੀ ਨਾਲ ਕਰੋ';
      case 'ur': return 'CareCompanion کا ذمہ داری سے استعمال کریں';
      case 'es': return 'Usa CareCompanion de manera responsable';
      case 'fr': return 'Utilisez CareCompanion de manière responsable';
      case 'de': return 'Nutzen Sie CareCompanion verantworungsbewusst';
      case 'pt': return 'Use o CareCompanion de forma responsável';
      case 'it': return 'Usa CareCompanion in modo responsabile';
      case 'zh': return '负责任地使用 CareCompanion';
      case 'ja': return 'CareCompanion を責任をもってお使いください';
      case 'ko': return 'CareCompanion을 책임감 있게 사용하세요';
      case 'ar': return 'استخدم CareCompanion بمسؤولية';
      default: return 'Use CareCompanion responsibly';
    }
  }

  String get termsUseCareCompanionResponsiblyDesc {
    switch (locale.languageCode) {
      case 'hi': return 'चिकित्सीय चिंताओं के लिए, हमेशा एक योग्य स्वास्थ्य देखभाल पेशेवर की सलाह पर भरोसा करें।';
      case 'te': return 'వైద్య సమస్యల కోసం, ఎల్లప్పుడూ అర్హత కలిగిన డాక్టర్ సలహాపై ఆధారపడండి.';
      case 'ta': return 'மருத்துவக் கவலைகளுக்கு எப்போதும் தகுதியான மருத்துவரின் ஆலோசனையை நாடுங்கள்.';
      case 'kn': return 'ವೈದ್ಯಕೀಯ ಕಳವಳಗಳಿಗಾಗಿ, ಯಾವಾಗಲೂ ಅರ್ಹ ವೈದ್ಯರ ಸಲಹೆಯನ್ನು ಪಡೆಯಿರಿ.';
      case 'ml': return 'ആരോഗ്യപരമായ കാര്യങ്ങൾക്ക് എപ്പോഴും ഒരു ഡോക്ടറുടെ ഉപദേശം തേടുക.';
      case 'bn': return 'চিকিৎসা সংক্রান্ত উদ্বেগের জন্য সর্বদা উপযুক্ত চিকিৎসকের পরামর্শের উপর নির্ভর করুন।';
      case 'mr': return 'वैद्यकीय समस्यांसाठी नेहमी डॉक्टरांचा सल्ला घ्या.';
      case 'gu': return 'તબીબી ચિંતાઓ માટે હંમેશા યોગ્ય ડોક્ટરની સલાહ લો.';
      case 'pa': return 'ਡਾਕਟਰੀ ਚਿੰਤਾਵਾਂ ਲਈ ਹਮੇਸ਼ਾ ਡਾਕਟਰ ਦੀ ਸਲਾਹ ਲਵੋ।';
      case 'ur': return 'طبی تشویش کی صورت میں ہمیشہ کوالیفائیڈ ڈاکٹر کے مشورے پر عمل کریں۔';
      case 'es': return 'Para problemas médicos, confía siempre en el consejo de un profesional de la salud cualificado.';
      case 'fr': return 'Pour toute préoccupation médicale, fiez-vous toujours aux conseils d\'un professionnel de santé qualifié.';
      case 'de': return 'Verlassen Sie sich bei medizinischen Bedenken immer auf den Rat eines qualifizierten Arztes.';
      case 'pt': return 'Para preocupações médicas, sempre confie no conselho de um profissional de saúde qualificado.';
      case 'it': return 'Per problemi medici, affidati sempre al consiglio di un professionista sanitario qualificato.';
      case 'zh': return '对于任何医疗健康方面的担忧，请务必以合格医疗专业人员的诊疗建议为准。';
      case 'ja': return '医療上の懸念事項については、常に資格を持つ医師のアドバイスに従ってください。';
      case 'ko': return '의료적 우려 사항이 있는 경우 항상 자격을 갖춘 의료 전문가의 조언을 의존하세요.';
      case 'ar': return 'بالنسبة للمخاوف الطبية، اعتمد دائمًا على نصيحة أخصائي رعاية صحية مؤهل.';
      default: return 'For medical concerns, always rely on advice from a qualified healthcare professional.';
    }
  }

  String todayWaterTotal(int ml) {
    switch (locale.languageCode) {
      case 'hi': return 'आज: $ml मिलीलीटर';
      case 'te': return 'ఈరోజు: $ml మి.లీ';
      case 'ta': return 'இன்று: $ml மி.லி';
      case 'kn': return 'ಇಂದು: $ml ಮಿ.ಲೀ';
      case 'ml': return 'ഇന്ന്: $ml മി.ലി';
      case 'bn': return 'আজ: $ml মি.লি.';
      case 'mr': return 'आज: $ml मि.ली.';
      case 'gu': return 'આજે: $ml મિલી';
      case 'pa': return 'ਅੱਜ: $ml ਮਿ.ਲੀ.';
      case 'ur': return 'آج: $ml ملی لیٹر';
      case 'es': return 'Hoy: $ml ml';
      case 'fr': return 'Aujourd\'hui : $ml ml';
      case 'de': return 'Heute: $ml ml';
      case 'pt': return 'Hoje: $ml ml';
      case 'it': return 'Oggi: $ml ml';
      case 'zh': return '今日：$ml 毫升';
      case 'ja': return '今日: $ml ml';
      case 'ko': return '오늘: $ml ml';
      case 'ar': return 'اليوم: $ml مل';
      default: return 'Today: $ml ml';
    }
  }

  String entriesLoggedToday(int count) {
    switch (locale.languageCode) {
      case 'hi': return 'आज $count प्रविष्टियां दर्ज की गईं';
      case 'te': return 'ఈరోజు $count నమోదులు లాగ్ అయ్యాయి';
      case 'ta': return 'இன்று $count பதிவுகள் பதிவு செய்யப்பட்டன';
      case 'kn': return 'ಇಂದು $count ದಾಖಲೆಗಳು ನಮೂದಾಗಿವೆ';
      case 'ml': return 'ഇന്ന് $count വിവരങ്ങൾ രേഖപ്പെടുത്തി';
      case 'bn': return 'আজ $countটি এন্ট্রি রেকর্ড করা হয়েছে';
      case 'mr': return 'आज $count नोंदी केल्या';
      case 'gu': return 'આજે $count એન્ટ્રીઓ લોગ થઈ';
      case 'pa': return 'ਅੱਜ $count ਐਂਟਰੀਆਂ ਲੌਗ ਹੋਈਆਂ';
      case 'ur': return 'آج $count اینٹریز لاگ ہوئیں';
      case 'es': return '$count registros guardados hoy';
      case 'fr': return '$count entrées enregistrées aujourd\'hui';
      case 'de': return 'Heute $count Einträge protokolliert';
      case 'pt': return '$count entradas registradas hoje';
      case 'it': return '$count voci registrate oggi';
      case 'zh': return '今日已记录 $count 次';
      case 'ja': return '本日 $count 件の記録';
      case 'ko': return '오늘 $count개 항목 기록됨';
      case 'ar': return 'تم تسجيل $count من الإدخالات اليوم';
      default: return '$count ${count == 1 ? 'entry' : 'entries'} logged today';
    }
  }

  String get logWaterTitle {
    switch (locale.languageCode) {
      case 'hi': return 'जल दर्ज करें';
      case 'te': return 'నీరు నమోదు చేయండి';
      case 'ta': return 'நீரைப் பதிவுசெய்';
      case 'kn': return 'ನೀರು ದಾಖಲಿಸಿ';
      case 'ml': return 'വെള്ളം ലോഗ് ചെയ്യുക';
      case 'bn': return 'জল রেকর্ড করুন';
      case 'mr': return 'पाणी नोंदवा';
      case 'gu': return 'પાણી લોગ કરો';
      case 'pa': return 'ਪਾਣੀ ਲੌਗ ਕਰੋ';
      case 'ur': return 'پانی درج کریں';
      case 'es': return 'Registrar agua';
      case 'fr': return 'Enregistrer de l\'eau';
      case 'de': return 'Wasser eintragen';
      case 'pt': return 'Registrar água';
      case 'it': return 'Registra acqua';
      case 'zh': return '打卡饮水';
      case 'ja': return '水分を記録';
      case 'ko': return '수분 기록';
      case 'ar': return 'تسجيل الماء';
      default: return 'Log Water';
    }
  }

  String get enterCustomAmountButton {
    switch (locale.languageCode) {
      case 'hi': return 'कस्टम मात्रा दर्ज करें';
      case 'te': return 'అనుకూల మొత్తాన్ని నమోదు చేయండి';
      case 'ta': return 'தனிப்பயன் அளவை உள்ளிடவும்';
      case 'kn': return 'ಕಸ್ಟಮ್ ಮೊತ್ತವನ್ನು ನಮೂದಿಸಿ';
      case 'ml': return 'കസ്റ്റം തുക നൽകുക';
      case 'bn': return 'কাস্টম পরিমাণ প্রবেশ করান';
      case 'mr': return 'कस्टम प्रमाण प्रविष्ट करा';
      case 'gu': return 'કસ્ટમ રકમ દાખલ કરો';
      case 'pa': return 'ਕਸਟਮ ਮਾਤਰਾ ਦਰਜ ਕਰੋ';
      case 'ur': return 'اپنی پسند کی مقدار درج کریں';
      case 'es': return 'Ingresar cantidad personalizada';
      case 'fr': return 'Saisir un montant personnalisé';
      case 'de': return 'Eigene Menge eingeben';
      case 'pt': return 'Inserir quantidade personalizada';
      case 'it': return 'Inserisci quantità personalizzata';
      case 'zh': return '输入自定义水量';
      case 'ja': return 'カスタム量を入力';
      case 'ko': return '사용자 지정 양 입력';
      case 'ar': return 'إدخال كمية مخصصة';
      default: return 'Enter Custom Amount';
    }
  }

  String get addWaterTitle {
    switch (locale.languageCode) {
      case 'hi': return 'पानी जोड़ें';
      case 'te': return 'నీటిని జోడించండి';
      case 'ta': return 'நீர் சேர்க்கவும்';
      case 'kn': return 'ನೀರು ಸೇರಿಸಿ';
      case 'ml': return 'വെള്ളം ചേർക്കുക';
      case 'bn': return 'জল যোগ করুন';
      case 'mr': return 'पाणी जोडा';
      case 'gu': return 'પાણી ઉમેરો';
      case 'pa': return 'ਪਾਣੀ ਜੋੜੋ';
      case 'ur': return 'پانی شامل کریں';
      case 'es': return 'Añadir agua';
      case 'fr': return 'Ajouter de l\'eau';
      case 'de': return 'Wasser hinzufügen';
      case 'pt': return 'Adicionar água';
      case 'it': return 'Aggiungi acqua';
      case 'zh': return '添加饮水量';
      case 'ja': return '水を追加';
      case 'ko': return '물 추가';
      case 'ar': return 'إضافة ماء';
      default: return 'Add Water';
    }
  }

  String get amountInMlLabel {
    switch (locale.languageCode) {
      case 'hi': return 'मिलीलीटर में मात्रा';
      case 'te': return 'మి.లీ లో పరిమాణం';
      case 'ta': return 'மி.லி இல் அளவு';
      case 'kn': return 'ಮಿ.ಲೀ ನಲ್ಲಿ ಪ್ರಮಾಣ';
      case 'ml': return 'മി.ലി അളവ്';
      case 'bn': return 'মি.লি. এ পরিমাণ';
      case 'mr': return 'मि.ली. मध्ये प्रमाण';
      case 'gu': return 'મિલીમાં રકમ';
      case 'pa': return 'ਮਿ.ਲੀ. ਵਿੱਚ ਮਾਤਰਾ';
      case 'ur': return 'ملی لیٹر میں مقدار';
      case 'es': return 'Cantidad en ml';
      case 'fr': return 'Quantité en ml';
      case 'de': return 'Menge in ml';
      case 'pt': return 'Quantidade em ml';
      case 'it': return 'Quantità in ml';
      case 'zh': return '水量（毫升）';
      case 'ja': return '量 (ml)';
      case 'ko': return '양 (ml)';
      case 'ar': return 'الكمية بالميلليتر';
      default: return 'Amount in ml';
    }
  }

  String get amountInMlHint {
    switch (locale.languageCode) {
      case 'hi': return 'जैसे: 300';
      case 'te': return 'ఉదా. 300';
      case 'ta': return 'எ.கா. 300';
      case 'kn': return 'ಉದಾ. 300';
      case 'ml': return 'ഉദാ. 300';
      case 'bn': return 'যেমন: 300';
      case 'mr': return 'उदा. 300';
      case 'gu': return 'દા.ત. 300';
      case 'pa': return 'ਜਿਵੇਂ: 300';
      case 'ur': return 'مثلاً 300';
      case 'es': return 'ej. 300';
      case 'fr': return 'ex. 300';
      case 'de': return 'z. B. 300';
      case 'pt': return 'ex.: 300';
      case 'it': return 'es. 300';
      case 'zh': return '例如：300';
      case 'ja': return '例：300';
      case 'ko': return '예: 300';
      case 'ar': return 'مثال: 300';
      default: return 'e.g. 300';
    }
  }

  String get addButton {
    switch (locale.languageCode) {
      case 'hi': return 'जोड़ें';
      case 'te': return 'జోడించు';
      case 'ta': return 'சேர்';
      case 'kn': return 'ಸೇರಿಸಿ';
      case 'ml': return 'ചേർക്കുക';
      case 'bn': return 'যোগ করুন';
      case 'mr': return 'जोडा';
      case 'gu': return 'ઉમેરો';
      case 'pa': return 'ਜੋੜੋ';
      case 'ur': return 'شامل کریں';
      case 'es': return 'Añadir';
      case 'fr': return 'Ajouter';
      case 'de': return 'Hinzufügen';
      case 'pt': return 'Adicionar';
      case 'it': return 'Aggiungi';
      case 'zh': return '添加';
      case 'ja': return '追加';
      case 'ko': return '추가';
      case 'ar': return 'إضافة';
      default: return 'Add';
    }
  }

  String waterLoggedSuccess(int ml) {
    switch (locale.languageCode) {
      case 'hi': return '$ml मिलीलीटर पानी दर्ज किया गया।';
      case 'te': return '$ml మి.లీ నీరు లాగ్ అయింది.';
      case 'ta': return '$ml மி.லி தண்ணீர் பதிவு செய்யப்பட்டது.';
      case 'kn': return '$ml ಮಿ.ಲೀ ನೀರು ದಾಖಲಾಗಿದೆ.';
      case 'ml': return '$ml മി.ലി വെള്ളം രേഖപ്പെടുത്തി.';
      case 'bn': return '$ml মি.লি. জল রেকর্ড করা হয়েছে।';
      case 'mr': return '$ml मि.ली. पाणी नोंदवले.';
      case 'gu': return '$ml મિલી પાણી લોગ થયું.';
      case 'pa': return '$ml ਮਿ.ਲੀ. ਪਾਣੀ ਲੌਗ ਹੋ ਗਿਆ।';
      case 'ur': return '$ml ملی لیٹر پانی درج ہو گیا۔';
      case 'es': return 'Se registraron $ml ml de agua.';
      case 'fr': return '$ml ml d\'eau enregistrés.';
      case 'de': return '$ml ml Wasser eingetragen.';
      case 'pt': return '$ml ml de água registrados.';
      case 'it': return '$ml ml di acqua registrati.';
      case 'zh': return '已成功记录 $ml 毫升饮水。';
      case 'ja': return '$ml ml の水分補給を記録しました。';
      case 'ko': return '$ml ml의 물이 기록되었습니다.';
      case 'ar': return 'تم تسجيل $ml مل من الماء.';
      default: return '$ml ml of water logged.';
    }
  }

  String get noWaterEntriesYet {
    switch (locale.languageCode) {
      case 'hi': return 'अभी तक कोई जल प्रविष्टि नहीं';
      case 'te': return 'ఇంకా నీటి నమోదులు లేవు';
      case 'ta': return 'இதுவரை தண்ணீர் பதிவுகள் எதுவும் இல்லை';
      case 'kn': return 'ಇನ್ನೂ ಯಾವುದೇ ನೀರಿನ ನಮೂದುಗಳಿಲ್ಲ';
      case 'ml': return 'വെള്ളം കുടിച്ച വിവരങ്ങൾ ലഭ്യമല്ല';
      case 'bn': return 'এখনও কোনো জল গ্রহণের রেকর্ড নেই';
      case 'mr': return 'अद्याप कोणत्या पाण्याच्या नोंदी नाहीत';
      case 'gu': return 'હજુ સુધી કોઈ પાણીની એન્ટ્રીઓ નથી';
      case 'pa': return 'ਅਜੇ ਤੱਕ ਕੋਈ ਪਾਣੀ ਦੀਆਂ ਐਂਟਰੀਆਂ ਨਹੀਂ ਹਨ';
      case 'ur': return 'ابھی تک پانی کی کوئی اینٹری نہیں ہے';
      case 'es': return 'Aún no hay registros de agua';
      case 'fr': return 'Pas encore d\'entrée d\'eau';
      case 'de': return 'Noch keine Wassereinträge';
      case 'pt': return 'Nenhum registro de água ainda';
      case 'it': return 'Nessuna registrazione di acqua ancora';
      case 'zh': return '尚无饮水记录';
      case 'ja': return '水分補給の記録はまだありません';
      case 'ko': return '아직 물 기록이 없습니다';
      case 'ar': return 'لا يوجد إدخالات ماء بعد';
      default: return 'No water entries yet';
    }
  }

  String get waterRecordsAppearHere {
    switch (locale.languageCode) {
      case 'hi': return 'आपके जल सेवन के रिकॉर्ड यहां दिखाई देंगे।';
      case 'te': return 'మీ నీటి వినియోగ రికార్డులు ఇక్కడ కనిపిస్తాయి.';
      case 'ta': return 'உங்கள் நீர் அருந்தும் பதிவுகள் இங்கே தோன்றும்.';
      case 'kn': return 'ನಿಮ್ಮ ನೀರಿನ ಸೇವನೆಯ ದಾಖಲೆಗಳು ಇಲ್ಲಿ ಕಾಣಿಸಿಕೊಳ್ಳುತ್ತವೆ.';
      case 'ml': return 'നിങ്ങളുടെ ജലാംശം വിവരങ്ങൾ ഇവിടെ കാണാം.';
      case 'bn': return 'আপনার জল গ্রহণের রেকর্ড এখানে প্রদর্শিত হবে।';
      case 'mr': return 'तुमच्या पाण्याचे रेकॉर्ड येथे दिसतील.';
      case 'gu': return 'તમારા પાણીના રેકોર્ડ્સ અહીં દેખાશે.';
      case 'pa': return 'ਤੁਹਾਡੇ ਪਾਣੀ ਦੇ ਰਿਕਾਰਡ ਇੱਥੇ ਦਿਖਾਈ ਦੇਣਗੇ।';
      case 'ur': return 'آپ کا پانی کی ہسٹری کا ریکارڈ یہاں ظاہر ہوگا۔';
      case 'es': return 'Tus registros de consumo de agua aparecerán aquí.';
      case 'fr': return 'Vos enregistrements de consommation d\'eau apparaîtront ici.';
      case 'de': return 'Ihre Wasseraufnahme-Aufzeichnungen werden hier angezeigt.';
      case 'pt': return 'Seus registros de consumo de água aparecerão aqui.';
      case 'it': return 'I tuoi registri di assunzione d\'acqua appariranno qui.';
      case 'zh': return '您的饮水打卡记录将在此处显示。';
      case 'ja': return '水分補給の記録がここに表示されます。';
      case 'ko': return '수분 섭취 기록이 여기에 표시됩니다.';
      case 'ar': return 'ستظهر سجلات شرب الماء الخاصة بك هنا.';
      default: return 'Your water intake records will appear here.';
    }
  }

  String get historyTitle {
    switch (locale.languageCode) {
      case 'hi': return 'इतिहास';
      case 'te': return 'చరిత్ర';
      case 'ta': return 'வரலாறு';
      case 'kn': return 'ಇತಿಹಾಸ';
      case 'ml': return 'ചരിത്രം';
      case 'bn': return 'ইতিহাস';
      case 'mr': return 'इतिहास';
      case 'gu': return 'ઇતિહાસ';
      case 'pa': return 'ਇਤਿਹਾਸ';
      case 'ur': return 'ہسٹری';
      case 'es': return 'Historial';
      case 'fr': return 'Historique';
      case 'de': return 'Verlauf';
      case 'pt': return 'Histórico';
      case 'it': return 'Cronologia';
      case 'zh': return '历史';
      case 'ja': return '履歴';
      case 'ko': return '기록';
      case 'ar': return 'السجل';
      default: return 'History';
    }
  }

  String get dateNotAvailable {
    switch (locale.languageCode) {
      case 'hi': return 'तिथि उपलब्ध नहीं है';
      case 'te': return 'తేదీ అందుబాటులో లేదు';
      case 'ta': return 'தேதி கிடைக்கவில்லை';
      case 'kn': return 'ದಿನಾಂಕ ಲಭ್ಯವಿಲ್ಲ';
      case 'ml': return 'തീയതി ലഭ്യമല്ല';
      case 'bn': return 'তারিখ উপলব্ধ নেই';
      case 'mr': return 'तारीख उपलब्ध नाही';
      case 'gu': return 'તારીખ ઉપલબ્ધ નથી';
      case 'pa': return 'ਮਿਤੀ ਉਪਲਬਧ ਨਹੀਂ';
      case 'ur': return 'تاریخ دستیاب نہیں ہے';
      case 'es': return 'Fecha no disponible';
      case 'fr': return 'Date non disponible';
      case 'de': return 'Datum nicht verfügbar';
      case 'pt': return 'Data não disponível';
      case 'it': return 'Data non disponibile';
      case 'zh': return '日期不可用';
      case 'ja': return '日付が利用できません';
      case 'ko': return '날짜 정보 없음';
      case 'ar': return 'التاريخ غير متوفر';
      default: return 'Date not available';
    }
  }

  String get todayLabel {
    switch (locale.languageCode) {
      case 'hi': return 'आज';
      case 'te': return 'ఈరోజు';
      case 'ta': return 'இன்று';
      case 'kn': return 'ಇಂದು';
      case 'ml': return 'ഇന്ന്';
      case 'bn': return 'আজ';
      case 'mr': return 'आज';
      case 'gu': return 'આજે';
      case 'pa': return 'ਅੱਜ';
      case 'ur': return 'آج';
      case 'es': return 'Hoy';
      case 'fr': return 'Aujourd\'hui';
      case 'de': return 'Heute';
      case 'pt': return 'Hoje';
      case 'it': return 'Oggi';
      case 'zh': return '今日';
      case 'ja': return '今日';
      case 'ko': return '오늘';
      case 'ar': return 'اليوم';
      default: return 'Today';
    }
  }

  String get somethingWentWrong {
    switch (locale.languageCode) {
      case 'hi': return 'कुछ गलत हो गया।';
      case 'te': return 'ఏదో తప్పు జరిగింది.';
      case 'ta': return 'ஏதோ தவறு நடந்துவிட்டது.';
      case 'kn': return 'ಏನೋ ತಪ್ಪಾಗಿದೆ.';
      case 'ml': return 'എന്തോ തെറ്റ് സംഭവിച്ചു.';
      case 'bn': return 'কিছু ভুল হয়েছে।';
      case 'mr': return 'काहीतरी चुकीचे घडले.';
      case 'gu': return 'કંઈક ખોટું થયું.';
      case 'pa': return 'ਕੁਝ ਗਲਤ ਹੋ ਗਿਆ।';
      case 'ur': return 'کچھ غلط ہو گیا۔';
      case 'es': return 'Algo salió mal.';
      case 'fr': return 'Une erreur s\'est produite.';
      case 'de': return 'Etwas ist schief gelaufen.';
      case 'pt': return 'Algo deu errado.';
      case 'it': return 'Qualcosa è andato storto.';
      case 'zh': return '出错了。';
      case 'ja': return 'エラーが発生しました。';
      case 'ko': return '문제가 발생했습니다.';
      case 'ar': return 'حدث خطأ ما.';
      default: return 'Something went wrong.';
    }
  }

  String get stayUpdatedTitle {
    switch (locale.languageCode) {
      case 'hi': return 'अपडेट रहें';
      case 'te': return 'తాజాగా ఉండండి';
      case 'ta': return 'புதுப்பித்த நிலையில் இருங்கள்';
      case 'kn': return 'ಅಪ್‌ಡೇಟ್ ಆಗಿರಿ';
      case 'ml': return 'അപ്‌ഡേറ്റായി തുടരുക';
      case 'bn': return 'আপডেট থাকুন';
      case 'mr': return 'अपडेट राहा';
      case 'gu': return 'અપડેટ રહો';
      case 'pa': return 'ਅੱਪਡੇਟ ਰਹੋ';
      case 'ur': return 'اپ ڈیٹ رہیں';
      case 'es': return 'Mantente informado';
      case 'fr': return 'Restez informé';
      case 'de': return 'Bleiben Sie auf dem Laufenden';
      case 'pt': return 'Mantenha-se atualizado';
      case 'it': return 'Rimani aggiornato';
      case 'zh': return '保持最新状态';
      case 'ja': return '最新情報を取得';
      case 'ko': return '최신 정보 유지';
      case 'ar': return 'ابق على اطلاع';
      default: return 'Stay Updated';
    }
  }

  String get stayUpdatedDesc {
    switch (locale.languageCode) {
      case 'hi': return 'चुनें कि क्या आप CareCompanion से सूचनाएं प्राप्त करना चाहते हैं और उन प्रकारों का चयन करें जो आपके लिए उपयोगी हैं।';
      case 'te': return 'మీరు CareCompanion నుండి నోటిఫికేషన్‌లను స్వీకరించాలనుకుంటున్నారో లేదో ఎంచుకోండి మరియు మీకు ఉపయోగపడే రకాలను ఎంచుకోండి.';
      case 'ta': return 'CareCompanion இலிருந்து அறிவிப்புகளைப் பெற விரும்புகிறீர்களா என்பதைத் தேர்ந்தெடுத்து, உங்களுக்குப் பயன்படும் வகைகளைத் தேர்ந்தெடுக்கவும்.';
      case 'kn': return 'ನೀವು CareCompanion ನಿಂದ ಸೂಚನೆಗಳನ್ನು ಪಡೆಯಲು ಬಯಸುತ್ತೀರಾ ಎಂಬುದನ್ನು ಆಯ್ಕೆಮಾಡಿ ಮತ್ತು ನಿಮಗೆ ಉಪಯುಕ್ತವಾದ ಪ್ರಕಾರಗಳನ್ನು ಆಯ್ಕೆಮಾಡಿ.';
      case 'ml': return 'CareCompanion-ൽ നിന്ന് നോട്ടിഫിക്കേഷനുകൾ ലഭിക്കാൻ ആഗ്രഹിക്കുന്നുണ്ടോ എന്ന് തിരഞ്ഞെടുക്കുകയും നിങ്ങൾക്ക് ഉപകാരപ്രദമായ തരങ്ങൾ കണ്ടെത്തുകയും ചെയ്യുക.';
      case 'bn': return 'আপনি CareCompanion থেকে বিজ্ঞপ্তি পেতে চান কিনা তা চয়ন করুন এবং আপনার জন্য দরকারী প্রকারগুলি নির্বাচন করুন।';
      case 'mr': return 'तुम्हाला CareCompanion कडून सूचना मिळवायच्या आहेत का ते निवडा आणि तुमच्यासाठी उपयुक्त असलेले प्रकार निवडा.';
      case 'gu': return 'શું તમે CareCompanion તરફથી નોટિફિકેશન્સ મેળવવા માંગો છો તે પસંદ કરો અને તમારા માટે ઉપયોગી પ્રકારો પસંદ કરો.';
      case 'pa': return 'ਚੁਣੋ ਕਿ ਕੀ ਤੁਸੀਂ CareCompanion ਤੋਂ ਨੋਟੀਫਿਕੇਸ਼ਨ ਪ੍ਰਾਪਤ ਕਰਨਾ ਚਾਹੁੰਦੇ ਹੋ ਅਤੇ ਤੁਹਾਡੇ ਲਈ ਉਪਯੋਗੀ ਕਿਸਮਾਂ ਦੀ ਚੋਣ ਕਰੋ।';
      case 'ur': return 'منتخب کریں کہ آیا آپ CareCompanion سے نوٹیفکیشنز حاصل کرنا چاہتے ہیں اور ان کی قسمیں منتخب کریں جو آپ کے لیے مفید ہیں۔';
      case 'es': return 'Elige si deseas recibir notificaciones de CareCompanion y selecciona los tipos que te resulten útiles.';
      case 'fr': return 'Choisissez si vous souhaitez recevoir des notifications de CareCompanion et sélectionnez les types qui vous sont utiles.';
      case 'de': return 'Wählen Sie, ob Sie Benachrichtigungen von CareCompanion erhalten möchten, und wählen Sie die für Sie nützlichen Typen aus.';
      case 'pt': return 'Escolha se deseja receber notificações do CareCompanion e selecione os tipos que são úteis para você.';
      case 'it': return 'Scegli se desideri ricevere notifiche da CareCompanion e seleziona i tipi che ti sono utili.';
      case 'zh': return '选择是否希望接收来自 CareCompanion 的通知，并选择对您有用的通知类型。';
      case 'ja': return 'CareCompanion からの通知を受け取るかどうかを選択し、役に立つタイプを選択してください。';
      case 'ko': return 'CareCompanion에서 알림을 받을지 여부를 선택하고 유용한 유형을 선택하세요.';
      case 'ar': return 'اختر ما إذا كنت ترغب في تلقي إشعارات من CareCompanion وحدد الأنواع المفيدة لك.';
      default: return 'Choose whether you would like to receive notifications from CareCompanion and select the types that are useful to you.';
    }
  }

  String get careCompanionNotifications {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion सूचनाएं';
      case 'te': return 'CareCompanion నోటిఫికేషన్‌లు';
      case 'ta': return 'CareCompanion அறிவிப்புகள்';
      case 'kn': return 'CareCompanion ಸೂಚನೆಗಳು';
      case 'ml': return 'CareCompanion നോട്ടിഫിക്കേഷനുകൾ';
      case 'bn': return 'CareCompanion বিজ্ঞপ্তি';
      case 'mr': return 'CareCompanion सूचना';
      case 'gu': return 'CareCompanion નોટિફિકેશન્સ';
      case 'pa': return 'CareCompanion ਨੋਟੀਫਿਕੇਸ਼ਨਾਂ';
      case 'ur': return 'CareCompanion نوٹیفکیشنز';
      case 'es': return 'Notificaciones de CareCompanion';
      case 'fr': return 'Notifications CareCompanion';
      case 'de': return 'CareCompanion-Benachrichtigungen';
      case 'pt': return 'Notificações do CareCompanion';
      case 'it': return 'Notifiche di CareCompanion';
      case 'zh': return 'CareCompanion 通知';
      case 'ja': return 'CareCompanion 通知';
      case 'ko': return 'CareCompanion 알림';
      case 'ar': return 'إشعارات CareCompanion';
      default: return 'CareCompanion Notifications';
    }
  }

  String get careCompanionNotificationsDesc {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion को आपको अनुस्मारक और वेलबीइंग अपडेट भेजने की अनुमति दें।';
      case 'te': return 'మీకు రిమైండర్‌లు మరియు క్షేమ అప్‌డేట్‌లను పంపడానికి CareCompanion ని అనుమతించండి.';
      case 'ta': return 'நினைவூட்டல்கள் மற்றும் நல்வாழ்வு புதுப்பிப்புகளை அனுப்ப CareCompanion ஐ அனுமதிக்கவும்.';
      case 'kn': return 'ನಿಮಗೆ ಜ್ಞಾಪನೆಗಳು ಮತ್ತು ಕ್ಷೇಮ ನವೀಕರಣಗಳನ್ನು ಕಳುಹಿಸಲು CareCompanion ಗೆ ಅನುಮತಿಸಿ.';
      case 'ml': return 'ഓർമ്മപ്പെടുത്തലുകളും സൗഖ്യ അപ്‌ഡേറ്റുകളും അയയ്ക്കാൻ CareCompanion-നെ അനുവദിക്കുക.';
      case 'bn': return 'CareCompanion-কে আপনাকে রিমাইন্ডার এবং ওয়েলবিয়িং আপডেট পাঠাতে দিন।';
      case 'mr': return 'CareCompanion ला तुम्हाला स्मरणपत्रे आणि वेलबीइंग अपडेट्स पाठवण्याची अनुमती द्या.';
      case 'gu': return 'CareCompanion ને તમને રિમાઇન્ડર્સ અને વેલબીઇંગ અપડેટ્સ મોકલવાની મંજૂરી આપો.';
      case 'pa': return 'CareCompanion ਨੂੰ ਤੁਹਾਨੂੰ ਰੀਮਾਈਂਡਰ ਅਤੇ ਭਲਾਈ ਅੱਪਡੇਟ ਭੇਜਣ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ।';
      case 'ur': return 'CareCompanion کو آپ کو یاد دہانیاں اور بہبود کی اپ ڈیٹس بھیجنے کی اجازت دیں۔';
      case 'es': return 'Permite que CareCompanion te envíe recordatorios y actualizaciones de bienestar.';
      case 'fr': return 'Autoriser CareCompanion à vous envoyer des rappels et des mises à jour de bien-être.';
      case 'de': return 'Erlauben Sie CareCompanion, Ihnen Erinnerungen und Wohlbefindens-Updates zu senden.';
      case 'pt': return 'Permita que o CareCompanion envie lembretes e atualizações de bem-estar.';
      case 'it': return 'Consenti a CareCompanion di inviarti promemoria e aggiornamenti sul benessere.';
      case 'zh': return '允许 CareCompanion 向您发送提醒和健康更新。';
      case 'ja': return 'CareCompanion がリマインダーやウェルビーイングの更新を送信できるようにします。';
      case 'ko': return 'CareCompanion이 미리 알림 및 웰빙 업데이트를 보내도록 허용합니다.';
      case 'ar': return 'السماح لـ CareCompanion بإرسال التذكيرات وتحديثات العافية إليك.';
      default: return 'Allow CareCompanion to send you reminders and wellbeing updates.';
    }
  }

  String get chooseWhatYouReceive {
    switch (locale.languageCode) {
      case 'hi': return 'चुनें कि आप क्या प्राप्त करते हैं';
      case 'te': return 'మీరు ఏమి స్వీకరిస్తారో ఎంచుకోండి';
      case 'ta': return 'எதைப் பெற வேண்டும் என்பதைத் தேர்ந்தெடுக்கவும்';
      case 'kn': return 'ನೀವು ಏನನ್ನು ಪಡೆಯುತ್ತೀರಿ ಎಂಬುದನ್ನು ಆಯ್ಕೆಮಾಡಿ';
      case 'ml': return 'നിങ്ങൾക്ക് ലഭിക്കേണ്ടവ തിരഞ്ഞെടുക്കുക';
      case 'bn': return 'আপনি কী গ্রহণ করবেন তা চয়ন করুন';
      case 'mr': return 'तुम्ही काय प्राप्त करता ते निवडा';
      case 'gu': return 'તમે શું મેળવો છો તે પસંદ કરો';
      case 'pa': return 'ਚੁਣੋ ਕਿ ਤੁਸੀਂ ਕੀ ਪ੍ਰਾਪਤ ਕਰਦੇ ਹੋ';
      case 'ur': return 'منتخب کریں کہ آپ کیا حاصل کرتے ہیں';
      case 'es': return 'Elige lo que recibes';
      case 'fr': return 'Choisissez ce que vous recevez';
      case 'de': return 'Wählen Sie, was Sie erhalten';
      case 'pt': return 'Escolha o que você recebe';
      case 'it': return 'Scegli cosa ricevere';
      case 'zh': return '选择您接收的内容';
      case 'ja': return '受信する項目を選択';
      case 'ko': return '수신할 내용 선택';
      case 'ar': return 'اختر ما تتلقاه';
      default: return 'Choose What You Receive';
    }
  }

  String get disabledLabel {
    switch (locale.languageCode) {
      case 'hi': return 'अक्षम';
      case 'te': return 'నిలిపివేయబడింది';
      case 'ta': return 'செயலிழக்கப்பட்டது';
      case 'kn': return 'ನಿಷ್ಕ್ರಿಯಗೊಳಿಸಲಾಗಿದೆ';
      case 'ml': return 'ലഭ്യമല്ല';
      case 'bn': return 'নিষ্ক্রিয়';
      case 'mr': return 'अक्षम';
      case 'gu': return 'નિષ્ક્રિય';
      case 'pa': return 'ਅਯੋਗ';
      case 'ur': return 'غیر فعال';
      case 'es': return 'Desactivado';
      case 'fr': return 'Désactivé';
      case 'de': return 'Deaktiviert';
      case 'pt': return 'Desativado';
      case 'it': return 'Disattivato';
      case 'zh': return '已禁用';
      case 'ja': return '無効';
      case 'ko': return '비활성화됨';
      case 'ar': return 'معطل';
      default: return 'Disabled';
    }
  }

  String get breastHealthReminders {
    switch (locale.languageCode) {
      case 'hi': return 'स्तन स्वास्थ्य अनुस्मारक';
      case 'te': return 'రొమ్ము ఆరోగ్య రిమైండర్‌లు';
      case 'ta': return 'மார்பக சுகாதார நினைவூட்டல்கள்';
      case 'kn': return 'ಸ್ತನ ಆರೋಗ್ಯ ಜ್ಞಾಪನೆಗಳು';
      case 'ml': return 'സ്തന ആരോഗ്യ ഓർമ്മപ്പെടുത്തലുകൾ';
      case 'bn': return 'স্তন স্বাস্থ্য রিমাইন্ডার';
      case 'mr': return 'स्तन आरोग्य स्मरणपत्रे';
      case 'gu': return 'સ્તન સ્વાસ્થ્ય રિમાઇન્ડર્સ';
      case 'pa': return 'ਛਾਤੀ ਦੀ ਸਿਹਤ ਦੇ ਰੀਮਾਈਂਡਰ';
      case 'ur': return 'چھاتی کی صحت کی یاد دہانیاں';
      case 'es': return 'Recordatorios de salud mamaria';
      case 'fr': return 'Rappels de santé des seins';
      case 'de': return 'Brustgesundheitserinnerungen';
      case 'pt': return 'Lembretes de saúde das mamas';
      case 'it': return 'Promemoria salute del seno';
      case 'zh': return '乳房健康提醒';
      case 'ja': return '乳房健康リマインダー';
      case 'ko': return '유방 건강 미리 알림';
      case 'ar': return 'تذكيرات صحة الثدي';
      default: return 'Breast Health Reminders';
    }
  }

  String get breastHealthRemindersDesc {
    switch (locale.languageCode) {
      case 'hi': return 'स्तन स्वास्थ्य जागरूकता और देखभाल से संबंधित सौम्य अनुस्मारक।';
      case 'te': return 'రొమ్ము ఆరోగ్య అవగాహన మరియు సంరక్షణకు సంబంధించిన సౌమ్య రిమైండర్‌లు.';
      case 'ta': return 'மார்பக சுகாதார விழிப்புணர்வு மற்றும் பராமரிப்பு தொடர்பான மென்மையான நினைவூட்டல்கள்.';
      case 'kn': return 'ಸ್ತನ ಆರೋಗ್ಯ ಜಾಗೃತಿ ಮತ್ತು ಆರೈಕೆಗೆ ಸಂಬಂಧಿಸಿದ ಶಾಂತಿಯುತ ಜ್ಞಾಪನೆಗಳು.';
      case 'ml': return 'സ്തന ആരോഗ്യ ബോധവൽക്കരണവും പരിചരണവുമായി ബന്ധപ്പെട്ട ലളിതമായ ഓർമ്മപ്പെടുത്തലുകൾ.';
      case 'bn': return 'স্তন সচেতনতা এবং যত্ন সম্পর্কিত সাধারণ রিমাইন্ডার।';
      case 'mr': return 'स्तन आरोग्य जागरूकता आणि काळजी संबंधित सौम्य स्मरणपत्रे.';
      case 'gu': return 'સ્તન સ્વાસ્થ્ય જાગૃતિ અને સંભાળ સંબંધિત હળવા રિમાઇન્ડર્સ.';
      case 'pa': return 'ਛਾਤੀ ਦੀ ਸਿਹਤ ਜਾਗਰੂਕਤਾ ਅਤੇ ਦੇਖਭਾਲ ਨਾਲ ਸੰਬੰਧਿਤ ਕੋਮਲ ਰੀਮਾਈਂਡਰ।';
      case 'ur': return 'چھاتی کی صحت کی آگاہی اور دیکھ بھال سے متعلق ملائم یاد دہانیاں۔';
      case 'es': return 'Recordatorios amables relacionados con la concienciación y cuidado de la salud mamaria.';
      case 'fr': return 'Doucs rappels liés à la sensibilisation et aux soins de la santé des seins.';
      case 'de': return 'Sanfte Erinnerungen zur Aufklärung und Pflege der Brustgesundheit.';
      case 'pt': return 'Lembretes suaves relacionados à conscientização e cuidados com a saúde das mamas.';
      case 'it': return 'Delicati promemoria relativi alla consapevolezza e alla cura della salute del seno.';
      case 'zh': return '关于乳房健康意识和护理的温和提醒。';
      case 'ja': return '乳房健康の意識とケアに関するやさしいリマインダー。';
      case 'ko': return '유방 건강 인식 및 관리와 관련된 부드러운 미리 알림.';
      case 'ar': return 'تذكيرات لطيفة متعلقة بالتوعية بصحة الثدي والرعاية.';
      default: return 'Gentle reminders related to breast health awareness and care.';
    }
  }

  String get mentalWellbeingRemindersDesc {
    switch (locale.languageCode) {
      case 'hi': return 'सौम्य वेलबीइंग, साँस लेने और आत्म-देखभाल के अनुस्मारक।';
      case 'te': return 'సౌమ్య క్షేమం, శ్వాస మరియు స్వీయ-సంరక్షణ రిమైండర్‌లు.';
      case 'ta': return 'மென்மையான நல்வாழ்வு, மூச்சுப் பயிற்சி மற்றும் சுய பராமரிப்பு நினைவூட்டல்கள்.';
      case 'kn': return 'ಶಾಂತಿಯುತ ಕ್ಷೇಮ, ಉಸಿರಾಟ ಮತ್ತು ಸ್ವಯಂ-ಆರೈಕೆ ಜ್ಞಾಪನೆಗಳು.';
      case 'ml': return 'ലളിതമായ സൗഖ്യം, ശ്വസനം, സ്വയം പരിചരണം എന്നിവയുടെ ഓർമ്മപ്പെടുത്തലുകൾ.';
      case 'bn': return 'সাধারণ ওয়েলবিয়িং, শ্বাস-প্রশ্বাস এবং স্ব-যত্নের রিমাইন্ডার।';
      case 'mr': return 'सौम्य वेलबीइंग, श्वासोच्छवास आणि स्वतःची काळजी घेण्याचे स्मरणपत्रे.';
      case 'gu': return 'હળવા વેલબીઇંગ, શ્વાસ અને સ્વ-સંભાળ રિમાઇન્ડર્સ.';
      case 'pa': return 'ਕੋਮਲ ਭਲਾਈ, ਸਾਹ ਲੈਣ ਅਤੇ ਸਵੈ-ਦੇਖਭਾਲ ਦੇ ਰੀਮਾਈਂਡਰ।';
      case 'ur': return 'ملائم بہبود، سانس اور خود کی دیکھ بھال کی یاد دہانیاں۔';
      case 'es': return 'Recordatorios amables de bienestar, respiración y autocuidado.';
      case 'fr': return 'Doucs rappels de bien-être, de respiration et de soins personnels.';
      case 'de': return 'Sanfte Erinnerungen für Wohlbefinden, Atmung und Selbstfürsorge.';
      case 'pt': return 'Lembretes suaves de bem-estar, respiração e autocuidado.';
      case 'it': return 'Delicati promemoria di benessere, respirazione e cura di sé.';
      case 'zh': return '关于身心健康、呼吸和自我护理的温和提醒。';
      case 'ja': return 'ウェルビーイング、呼吸、セルフケアのやさしいリマインダー。';
      case 'ko': return '부드러운 웰빙, 호흡 및 자가 관리를 위한 미리 알림.';
      case 'ar': return 'تذكيرات لطيفة بالعافية والتنفس والرعاية الذاتية.';
      default: return 'Gentle wellbeing, breathing and self-care reminders.';
    }
  }

  String get screeningReminders {
    switch (locale.languageCode) {
      case 'hi': return 'स्क्रीनिंग अनुस्मारक';
      case 'te': return 'స్క్రీనింగ్ రిమైండర్‌లు';
      case 'ta': return 'பரிசோதனை நினைவூட்டல்கள்';
      case 'kn': return 'ಸ್ಕ್ರೀನಿಂಗ್ ಜ್ಞಾಪನೆಗಳು';
      case 'ml': return 'സ്ക്രീനിംഗ് ഓർമ്മപ്പെടുത്തലുകൾ';
      case 'bn': return 'স্ক্রিনিং রিমাইন্ডার';
      case 'mr': return 'स्क्रीनिंग स्मरणपत्रे';
      case 'gu': return 'સ્ક્રીનીંગ રિમાઇન્ડર્સ';
      case 'pa': return 'ਸਕ੍ਰੀਨਿੰਗ ਰੀਮਾਈਂਡਰ';
      case 'ur': return 'اسکریننگ کی یاد دہانیاں';
      case 'es': return 'Recordatorios de detección';
      case 'fr': return 'Rappels de dépistage';
      case 'de': return 'Erinnerungen zur Vorsorgeuntersuchung';
      case 'pt': return 'Lembretes de rastreamento';
      case 'it': return 'Promemoria di screening';
      case 'zh': return '筛查提醒';
      case 'ja': return 'スクリーニングのリマインダー';
      case 'ko': return '검진 미리 알림';
      case 'ar': return 'تذكيرات الفحص';
      default: return 'Screening Reminders';
    }
  }

  String get screeningRemindersDesc {
    switch (locale.languageCode) {
      case 'hi': return 'उचित स्तन स्वास्थ्य स्क्रीनिंग का पालन करने के लिए अनुस्मारक।';
      case 'te': return 'తగిన రొమ్ము ఆరోగ్య స్క్రీనింగ్‌తో కొనసాగడానికి రిమైండర్‌లు.';
      case 'ta': return 'பொருத்தமான மார்பக சுகாதார பரிசோதனைகளைத் தொடர நினைவூட்டல்கள்.';
      case 'kn': return 'ಸೂಕ್ತವಾದ ಸ್ತನ ಆರೋಗ್ಯ ಸ್ಕ್ರೀನಿಂಗ್ ಅನ್ನು ಮುಂದುವರಿಸಲು ಜ್ಞಾಪನೆಗಳು.';
      case 'ml': return 'അനുയോജ്യമായ സ്തന ആരോഗ്യ സ്ക്രീനിംഗുകൾ നടത്തുന്നതിനുള്ള ഓർമ്മപ്പെടുത്തലുകൾ.';
      case 'bn': return 'উপযুক্ত স্তন স্বাস্থ্য স্ক্রীনিং বজায় রাখার রিমাইন্ডার।';
      case 'mr': return 'योग्य स्तन आरोग्य स्क्रीनिंग चालू ठेवण्यासाठी स्मरणपत्रे.';
      case 'gu': return 'યોગ્ય સ્તન સ્વાસ્થ્ય સ્ક્રીનીંગ ચાલુ રાખવા માટેના રિમાઇન્ડર્સ.';
      case 'pa': return 'ਯੋਗ ਛਾਤੀ ਦੀ ਸਿਹਤ ਸਕ੍ਰੀਨਿੰਗ ਨਾਲ ਬਣੇ ਰਹਿਣ ਲਈ ਰੀਮਾਈਂਡਰ।';
      case 'ur': return 'مناسب چھاتی کی صحت کی اسکریننگ کے ساتھ باخبر رہنے کی یاد دہانیاں।';
      case 'es': return 'Recordatorios para mantenerte al día con las detecciones de salud mamaria.';
      case 'fr': return 'Rappels pour suivre les dépistages appropriés de la santé des seins.';
      case 'de': return 'Erinnerungen zur Einhaltung angemessener Brustgesundheitsuntersuchungen.';
      case 'pt': return 'Lembretes para manter em dia o rastreamento da saúde das mamas.';
      case 'it': return 'Promemoria per rimanere al passo con gli screening appropriati per la salute del seno.';
      case 'zh': return '提醒您定期进行适当的乳房健康筛查。';
      case 'ja': return '適切な乳房健康スクリーニングを継続するためのリマインダー。';
      case 'ko': return '적절한 유방 건강 검진을 계속받도록 상기시키는 알림.';
      case 'ar': return 'تذكيرات لمواكبة فحص صحة الثدي المناسب.';
      default: return 'Reminders to keep up with appropriate breast health screening.';
    }
  }

  String get dailyMoodCheckInDesc {
    switch (locale.languageCode) {
      case 'hi': return 'आप कैसा महसूस कर रहे हैं यह जाँचने के लिए एक सौम्य अनुस्मारक।';
      case 'te': return 'మీరు ఎలా భావిస్తున్నారో తనిఖీ చేయడానికి ఒక సౌమ్య రిమైండర్.';
      case 'ta': return 'நீங்கள் எப்படி உணர்கிறீர்கள் என்பதைப் பார்க்க ஒரு மென்மையான நினைவூட்டல்.';
      case 'kn': return 'ನೀವು ಹೇಗೆ ಭಾವಿಸುತ್ತಿದ್ದೀರಿ ಎಂದು ಪರಿಶೀಲಿಸಲು ಶಾಂತಿಯುತ ಜ್ಞಾಪನೆ.';
      case 'ml': return 'നിങ്ങൾക്ക് എങ്ങനെ തോന്നുന്നുവെന്ന് പരിശോധിക്കാൻ ലളിതമായ ഓർമ്മപ്പെടുത്തൽ.';
      case 'bn': return 'আপনার কেমন লাগছে তা পরীক্ষা করার জন্য একটি সাধারণ রিমাইন্ডার।';
      case 'mr': return 'तुम्हाला कसे वाटत आहे हे तपासण्यासाठी एक सौम्य स्मरणपत्र.';
      case 'gu': return 'તમે કેવું અનુભવ કરી રહ્યા છો તે જોવા માટે એક હળવુ રિમાઇન્ડર.';
      case 'pa': return 'ਤੁਸੀਂ ਕਿਵੇਂ ਮਹਿਸੂਸ ਕਰ ਰਹੇ ਹੋ ਇਹ ਦੇਖਣ ਲਈ ਇੱਕ ਕੋਮਲ ਰੀਮਾਈਂਡਰ।';
      case 'ur': return 'آپ کیسا محسوس کر رہے ہیں اس کا جائزہ لینے کے لیے ایک ملائم یاد دہانی۔';
      case 'es': return 'Un recordatorio amable para comprobar cómo te sientes.';
      case 'fr': return 'Un doux rappel pour faire le point sur ce que vous ressentez.';
      case 'de': return 'Eine sanfte Erinnerung, um zu überprüfen, wie Sie sich fühlen.';
      case 'pt': return 'Um lembrete suave para verificar como você está se sentindo.';
      case 'it': return 'Un delicato promemoria per verificare come ti senti.';
      case 'zh': return '温和提醒您记录当下的心情感受。';
      case 'ja': return '気分を確認するためのやさしいリマインダー。';
      case 'ko': return '기분이 어떤지 확인하도록 상기시키는 부드러운 알림.';
      case 'ar': return 'تذكير لطيف للتحقق من شعورك.';
      default: return 'A gentle reminder to check in with how you are feeling.';
    }
  }

  String get selfCareRemindersDesc {
    switch (locale.languageCode) {
      case 'hi': return 'रुकने, साँस लेने और अपना ध्यान रखने के लिए कभी-कभार अनुस्मारक।';
      case 'te': return 'విరామం ఇవ్వడానికి, శ్వాస తీసుకోవడానికి మరియు మీ సంరక్షణ చూసుకోవడానికి అప్పుడప్పుడు రిమైండర్‌లు.';
      case 'ta': return 'இடைநிறுத்தவும், மூச்சு விடவும், உங்களைக் கவனித்துக் கொள்ளவும் எப்போதாவது நினைவூட்டல்கள்.';
      case 'kn': return 'ವಿಶ್ರಾಂತಿ ಪಡೆಯಲು, ಉಸಿರಾಡಲು ಮತ್ತು ನಿಮ್ಮ ಕಾಳಜಿ ವಹಿಸಲು ಕೆಲವೊಮ್ಮೆ ಜ್ಞಾಪನೆಗಳು.';
      case 'ml': return 'ഒന്ന് നിൽക്കാനും ശ്വാസമെടുക്കാനും സ്വയം ശ്രദ്ധിക്കാനുമുള്ള ചില ഓർമ്മപ്പെടുത്തലുകൾ.';
      case 'bn': return 'একটু থামতে, শ্বাস নিতে এবং নিজের যত্ন নিতে মাঝে মাঝে রিমাইন্ডার।';
      case 'mr': return 'थांबण्यासाठी, श्वास घेण्यासाठी आणि स्वतःची काळजी घेण्यासाठी अधूनमधून स्मरणपत्रे.';
      case 'gu': return 'અટકવા, શ્વાસ લેવા અને પોતાની સંભાળ રાખવા માટે ક્યારેક ક્યારેક રિમાઇન્ડર્સ.';
      case 'pa': return 'ਰੁਕਣ, ਸਾਹ ਲੈਣ ਅਤੇ ਆਪਣੀ ਦੇਖਭਾਲ ਕਰਨ ਲਈ ਕਦੇ-ਕਦਾਈਂ ਰੀਮਾਈਂਡਰ।';
      case 'ur': return 'رکنیں، سانس لینے اور اپنا خیال رکھنے کے لیے کبھی کبھار یاد دہانیاں۔';
      case 'es': return 'Recordatorios ocasionales para pausar, respirar y cuidarte.';
      case 'fr': return 'Rappels occasionnels pour faire une pause, respirer et prendre soin de vous.';
      case 'de': return 'Gelegentliche Erinnerungen, innezuhalten, durchzuatmen und sich um sich selbst zu kümmern.';
      case 'pt': return 'Lembretes ocasionais para pausar, respirar e cuidar de si mesmo.';
      case 'it': return 'Promemoria occasionali per fare una pausa, respirare e prenderti cura di te.';
      case 'zh': return '偶尔提醒您停下脚步、深呼吸并照顾好自己。';
      case 'ja': return '立ち止まり、息を整え、自分を大切にするための時々のおすすめリマインダー。';
      case 'ko': return '잠시 멈추고 호흡하며 자신을 돌보도록 상기시키는 알림.';
      case 'ar': return 'تذكيرات عرضية للتوقف والتنفس والاعتناء بنفسك.';
      default: return 'Occasional reminders to pause, breathe and take care of yourself.';
    }
  }

  String get notificationControlDescDetail {
    switch (locale.languageCode) {
      case 'hi': return 'आप हमेशा अपनी अधिसूचना प्राथमिकताओं के नियंत्रण में हैं। आप किसी भी समय सूचनाएं बंद कर सकते हैं या व्यक्तिगत श्रेणियों को बदल सकते हैं। आपकी डिवाइस सेटिंग्स भी अधिसूचना वितरण को प्रभावित कर सकती हैं।';
      case 'te': return 'మీరు ఎల్లప్పుడూ మీ నోటిఫికేషన్ ప్రాధాన్యతలపై నియంత్రణ కలిగి ఉంటారు. మీరు ఏ సమయంలోనైనా నోటిఫికేషన్‌లను ఆపివేయవచ్చు లేదా వ్యక్తిగత వర్గాలను మార్చవచ్చు. మీ పరికర సెట్టింగ్‌లు కూడా నోటిఫికేషన్ డెలివరీని ప్రభావితం చేయవచ్చు.';
      case 'ta': return 'உங்கள் அறிவிப்பு விருப்பங்களின் கட்டுப்பாட்டில் நீங்கள் எப்போதும் இருக்கிறீர்கள். நீங்கள் எப்போது வேண்டுமானாலும் அறிவிப்புகளை முடக்கலாம் அல்லது தனிப்பட்ட வகைகளை மாற்றலாம். உங்கள் சாதன அமைப்புகளும் அறிவிப்பு விநியோகத்தைப் பாதிக்கலாம்.';
      case 'kn': return 'ನೀವು ಯಾವಾಗಲೂ ನಿಮ್ಮ ಸೂಚನೆ ಆದ್ಯತೆಗಳ ನಿಯಂತ್ರಣದಲ್ಲಿರುತ್ತೀರಿ. ನೀವು ಯಾವುದೇ ಸಮಯದಲ್ಲಿ ಸೂಚನೆಗಳನ್ನು ಆಫ್ ಮಾಡಬಹುದು ಅಥವಾ ವೈಯಕ್ತಿಕ ವರ್ಗಗಳನ್ನು ಬದಲಾಯಿಸಬಹುದು. ನಿಮ್ಮ ಸಾಧನದ அமைಪುಗಳು ಸಹ ಸೂಚನೆ ವಿತರಣೆಯ ಮೇಲೆ ಪರಿಣಾಮ ಬೀರಬಹುದು.';
      case 'ml': return 'നിങ്ങളുടെ നോട്ടിഫിക്കേഷൻ മുൻഗണനകൾ എപ്പോഴും നിങ്ങളുടെ നിയന്ത്രണത്തിലാണ്. ഏതുസമയത്തും നിങ്ങൾക്ക് നോട്ടിഫിക്കേഷനുകൾ ഓഫാക്കാനോ മാറ്റാനോ സാധിക്കും. നിങ്ങളുടെ ഉപകരണ ക്രമീകരണങ്ങളും നോട്ടിഫിക്കേഷനുകളെ ബാധിച്ചേക്കാം.';
      case 'bn': return 'আপনি সর্বদা আপনার বিজ্ঞপ্তি পছন্দের নিয়ন্ত্রণে আছেন। আপনি যেকোনো সময় বিজ্ঞপ্তি বন্ধ করতে বা একক বিভাগ পরিবর্তন করতে পারেন। আপনার ডিভাইসের সেটিংসও বিজ্ঞপ্তি বিতরণে প্রভাব ফেলতে পারে।';
      case 'mr': return 'तुम्ही नेहमी तुमच्या सूचना प्राधान्यांच्या नियंत्रणात असता. तुम्ही कोणत्याही वेळी सूचना बंद करू शकता किंवा वैयक्तिक वर्ग बदलू शकता. तुमच्या डिव्हाइस सेटिंग्जचा देखील सूचना वितरणावर परिणाम होऊ शकतो.';
      case 'gu': return 'તમે હંમેશાં તમારી નોટિફિકેશન પસંદગીઓના નિયંત્રણમાં છો. તમે કોઈપણ સમયે નોટિફિકેશન્સ બંધ કરી શકો છો અથવા અલગ અલગ કેટેગરીઓ બદલી શકો છો. તમારા ઉપકરણના સેટિંગ્સ પણ નોટિફિકેશન ડિલિવરીને અસર કરી શકે છે.';
      case 'pa': return 'ਤੁਸੀਂ ਹਮੇਸ਼ਾਂ ਆਪਣੀਆਂ ਨੋਟੀਫਿਕੇਸ਼ਨ ਤਰਜੀਹਾਂ ਦੇ ਨਿਯੰਤਰਣ ਵਿੱਚ ਹੁੰਦੇ ਹੋ। ਤੁਸੀਂ ਕਿਸੇ ਵੀ ਸਮੇਂ ਨੋਟੀਫਿਕੇਸ਼ਨਾਂ ਨੂੰ ਬੰਦ ਕਰ ਸਕਦੇ ਹੋ ਜਾਂ ਵੱਖ-ਵੱਖ ਸ਼੍ਰੇਣੀਆਂ ਨੂੰ ਬਦਲ ਸਕਦੇ ਹੋ। ਤੁਹਾਡੇ ਡਿਵਾਈਸ ਦੀਆਂ ਸੈਟਿੰਗਾਂ ਵੀ ਨੋਟੀਫਿਕੇਸ਼ਨ ਪ੍ਰਦਾਨ ਕਰਨ ਨੂੰ ਪ੍ਰਭਾਵਿਤ ਕਰ ਸਕਦੀਆਂ ਹਨ।';
      case 'ur': return 'آپ ہمیشہ اپنی نوٹیفکیشن کی ترجیحات کے کنٹرول میں ہیں۔ آپ کسی بھی وقت نوٹیفکیشنز کو بند کر سکتے ہیں یا انفرادی زمروں کو تبدیل کر سکتے ہیں۔ آپ کے ڈیوائس کی سیٹنگز بھی نوٹیفکیشنز کی ترسیل کو متاثر کر سکتی ہیں۔';
      case 'es': return 'Siempre tienes el control de tus preferencias de notificaciones. Puedes desactivar las notificaciones o cambiar categorías individuales en cualquier momento. La configuración de tu dispositivo también puede afectar la entrega de notificaciones.';
      case 'fr': return 'Vous gardez toujours le contrôle de vos préférences de notification. Vous pouvez désactiver les notifications ou modifier des catégories individuelles à tout moment. Les paramètres de votre appareil peuvent également affecter la livraison des notifications.';
      case 'de': return 'Sie haben immer die Kontrolle über Ihre Benachrichtigungseinstellungen. Sie können Benachrichtigungen jederzeit ausschalten oder einzelne Kategorien ändern. Ihre Geräteeinstellungen können sich auch auf die Zustellung auswirken.';
      case 'pt': return 'Você sempre tem o controle de suas preferências de notificação. Você pode desativar as notificações ou alterar categorias individuais a qualquer momento. As configurações do seu dispositivo também podem afetar a entrega das notificações.';
      case 'it': return 'Hai sempre il controllo delle tue preferenze di notifica. Puoi disattivare le notifiche o modificare le singole categorie in qualsiasi momento. Le impostazioni del tuo dispositivo potrebbero influire sulla consegna delle notifiche.';
      case 'zh': return '您始终拥有通知偏好的完全控制权。您可以随时关闭通知或更改各个类别。您的设备设置也可能会影响通知的送达。';
      case 'ja': return '通知の設定は常に自分で管理できます。通知をオフにしたり、個別のカテゴリをいつでも変更できます。デバイスの設定も通知の配信に影響を与える可能性があります。';
      case 'ko': return '귀하는 항상 알림 환경설정을 제어할 수 있습니다. 언제든지 알림을 끄거나 개별 카테고리를 변경할 수 있습니다. 기기 설정도 알림 전송에 영향을 미칠 수 있습니다.';
      case 'ar': return 'أنت دائمًا تسيطر على تفضيلات الإشعارات الخاصة بك. يمكنك إيقاف تشغيل الإشعارات أو تغيير الفئات الفردية في أي وقت. قد تؤثر إعدادات جهازك أيضًا على تسليم الإشعارات.';
      default: return 'You are always in control of your notification preferences. You can turn notifications off or change individual categories at any time. Your device settings may also affect notification delivery.';
    }
  }

  String get couldNotSaveNotificationPreferences {
    switch (locale.languageCode) {
      case 'hi': return 'अधिसूचना प्राथमिकताएं सहेजी नहीं जा सकीं';
      case 'te': return 'నోటిఫికేషన్ ప్రాధాన్యతలను సేవ్ చేయడం సాధ్యపడలేదు';
      case 'ta': return 'அறிவிப்பு விருப்பங்களை சேமிக்க முடியவில்லை';
      case 'kn': return 'ಸೂಚನೆ ಆದ್ಯತೆಗಳನ್ನು ಉಳಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ';
      case 'ml': return 'നോട്ടിഫിക്കേഷൻ മുൻഗണനകൾ സംരക്ഷിക്കാൻ കഴിഞ്ഞില്ല';
      case 'bn': return 'বিজ্ঞপ্তি পছন্দসমূহ সংরক্ষণ করা যায়নি';
      case 'mr': return 'सूचना प्राधान्ये जतन करता आली नाहीत';
      case 'gu': return 'નોટિફિકેશન પસંદગીઓ સાચવી શકાઈ નથી';
      case 'pa': return 'ਨੋਟੀਫਿਕੇਸ਼ਨ ਤਰਜੀਹਾਂ ਸੰਭਾਲੀਆਂ ਨਹੀਂ ਜਾ ਸਕੀਆਂ';
      case 'ur': return 'نوٹیفکیشن کی ترجیحات محفوظ نہیں کی جا سکیں';
      case 'es': return 'No se pudieron guardar las preferencias de notificaciones';
      case 'fr': return 'Impossible d\'enregistrer les préférences de notification';
      case 'de': return 'Benachrichtigungseinstellungen konnten nicht gespeichert werden';
      case 'pt': return 'Não foi possível salvar as preferências de notificação';
      case 'it': return 'Impossibile salvare le preferenze di notifica';
      case 'zh': return '无法保存通知偏好设置';
      case 'ja': return '通知の設定を保存できませんでした';
      case 'ko': return '알림 환경설정을 저장할 수 없습니다';
      case 'ar': return 'تعذر حفظ تفضيلات الإشعارات';
      default: return 'Could not save notification preferences';
    }
  }

  String get couldNotSaveNotificationPreference {
    switch (locale.languageCode) {
      case 'hi': return 'अधिसूचना प्राथमिकता सहेजी नहीं जा सकी';
      case 'te': return 'నోటిఫికేషన్ ప్రాధాన్యతను సేవ్ చేయడం సాధ్యపడలేదు';
      case 'ta': return 'அறிவிப்பு விருப்பத்தை சேமிக்க முடியவில்லை';
      case 'kn': return 'ಸೂಚನೆ ಆದ್ಯತೆಯನ್ನು ಉಳಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ';
      case 'ml': return 'നോട്ടിഫിക്കേഷൻ മുൻഗണന സംരക്ഷിക്കാൻ കഴിഞ്ഞില്ല';
      case 'bn': return 'বিজ্ঞপ্তি পছন্দ সংরক্ষণ করা যায়নি';
      case 'mr': return 'सूचना प्राधान्य जतन करता आले नाही';
      case 'gu': return 'નોટિફિકેશન પસંદગી સાચવી શકાઈ નથી';
      case 'pa': return 'ਨੋਟੀਫਿਕੇਸ਼ਨ ਤਰਜੀਹ ਸੰਭਾਲੀ ਨਹੀਂ ਜਾ ਸਕੀ';
      case 'ur': return 'نوٹیفکیشن کی ترجیح محفوظ نہیں کی جا سکی';
      case 'es': return 'No se pudo guardar la preferencia de notificación';
      case 'fr': return 'Impossible d\'enregistrer la préférence de notification';
      case 'de': return 'Benachrichtigungseinstellung konnte nicht gespeichert werden';
      case 'pt': return 'Não foi possível salvar a preferência de notificação';
      case 'it': return 'Impossibile salvare la preferenza di notifica';
      case 'zh': return '无法保存通知偏好';
      case 'ja': return '通知の設定を保存できませんでした';
      case 'ko': return '알림 환경설정을 저장할 수 없습니다';
      case 'ar': return 'تعذر حفظ تفضيل الإشعارات';
      default: return 'Could not save notification preference';
    }
  }

  // Contact Us
  String get wereHereToHelp {
    switch (locale.languageCode) {
      case 'hi': return 'हम आपकी मदद के लिए यहाँ हैं';
      case 'te': return 'మేము సహాయం చేయడానికి ఇక్కడ ఉన్నాము';
      case 'ta': return 'உங்களுக்கு உதவ நாங்கள் இங்கே இருக்கிறோம்';
      case 'kn': return 'ನಾವು ಸಹಾಯ ಮಾಡಲು ಇಲ್ಲಿದ್ದೇವೆ';
      case 'ml': return 'സഹായത്തിന് ഞങ്ങൾ ഇവിടെയുണ്ട്';
      case 'bn': return 'আমরা সাহায্য করতে এখানে আছি';
      case 'mr': return 'आम्ही मदतीसाठी येथे आहोत';
      case 'gu': return 'અમે તમારી મદદ માટે અહીં છીએ';
      case 'pa': return 'ਅਸੀਂ ਮਦਦ ਲਈ ਇੱਥੇ ਹਾਂ';
      case 'ur': return 'ہم آپ کی مدد کے لیے موجود ہیں';
      case 'es': return 'Estamos aquí para ayudarte';
      case 'fr': return 'Nous sommes là pour vous aider';
      case 'de': return 'Wir sind hier, um zu helfen';
      case 'pt': return 'Estamos aqui para ajudar';
      case 'it': return 'Siamo qui per aiutarti';
      case 'zh': return '我们随侍在侧';
      case 'ja': return 'お気軽にご相談ください';
      case 'ko': return '도와드리겠습니다';
      case 'ar': return 'نحن هنا للمساعدة';
      default: return 'We’re here to help';
    }
  }

  String get contactUsHeaderDesc {
    switch (locale.languageCode) {
      case 'hi': return 'क्या आपका कोई प्रश्न, प्रतिक्रिया या गोपनीयता संबंधी चिंता है? CareCompanion सहायता टीम से संपर्क करें।';
      case 'te': return 'మీకు ఏదైనా ప్రశ్న, అభిప్రాయం లేదా గోప్యతా ఆందోళన ఉందా? CareCompanion మద్దతు బృందాన్ని సంప్రదించండి.';
      case 'ta': return 'ஏதேனும் கேள்வி, கருத்து அல்லது தனியுரிமை கவலை உள்ளதா? CareCompanion ஆதரவு குழுவைத் தொடர்பு கொள்ளவும்.';
      case 'kn': return 'ಯಾವುದೇ ಪ್ರಶ್ನೆ, ಪ್ರತಿಕ್ರಿಯೆ ಅಥವಾ ಗೌಪ್ಯತೆ ಕಳವಳವಿದೆಯೇ? CareCompanion ಬೆಂಬಲ ತಂಡವನ್ನು ಸಂಪರ್ಕಿಸಿ.';
      case 'ml': return 'ചോദ്യങ്ങളോ നിർദ്ദേശങ്ങളോ സ്വകാര്യതാ സംശയങ്ങളോ ഉണ്ടോ? CareCompanion പിന്തുണ ടീമിനെ ബന്ധപ്പെടുക.';
      case 'bn': return 'প্রশ্ন, প্রতিক্রিয়া বা গোপনীয়তা সংক্রান্ত উদ্বেগ আছে? CareCompanion সহায়তা টিমের সাথে যোগাযোগ করুন।';
      case 'mr': return 'काही प्रश्न, अभिप्राय किंवा गोपनीयता चिंता आहे का? CareCompanion समर्थन टीमशी संपर्क साधा.';
      case 'gu': return 'કોઈ પ્રશ્ન, પ્રતિસાદ અથવા ગોપનીયતા ચિંતા છે? CareCompanion સપોર્ટ ટીમનો સંપર્ક કરો.';
      case 'pa': return 'ਕੋਈ ਸਵਾਲ, ਪ੍ਰਤੀਕਿਰਿਆ ਜਾਂ ਗੋਪਨੀਯਤਾ ਦੀ ਚਿੰਤਾ ਹੈ? CareCompanion ਸਹਾਇਤਾ ਟੀਮ ਨਾਲ ਸੰਪਰਕ ਕਰੋ।';
      case 'ur': return 'کوئی سوال، رائے یا پرائیویسی سے متعلق تشویش ہے؟ CareCompanion سپورٹ ٹیم سے رابطہ کریں۔';
      case 'es': return '¿Tienes alguna pregunta, comentario o inquietud de privacidad? Ponte en contacto con el equipo de soporte de CareCompanion.';
      case 'fr': return 'Vous avez une question, des commentaires ou des inquiétudes sur la confidentialité ? Contactez l\'équipe d\'assistance CareCompanion.';
      case 'de': return 'Haben Sie Fragen, Feedback oder Bedenken zum Datenschutz? Wenden Sie sich an das CareCompanion-Support-Team.';
      case 'pt': return 'Tem alguma dúvida, comentário ou preocupação com a privacidade? Entre em contato com a equipe de suporte do CareCompanion.';
      case 'it': return 'Hai una domanda, un feedback o dubbi sulla privacy? Contatta il team di supporto di CareCompanion.';
      case 'zh': return '有疑问、反馈或隐私方面的顾虑？请联系 CareCompanion 支持团队。';
      case 'ja': return 'ご質問、フィードバック、プライバシーに関するご懸念がありますか？CareCompanion サポートチームにお問い合わせください。';
      case 'ko': return '질문, 피드백 또는 개인정보 보호 관련 문의가 있으신가요? CareCompanion 지원 팀에 문의하세요.';
      case 'ar': return 'هل لديك سؤال أو ملحوظة أو مخاوف بشأن الخصوصية؟ تواصل مع فريق دعم CareCompanion.';
      default: return 'Have a question, feedback, or privacy concern? Reach out to the CareCompanion support team.';
    }
  }

  String get generalSupportTitle {
    switch (locale.languageCode) {
      case 'hi': return 'सामान्य सहायता';
      case 'te': return 'సాధారణ మద్దతు';
      case 'ta': return 'பொதுவான ஆதரவு';
      case 'kn': return 'ಸಾಮಾನ್ಯ ಬೆಂಬಲ';
      case 'ml': return 'പൊതുവായ പിന്തുണ';
      case 'bn': return 'সাধারণ সহায়তা';
      case 'mr': return 'सामान्य समर्थन';
      case 'gu': return 'સામાન્ય સપોર્ટ';
      case 'pa': return 'ਆਮ ਸਹਾਇਤਾ';
      case 'ur': return 'عام سپورٹ';
      case 'es': return 'Soporte general';
      case 'fr': return 'Assistance générale';
      case 'de': return 'Allgemeiner Support';
      case 'pt': return 'Suporte geral';
      case 'it': return 'Supporto generale';
      case 'zh': return '通用支持';
      case 'ja': return '一般的なサポート';
      case 'ko': return '일반 지원';
      case 'ar': return 'الدعم العام';
      default: return 'General Support';
    }
  }



  String get emailSupportBtn {
    switch (locale.languageCode) {
      case 'hi': return 'ईमेल सहायता';
      case 'te': return 'ఈమెయిల్ మద్దతు';
      case 'ta': return 'மின்னஞ்சல் ஆதரவு';
      case 'kn': return 'ಇಮೇಲ್ ಬೆಂಬಲ';
      case 'ml': return 'ഇമെയിൽ പിന്തുണ';
      case 'bn': return 'ইমেল সহায়তা';
      case 'mr': return 'ईमेल समर्थन';
      case 'gu': return 'ઈમેલ સપોર્ટ';
      case 'pa': return 'ਈਮੇਲ ਸਹਾਇਤਾ';
      case 'ur': return 'ای میل سپورٹ';
      case 'es': return 'Enviar correo a soporte';
      case 'fr': return 'Assistance par e-mail';
      case 'de': return 'E-Mail-Support';
      case 'pt': return 'Suporte por e-mail';
      case 'it': return 'Invia e-mail a supporto';
      case 'zh': return '邮件支持';
      case 'ja': return 'メールでサポート';
      case 'ko': return '이메일 지원';
      case 'ar': return 'دعم البريد الإلكتروني';
      default: return 'Email Support';
    }
  }





  String get sendFeedbackBtn {
    switch (locale.languageCode) {
      case 'hi': return 'प्रतिक्रिया भेजें';
      case 'te': return 'అభిప్రాయాన్ని పంపండి';
      case 'ta': return 'கருத்து அனுப்பவும்';
      case 'kn': return 'ಪ್ರತಿಕ್ರಿಯೆ ಕಳುಹಿಸಿ';
      case 'ml': return 'അഭിപ്രായം അയക്കുക';
      case 'bn': return 'প্রতিক্রিয়া পাঠান';
      case 'mr': return 'अभिप्राय पाठवा';
      case 'gu': return 'પ્રતિસાદ મોકલો';
      case 'pa': return 'ਪ੍ਰਤੀਕਿਰਿਆ ਭੇਜੋ';
      case 'ur': return 'رائے بھیجیں';
      case 'es': return 'Enviar comentarios';
      case 'fr': return 'Envoyer des commentaires';
      case 'de': return 'Feedback senden';
      case 'pt': return 'Enviar comentários';
      case 'it': return 'Invia feedback';
      case 'zh': return '发送手记/反馈';
      case 'ja': return 'フィードバックを送信';
      case 'ko': return '피드백 보내기';
      case 'ar': return 'إرسال الملاحظات';
      default: return 'Send Feedback';
    }
  }





  String get contactPrivacySupportBtn {
    switch (locale.languageCode) {
      case 'hi': return 'गोपनीयता सहायता से संपर्क करें';
      case 'te': return 'గోప్యతా మద్దతును సంప్రదించండి';
      case 'ta': return 'தனியுரிமை ஆதரவைத் தொடர்பு கொள்ளவும்';
      case 'kn': return 'ಗೌಪ್ಯತೆ ಬೆಂಬಲವನ್ನು ಸಂಪರ್ಕಿಸಿ';
      case 'ml': return 'സ്വകാര്യതാ പിന്തുണയുമായി ബന്ധപ്പെടുക';
      case 'bn': return 'গোপনীয়তা সহায়তার সাথে যোগাযোগ করুন';
      case 'mr': return 'गोपनीयता समर्थनाशी संपर्क साधा';
      case 'gu': return 'ગોપનીયતા સપોર્ટનો સંપર્ક કરો';
      case 'pa': return 'ਗੋਪਨੀਯਤਾ ਸਹਾਇਤਾ ਨਾਲ ਸੰਪਰਕ ਕਰੋ';
      case 'ur': return 'پرائیویسی سپورٹ سے رابطہ کریں';
      case 'es': return 'Contactar soporte de privacidad';
      case 'fr': return 'Contacter l\'assistance confidentialité';
      case 'de': return 'Datenschutz-Support kontaktieren';
      case 'pt': return 'Contatar suporte de privacidade';
      case 'it': return 'Contatta il supporto privacy';
      case 'zh': return '联系隐私支持';
      case 'ja': return 'プライバシーサポートに連絡';
      case 'ko': return '개인정보 보호 지원 문의';
      case 'ar': return 'الاتصال بدعم الخصوصية';
      default: return 'Contact Privacy Support';
    }
  }

  String get supportEmailSectionTitle {
    switch (locale.languageCode) {
      case 'hi': return 'सहायता ईमेल';
      case 'te': return 'మద్దతు ఈమెయిల్';
      case 'ta': return 'ஆதரவு மின்னஞ்சல்';
      case 'kn': return 'ಬೆಂಬಲ ಇಮೇಲ್';
      case 'ml': return 'പിന്തുണാ ഇമെയിൽ';
      case 'bn': return 'সহায়তা ইমেল';
      case 'mr': return 'समर्थन ईमेल';
      case 'gu': return 'સપોર્ટ ઈમેલ';
      case 'pa': return 'ਸਹਾਇਤਾ ਈਮੇਲ';
      case 'ur': return 'سپورٹ ای میل';
      case 'es': return 'Correo de soporte';
      case 'fr': return 'E-mail d\'assistance';
      case 'de': return 'Support-E-Mail';
      case 'pt': return 'E-mail de suporte';
      case 'it': return 'E-mail di supporto';
      case 'zh': return '支持邮箱';
      case 'ja': return 'サポートメール';
      case 'ko': return '지원 이메일';
      case 'ar': return 'بريد الدعم';
      default: return 'Support Email';
    }
  }

  String get emailUsTitle {
    switch (locale.languageCode) {
      case 'hi': return 'हमें ईमेल करें';
      case 'te': return 'మాకు ఈమెయిల్ చేయండి';
      case 'ta': return 'எங்களுக்கு மின்னஞ்சல் அனுப்பவும்';
      case 'kn': return 'ನಮಗೆ ಇಮೇಲ್ ಮಾಡಿ';
      case 'ml': return 'ഞങ്ങൾക്ക് ഇമെയിൽ ചെയ്യുക';
      case 'bn': return 'আমাদের ইমেল করুন';
      case 'mr': return 'आम्हाला ईमेल करा';
      case 'gu': return 'અમને ઈમેલ કરો';
      case 'pa': return 'ਸਾਨੂੰ ਈਮੇਲ ਕਰੋ';
      case 'ur': return 'ہمیں ای میل کریں';
      case 'es': return 'Envíanos un correo';
      case 'fr': return 'Envoyez-nous un e-mail';
      case 'de': return 'Schreiben Sie uns eine E-Mail';
      case 'pt': return 'Envie-nos um e-mail';
      case 'it': return 'Scrivici un\'e-mail';
      case 'zh': return '给我们发送电子邮件';
      case 'ja': return 'メールを送信';
      case 'ko': return '이메일 보내기';
      case 'ar': return 'راسلنا عبر البريد الإلكتروني';
      default: return 'Email us';
    }
  }









  String get emergencyDisclaimerDesc {
    switch (locale.languageCode) {
      case 'hi': return 'यदि आप किसी चिकित्सीय आपात स्थिति का सामना कर रहे हैं या तत्काल खतरे में हैं, तो स्थानीय आपातकालीन सेवाओं से संपर्क करें या तुरंत चिकित्सा सहायता लें।';
      case 'te': return 'మీరు వైద్య అత్యవసర పరిస్థితిని ఎదుర్కొంటుంటే లేదా తక్షణ ప్రమాదంలో ఉంటే, స్థానిక అత్యవసర సేవలను సంప్రదించండి లేదా అత్యవసర వైద్య సంరక్షణను పొందండి.';
      case 'ta': return 'நீங்கள் ஒரு மருத்துவ அவசரநிலையை எதிர்கொண்டால் அல்லது உடனடி ஆபத்தில் இருந்தால், உள்ளூர் அவசர சேவைகளைத் தொடர்பு கொள்ளவும் அல்லது அவசர மருத்துவ கவனிப்பைப் பெறவும்.';
      case 'kn': return 'ನೀವು ವೈದ್ಯಕೀಯ ತುರ್ತು ಪರಿಸ್ಥಿತಿಯನ್ನು ಎದುರಿಸುತ್ತಿದ್ದರೆ ಅಥವಾ ತಕ್ಷಣದ ಅಪಾಯದಲ್ಲಿದ್ದರೆ, ಸ್ಥಳೀಯ ತುರ್ತು ಸೇವೆಗಳನ್ನು ಸಂಪರ್ಕಿಸಿ ಅಥವಾ ತುರ್ತು ವೈದ್ಯಕೀಯ ಆರೈಕೆಯನ್ನು ಪಡೆಯಿರಿ.';
      case 'ml': return 'നിങ്ങൾ ഒരു മെഡിക്കൽ അടിയന്തരാവസ്ഥയിലാണെങ്കിൽ അല്ലെങ്കിൽ ഉടനടി അപകടത്തിലാണെങ്കിൽ, പ്രാദേശിക എമർജൻസി സർവീസുകളെ ബന്ധപ്പെടുക അല്ലെങ്കിൽ അടിയന്തിര വൈദ്യസഹായം തേടുക.';
      case 'bn': return 'আপনি যদি কোনো মেডিকেল জরুরী অবস্থা বা তাৎক্ষণিক বিপদে পড়ে থাকেন, স্থানীয় জরুরী পরিষেবাগুলির সাথে যোগাযোগ করুন বা জরুরী চিকিৎসা সেবা নিন।';
      case 'mr': return 'तुम्हाला वैद्यकीय आणीबाणी येत असल्यास किंवा त्वरित धोक्यात असल्यास, स्थानिक आणीबाणी सेवांशी संपर्क साधा किंवा वैद्यकीय मदत घ्या.';
      case 'gu': return 'જો તમે તબીબી કટોકટીનો અનુભવ કરી રહ્યાં છો અથવા તાત્કાલિક જોખમમાં છો, તો સ્થાનિક કટોકટી સેવાઓનો સંપર્ક કરો અથવા તાત્કાલિક તબીબી સંભાળ મેળવો.';
      case 'pa': return 'ਜੇਕਰ ਤੁਸੀਂ ਡਾਕਟਰੀ ਐਮਰਜੈਂਸੀ ਦਾ ਸਾਹਮਣਾ ਕਰ ਰਹੇ ਹੋ ਜਾਂ ਤੁਰੰਤ ਖਤਰੇ ਵਿੱਚ ਹੋ, ਤਾਂ ਸਥਾਨਕ ਐਮਰਜੈਂਸੀ ਸੇਵਾਵਾਂ ਨਾਲ ਸੰਪਰਕ ਕਰੋ ਜਾਂ ਤੁਰੰਤ ਡਾਕਟਰੀ ਦੇਖਭਾਲ ਪ੍ਰਾਪਤ ਕਰੋ।';
      case 'ur': return 'اگر آپ کو طبی ایمرجنسی کا سامنا ہے یا آپ فوری خطرے میں ہیں، تو مقامی ایمرجنسی سروسز سے رابطہ کریں یا فوری طبی دیکھ بھال حاصل کریں۔';
      case 'es': return 'Si estás experimentando una emergencia médica o estás en peligro inmediato, ponte en contacto con los servicios de emergencia locales o busca atención médica urgente.';
      case 'fr': return 'Si vous rencontrez une urgence médicale ou si vous êtes en danger immédiat, contactez les services d\'urgence locaux ou demandez des soins médicaux urgents.';
      case 'de': return 'Wenn Sie einen medizinischen Notfall haben oder sich in unmittelbarer Gefahr befinden, wenden Sie sich an den örtlichen Notdienst oder suchen Sie dringend medizinische Hilfe auf.';
      case 'pt': return 'Se estiver passando por uma emergência médica ou estiver em perigo imediato, entre em contato com os serviços de emergência locais ou procure atendimento médico urgente.';
      case 'it': return 'Se stai riscontrando un\'emergenza medica o sei in pericolo immediato, contatta i servizi di emergenza locali o cerca assistenza medica urgente.';
      case 'zh': return '如果您遇到突发医疗紧急情况或处于直接危险之中，请联系当地紧急救援服务部门或寻求紧急医疗服务。';
      case 'ja': return '医療上の緊急事態が発生している場合、または差し迫った危険がある場合は、地元の救急サービスに連絡するか、至急医療機関を受診してください。';
      case 'ko': return '의료 응급 상황을 겪고 있거나 즉각적인 위험에 처한 경우 현지 응급 서비스에 연락하거나 즉시 의료 진료를 받으세요.';
      case 'ar': return 'إذا كنت تواجه حالة طوارئ طبية أو كنت في خطر فوري، فاتصل بخدمات الطوارئ المحلية أو اطلب الرعاية الطبية العاجلة.';
      default: return 'If you are experiencing a medical emergency or are in immediate danger, contact local emergency services or seek urgent medical care.';
    }
  }

  String get goToHotlineBtn {
    switch (locale.languageCode) {
      case 'hi': return 'हॉटलाइन पर जाएँ';
      case 'te': return 'హాట్‌లైన్‌కు వెళ్లండి';
      case 'ta': return 'ஹॉटலைனுக்குச் செல்லவும்';
      case 'kn': return 'ಹಾಟ್‌ಲೈನ್‌ಗೆ ಹೋಗಿ';
      case 'ml': return 'ഹോട്ട്‌ലൈനിലേക്ക് പോകുക';
      case 'bn': return 'হটলাইনে যান';
      case 'mr': return 'हॉटलाइनवर जा';
      case 'gu': return 'હોટલાઇન પર જાઓ';
      case 'pa': return 'ਹੌਟਲਾਈਨ \'ਤੇ ਜਾਓ';
      case 'ur': return 'ہاٹ لائن پر جائیں';
      case 'es': return 'Ir a línea de ayuda';
      case 'fr': return 'Aller à la ligne d\'assistance';
      case 'de': return 'Zur Hotline gehen';
      case 'pt': return 'Ir para a linha de apoio';
      case 'it': return 'Vai alla linea diretta';
      case 'zh': return '前往热线';
      case 'ja': return 'ホットラインへ';
      case 'ko': return '핫라인으로 이동';
      case 'ar': return 'الانتقال إلى الخط الساخن';
      default: return 'Go to Hotline';
    }
  }



  // Help Center
  String get howCanWeHelpTitle {
    switch (locale.languageCode) {
      case 'hi': return 'हम आपकी क्या मदद कर सकते हैं?';
      case 'te': return 'మేము ఎలా సహాయపడగలము?';
      case 'ta': return 'நாங்கள் எவ்வாறு உதவ முடியும்?';
      case 'kn': return 'ನಾವು ಹೇಗೆ ಸಹಾಯ ಮಾಡಬಹುದು?';
      case 'ml': return 'ഞങ്ങൾക്ക് എങ്ങനെ സഹായിക്കാനാകും?';
      case 'bn': return 'আমরা কীভাবে সাহায্য করতে পারি?';
      case 'mr': return 'आम्ही कशी मदत करू शकतो?';
      case 'gu': return 'અમે કેવી રીતે મદદ કરી શકીએ?';
      case 'pa': return 'ਅਸੀਂ ਕਿਵੇਂ ਮਦਦ ਕਰ ਸਕਦੇ ਹਾਂ?';
      case 'ur': return 'ہم کیا مدد کر سکتے ہیں؟';
      case 'es': return '¿Cómo podemos ayudarte?';
      case 'fr': return 'Comment pouvons-nous vous aider ?';
      case 'de': return 'Wie können wir helfen?';
      case 'pt': return 'Como podemos ajudar?';
      case 'it': return 'Come possiamo aiutarti?';
      case 'zh': return '需要什么帮助？';
      case 'ja': return 'どのようなご用件でしょうか？';
      case 'ko': return '무엇을 도와드릴까요?';
      case 'ar': return 'كيف يمكننا المساعدة؟';
      default: return 'How can we help?';
    }
  }

  String get helpCenterHeaderDesc {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion और इसकी सुविधाओं के बारे में आम सवालों के जवाब पाएं।';
      case 'te': return 'CareCompanion మరియు దాని ఫీచర్ల గురించి సాధారణ ప్రశ్నలకు సమాధానాలను కనుగొనండి.';
      case 'ta': return 'CareCompanion மற்றும் அதன் அம்சங்கள் பற்றிய பொதுவான கேள்விகளுக்கான பதில்களைக் கண்டறியவும்.';
      case 'kn': return 'CareCompanion ಮತ್ತು ಅದರ ವೈಶಿಷ್ಟ್ಯಗಳ ಕುರಿತು ಸಾಮಾನ್ಯ ಪ್ರಶ್ನೆಗಳಿಗೆ ಉತ್ತರಗಳನ್ನು ಹುಡುಕಿ.';
      case 'ml': return 'CareCompanion-നെയും അതിന്റെ സവിശേഷതകളെയും കുറിച്ചുള്ള സാധാരണ ചോദ്യങ്ങൾക്ക് ഉത്തരം കണ്ടെത്തുക.';
      case 'bn': return 'CareCompanion এবং এর সাধারণ বৈশিষ্ট্য সম্পর্কে সাধারণ প্রশ্নের উত্তর খুঁজুন।';
      case 'mr': return 'CareCompanion आणि त्यातील वैशिष्ट्यांबद्दलच्या सामान्य प्रश्नांची उत्तरे शोधा.';
      case 'gu': return 'CareCompanion અને તેની સુવિધાઓ વિશેના સામાન્ય પ્રશ્નોના જવાબો શોધો.';
      case 'pa': return 'CareCompanion ਅਤੇ ਇਸਦੀਆਂ ਵਿਸ਼ੇਸ਼ਤਾਵਾਂ ਬਾਰੇ ਆਮ ਸਵਾਲਾਂ ਦੇ ਜਵਾਬ ਲੱਭੋ।';
      case 'ur': return 'CareCompanion اور اس کی خصوصیات کے بارے میں عام سوالات کے جوابات حاصل کریں۔';
      case 'es': return 'Encuentra respuestas a preguntas frecuentes sobre CareCompanion y sus funciones.';
      case 'fr': return 'Trouvez des réponses aux questions fréquentes sur CareCompanion et ses fonctionnalités.';
      case 'de': return 'Finden Sie Antworten auf häufige Fragen zu CareCompanion und seinen Funktionen.';
      case 'pt': return 'Encontre respostas para perguntas frequentes sobre o CareCompanion e seus recursos.';
      case 'it': return 'Trova risposte alle domande frequenti su CareCompanion e le sue funzionalità.';
      case 'zh': return '查找有关 CareCompanion 及其功能的常见问题的解答。';
      case 'ja': return 'CareCompanion とその機能に関するよくある質問の回答をご覧ください。';
      case 'ko': return 'CareCompanion 및 해당 기능에 대해 자주 묻는 질문의 답변을 확인하세요.';
      case 'ar': return 'اعثر على إجابات للأسئلة الشائعة حول CareCompanion وميزاته.';
      default: return 'Find answers to common questions about CareCompanion and its features.';
    }
  }

  String get faqTitle {
    switch (locale.languageCode) {
      case 'hi': return 'अक्सर पूछे जाने वाले सवाल';
      case 'te': return 'తరచుగా అడిగే ప్రశ్నలు';
      case 'ta': return 'அடிக்கடி கேட்கப்படும் கேள்விகள்';
      case 'kn': return 'ಪದೇ ಪದೇ ಕೇಳಲಾಗುವ ಪ್ರಶ್ನೆಗಳು';
      case 'ml': return 'പതിവായി ചോദിക്കുന്ന ചോദ്യങ്ങൾ';
      case 'bn': return 'সচরাচর জিজ্ঞাস্য প্রশ্ন';
      case 'mr': return 'सतत विचारले जाणारे प्रश्न';
      case 'gu': return 'વારંવાર પૂછાતા પ્રશ્નો';
      case 'pa': return 'ਅਕਸਰ ਪੁੱਛੇ ਜਾਂਦੇ ਸਵਾਲ';
      case 'ur': return 'اکثر پوچھے گئے سوالات';
      case 'es': return 'Preguntas frecuentes';
      case 'fr': return 'Foire aux questions';
      case 'de': return 'Häufig gestellte Fragen';
      case 'pt': return 'Perguntas frequentes';
      case 'it': return 'Domande frequenti';
      case 'zh': return '常见问题';
      case 'ja': return 'よくある質問';
      case 'ko': return '자주 묻는 질문';
      case 'ar': return 'الأسئلة الشائعة';
      default: return 'Frequently Asked Questions';
    }
  }



  String get faqEmergencyDesc {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion कोई आपातकालीन चिकित्सा सेवा नहीं है। जब तत्काल चिकित्सा की आवश्यकता हो तो अपनी स्थानीय आपातकालीन सेवा से संपर्क करें या नजदीकी आपातकालीन विभाग में जाएँ।';
      case 'te': return 'CareCompanion అనేది అత్యవసర వైద్య సేవ కాదు. తక్షణ వైద్య సంరక్షణ అవసరమైనప్పుడు మీ స్థానిక అత్యవసర సేవను సంప్రదించండి లేదా సమీపంలోని అత్యవసర విభాగానికి వెళ్లండి.';
      case 'ta': return 'CareCompanion என்பது அவசர மருத்துவ சேவை அல்ல. உடனடி மருத்துவ கவனிப்பு தேவைப்படும்போது உங்கள் உள்ளூர் அவசர சேவையைத் தொடர்பு கொள்ளவும் அல்லது அருகிலுள்ள அவசர சிகிச்சைப் பிரிவுக்குச் செல்லவும்.';
      case 'kn': return 'CareCompanion ತುರ್ತು ವೈದ್ಯಕೀಯ ಸೇವೆಯಲ್ಲ. ತಕ್ಷಣದ ವೈದ್ಯಕೀಯ ಗಮನ ಅಗತ್ಯವಿದ್ದಾಗ ನಿಮ್ಮ ಸ್ಥಳೀಯ ತುರ್ತು ಸೇವೆಯನ್ನು ಸಂಪರ್ಕಿಸಿ ಅಥವಾ ಹತ್ತಿರದ ತುರ್ತು ವಿಭಾಗಕ್ಕೆ ಹೋಗಿ.';
      case 'ml': return 'CareCompanion ഒരു എമർജൻസി മെഡിക്കൽ സർവീസല്ല. ഉടനടി വൈദ്യസഹായം ആവശ്യമുള്ളപ്പോൾ നിങ്ങളുടെ പ്രാദേശിക എമർജൻസി സർവീസുമായി ബന്ധപ്പെടുക അല്ലെങ്കിൽ അടുത്തുള്ള എമർജൻസി വിഭാഗത്തിലേക്ക് പോകുക.';
      case 'bn': return 'CareCompanion কোনো জরুরি চিকিৎসা সেবা নয়। তাৎক্ষণিক চিকিৎসার প্রয়োজন হলে স্থানীয় জরুরি পরিষেবার সাথে যোগাযোগ করুন বা নিকটস্থ জরুরি বিভাগে যান।';
      case 'mr': return 'CareCompanion ही आणीबाणीची वैद्यकीय सेवा नाही. जेव्हा त्वरित वैद्यकीय मदतीची आवश्यकता असेल तेव्हा तुमच्या स्थानिक आणीबाणी सेवेशी संपर्क साधा किंवा जवळच्या आणीबाणी विभागात जा.';
      case 'gu': return 'CareCompanion એ ઇમરજન્સી મેડિકલ સર્વિસ નથી. જ્યારે તાત્કાલિક તબીબી સંભાળની જરૂર હોય ત્યારે તમારી સ્થાનિક કટોકટી સેવાનો સંપર્ક કરો અથવા નજીકના ઇમરજન્સી વિભાગમાં જાવ.';
      case 'pa': return 'CareCompanion ਇੱਕ ਐਮਰਜੈਂਸੀ ਡਾਕਟਰੀ ਸੇਵਾ ਨਹੀਂ ਹੈ। ਜਦੋਂ ਤੁਰੰਤ ਡਾਕਟਰੀ ਦੇਖਭਾਲ ਦੀ ਲੋੜ ਹੋਵੇ ਤਾਂ ਆਪਣੀ ਸਥਾਨਕ ਐਮਰਜੈਂਸੀ ਸੇਵਾ ਨਾਲ ਸੰਪਰਕ ਕਰੋ ਜਾਂ ਨਜ਼ਦੀਕੀ ਐਮਰਜੈਂਸੀ ਵਿਭਾਗ ਵਿੱਚ ਜਾਓ।';
      case 'ur': return 'CareCompanion کوئی ایمرجنسی طبی سروس نہیں ہے۔ جب فوری طبی توجہ کی ضرورت ہو تو اپنی مقامی ایمرجنسی سروس سے رابطہ کریں یا قریبی ایمرجنسی ڈیپارٹمنٹ میں جائیں।';
      case 'es': return 'CareCompanion no es un servicio médico de emergencia. Ponte en contacto con tu servicio de emergencia local o ve al departamento de emergencias más cercano cuando se requiera atención médica inmediata.';
      case 'fr': return 'CareCompanion n\'est pas un service médical d\'urgence. Contactez votre service d\'urgence local ou rendez-vous au service d\'urgence le plus proche lorsqu\'une attention médicale immédiate est requise.';
      case 'de': return 'CareCompanion ist kein medizinischer Notdienst. Wenden Sie sich an Ihren örtlichen Notdienst oder suchen Sie die nächstgelegene Notaufnahme auf, wenn Sie sofortige medizinische Hilfe benötigen.';
      case 'pt': return 'O CareCompanion não é um serviço médico de emergência. Entre em contato com o serviço de emergência local ou vá ao pronto-socorro mais próximo quando for necessária atenção médica imediata.';
      case 'it': return 'CareCompanion non è un servizio medico di emergenza. Contatta il servizio di emergenza locale o recati al pronto soccorso più vicino quando è necessaria un\'assistenza medica immediata.';
      case 'zh': return 'CareCompanion 不是紧急医疗服务机构。当需要立即就医时，请联系当地紧急救援服务机构或前往最近的急诊科。';
      case 'ja': return 'CareCompanion は救急医療サービスではありません。至急の医療処置が必要な場合は、地元の救急サービスに連絡するか、最寄りの救急外来を受診してください。';
      case 'ko': return 'CareCompanion은 응급 의료 서비스가 아닙니다. 즉각적인 치료가 필요한 경우 local 응급 서비스에 연락하거나 가장 가까운 응급실로 가십시오.';
      case 'ar': return 'CareCompanion ليس خدمة طوارئ طبية. اتصل بخدمة الطوارئ المحلية أو توجه إلى أقرب قسم طوارئ عندما تتطلب الحالة عناية طبية فورية.';
      default: return 'CareCompanion is not an emergency medical service. Contact your local emergency service or go to the nearest emergency department when immediate medical attention is required.';
    }
  }



  String get stillNeedHelpDesc {
    switch (locale.languageCode) {
      case 'hi': return 'यदि आपके पास प्रश्न हैं या अतिरिक्त सहायता की आवश्यकता है तो सेटिंग्स में हमसे संपर्क करें देखें।';
      case 'te': return 'మీకు ప్రశ్నలు ఉంటే లేదా అదనపు మద్దతు అవసరమైతే సెట్టింగ్‌లలో మమ్మల్ని సంప్రదించండి విభాగాన్ని సందర్శించండి.';
      case 'ta': return 'உங்களுக்கு கேள்விகள் இருந்தால் அல்லது கூடுதல் ஆதரவு தேவைப்பட்டால் அமைப்புகளில் எங்களைத் தொடர்பு கொள்ளவும் பகுதிக்குச் செல்லவும்.';
      case 'kn': return 'ನಿಮಗೆ ಪ್ರಶ್ನೆಗಳಿದ್ದರೆ ಅಥವಾ ಹೆಚ್ಚುವರಿ ಬೆಂಬಲ ಅಗತ್ಯವಿದ್ದರೆ ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ನಮ್ಮನ್ನು ಸಂಪರ್ಕಿಸಿ ಗೆ ಭೇಟಿ ನೀಡಿ.';
      case 'ml': return 'ചോദ്യങ്ങളുണ്ടെങ്കിലോ കൂടുതൽ പിന്തുണ ആവശ്യമുണ്ടെങ്കിലോ ക്രമീകരണങ്ങളിലെ ഞങ്ങളെ ബന്ധപ്പെടുക സന്ദർശിക്കുക.';
      case 'bn': return 'প্রশ্ন থাকলে বা অতিরিক্ত সহায়তার প্রয়োজন হলে সেটিংসে আমাদের সাথে যোগাযোগ করুন দেখুন।';
      case 'mr': return 'तुमच्याकडे प्रश्न असल्यास किंवा अतिरिक्त समर्थनाची आवश्यकता असल्यास सेटिंग्जमध्ये आमच्याशी संपर्क साधा पहा.';
      case 'gu': return 'જો તમારી પાસે પ્રશ્નો હોય અથવા વધારાના સપોર્ટની જરૂર હોય તો સેટિંગ્સમાં અમારો સંપર્ક કરો ની મુલાકાત લો.';
      case 'pa': return 'ਜੇਕਰ ਤੁਹਾਡੇ ਕੋਈ ਸਵਾਲ ਹਨ ਜਾਂ ਵਾਧੂ ਸਹਾਇਤਾ ਦੀ ਲੋੜ ਹੈ ਤਾਂ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਸਾਡੇ ਨਾਲ ਸੰਪਰਕ ਕਰੋ \'ਤੇ ਜਾਓ।';
      case 'ur': return 'اگر آپ کے پاس سوالات ہیں یا مزید مدد کی ضرورت ہے تو سیٹنگز میں ہم سے رابطہ کریں دیکھیں۔';
      case 'es': return 'Visita Contáctanos en Configuración si tienes preguntas o necesitas soporte adicional.';
      case 'fr': return 'Consultez Contactez-nous dans les Paramètres si vous avez des questions ou besoin d\'une assistance supplémentaire.';
      case 'de': return 'Besuchen Sie Kontaktieren Sie uns in den Einstellungen, wenn Sie Fragen haben oder zusätzliche Hilfe benötigen.';
      case 'pt': return 'Visite Fale conosco nas Configurações se tiver dúvidas ou precisar de suporte adicional.';
      case 'it': return 'Visita Contattaci in Impostazioni se hai domande o hai bisogno di ulteriore supporto.';
      case 'zh': return '如果您有疑问或需要额外支持，请访问设置中的“联系我们”。';
      case 'ja': return 'ご質問やその他のサポートが必要な場合は、設定の「お問い合わせ」をご覧ください。';
      case 'ko': return '질문이 있거나 추가 도움이 필요한 경우 설정에서 문의하기를 방문하세요.';
      case 'ar': return 'تفضل بزيارة اتصل بنا في الإعدادات إذا كانت لديك أسئلة أو تحتاج إلى دعم إضافي.';
      default: return 'Visit Contact Us in Settings if you have questions or need additional support.';
    }
  }

  String get backToSettingsBtn {
    switch (locale.languageCode) {
      case 'hi': return 'सेटिंग्स पर वापस जाएं';
      case 'te': return 'సెట్టింగ్‌లకు తిరిగి వెళ్లండి';
      case 'ta': return 'அமைப்புகளுக்குத் திரும்புக';
      case 'kn': return 'ಸೆಟ್ಟಿಂಗ್‌ಗಳಿಗೆ ಹಿಂತಿರುಗಿ';
      case 'ml': return 'ക്രമീകരണങ്ങളിലേക്ക് മടങ്ങുക';
      case 'bn': return 'সেটিংসে ফিরে যান';
      case 'mr': return 'सेटिंग्जवर परत जा';
      case 'gu': return 'સેટિંગ્સ પર પાછા જાઓ';
      case 'pa': return 'ਸੈਟਿੰਗਾਂ \'ਤੇ ਵਾਪਸ ਜਾਓ';
      case 'ur': return 'سیٹنگز پر واپس جائیں';
      case 'es': return 'Volver a Configuración';
      case 'fr': return 'Retour aux Paramètres';
      case 'de': return 'Zurück zu den Einstellungen';
      case 'pt': return 'Voltar para Configurações';
      case 'it': return 'Torna alle Impostazioni';
      case 'zh': return '返回设置';
      case 'ja': return '設定に戻る';
      case 'ko': return '설정으로 돌아가기';
      case 'ar': return 'العودة إلى الإعدادات';
      default: return 'Back to Settings';
    }
  }

  // Water Intake






  String get amountHint {
    switch (locale.languageCode) {
      case 'hi': return 'जैसे 300';
      case 'te': return 'ఉదా. 300';
      case 'ta': return 'எ.கா. 300';
      case 'kn': return 'ಉದಾ. 300';
      case 'ml': return 'ഉദാ. 300';
      case 'bn': return 'যেমন ৩০০';
      case 'mr': return 'उदा. ३००';
      case 'gu': return 'દા.ત. 300';
      case 'pa': return 'ਜਿਵੇਂ 300';
      case 'ur': return 'مثلاً 300';
      case 'es': return 'ej. 300';
      case 'fr': return 'ex. 300';
      case 'de': return 'z. B. 300';
      case 'pt': return 'ex. 300';
      case 'it': return 'es. 300';
      case 'zh': return '例如 300';
      case 'ja': return '例: 300';
      case 'ko': return '예: 300';
      case 'ar': return 'مثال: 300';
      default: return 'e.g. 300';
    }
  }

  String get addBtn {
    switch (locale.languageCode) {
      case 'hi': return 'जोड़ें';
      case 'te': return 'జత చేయండి';
      case 'ta': return 'சேர்க்கவும்';
      case 'kn': return 'ಸೇರಿಸಿ';
      case 'ml': return 'ചേർക്കുക';
      case 'bn': return 'যোগ করুন';
      case 'mr': return 'जोडा';
      case 'gu': return 'ઉમેરો';
      case 'pa': return 'ਜੋੜੋ';
      case 'ur': return 'شامل کریں';
      case 'es': return 'Añadir';
      case 'fr': return 'Ajouter';
      case 'de': return 'Hinzufügen';
      case 'pt': return 'Adicionar';
      case 'it': return 'Aggiungi';
      case 'zh': return '添加';
      case 'ja': return '追加';
      case 'ko': return '추가';
      case 'ar': return 'إضافة';
      default: return 'Add';
    }
  }





  String todayWaterEntriesCount(int count) {
    final entryStr = count == 1 ? 'entry' : 'entries';
    switch (locale.languageCode) {
      case 'hi': return 'आज $count प्रविष्टि दर्ज की गई';
      case 'te': return 'ఈ రోజు $count ఎంట్రీలు నమోదు చేయబడ్డాయి';
      case 'ta': return 'இன்று $count பதிவுகள் செய்யப்பட்டன';
      case 'kn': return 'ಇಂದು $count ನಮೂದುಗಳು ದಾಖಲಾಗಿವೆ';
      case 'ml': return 'ഇന്ന് $count രേഖപ്പെടുത്തലുകൾ നടന്നു';
      case 'bn': return 'আজ $count টি এন্ট্রি রেকর্ড করা হয়েছে';
      case 'mr': return 'आज $count नोंदी केल्या';
      case 'gu': return 'આજે $count એન્ટ્રીઓ નોંધાઈ';
      case 'pa': return 'ਅੱਜ $count ਇੰਦਰਾਜ਼ ਦਰਜ ਕੀਤੇ ਗਏ';
      case 'ur': return 'آج $count اینٹریز لاگ ہوئیں';
      case 'es': return '$count registros hoy';
      case 'fr': return '$count entrées enregistrées aujourd\'hui';
      case 'de': return 'Heute $count Einträge protokolliert';
      case 'pt': return '$count registros hoje';
      case 'it': return '$count registrazioni oggi';
      case 'zh': return '今日已记录 $count 条';
      case 'ja': return '本日は $count 件記録されました';
      case 'ko': return '오늘 $count개의 기록이 저장됨';
      case 'ar': return 'تم تسجيل $count من الإدخالات اليوم';
      default: return '$count $entryStr logged today';
    }
  }



  String get enterCustomAmountBtn {
    switch (locale.languageCode) {
      case 'hi': return 'कस्टम मात्रा दर्ज करें';
      case 'te': return 'కస్టమ్ పరిమాణాన్ని ఎంటర్ చేయండి';
      case 'ta': return 'தனிப்பயன் அளவை உள்ளிடவும்';
      case 'kn': return 'ಅಗತ್ಯ ಪ್ರಮಾಣವನ್ನು ನಮೂದಿಸಿ';
      case 'ml': return 'ഇഷ്‌ടാനുസൃത അളവ് നൽകുക';
      case 'bn': return 'কাস্টম পরিমাণ লিখুন';
      case 'mr': return 'कस्टम प्रमाण प्रविष्ट करा';
      case 'gu': return 'કસ્ટમ જથ્થો દાખલ કરો';
      case 'pa': return 'ਕਸਟਮ ਮਾਤਰਾ ਦਰਜ ਕਰੋ';
      case 'ur': return 'کسٹم مقدار درج کریں';
      case 'es': return 'Ingresar cantidad personalizada';
      case 'fr': return 'Saisir une quantité personnalisée';
      case 'de': return 'Benutzerdefinierten Betrag eingeben';
      case 'pt': return 'Inserir quantidade personalizada';
      case 'it': return 'Inserisci quantità personalizzata';
      case 'zh': return '输入自定义量';
      case 'ja': return 'カスタム量を入力';
      case 'ko': return '직접 입력';
      case 'ar': return 'إدخال كمية مخصصة';
      default: return 'Enter Custom Amount';
    }
  }

  String get noWaterEntriesTitle {
    switch (locale.languageCode) {
      case 'hi': return 'अभी तक पानी की कोई प्रविष्टि नहीं';
      case 'te': return 'ఇంకా నీటి ఎంట్రీలు లేవు';
      case 'ta': return 'இன்னும் நீர் பதிவுகள் இல்லை';
      case 'kn': return 'ಇನ್ನೂ ಯಾವುದೇ ನೀರಿನ ನಮೂದುಗಳಿಲ್ಲ';
      case 'ml': return 'ഇതുവരെ ജല രേഖപ്പെടുത്തലുകളൊന്നുമില്ല';
      case 'bn': return 'এখনও কোনো জলের এন্ট্রি নেই';
      case 'mr': return 'अजून कोणतीही पाण्याची नोंद नाही';
      case 'gu': return 'હજુ સુધી પાણીની કોઈ એન્ટ્રી નથી';
      case 'pa': return 'ਹਾਲੇ ਤੱਕ ਪਾਣੀ ਦਾ ਕੋਈ ਇੰਦਰਾਜ਼ ਨਹੀਂ';
      case 'ur': return 'ابھی تک پانی کی کوئی اینٹری نہیں';
      case 'es': return 'Aún no hay registros de agua';
      case 'fr': return 'Aucune entrée d\'eau pour le moment';
      case 'de': return 'Noch keine Wassereinträge';
      case 'pt': return 'Nenhum registro de água ainda';
      case 'it': return 'Nessuna registrazione di acqua ancora';
      case 'zh': return '暂无饮水记录';
      case 'ja': return '水分補給の記録がまだありません';
      case 'ko': return '아직 물 기록이 없습니다';
      case 'ar': return 'لا توجد إدخالات ماء حتى الآن';
      default: return 'No water entries yet';
    }
  }

  String get noWaterEntriesDesc {
    switch (locale.languageCode) {
      case 'hi': return 'आपके पानी के सेवन का रिकॉर्ड यहाँ दिखाई देगा।';
      case 'te': return 'మీ నీటి వినియోగ రికార్డులు ఇక్కడ కనిపిస్తాయి.';
      case 'ta': return 'உங்கள் நீர் அருந்திய பதிவுகள் இங்கே தோன்றும்.';
      case 'kn': return 'ನಿಮ್ಮ ನೀರಿನ ಸೇವನೆಯ ವಿವರಗಳು ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತವೆ.';
      case 'ml': return 'നിങ്ങളുടെ ജല ഉപഭോഗ രേഖകൾ ഇവിടെ കാണാം.';
      case 'bn': return 'আপনার জল পানের রেকর্ড এখানে প্রদর্শিত হবে।';
      case 'mr': return 'तुमच्या पाण्याचे रेकॉर्ड येथे दिसतील.';
      case 'gu': return 'તમારા પાણીના સેવનના રેકોર્ડ અહીં દેખાશે.';
      case 'pa': return 'ਤੁਹਾਡੇ ਪਾਣੀ ਦੇ ਸੇਵਨ ਦੇ ਰਿਕਾਰਡ ਇੱਥੇ ਦਿਖਾਈ ਦੇਣਗੇ।';
      case 'ur': return 'آپ کے پانی پینے کے ریکارڈ یہاں دکھائی دیں گے۔';
      case 'es': return 'Tus registros de consumo de agua aparecerán aquí.';
      case 'fr': return 'Vos enregistrements de consommation d\'eau apparaîtront ici.';
      case 'de': return 'Ihre Wasseraufnahme-Aufzeichnungen werden hier angezeigt.';
      case 'pt': return 'Seus registros de consumo de água aparecerão aqui.';
      case 'it': return 'I tuoi record di assunzione di acqua appariranno qui.';
      case 'zh': return '您的饮水记录将显示在这里。';
      case 'ja': return '水分補給の記録がここに表示されます。';
      case 'ko': return '수분 섭취 기록이 여기에 표시됩니다.';
      case 'ar': return 'ستظهر سجلات تناول الماء الخاصة بك هنا.';
      default: return 'Your water intake records will appear here.';
    }
  }

  String get historySectionTitle {
    switch (locale.languageCode) {
      case 'hi': return 'इतिहास';
      case 'te': return 'చరిత్ర';
      case 'ta': return 'வரலாறு';
      case 'kn': return 'ಇತಿಹಾಸ';
      case 'ml': return 'ചരിത്രം';
      case 'bn': return 'ইতিহাস';
      case 'mr': return 'इतिहास';
      case 'gu': return 'ઇતિહાસ';
      case 'pa': return 'ਇਤਿਹਾਸ';
      case 'ur': return 'ہسٹری';
      case 'es': return 'Historial';
      case 'fr': return 'Historique';
      case 'de': return 'Verlauf';
      case 'pt': return 'Histórico';
      case 'it': return 'Cronologia';
      case 'zh': return '历史记录';
      case 'ja': return '履歴';
      case 'ko': return '기록';
      case 'ar': return 'السجل';
      default: return 'History';
    }
  }
  String get reviewPreviousBreastHealthAssessments {
    switch (locale.languageCode) {
      case 'hi': return 'अपने पिछले स्तन स्वास्थ्य आकलन की समीक्षा करें।';
      case 'te': return 'మీ మునుపటి రొమ్ము ఆరోగ్య మూల్యాంకనాలను సమీక్షించండి.';
      case 'ta': return 'உங்கள் முந்தைய மார்பக சுகாதார மதிப்பீடுகளை மதிப்பாய்வு செய்யவும்.';
      case 'kn': return 'ನಿಮ್ಮ ಹಿಂದಿನ ಸ್ತನ ಆರೋಗ್ಯ ಮೌಲ್ಯಮಾಪನಗಳನ್ನು ಪರಿಶೀಲಿಸಿ.';
      case 'ml': return 'നിങ്ങളുടെ മുൻകാല സ്തന ആരോഗ്യ വിലയിരുത്തലുകൾ അവലോകനം ചെയ്യുക.';
      case 'bn': return 'আপনার পূর্ববর্তী স্তন স্বাস্থ্য মূল্যায়ন পর্যালোচনা করুন।';
      case 'mr': return 'तुमच्या मागील स्तन आरोग्य मूल्यांकनांचे पुनरावलोकन करा.';
      case 'gu': return 'તમારા અગાઉના સ્તન સ્વાસ્થ્ય મૂલ્યાંકનોની સમીક્ષા કરો.';
      case 'pa': return 'ਆਪਣੇ ਪਿਛਲੇ ਛਾਤੀ ਦੀ ਸਿਹਤ ਦੇ ਮਲਾਂਕਣਾਂ ਦੀ ਸਮੀਖਿਆ ਕਰੋ।';
      case 'ur': return 'اپنی پچھلی چھاتی کی صحت کے ارزایابی کا جائزہ لیں۔';
      case 'es': return 'Revisa tus evaluaciones de salud mamaria anteriores.';
      case 'fr': return 'Passez en revue vos évaluations précédentes de la santé des seins.';
      case 'de': return 'Überprüfen Sie Ihre vorherigen Brustgesundheitsuntersuchungen.';
      case 'pt': return 'Revise suas avaliações de saúde das mamas anteriores.';
      case 'it': return 'Rivedi le tue precedenti valutazioni della salute del seno.';
      case 'zh': return '回顾以往的乳房健康评估。';
      case 'ja': return '過去の乳房健康チェック結果を確認します。';
      case 'ko': return '이전 유방 건강 평가를 검토하세요.';
      case 'ar': return 'مراجعة تقييمات صحة الثدي السابقة.';
      default: return 'Review your previous breast health assessments.';
    }
  }

  String get reviewPreviousMoodCheckIns {
    switch (locale.languageCode) {
      case 'hi': return 'अपनी पिछली मूड जांच और भावनात्मक कल्याण प्रविष्टियों की समीक्षा करें।';
      case 'te': return 'మీ మునుపటి మానసిక స్థితి మరియు భావోద్వేగ క్షేమ ఎంట్రీలను సమీక్షించండి.';
      case 'ta': return 'உங்கள் முந்தைய மனநிலை சோதனைகள் மற்றும் உணர்ச்சி நல்வாழ்வு பதிவுகளை மதிப்பாய்வு செய்யவும்.';
      case 'kn': return 'ನಿಮ್ಮ ಹಿಂದಿನ ಮನಸ್ಥಿತಿ ಪರಿಶೀಲನೆಗಳು ಮತ್ತು ಭಾವನಾತ್ಮಕ ಕ್ಷೇಮ ನಮೂದುಗಳನ್ನು ಪರಿಶೀಲಿಸಿ.';
      case 'ml': return 'നിങ്ങളുടെ മുൻകാല മാനസികനില പരിശോധനകളും വൈകാരിക ക്ഷേമ രേഖപ്പെടുത്തലുകളും അവലോകനം ചെയ്യുക.';
      case 'bn': return 'আপনার পূর্ববর্তী মেজাজ পরীক্ষা এবং মানসিক সুস্থতার এন্ট্রি পর্যালোচনা করুন।';
      case 'mr': return 'तुमच्या मागील मूड तपासण्या आणि भावनिक वेलबीइंग नोंदींचे पुनरावलोकन करा.';
      case 'gu': return 'તમારા અગાઉના મૂડ ચેક-ઈન્સ અને ભાવનાત્મક સુખાકારી એન્ટ્રીઓની સમીક્ષા કરો.';
      case 'pa': return 'ਆਪਣੀ ਪਿਛਲੀ ਮੂਡ ਜਾਂਚ ਅਤੇ ਭਾਵਨਾਤਮਕ ਭਲਾਈ ਇੰਦਰਾਜ਼ਾਂ ਦੀ ਸਮੀਖਿਆ ਕਰੋ।';
      case 'ur': return 'اپنی پچھلی موڈ کی جانچ اور جذباتی بہبود کے اندراحات کا جائزہ لیں۔';
      case 'es': return 'Revisa tus chequeos de estado de ánimo y entradas de bienestar emocional anteriores.';
      case 'fr': return 'Passez en revue vos bilans d\'humeur et vos entrées de bien-être émotionnel précédents.';
      case 'de': return 'Überprüfen Sie Ihre vorherigen Stimmungseinträge und das emotionale Wohlbefinden.';
      case 'pt': return 'Revise suas verificações de humor e registros de bem-estar emocional anteriores.';
      case 'it': return 'Rivedi i tuoi controlli dell\'umore e le registrazioni del benessere emotivo precedenti.';
      case 'zh': return '回顾以往的心情记录和情绪健康状况。';
      case 'ja': return '過去の気分チェックや感情面のウェルビーイング記録を確認します。';
      case 'ko': return '이전 기분 점검 및 감정 웰빙 기록을 검토하세요.';
      case 'ar': return 'مراجعة عمليات التحقق من المزاج وسجلات العافية العاطفية السابقة.';
      default: return 'Review your previous mood check-ins and emotional wellbeing entries.';
    }
  }

  String get reviewSymptomsRecorded {
    switch (locale.languageCode) {
      case 'hi': return 'अपने द्वारा दर्ज किए गए लक्षणों और उनके विवरण का अवलोकन करें।';
      case 'te': return 'మీరు నమోదు చేసిన లక్షణాలు మరియు వాటి వివరాలను సమీక్షించండి.';
      case 'ta': return 'நீங்கள் பதிவு செய்த அறிகுறிகள் மற்றும் அவற்றின் விவரங்களை மதிப்பாய்வு செய்யவும்.';
      case 'kn': return 'ನೀವು ದಾಖಲಿಸಿದ ರೋಗಲಕ್ಷಣಗಳು ಮತ್ತು ಅವುಗಳ ವಿವರಗಳನ್ನು ಪರಿಶೀಲಿಸಿ.';
      case 'ml': return 'നിങ്ങൾ രേഖപ്പെടുത്തിയ ലക്ഷണങ്ങളും അവയുടെ വിവരങ്ങളും അവലോകനം ചെയ്യുക.';
      case 'bn': return 'আপনার রেকর্ড করা লক্ষণ এবং সেগুলির বিবরণ পর্যালোচনা করুন।';
      case 'mr': return 'तुम्ही नोंदवलेली लक्षणे आणि त्यांचे तपशील पुनरावलोकन करा.';
      case 'gu': return 'તમે રેકોર્ડ કરેલા લક્ષણો અને તેમની વિગતોની સમીક્ષા કરો.';
      case 'pa': return 'ਆਪਣੇ ਦਰਜ ਕੀਤੇ ਲੱਛਣਾਂ ਅਤੇ ਉਨ੍ਹਾਂ ਦੇ ਵੇਰਵਿਆਂ ਦੀ ਸਮੀਖਿਆ ਕਰੋ।';
      case 'ur': return 'اپنی درج کردہ علامات اور ان کی تفصیلات کا جائزہ لیں۔';
      case 'es': return 'Revisa los síntomas que has registrado y sus detalles.';
      case 'fr': return 'Passez en revue les symptômes que vous avez enregistrés et leurs détails.';
      case 'de': return 'Überprüfen Sie die von Ihnen aufgezeichneten Symptome und deren Details.';
      case 'pt': return 'Revise os sintomas registrados e seus detalhes.';
      case 'it': return 'Rivedi i sintomi registrati e i relativi dettagli.';
      case 'zh': return '查看已记录的症状及其详细信息。';
      case 'ja': return '記録された症状とその詳細を確認します。';
      case 'ko': return '기록된 증상 및 상세 내용을 검토하세요.';
      case 'ar': return 'مراجعة الأعراض التي قمت بتسجيلها وتفاصيلها.';
      default: return 'Review the symptoms you have recorded and their details.';
    }
  }

  String get reviewWaterIntakeRecords {
    switch (locale.languageCode) {
      case 'hi': return 'समय के साथ अपने पानी के सेवन के रिकॉर्ड और दैनिक जलयोजन की समीक्षा करें।';
      case 'te': return 'కాలక్రమేణా మీ నీటి సేకరణ రికార్డులు మరియు రోజువారీ ఆర్ద్రీకరణను సమీక్షించండి.';
      case 'ta': return 'காலப்போக்கில் உங்கள் நீர் அருந்திய பதிவுகள் மற்றும் தினசரி நீரேற்றத்தை மதிப்பாய்வு செய்யவும்.';
      case 'kn': return 'ಕಾಲಕ್ರಮೇಣ ನಿಮ್ಮ ನೀರಿನ ಸೇವನೆಯ ವಿವರಗಳು ಮತ್ತು ದೈನಂದಿನ ಹೈಡ್ರೇಶನ್ ಪರಿಶೀಲಿಸಿ.';
      case 'ml': return 'കാലക്രമേണ നിങ്ങളുടെ ജല ഉപഭോഗ രേഖകളും പ്രതിദിന ഹൈഡ്രേഷനും അവലോകനം ചെയ്യുക.';
      case 'bn': return 'সময়ের সাথে সাথে আপনার জল পানের রেকর্ড এবং দৈনিক হাইড্রেশন পর্যালোচনা করুন।';
      case 'mr': return 'कालावधीनुसार तुमच्या पाण्याचे रेकॉर्ड आणि दैनंदिन हायड्रेशनचे पुनरावलोकन करा.';
      case 'gu': return 'સમય જતાં તમારા પાણીના સેવનના રેકોર્ડ્સ અને દૈનિક હાઇડ્રેશનની સમીક્ષા કરો.';
      case 'pa': return 'ਸਮੇਂ ਦੇ ਨਾਲ ਆਪਣੇ ਪਾਣੀ ਦੇ ਸੇਵਨ ਦੇ ਰਿਕਾਰਡ ਅਤੇ ਰੋਜ਼ਾਨਾ ਹਾਈਡ੍ਰੇਸ਼ਨ ਦੀ ਸਮੀਖਿਆ ਕਰੋ।';
      case 'ur': return 'وقت کے ساتھ ساتھ اپنے پانی پینے کے ریکارڈ اور روزانہ کی ہائیڈریشن کا جائزہ لیں۔';
      case 'es': return 'Revisa tus registros de consumo de agua e hidratación diaria a lo largo del tiempo.';
      case 'fr': return 'Passez en revue vos enregistrements de consommation d\'eau et d\'hydratation quotidienne au fil du temps.';
      case 'de': return 'Überprüfen Sie Ihre Wasseraufnahme-Aufzeichnungen und die tägliche Flüssigkeitszufuhr im Laufe der Zeit.';
      case 'pt': return 'Revise seus registros de consumo de água e hidratação diária ao longo do tempo.';
      case 'it': return 'Rivedi i tuoi record di assunzione di acqua e l\'idratazione giornaliera nel tempo.';
      case 'zh': return '查看一段时间内您的饮水记录和每日补水情况。';
      case 'ja': return 'これまでの水分補給記録と毎日の水分摂取状況を確認します。';
      case 'ko': return '시간에 따른 수분 섭취 기록 및 일일 수분 공급 상태를 검토하세요.';
      case 'ar': return 'مراجعة سجلات تناول الماء والترطيب اليومي بمرور الوقت.';
      default: return 'Review your water intake records and daily hydration over time.';
    }
  }

  String get reviewMedicinesAndIntakeHistory {
    switch (locale.languageCode) {
      case 'hi': return 'अपनी दवाओं और सेवन के इतिहास की समीक्षा करें।';
      case 'te': return 'మీ మందులు మరియు సేవన చరిత్రను సమీక్షించండి.';
      case 'ta': return 'உங்கள் மருந்துகள் மற்றும் உட்கொள்ளல் வரலாற்றை மதிப்பாய்வு செய்யவும்.';
      case 'kn': return 'ನಿಮ್ಮ ಔಷಧಿಗಳು ಮತ್ತು ಸೇವನೆಯ ಇತಿಹಾಸವನ್ನು ಪರಿಶೀಲಿಸಿ.';
      case 'ml': return 'നിങ്ങളുടെ മരുന്നുകളും അവ കഴിച്ചതിന്റെ ചരിത്രവും അവലോകനം ചെയ്യുക.';
      case 'bn': return 'আপনার ওষুধ এবং সেবনের ইতিহাস পর্যালোচনা করুন।';
      case 'mr': return 'तुमची औषधे आणि सेवनाच्या इतिहासाचे पुनरावलोकन करा.';
      case 'gu': return 'તમારી દવાઓ અને સેવનના ઇતિહાસની સમીક્ષા કરો.';
      case 'pa': return 'ਆਪਣੀਆਂ ਦਵਾਈਆਂ ਅਤੇ ਸੇਵਨ ਦੇ ਇਤਿਹਾਸ ਦੀ ਸਮੀਖਿਆ ਕਰੋ।';
      case 'ur': return 'اپنی ادویات اور ان کے استعمال کی ہسٹری کا جائزہ لیں۔';
      case 'es': return 'Revisa tus medicamentos e historial de tomas.';
      case 'fr': return 'Passez en revue vos médicaments et l\'historique des prises.';
      case 'de': return 'Überprüfen Sie Ihre Medikamente und den Einnahmeverlauf.';
      case 'pt': return 'Revise seus medicamentos e histórico de ingestão.';
      case 'it': return 'Rivedi i tuoi farmaci e la cronologia delle assunzioni.';
      case 'zh': return '查看您的药物和服药历史记录。';
      case 'ja': return '服薬中の薬と摂取履歴を確認します。';
      case 'ko': return '약물 및 복용 기록을 검토하세요.';
      case 'ar': return 'مراجعة أدويتك وسجل تناولها.';
      default: return 'Review your medicines and intake history.';
    }
  }

  String get reviewBreathingExercisesAndSoothingActivities {
    switch (locale.languageCode) {
      case 'hi': return 'अपने साँस लेने के अभ्यास और आरामदायक गतिविधियों की समीक्षा करें।';
      case 'te': return 'మీ శ్వాస వ్యాయామాలు మరియు ఉపశమన కార్యకలాపాలను సమీక్షించండి.';
      case 'ta': return 'உங்கள் மூச்சுப் பயிற்சிகள் மற்றும் இனிமையான செயல்பாடுகளை மதிப்பாய்வு செய்யவும்.';
      case 'kn': return 'ನಿಮ್ಮ ಉಸಿರಾಟದ ವ್ಯಾಯಾಮಗಳು ಮತ್ತು ಪ್ರಶಾಂತಗೊಳಿಸುವ ಚಟುವಟಿಕೆಗಳನ್ನು ಪರಿಶೀಲಿಸಿ.';
      case 'ml': return 'നിങ്ങളുടെ ശ്വസന വ്യായാമങ്ങളും ആശ്വാസപ്രദമായ പ്രവർത്തനങ്ങളും അവലോകനം ചെയ്യുക.';
      case 'bn': return 'আপনার শ্বাস-প্রশ্বাসের ব্যায়াম এবং আরামদায়ক ক্রিয়াকলাপগুলি পর্যালোচনা করুন।';
      case 'mr': return 'तुमचे श्वासोच्छवासाचे व्यायाम आणि आरामदायी हालचालींचे पुनरावलोकन करा.';
      case 'gu': return 'તમારી શ્વાસની કસરતો અને શાંત પ્રવૃત્તિઓની સમીક્ષા કરો.';
      case 'pa': return 'ਆਪਣੇ ਸਾਹ ਲੈਣ ਦੇ ਅਭਿਆਸਾਂ ਅਤੇ ਆਰਾਮਦਾਇਕ ਗਤੀਵਿਧੀਆਂ ਦੀ ਸਮੀਖਿਆ ਕਰੋ।';
      case 'ur': return 'اپنی سانس کی مشقوں اور سکون بخش سرگرمیوں کا جائزہ لیں۔';
      case 'es': return 'Revisa tus ejercicios de respiración y actividades relajantes.';
      case 'fr': return 'Passez en revue vos exercices de respiration et activités apaisantes.';
      case 'de': return 'Überprüfen Sie Ihre Atemübungen und beruhigenden Aktivitäten.';
      case 'pt': return 'Revise seus exercícios de respiração e atividades relaxantes.';
      case 'it': return 'Rivedi i tuoi esercizi di respirazione e le attività rilassanti.';
      case 'zh': return '查看您的呼吸练习和舒缓放松活动。';
      case 'ja': return '呼吸法のエクササイズやリラックスアクティビティを確認します。';
      case 'ko': return '호흡 운동 및 진정 활동을 검토하세요.';
      case 'ar': return 'مراجعة تمارين التنفس والأنشطة المهدئة.';
      default: return 'Review your breathing exercises and soothing activities.';
    }
  }

  String get waterIntakeRecordsAppearHere {
    switch (locale.languageCode) {
      case 'hi': return 'आपके पानी के सेवन के रिकॉर्ड यहाँ दिखाई देंगे।';
      case 'te': return 'మీ నీటి వినియోగ రికార్డులు ఇక్కడ కనిపిస్తాయి.';
      case 'ta': return 'உங்கள் நீர் அருந்திய பதிவுகள் இங்கே தோன்றும்.';
      case 'kn': return 'ನಿಮ್ಮ ನೀರಿನ ಸೇವನೆಯ ವಿವರಗಳು ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತವೆ.';
      case 'ml': return 'നിങ്ങളുടെ ജല ഉപഭോഗ രേഖകൾ ഇവിടെ കാണാം.';
      case 'bn': return 'আপনার জল পানের রেকর্ড এখানে প্রদর্শিত হবে।';
      case 'mr': return 'तुमच्या पाण्याचे रेकॉर्ड येथे दिसतील.';
      case 'gu': return 'તમારા પાણીના સેવનના રેકોર્ડ અહીં દેખાશે.';
      case 'pa': return 'ਤੁਹਾਡੇ ਪਾਣੀ ਦੇ ਸੇਵਨ ਦੇ ਰਿਕਾਰਡ ਇੱਥੇ ਦਿਖਾਈ ਦੇਣਗੇ।';
      case 'ur': return 'آپ کے پانی پینے کے ریکارڈ یہاں دکھائی دیں گے۔';
      case 'es': return 'Tus registros de consumo de agua aparecerán aquí.';
      case 'fr': return 'Vos enregistrements de consommation d\'eau apparaîtront ici.';
      case 'de': return 'Ihre Wasseraufnahme-Aufzeichnungen werden hier angezeigt.';
      case 'pt': return 'Seus registros de consumo de água aparecerão aqui.';
      case 'it': return 'I tuoi record di assunzione di acqua appariranno qui.';
      case 'zh': return '您的饮水记录将显示在这里。';
      case 'ja': return '水分補給の記録がここに表示されます。';
      case 'ko': return '수분 섭취 기록이 여기에 표시됩니다.';
      case 'ar': return 'ستظهر سجلات تناول الماء الخاصة بك هنا.';
      default: return 'Your water intake records will appear here.';
    }
  }

  String get mentalWellbeingTitle {
    switch (locale.languageCode) {
      case 'hi': return 'मानसिक स्वास्थ्य';
      case 'te': return 'మానసిక క్షేమం';
      case 'ta': return 'மன நல்வாழ்வு';
      case 'kn': return 'ಮಾನಸಿಕ ಕ್ಷೇಮ';
      case 'ml': return 'മാനസിക സൗഖ്യം';
      case 'bn': return 'মানসিক সুস্থতা';
      case 'mr': return 'मानसिक वेलबीइंग';
      case 'gu': return 'માનસિક વેલબીઇંગ';
      case 'pa': return 'ਮਾਨਸਿਕ ਭਲਾਈ';
      case 'ur': return 'ذہنی بہبود';
      case 'es': return 'Bienestar mental';
      case 'fr': return 'Bien-être mental';
      case 'de': return 'Mentales Wohlbefinden';
      case 'pt': return 'Bem-estar mental';
      case 'it': return 'Benessere mentale';
      case 'zh': return '身心健康';
      case 'ja': return 'メンタルウェルビーイング';
      case 'ko': return '정신 웰빙';
      case 'ar': return 'العافية النفسية';
      default: return 'Mental Wellbeing';
    }
  }

  String get dailyMoodCheckIn {
    switch (locale.languageCode) {
      case 'hi': return 'दैनिक मूड जांच';
      case 'te': return 'రోజువారీ మూడ్ చెక్-ఇన్';
      case 'ta': return 'தினசரி மனநிலை சோதனை';
      case 'kn': return 'ದೈನಂದಿನ ಮನಸ್ಥಿತಿ ತಪಾಸಣೆ';
      case 'ml': return 'പ്രതിദിന മൂഡ് ചെക്ക്-ഇൻ';
      case 'bn': return 'দৈনিক মেজাজ চেক-ইন';
      case 'mr': return 'दैनंदिन मूड चेक-इन';
      case 'gu': return 'દૈનિક મૂડ ચેક-ઇન';
      case 'pa': return 'ਰੋਜ਼ਾਨਾ ਮੂਡ ਚੈੱਕ-ਇਨ';
      case 'ur': return 'روزانہ موڈ کا جائزہ';
      case 'es': return 'Chequeo de estado de ánimo diario';
      case 'fr': return 'Bilan d\'humeur quotidien';
      case 'de': return 'Täglicher Stimmungs-Check-in';
      case 'pt': return 'Verificação diária de humor';
      case 'it': return 'Check-in giornaliero dell\'umore';
      case 'zh': return '每日心情打卡';
      case 'ja': return '毎日の気分チェックイン';
      case 'ko': return '일일 기분 체크인';
      case 'ar': return 'تسجيل المزاج اليومي';
      default: return 'Daily Mood Check-in';
    }
  }

  String get selfCareRemindersTitle {
    switch (locale.languageCode) {
      case 'hi': return 'आत्म-देखभाल अनुस्मारक';
      case 'te': return 'స్వీయ-సంరక్షణ రిమైండర్‌లు';
      case 'ta': return 'சுய பராமரிப்பு நினைவூட்டல்கள்';
      case 'kn': return 'ಸ್ವಯಂ-ಆರೈಕೆ ಜ್ಞಾಪನೆಗಳು';
      case 'ml': return 'സ്വയം പരിചരണ ഓർമ്മപ്പെടുത്തലുകൾ';
      case 'bn': return 'স্ব-যত্নের রিমাইন্ডার';
      case 'mr': return 'स्वतःची काळजी घेण्याचे स्मरणपत्रे';
      case 'gu': return 'સ્વ-સંભાળ રિમાઇન્ડર્સ';
      case 'pa': return 'ਸਵੈ-ਦੇਖਭਾਲ ਦੇ ਰੀਮਾਈਂਡਰ';
      case 'ur': return 'خود کی دیکھ بھال کی یاد دہانیاں';
      case 'es': return 'Recordatorios de autocuidado';
      case 'fr': return 'Rappels de soins personnels';
      case 'de': return 'Erinnerungen zur Selbstfürsorge';
      case 'pt': return 'Lembretes de autocuidado';
      case 'it': return 'Promemoria di cura di sé';
      case 'zh': return '自我护理提醒';
      case 'ja': return 'セルフケアリマインダー';
      case 'ko': return '자가 관리 미리 알림';
      case 'ar': return 'تذكيرات الرعاية الذاتية';
      default: return 'Self-Care Reminders';
    }
  }

  // ---------------------------------------------------------------------------
  // PRIVACY POLICY & TERMS OF SERVICE
  // ---------------------------------------------------------------------------

  String get privacyIntroSubtitle {
    switch (locale.languageCode) {
      case 'hi': return 'यह नीति बताती है कि CareCompanion कौन सी जानकारी संभालता है और इसका उपयोग कैसे किया जाता है।';
      case 'te': return 'CareCompanion ఏ సమాచారాన్ని నివరిస్తుందో మరియు అది యాప్‌లో ఎలా ఉపయోగించబడుతుందో ఈ విధానం వివరిస్తుంది.';
      case 'ta': return 'CareCompanion எந்தத் தகவலைக் கையாள்கிறது மற்றும் பயன்பாட்டில் அது எவ்வாறு பயன்படுத்தப்படுகிறது என்பதை இந்தக் கொள்கை விளக்குகிறது.';
      case 'kn': return 'CareCompanion ಯಾವ ಮಾಹಿತಿಯನ್ನು ನಿರ್ವಹಿಸುತ್ತದೆ ಮತ್ತು ಅದನ್ನು ಅಪ್ಲಿಕೇಶನ್‌ನಲ್ಲಿ ಹೇಗೆ ಬಳಸಲಾಗುತ್ತದೆ ಎಂಬುದನ್ನು ಈ ನೀತಿಯು ವಿವರಿಸುತ್ತದೆ.';
      case 'ml': return 'CareCompanion ഏത് വിവരമാണ് കൈകാര്യം ചെയ്യുന്നത് എന്നും അത് ആപ്പിൽ എങ്ങനെ ഉപയോഗിക്കുന്നു എന്നും ഈ നയം വ്യക്തമാക്കുന്നു.';
      case 'bn': return 'এই নীতিটি ব্যাখ্যা করে CareCompanion কী তথ্য পরিচালনা করে এবং কীভাবে তা ব্যবহৃত হয়।';
      case 'mr': return 'हे धोरण स्पष्ट करते की CareCompanion कोणती माहिती हाताळते आणि ती कशी वापरली जाते.';
      case 'gu': return 'આ નીતિ સ્પષ્ટ કરે છે કે CareCompanion કઈ માહિતી સંભાળે છે અને તેનો ઉપયોગ કેવી રીતે થાય છે.';
      case 'pa': return 'ਇਹ ਨੀਤੀ ਦੱਸਦੀ ਹੈ ਕਿ CareCompanion ਕਿਹੜੀ ਜਾਣਕਾਰੀ ਸੰਭਾਲਦਾ ਹੈ ਅਤੇ ਇਸਦੀ ਵਰਤੋਂ ਕਿਵੇਂ ਹੁੰਦੀ ਹੈ।';
      case 'ur': return 'یہ پالیسی بتاتی ہے کہ CareCompanion کون سی معلومات سنبھالتا ہے اور ایپ میں کیسے استعمال ہوتی ہے۔';
      case 'es': return 'Esta política explica qué información maneja CareCompanion y cómo se utiliza.';
      case 'fr': return 'Cette politique explique quelles informations CareCompanion traite et comment elles sont utilisées.';
      case 'de': return 'Diese Richtlinie erklärt, welche Informationen CareCompanion verarbeitet und wie sie verwendet werden.';
      case 'pt': return 'Esta política explica quais informações o CareCompanion manipula e como são usadas.';
      case 'it': return 'Questa informativa spiega quali informazioni gestisce CareCompanion e come vengono utilizzate.';
      case 'zh': return '本政策解释了 CareCompanion 处理哪些信息以及如何在应用中使用这些信息。';
      case 'ja': return '本ポリシーは、CareCompanion が扱う情報とその使用方法について説明します。';
      case 'ko': return '이 정책은 CareCompanion이 처리하는 정보와 앱 내 사용 방법을 설명합니다.';
      case 'ar': return 'تشرح هذه السياسة المعلومات التي يتعامل معها CareCompanion وكيفية استخدامها.';
      default: return 'This policy explains what information CareCompanion handles and how it is used within the app.';
    }
  }

  String get privacySection1Title {
    switch (locale.languageCode) {
      case 'hi': return 'जानकारी जो हम एकत्र करते हैं';
      case 'te': return 'మేము సేకరించే సమాచారం';
      case 'ta': return 'நாங்கள் சேகரிக்கும் தகவல்கள்';
      case 'kn': return 'ನಾವು ಸಂಗ್ರಹಿಸುವ ಮಾಹಿತಿ';
      case 'ml': return 'ഞങ്ങൾ ശേഖരിക്കുന്ന വിവരങ്ങൾ';
      case 'bn': return 'আমরা যে তথ্য সংগ্রহ করি';
      case 'mr': return 'आम्ही गोळा करतो ती माहिती';
      case 'gu': return 'અમે એકત્રિત કરીએ છીએ તે માહિતી';
      case 'pa': return 'ਜਾਣਕਾਰੀ ਜੋ ਅਸੀਂ ਇਕੱਠੀ ਕਰਦੇ ਹਾਂ';
      case 'ur': return 'معلومات جو ہم اکٹھا کرتے ہیں';
      case 'es': return 'Información que recopilamos';
      case 'fr': return 'Informations que nous collectons';
      case 'de': return 'Informationen, die wir sammeln';
      case 'pt': return 'Informações que coletamos';
      case 'it': return 'Informazioni che raccogliamo';
      case 'zh': return '我们收集的信息';
      case 'ja': return '収集する情報';
      case 'ko': return '수집하는 정보';
      case 'ar': return 'المعلومات التي نجمعها';
      default: return 'Information We Collect';
    }
  }

  String get privacySection1Content {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion आपके नाम, आयु, रक्त समूह और वैकल्पिक ईमेल पते सहित ऐप का उपयोग करते समय प्रदान की जाने वाली जानकारी एकत्र कर सकता है।';
      case 'te': return 'CareCompanion యాప్‌ని ఉపయోగిస్తున్నప్పుడు మీ పేరు, వయస్సు, బ్లడ్ గ్రూప్ మరియు ఐచ్ఛిక ఇమెయిల్‌తో సహా మీరు అందించే సమాచారాన్ని సేకరించవచ్చు.';
      case 'ta': return 'CareCompanion பயன்பாட்டைப் பயன்படுத்தும் போது உங்கள் பெயர், வயது, இரத்த வகை மற்றும் விருப்ப மின்னஞ்சல் முகவரி உட்பட நீங்கள் வழங்கும் தகவலைச் சேகரிக்கலாம்.';
      case 'kn': return 'CareCompanion ನಿಮ್ಮ ಹೆಸರು, ವಯಸ್ಸು, ರಕ್ತದ ಗುಂಪು ಮತ್ತು ಐಚ್ಛಿಕ ಇಮೇಲ್ ಸೇರಿದಂತೆ ಅಪ್ಲಿಕೇಶನ್ ಬಳಸುವಾಗ ನೀವು ನೀಡುವ ಮಾಹಿತಿಯನ್ನು ಸಂಗ್ರಹಿಸಬಹುದು.';
      case 'ml': return 'ആപ്പ് ഉപയോഗിക്കുമ്പോൾ നിങ്ങളുടെ പേര്, വയസ്സ്, ബ്ലഡ് ഗ്രൂപ്പ്, ഐച്ഛിക ഇമെയിൽ വിലാസം എന്നിവ ഉൾപ്പെടെയുള്ള വിവരങ്ങൾ CareCompanion ശേഖരിച്ചേക്കാം.';
      case 'bn': return 'CareCompanion আপনার নাম, বয়স, রক্তের গ্রুপ এবং ঐচ্ছিক ইমেল ঠিকানাসহ অ্যাপ ব্যবহারের সময় প্রদত্ত তথ্য সংগ্রহ করতে পারে।';
      case 'mr': return 'CareCompanion वापरताना तुम्ही दिलेली माहिती जसे की नाव, वय, रक्तगट आणि ऐच्छिक ईमेल गोळा करू शकते.';
      case 'gu': return 'CareCompanion તમારું નામ, ઉંમર, બ્લડ ગ્રૂપ અને વૈકલ્પિક ઇમેઇલ સહિત ઉપયોગ કરતી વખતે તમે આપો છો તે માહિતી એકત્રિત કરી શકે છે.';
      case 'pa': return 'CareCompanion ਐਪ ਦੀ ਵਰਤੋਂ ਕਰਦੇ ਸਮੇਂ ਤੁਹਾਡੇ ਵੱਲੋਂ ਦਿੱਤੀ ਜਾਣਕਾਰੀ ਜਿਵੇਂ ਕਿ ਨਾਮ, ਉਮਰ, ਬਲੱਡ ਗਰੁੱਪ ਅਤੇ ਈਮੇਲ ਇਕੱਠੀ ਕਰ ਸਕਦਾ ਹੈ।';
      case 'ur': return 'CareCompanion آپ کا نام، عمر، بلڈ گروپ اور اختیاری ای میل ایڈریس سمیت ایپ استعمال کرتے وقت فراہم کردہ معلومات حاصل کر سکتا ہے۔';
      case 'es': return 'CareCompanion puede recopilar información que proporcione al usar la aplicación, incluyendo nombre, edad, grupo sanguíneo e email opcional.';
      case 'fr': return 'CareCompanion peut collecter les informations que vous fournissez lors de l\'utilisation de l\'application (nom, âge, groupe sanguin, email facultatif).';
      case 'de': return 'CareCompanion kann Informationen erfassen, die Sie bei der Nutzung angeben, einschließlich Name, Alter, Blutgruppe und optionaler E-Mail-Adresse.';
      case 'pt': return 'O CareCompanion pode coletar informações fornecidas ao usar o aplicativo, incluindo nome, idade, tipo sanguíneo e e-mail opcional.';
      case 'it': return 'CareCompanion può raccogliere le informazioni fornite durante l\'uso dell\'app, inclusi nome, età, gruppo sanguigno e email opzionale.';
      case 'zh': return 'CareCompanion 可能会收集您在使用应用时提供的信息，包括姓名、年龄、血型和可选的电子邮件地址。';
      case 'ja': return 'CareCompanion は、アプリ利用時に提供された氏名、年齢、血液型、任意メールアドレスなどの情報を収集する場合があります。';
      case 'ko': return 'CareCompanion은 이름, 연령, 혈액형, 선택적 이메일을 포함하여 앱 사용 시 제공하는 정보를 수집할 수 있습니다.';
      case 'ar': return 'قد يجمع CareCompanion المعلومات التي تقدمها عند استخدام التطبيق، بما في ذلك الاسم والعمر وفصيلة الدم والبريد الإلكتروني الاختياري.';
      default: return 'CareCompanion may collect information that you provide when using the app, including your name, age, blood group, and optional email address. The app may also store information that you choose to provide through features such as breast health assessments and mental wellbeing check-ins.';
    }
  }

  String get privacySection2Title {
    switch (locale.languageCode) {
      case 'hi': return 'आपकी जानकारी का उपयोग कैसे किया जाता है';
      case 'te': return 'మీ సమాచారాన్ని మేము ఎలా ఉపయోగిస్తాము';
      case 'ta': return 'உங்கள் தகவலை நாங்கள் எவ்வாறு பயன்படுத்துகிறோம்';
      case 'kn': return 'ನಿಮ್ಮ ಮಾಹಿತಿಯನ್ನು ನಾವು ಹೇಗೆ ಬಳಸುತ್ತೇವೆ';
      case 'ml': return 'നിങ്ങളുടെ വിവരങ്ങൾ ഞങ്ങൾ എങ്ങനെ ഉപയോഗിക്കുന്നു';
      case 'bn': return 'আমরা কীভাবে আপনার তথ্য ব্যবহার করি';
      case 'mr': return 'आम्ही तुमची माहिती कशी वापरतो';
      case 'gu': return 'અમે તમારી માહિતીનો ઉપયોગ કેવી રીતે કરીએ છીએ';
      case 'pa': return 'ਅਸੀਂ ਤੁਹਾਡੀ ਜਾਣਕਾਰੀ ਦੀ ਵਰਤੋਂ ਕਿਵੇਂ ਕਰਦੇ ਹਾਂ';
      case 'ur': return 'ہم آپ کی معلومات کا استعمال کیسے کرتے ہیں';
      case 'es': return 'Cómo usamos su información';
      case 'fr': return 'Comment nous utilisons vos informations';
      case 'de': return 'Wie wir Ihre Informationen verwenden';
      case 'pt': return 'Como usamos suas informações';
      case 'it': return 'Come utilizziamo le tue informazioni';
      case 'zh': return '我们如何使用您的信息';
      case 'ja': return '情報の使用方法';
      case 'ko': return '정보 이용 목적';
      case 'ar': return 'كيف نستخدم معلوماتك';
      default: return 'How We Use Your Information';
    }
  }

  String get privacySection2Content {
    switch (locale.languageCode) {
      case 'hi': return 'प्रदान की गई जानकारी का उपयोग आपके CareCompanion अनुभव को सहायता और व्यक्तिगत बनाने के लिए किया जाता है।';
      case 'te': return 'మీ CareCompanion అనుభవాన్ని మెరుగుపరచడానికి మరియు వ్యక్తిగతీకరించడానికి మీరు అందించిన సమాచారం ఉపయోగపడుతుంది.';
      case 'ta': return 'உங்கள் CareCompanion அனுபவத்தை ஆதரிக்கவும் தனிப்பயனாக்கவும் நீங்கள் வழங்கும் தகவல்கள் பயன்படுகின்றன.';
      case 'kn': return 'ನಿಮ್ಮ CareCompanion ಅನುಭವವನ್ನು ಬೆಂಬಲಿಸಲು ಮತ್ತು ವೈಯಕ್ತೀಕರಿಸಲು ನೀವು ನೀಡಿದ ಮಾಹಿತಿಯನ್ನು ಬಳಸಲಾಗುತ್ತದೆ.';
      case 'ml': return 'നിങ്ങളുടെ CareCompanion അനുഭവം പിന്തുണയ്ക്കാനും വ്യക്തിഗതമാക്കാനും നൽകിയ വിവരങ്ങൾ ഉപയോഗിക്കുന്നു.';
      case 'bn': return 'আপনার CareCompanion অভিজ্ঞতাকে ব্যক্তিগতকৃত ও উন্নত করতে আপনার তথ্য ব্যবহৃত হয়।';
      case 'mr': return 'तुमचा CareCompanion अनुभव वैयक्तिकृत आणि सुलभ करण्यासाठी माहितीचा वापर केला जातो.';
      case 'gu': return 'તમારા CareCompanion અનુભવને સમર્થન આપવા અને વ્યક્તિગત કરવા માહિતીનો ઉપયોગ થાય છે.';
      case 'pa': return 'ਤੁਹਾਡੇ CareCompanion ਤਜ਼ਰਬੇ ਨੂੰ ਬਿਹਤਰ ਅਤੇ ਨਿੱਜੀ ਬਣਾਉਣ ਲਈ ਜਾਣਕਾਰੀ ਵਰਤੀ ਜਾਂਦੀ ਹੈ।';
      case 'ur': return 'آپ کی معلومات کو CareCompanion کے تجربے کو سپورٹ اور ذاتی بنانے کے لیے استعمال کیا جاتا ہے۔';
      case 'es': return 'La información proporcionada se utiliza para apoyar y personalizar su experiencia en CareCompanion.';
      case 'fr': return 'Les informations fournies sont utilisées pour personnaliser et améliorer votre expérience sur CareCompanion.';
      case 'de': return 'Die angegebenen Informationen dienen dazu, Ihre CareCompanion-Erfahrung zu unterstützen und zu personalisieren.';
      case 'pt': return 'As informações fornecidas são usadas para apoiar e personalizar sua experiência no CareCompanion.';
      case 'it': return 'Le informazioni fornite servono a personalizzare e migliorare la tua esperienza su CareCompanion.';
      case 'zh': return '您提供的信息用于支持和个性化您的 CareCompanion 体验。';
      case 'ja': return '提供された情報は、CareCompanion での体験をサポートおよびパーソナライズするために使用されます。';
      case 'ko': return '제공된 정보는 CareCompanion 경험을 지원하고 맞춤화하는 데 사용됩니다.';
      case 'ar': return 'تُستخدم المعلومات التي تقدمها لدعم وتخصيص تجربتك في CareCompanion.';
      default: return 'The information you provide is used to support and personalize your CareCompanion experience. For example, profile information can be used to display your account details, while information you provide through wellbeing and breast health features can be used to provide educational guidance within the app.';
    }
  }

  String get privacySection3Title {
    switch (locale.languageCode) {
      case 'hi': return 'स्वास्थ्य और कल्याण संबंधी जानकारी';
      case 'te': return 'ఆరోగ్యం & సంక్షేమ సమాచారం';
      case 'ta': return 'சுகாதாரம் & நல்வாழ்வுத் தகவல்கள்';
      case 'kn': return 'ಆರೋಗ್ಯ ಮತ್ತು ಕ್ಷೇಮ ಮಾಹಿತಿ';
      case 'ml': return 'ആരോഗ്യവും ക്ഷേമവും സംബന്ധിച്ച വിവരങ്ങൾ';
      case 'bn': return 'স্বাস্থ্য ও মানসিক কল্যাণ তথ্য';
      case 'mr': return 'स्वास्थ्य आणि कल्याण माहिती';
      case 'gu': return 'આરોગ્ય અને સુખાકારી માહિતી';
      case 'pa': return 'ਸਿਹਤ ਅਤੇ ਤੰਦਰੁਸਤੀ ਦੀ ਜਾਣਕਾਰੀ';
      case 'ur': return 'صحت اور بہبود کی معلومات';
      case 'es': return 'Información de salud y bienestar';
      case 'fr': return 'Informations de santé et bien-être';
      case 'de': return 'Gesundheits- und Wohlbefinden-Informationen';
      case 'pt': return 'Informações de saúde e bem-estar';
      case 'it': return 'Informazioni su salute e benessere';
      case 'zh': return '健康与福祉信息';
      case 'ja': return '健康とウェルビーイングに関する情報';
      case 'ko': return '건강 및 웰빙 정보';
      case 'ar': return 'معلومات الصحة والرفاهية';
      default: return 'Health & Wellbeing Information';
    }
  }

  String get privacySection3Content {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion एक शैक्षणिक और सहायक मंच है और चिकित्सा निदान प्रदान करने के लिए इस जानकारी का उपयोग नहीं करता है।';
      case 'te': return 'CareCompanion అనేది ఒక విద్యా మరియు సహాయక వేదిక మరియు వైద్య నిర్ధారణలను అందించడానికి ఈ సమాచారాన్ని ఉపయోగించదు.';
      case 'ta': return 'CareCompanion என்பது ஒரு கல்வி மற்றும் ஆதரவு தளமாகும், மேலும் மருத்துவ நோயறிதலை வழங்க இந்தத் தகவலைப் பயன்படுத்தாது.';
      case 'kn': return 'CareCompanion ಶೈಕ್ಷಣಿಕ ಮತ್ತು ಬೆಂಬಲ ವೇದಿಕೆಯಾಗಿದೆ ಮತ್ತು ವೈದ್ಯಕೀಯ ರೋಗನಿರ್ಣಯವನ್ನು ಒದಗಿಸಲು ಈ ಮಾಹಿತಿಯನ್ನು ಬಳಸುವುದಿಲ್ಲ.';
      case 'ml': return 'CareCompanion ഒരു വിദ്യാഭ്യാസപരവും പിന്തുണ നൽകുന്നതുമായ പ്ലാറ്റ്‌ഫോമാണ്, മെഡിക്കൽ രോഗനിർണയം നൽകാൻ ഈ വിവരങ്ങൾ ഉപയോഗിക്കുന്നില്ല.';
      case 'bn': return 'CareCompanion একটি শিক্ষামূলক এবং সহায়ক প্ল্যাটফর্ম এবং চিকিৎসা নির্ণয় প্রদানে এটি ব্যবহার করে না।';
      case 'mr': return 'CareCompanion हे शैक्षणिक आणि सहाय्यक प्लॅटफॉर्म आहे आणि वैद्यकीय निदानासाठी या माहितीचा वापर करत नाही.';
      case 'gu': return 'CareCompanion એ શૈક્ષણિક અને સહાયક મંચ છે અને તબીબી નિદાન માટે આ માહિતીનો ઉપયોગ કરતું નથી.';
      case 'pa': return 'CareCompanion ਇੱਕ ਵਿਦਿਅਕ ਅਤੇ ਸਹਾਇਕ ਪਲੇਟਫਾਰਮ ਹੈ ਅਤੇ ਡਾਕਟਰੀ ਨਿਦਾਨ ਲਈ ਇਸਦੀ ਵਰਤੋਂ ਨਹੀਂ ਕਰਦਾ।';
      case 'ur': return 'CareCompanion ایک تعلیمی اور معاون پلیٹ فارم ہے اور طبی تشخیص کے لیے اس معلومات کا استعمال نہیں کرتا۔';
      case 'es': return 'CareCompanion es una plataforma educativa y de apoyo y no utiliza esta información para proporcionar un diagnóstico médico.';
      case 'fr': return 'CareCompanion est une plateforme éducative et de soutien et n\'utilise pas ces informations pour fournir un diagnostic médical.';
      case 'de': return 'CareCompanion ist eine Bildungs- und Unterstützungsplattform und nutzt diese Daten nicht für medizinische Diagnosen.';
      case 'pt': return 'O CareCompanion é uma plataforma educacional e de apoio e não usa essas informações para diagnóstico médico.';
      case 'it': return 'CareCompanion è una piattaforma educativa e di supporto e non utilizza tali informazioni per diagnosi mediche.';
      case 'zh': return 'CareCompanion 是一个教育和支持平台，不会使用此信息来提供医疗诊断。';
      case 'ja': return 'CareCompanion は教育およびサポートのためのプラットフォームであり、本情報を医療診断の目的に使用しません。';
      case 'ko': return 'CareCompanion은 교육 및 지원 플랫폼이며 의학적 진단을 제공하는 데 이 정보를 사용하지 않습니다.';
      case 'ar': return 'CareCompanion هو منصة تعليمية وداعمة ولا يستخدم هذه المعلومات تقديم تشخيص طبي.';
      default: return 'Some CareCompanion features allow you to enter information about your breast health, wellbeing, symptoms, or other personal experiences. You choose whether to provide this information. CareCompanion is an educational and supportive platform and does not use this information to provide a medical diagnosis.';
    }
  }

  String get privacySection4Title {
    switch (locale.languageCode) {
      case 'hi': return 'आपका डेटा कैसे संग्रहीत किया जाता है';
      case 'te': return 'మీ డేటా ఎలా నిల్వ చేయబడుతుంది';
      case 'ta': return 'உங்கள் தரவு எவ்வாறு சேமிக்கப்படுகிறது';
      case 'kn': return 'ನಿಮ್ಮ ಡೇಟಾವನ್ನು ಹೇಗೆ ಸಂಗ್ರಹಿಸಲಾಗುತ್ತದೆ';
      case 'ml': return 'നിങ്ങളുടെ ഡാറ്റ എങ്ങനെ സൂക്ഷിക്കുന്നു';
      case 'bn': return 'আপনার ডেটা কীভাবে সংরক্ষিত হয়';
      case 'mr': return 'तुमचा डेटा कसा साठवला जातो';
      case 'gu': return 'તમારો ડેટા કેવી રીતે સંગ્રહિત થાય છે';
      case 'pa': return 'ਤੁਹਾਡਾ ਡਾਟਾ ਕਿਵੇਂ ਸਟੋਰ ਕੀਤਾ ਜਾਂਦਾ ਹੈ';
      case 'ur': return 'آپ کا ڈیٹا کیسے اسٹور ہوتا ہے';
      case 'es': return 'Cómo se almacenan sus datos';
      case 'fr': return 'Comment vos données sont stockées';
      case 'de': return 'Wie Ihre Daten gespeichert werden';
      case 'pt': return 'Como seus dados são armazenados';
      case 'it': return 'Come vengono archiviati i tuoi dati';
      case 'zh': return '您的数据如何存储';
      case 'ja': return 'データの保管方法';
      case 'ko': return '보관 및 관리 방법';
      case 'ar': return 'كيفية تخزين بياناتك';
      default: return 'How Your Data Is Stored';
    }
  }

  String get privacySection4Content {
    switch (locale.languageCode) {
      case 'hi': return 'खाता और एप्लिकेशन डेटा Supabase का उपयोग करके सुरक्षित रूप से संग्रहीत किया जा सकता है।';
      case 'te': return 'ఖాతా మరియు అప్లికేషన్ డేటా Supabase ద్వారా సురక్షితంగా నిల్వ చేయబడవచ్చు.';
      case 'ta': return 'கணக்கு மற்றும் பயன்பாட்டுத் தரவு Supabase மூலம் பாதுகாப்பாகச் சேமிக்கப்படலாம்.';
      case 'kn': return 'ಖಾತೆ ಮತ್ತು ಅಪ್ಲಿಕೇಶನ್ ಡೇಟಾವನ್ನು Supabase ಬಳಸಿ ಸಂಗ್ರಹಿಸಬಹುದು.';
      case 'ml': return 'അക്കൗണ്ട്, ആപ്ലിക്കേഷൻ ഡാറ്റ Supabase ഉപയോഗിച്ച് സൂക്ഷിച്ചേക്കാം.';
      case 'bn': return 'অ্যাকাউন্ট এবং অ্যাপ্লিকেশন ডেটা Supabase ব্যবহার করে সংরক্ষিত হতে পারে।';
      case 'mr': return 'खाते आणि अ‍ॅप डेटा Supabase द्वारे सुरक्षितपणे साठवला जाऊ शकतो.';
      case 'gu': return 'ખાતા మరియు એપ્લિકેશન ડેટા Supabase નો ઉપયોગ કરીને સંગ્રહિત થઈ શકે છે.';
      case 'pa': return 'ਖਾਤਾ ਅਤੇ ਐਪਲੀਕੇਸ਼ਨ ਡਾਟਾ Supabase ਰਾਹੀਂ ਸਟੋਰ ਕੀਤਾ ਜਾ ਸਕਦਾ ਹੈ।';
      case 'ur': return 'اکاؤنٹ اور ایپلیکیشن کا ڈیٹا Supabase کے ذریعے محفوظ کیا جا سکتا ہے۔';
      case 'es': return 'Los datos de la cuenta se almacenan mediante Supabase con controles de acceso adecuados.';
      case 'fr': return 'Les données du compte et de l\'application sont stockées via Supabase de manière sécurisée.';
      case 'de': return 'Konto- und Anwendungsdaten können mithilfe von Supabase gespeichert werden.';
      case 'pt': return 'Os dados da conta e do aplicativo podem ser armazenados usando o Supabase.';
      case 'it': return 'I dati dell\'account e dell\'applicazione possono essere archiviati tramite Supabase.';
      case 'zh': return '账户和应用数据可以使用 CareCompanion 使用的后端服务 Supabase 进行存储。';
      case 'ja': return 'アカウントおよびアプリのデータは Supabase を使用して保管されます。';
      case 'ko': return '계정 및 애플리케이션 데이터는 Supabase를 사용하여 안전하게 저장될 수 있습니다.';
      case 'ar': return 'قد يتم تخزين بيانات الحساب والتطبيق باستخدام Supabase، خدمة الخلفية المستخدَمة.';
      default: return 'Account and application data may be stored using Supabase, the backend service used by CareCompanion. Access to stored information is intended to be limited according to the application\'s authentication and database access controls.';
    }
  }

  String get privacySection5Title {
    switch (locale.languageCode) {
      case 'hi': return 'जानकारी साझा करना';
      case 'te': return 'సమాచార మార్పిడి';
      case 'ta': return 'தகவல் பகிர்வு';
      case 'kn': return 'ಮಾಹಿತಿ ಹಂಚಿಕೆ';
      case 'ml': return 'വിവരങ്ങൾ പങ്കിടൽ';
      case 'bn': return 'তথ্য ভাগ করে নেওয়া';
      case 'mr': return 'माहिती सामायिक करणे';
      case 'gu': return 'માહિતી શેરિંગ';
      case 'pa': return 'ਜਾਣਕਾਰੀ ਸਾਂਝੀ ਕਰਨਾ';
      case 'ur': return 'معلومات کا اشتراک';
      case 'es': return 'Uso compartido de información';
      case 'fr': return 'Partage d\'informations';
      case 'de': return 'Weitergabe von Informationen';
      case 'pt': return 'Compartilhamento de informações';
      case 'it': return 'Condivisione delle informazioni';
      case 'zh': return '信息共享';
      case 'ja': return '情報の共有';
      case 'ko': return '정보 공유';
      case 'ar': return 'مشاركة المعلومات';
      default: return 'Information Sharing';
    }
  }

  String get privacySection5Content {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion आपकी व्यक्तिगत जानकारी को ऐप के माध्यम से सार्वजनिक रूप से दृश्यमान नहीं बनाता है।';
      case 'te': return 'CareCompanion మీ వ్యక్తిగత సమాచారాన్ని యాప్ ద్వారా బహిరంగంగా చూపించదు.';
      case 'ta': return 'CareCompanion உங்கள் தனிப்பட்ட தகவலைப் பயன்பாட்டின் மூலம் பகிரங்கமாக வெளிப்படுத்தாது.';
      case 'kn': return 'CareCompanion ನಿಮ್ಮ ವೈಯಕ್ತಿಕ ಮಾಹಿತಿಯನ್ನು ಅಪ್ಲಿಕೇಶನ್ ಮೂಲಕ ಸಾರ್ವಜನಿಕವಾಗಿ ತೋರಿಸುವುದಿಲ್ಲ.';
      case 'ml': return 'CareCompanion നിങ്ങളുടെ വ്യക്തിഗത വിവരങ്ങൾ പരസ്യമായി നൽകുന്നില്ല.';
      case 'bn': return 'CareCompanion আপনার ব্যক্তিগত তথ্য প্রকাশ্যে প্রকাশ করে না।';
      case 'mr': return 'CareCompanion तुमची वैयक्तिक माहिती सार्वजनिक करत नाही.';
      case 'gu': return 'CareCompanion તમારી વ્યક્તિગત માહિતી જાહેર રૂપે બતાવતું નથી.';
      case 'pa': return 'CareCompanion ਤੁਹਾਡੀ ਨਿੱਜੀ ਜਾਣਕਾਰੀ ਨੂੰ ਜਨਤਕ ਤੌਰ \'ਤੇ ਨਹੀਂ ਦਿਖਾਉਂਦਾ।';
      case 'ur': return 'CareCompanion آپ کی ذاتی معلومات کو ایپ کے ذریعے عوامی طور پر ظاہر نہیں کرتا۔';
      case 'es': return 'CareCompanion no hace visible públicamente su información personal a través de la aplicación.';
      case 'fr': return 'CareCompanion ne rend pas vos informations personnelles publiques sur l\'application.';
      case 'de': return 'CareCompanion macht Ihre persönlichen Daten nicht öffentlich sichtbar.';
      case 'pt': return 'O CareCompanion não torna suas informações pessoais visíveis publicamente no aplicativo.';
      case 'it': return 'CareCompanion non rende pubbliche le tue informazioni personali tramite l\'app.';
      case 'zh': return 'CareCompanion 不会故意通过应用公开您的个人信息。';
      case 'ja': return 'CareCompanion は個人情報を第三者に公開することはありません。';
      case 'ko': return 'CareCompanion은 앱을 통해 개인 정보를 공개적으로 노출하지 않습니다.';
      case 'ar': return 'لا يجعل CareCompanion معلوماتك الشخصية مرئية للعامة عبر التطبيق.';
      default: return 'CareCompanion does not intentionally make your personal information publicly visible through the app. Information may be processed by the technical services required to operate the application, such as its backend infrastructure.';
    }
  }

  String get privacySection6Title {
    switch (locale.languageCode) {
      case 'hi': return 'स्थान की जानकारी';
      case 'te': return 'స్థాన సమాచారం';
      case 'ta': return 'இருப்பிடத் தகவல்';
      case 'kn': return 'ಸ್ಥಳದ ಮಾಹಿತಿ';
      case 'ml': return 'ലൊക്കേഷൻ വിവരങ്ങൾ';
      case 'bn': return 'অবস্থান সংক্রান্ত তথ্য';
      case 'mr': return 'स्थान माहिती';
      case 'gu': return 'સ્થાન માહિતી';
      case 'pa': return 'ਸਥਾਨ ਦੀ ਜਾਣਕਾਰੀ';
      case 'ur': return 'مقام کی معلومات';
      case 'es': return 'Información de ubicación';
      case 'fr': return 'Informations de localisation';
      case 'de': return 'Standortinformationen';
      case 'pt': return 'Informações de localização';
      case 'it': return 'Informazioni sulla posizione';
      case 'zh': return '位置信息';
      case 'ja': return '位置情報';
      case 'ko': return '위치 정보';
      case 'ar': return 'معلومات الموقع';
      default: return 'Location Information';
    }
  }

  String get privacySection6Content {
    switch (locale.languageCode) {
      case 'hi': return 'स्थान पहुंच वैकल्पिक है। यदि सक्षम किया जाता है, तो इसका उपयोग नजदीकी स्वास्थ्य सुविधाओं या आपातकालीन केंद्रों को खोजने में किया जा सकता है।';
      case 'te': return 'స్థాన ప్రాప్యత ఐచ్ఛికం. అనుమతిస్తే, సమీపంలోని ఆరోగ్య సంరక్షణ సౌకర్యాలను కనుగొనడానికి ఇది ఉపయోగపడుతుంది.';
      case 'ta': return 'இருப்பிட அணுகல் விருப்பமானது. இயக்கப்பட்டால், அருகில் உள்ள சுகாதார நிலையங்களைக் கண்டறிய இது பயன்படும்.';
      case 'kn': return 'ಸ್ಥಳದ ಪ್ರವೇಶವು ಐಚ್ಛಿಕವಾಗಿದೆ. ಸಕ್ರಿಯಗೊಳಿಸಿದರೆ, ಸಮೀಪದ ಆರೋಗ್ಯ ಕೇಂದ್ರಗಳನ್ನು ಹುಡುಕಲು ಇದು ಸಹಾಯ ಮಾಡುತ್ತದೆ.';
      case 'ml': return 'ലൊക്കേഷൻ ആക്സസ് ഐച്ഛികമാണ്. ഇത് അനുവദിച്ചാൽ, സമീപത്തുള്ള ആരോഗ്യ കേന്ദ്രങ്ങൾ കണ്ടെത്താൻ സഹായിക്കും.';
      case 'bn': return 'অবস্থান অনুমতি ঐচ্ছিক। এটি সক্ষম থাকলে আসেপাশের স্বাস্থ্যসেবা কেন্দ্র চিহ্নিত করতে সহায়ক হতে পারে।';
      case 'mr': return 'स्थान प्रवेश ऐच्छिक आहे. सक्षम असल्यास जवळचे रुग्णालय शोधण्यास मदत होते.';
      case 'gu': return 'સ્થાન એક્સેસ વૈકલ્પિક છે. સક્ષમ હોય તો નજીકના આરોગ્ય કેન્દ્રો શોધવામાં મદદ મળી શકે છે.';
      case 'pa': return 'ਸਥਾਨ ਪਹੁੰਚ ਚੋਣਵੀਂ ਹੈ। ਜੇਕਰ ਚਾਲੂ ਹੋਵੇ, ਇਹ ਨੇੜਲੇ ਹਸਪਤਾਲ ਲੱਭਣ ਵਿੱਚ ਮਦਦ ਕਰ ਸਕਦੀ ਹੈ।';
      case 'ur': return 'لوکیشن تک رسائی اختیاری ہے۔ فعال ہونے پر، یہ قریبی ہیلتھ کیئر مراکِز تلاش کرنے میں مدد کر سکتی ہے۔';
      case 'es': return 'El acceso a la ubicación es opcional y se utiliza para identificar centros de salud cercanos si se habilita.';
      case 'fr': return 'L\'accès à la localisation est facultatif pour identifier les établissements de santé à proximité.';
      case 'de': return 'Der Standortzugriff ist optional und hilft bei der Suche nach nahegelegenen Gesundheitseinrichtungen.';
      case 'pt': return 'O acesso à localização é opcional e pode ser usado para identificar instalações de saúde próximas.';
      case 'it': return 'L\'accesso alla posizione è opzionale e aiuta a individuare strutture sanitarie nelle vicinanze.';
      case 'zh': return '位置访问是可选的。如果启用，位置信息可用于查找附近的医疗设施或紧急中心。';
      case 'ja': return '位置情報の許可は任意です。有効にすると近くの 医療機関の検索に役立ちます。';
      case 'ko': return '위치 접근은 선택 사항입니다. 활성화 시 주변 의료 시설을 찾을 수 있습니다.';
      case 'ar': return 'الوصول إلى الموقع اختياري، وتُستخدم المعلومات للمساعدة في تحديد المراكز الصحية القريبة.';
      default: return 'Location access is optional. If you choose to enable location permissions, location information may be used to help identify nearby healthcare facilities, emergency centers, or other relevant services. You can manage location permissions through your device settings.';
    }
  }

  String get privacySection7Title {
    switch (locale.languageCode) {
      case 'hi': return 'सूचनाएं';
      case 'te': return 'నోటిఫికేషన్‌లు';
      case 'ta': return 'அறிவிப்புகள்';
      case 'kn': return 'ಸೂಚನೆಗಳು';
      case 'ml': return 'അറിയിപ്പുകൾ';
      case 'bn': return 'বিজ্ঞপ্তি';
      case 'mr': return 'सूचना';
      case 'gu': return 'સૂચનાઓ';
      case 'pa': return 'ਨੋਟੀਫਿਕੇਸ਼ਨ';
      case 'ur': return 'نوٹیفیکیشنز';
      case 'es': return 'Notificaciones';
      case 'fr': return 'Notifications';
      case 'de': return 'Benachrichtigungen';
      case 'pt': return 'Notificações';
      case 'it': return 'Notifiche';
      case 'zh': return '通知';
      case 'ja': return '通知';
      case 'ko': return '알림';
      case 'ar': return 'الإشعارات';
      default: return 'Notifications';
    }
  }

  String get privacySection7Content {
    switch (locale.languageCode) {
      case 'hi': return 'आप सेटिंग्स में अधिसूचना प्राथमिकताओं के माध्यम से अपनी सूचनाओं को नियंत्रित कर सकते हैं।';
      case 'te': return 'సెట్టింగ్‌లలోని నోటిఫికేషన్ ప్రాధాన్యతల నుండి మీ నోటిఫికేషన్‌లను నియంత్రించవచ్చు.';
      case 'ta': return 'அமைப்புகளில் உள்ள அறிவிப்பு விருப்பங்கள் மூலம் உங்கள் அறிவிப்புகளைக் கட்டுப்படுத்தலாம்.';
      case 'kn': return 'ಸ್ಯಾಟಿಂಗ್ಸ್‌ನಲ್ಲಿರುವ ಸೂಚನೆ ಪ್ರಾಶಸ್ತ್ಯಗಳಿಂದ ನೀವು ಸೂಚನೆಗಳನ್ನು ನಿಯಂತ್ರಿಸಬಹುದು.';
      case 'ml': return 'ക്രമീകരണങ്ങളിലെ അറിയിപ്പ് മുൻഗണനകളിൽ നിന്ന് നിങ്ങളുടെ അറിയിപ്പുകൾ നിയന്ത്രിക്കാം.';
      case 'bn': return 'আপনি সেটিংসে নোটিফিকেশন পছন্দের মাধ্যমে আপনার বিজ্ঞপ্তি নিয়ন্ত্রণ করতে পারেন।';
      case 'mr': return 'तुम्ही सेटिंग्जमधील सूचना पसंतींमधून सूचना नियंत्रित करू शकता.';
      case 'gu': return 'તમે સેટિંગ્સમાં સેટિંગ્સ દ્વારા તમારી નોટિફિકેશન નિયંત્રિત કરી શકો છો.';
      case 'pa': return 'ਤੁਸੀਂ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਨੋਟੀਫਿਕੇਸ਼ਨ ਪਸੰਦਾਂ ਤੋਂ ਆਪਣੇ ਨੋਟੀਫਿਕੇਸ਼ਨ ਕੰਟਰੋਲ ਕਰ ਸਕਦੇ ਹੋ।';
      case 'ur': return 'آپ سیٹنگز میں نوٹیفکیشن کی ترجیحات کے ذریعے اپنے نوٹیفیکیشنز کو کنٹرول کر سکتے ہیں۔';
      case 'es': return 'Puede controlar sus preferencias de notificación de CareCompanion desde Ajustes.';
      case 'fr': return 'Vous pouvez gérer vos préférences de notification CareCompanion dans les Paramètres.';
      case 'de': return 'Sie können Ihre Benachrichtigungseinstellungen in den Einstellungen steuern.';
      case 'pt': return 'Você pode controlar suas preferências de notificação do CareCompanion nas Configurações.';
      case 'it': return 'Puoi gestire le tue preferenze di notifica di CareCompanion nelle Impostazioni.';
      case 'zh': return '您可以在设置中的“通知偏好”部分控制您的 CareCompanion 通知。';
      case 'ja': return '通知の設定は、設定画面の通知設定から変更できます。';
      case 'ko': return '설정의 알림 환경설정에서 CareCompanion 알림을 제어할 수 있습니다.';
      case 'ar': return 'يمكنك التحكم في تفضيلات إشعارات CareCompanion من قسم إعدادات الإشعارات.';
      default: return 'You can control your CareCompanion notification preferences from the Notification Preferences section in Settings. Your device may also provide additional controls for notifications.';
    }
  }

  String get privacySection8Title {
    switch (locale.languageCode) {
      case 'hi': return 'आपके विकल्प';
      case 'te': return 'మీ ఎంపికలు';
      case 'ta': return 'உங்கள் தேர்வுகள்';
      case 'kn': return 'ನಿಮ್ಮ ಆಯ್ಕೆಗಳು';
      case 'ml': return 'നിങ്ങളുടെ ഓപ്ഷനുകൾ';
      case 'bn': return 'আপনার পছন্দ';
      case 'mr': return 'तुमचे पर्याय';
      case 'gu': return 'તમારા વિકલ્પો';
      case 'pa': return 'ਤੁਹਾਡੀਆਂ ਚੋਣਾਂ';
      case 'ur': return 'آپ کے اختیارات';
      case 'es': return 'Sus opciones';
      case 'fr': return 'Vos choix';
      case 'de': return 'Ihre Optionen';
      case 'pt': return 'Suas escolhas';
      case 'it': return 'Le tue scelte';
      case 'zh': return '您的选择';
      case 'ja': return 'ユーザーの選択肢';
      case 'ko': return '사용자 선택 사항';
      case 'ar': return 'خياراتك';
      default: return 'Your Choices';
    }
  }

  String get privacySection8Content {
    switch (locale.languageCode) {
      case 'hi': return 'आप चुन सकते हैं कि ऐप को कौन सी जानकारी प्रदान करनी है और प्रोफ़ाइल संपादित करें के माध्यम से इसे कभी भी अपडेट कर सकते हैं।';
      case 'te': return 'మీరు ఏ సమాచారాన్ని అందించాలో ఎంచుకోవచ్చు మరియు ప్రొఫైల్‌ను ఎడిట్ చేయడం ద్వారా దాన్ని మార్చవచ్చు.';
      case 'ta': return 'எந்தத் தகவலை வழங்குவது என்பதை நீங்கள் தேர்வுசெய்யலாம் மற்றும் சுயவிவரத்தைத் திருத்துவதன் மூலம் அதை மாற்றலாம்.';
      case 'kn': return 'ಯಾವ ಮಾಹಿತಿಯನ್ನು ಒದಗಿಸಬೇಕೆಂದು ನೀವು ಆಯ್ಕೆ ಮಾಡಬಹುದು ಮತ್ತು ಪ್ರೊಫೈಲ್ ಸಂಪಾದಿಸಿ ಮೂಲಕ ಅದನ್ನು ಬದಲಾಯಿಸಬಹುದು.';
      case 'ml': return 'ഏത് വിവരമാണ് നൽകേണ്ടതെന്ന് നിങ്ങൾക്ക് തീരുമാനിക്കാം, പ്രൊഫൈൽ തിരുത്തലിലൂടെ മാറ്റ വരുത്താം.';
      case 'bn': return 'আপনি কী তথ্য প্রদান করবেন তা চয়ন করতে পারেন এবং এডিট প্রোফাইলের মাধ্যমে পরিবর্তন করতে পারেন।';
      case 'mr': return 'तुम्ही कोणती माहिती द्यायची ते ठरवू शकता आणि प्रोफाइल संपादित करून बदलू शकता.';
      case 'gu': return 'તમે કઈ માહિતી આપવી તે પસંદ કરી શકો છો અને પ્રોફાઇલ સુધારો દ્વારા ફેરફાર કરી શકો છો.';
      case 'pa': return 'ਤੁਸੀਂ ਚੁਣ ਸਕਦੇ ਹੋ ਕਿ ਕਿਹੜੀ ਜਾਣਕਾਰੀ ਦੇਣੀ ਹੈ ਅਤੇ ਪ੍ਰੋਫਾਈਲ ਐਡਿਟ ਰਾਹੀਂ ਇਸਨੂੰ ਬਦਲ ਸਕਦੇ ਹੋ।';
      case 'ur': return 'آپ انتخاب کر سکتے ہیں کہ کیا معلومات فراہم کرنی ہے اور ایڈٹ پروفائل سے تبدیل کر سکتے ہیں۔';
      case 'es': return 'Puede elegir qué información proporcionar a CareCompanion y actualizar su perfil cuando lo desee.';
      case 'fr': return 'Vous pouvez choisir les informations à fournir et modifier vos données dans Éditer le profil.';
      case 'de': return 'Sie können wählen, welche Informationen Sie angeben möchten, und diese im Profil bearbeiten.';
      case 'pt': return 'Você pode escolher quais informações fornecer e alterá-las em Editar Perfil.';
      case 'it': return 'Puoi scegliere quali informazioni fornire e modificarle in Modifica profilo.';
      case 'zh': return '您可以选择要向 CareCompanion 提供的信息，并可以通过“编辑个人资料”更改该信息。';
      case 'ja': return '提供する情報は自由に選択でき、プロフィール編集からいつでも変更できます。';
      case 'ko': return '제공할 정보를 선택할 수 있으며 프로필 수정에서 언제든지 변경할 수 있습니다.';
      case 'ar': return 'يمكنك اختيار المعلومات التي تقدمها وتحديث معلومات الملف الشخصي من خلال تعديل الملف الشخصي.';
      default: return 'You can choose what information to provide to CareCompanion and can change profile information through Edit Profile. Optional features such as location access can be declined.';
    }
  }

  String get privacySection9Title {
    switch (locale.languageCode) {
      case 'hi': return 'डेटा सुरक्षा';
      case 'te': return 'డేటా భద్రత';
      case 'ta': return 'தரவு பாதுகாப்பு';
      case 'kn': return 'ಡೇಟಾ ಸುರಕ್ಷತೆ';
      case 'ml': return 'ഡാറ്റ സുരക്ഷ';
      case 'bn': return 'ডেটা নিরাপত্তা';
      case 'mr': return 'डेटा सुरक्षितता';
      case 'gu': return 'ડેટા સુરક્ષા';
      case 'pa': return 'ਡਾਟਾ ਸੁਰੱਖਿਆ';
      case 'ur': return 'ڈیٹا کی سیکیورٹی';
      case 'es': return 'Seguridad de los datos';
      case 'fr': return 'Sécurité des données';
      case 'de': return 'Datensicherheit';
      case 'pt': return 'Segurança de dados';
      case 'it': return 'Sicurezza dei dati';
      case 'zh': return '数据安全';
      case 'ja': return 'データセキュリティ';
      case 'ko': return '데이터 보안';
      case 'ar': return 'أمان البيانات';
      default: return 'Data Security';
    }
  }

  String get privacySection9Content {
    switch (locale.languageCode) {
      case 'hi': return 'हम एप्लिकेशन द्वारा संभाली जाने वाली जानकारी की सुरक्षा के लिए उचित उपाय करते हैं।';
      case 'te': return 'అప్లికేషన్ ద్వారా నిర్వహించబడే సమాచారాన్ని రక్షించడానికి మేము తగిన చర్యలు తీసుకుంటాము.';
      case 'ta': return 'பயன்பாட்டினால் கையாளப்படும் தகவல்களைப் பாதுகாக்க நியாயமான நடவடிக்கைகளை எடுக்கிறோம்.';
      case 'kn': return 'ಅಪ್ಲಿಕೇಶನ್ ನಿರ್ವಹಿಸುವ ಮಾಹಿತಿಯನ್ನು ರಕ್ಷಿಸಲು ನಾವು ಸೂಕ್ತ ಕ್ರಮಗಳನ್ನು ತೆಗೆದುಕೊಳ್ಳುತ್ತೇವೆ.';
      case 'ml': return 'ആപ്പ് കൈകാര്യം ചെയ്യുന്ന വിവരങ്ങൾ സംരക്ഷിക്കാൻ ഞങ്ങൾ ഉചിതമായ നടപടികൾ സ്വീകരിക്കുന്നു.';
      case 'bn': return 'অ্যাপ্লিকেশনে ব্যবহৃত তথ্যের সুরক্ষায় আমরা যুক্তিসঙ্গত পদক্ষেপ গ্রহণ করি।';
      case 'mr': return 'अ‍ॅपद्वारे हाताळल्या जाणाऱ्या माहितीचे संरक्षण करण्यासाठी आम्ही योग्य उपाययोजना करतो.';
      case 'gu': return 'અમે એપ્લિકેશન દ્વારા સંભાળવામાં આવતી માહિતીનું રક્ષણ કરવા યોગ્ય પગલાં લઈએ છીએ.';
      case 'pa': return 'ਅਸੀਂ ਐਪ ਰਾਹੀਂ ਸੰਭਾਲੀ ਜਾਣ ਵਾਲੀ ਜਾਣਕਾਰੀ ਦੀ ਸੁਰੱਖਿਆ ਲਈ ਯੋਗ ਕਦਮ ਚੁੱਕਦੇ ਹਾਂ।';
      case 'ur': return 'ہم ایپلیکیشن کی معلومات کی حفاظت کے لیے مناسب اقدامات کرتے ہیں۔';
      case 'es': return 'Tomamos medidas razonables para proteger la información gestionada por la aplicación.';
      case 'fr': return 'Nous prenons des mesures raisonnables pour protéger les informations traitées par l\'application.';
      case 'de': return 'Wir ergreifen angemessene Maßnahmen zum Schutz der verarbeiteten Informationen.';
      case 'pt': return 'Tomamos medidas razoáveis para proteger as informações manipuladas pelo aplicativo.';
      case 'it': return 'Adottiamo misure adeguate per proteggere le informazioni gestite dall\'applicazione.';
      case 'zh': return '我们采取合理措施保护应用程序处理的信息。';
      case 'ja': return 'アプリで取り扱う情報を保護するため、適切なセキュリティ対策を講じています。';
      case 'ko': return '앱에서 처리하는 정보를 보호하기 위해 합리적인 조치를 취합니다.';
      case 'ar': return 'نتخذ تدابير معقولة لحماية المعلومات التي يتعامل معها التطبيق.';
      default: return 'We take reasonable measures to protect information handled by the application. However, no method of electronic storage or transmission can be guaranteed to be completely secure.';
    }
  }

  String get privacySection10Title {
    switch (locale.languageCode) {
      case 'hi': return 'चिकित्सा अस्वीकरण';
      case 'te': return 'వైద్య నిరాకరణ';
      case 'ta': return 'மருத்துவ நிபந்தனைத் துறப்பு';
      case 'kn': return 'ವೈದ್ಯಕೀಯ ಹಕ್ಕುತ್ಯಾಗ';
      case 'ml': return 'മെഡിക്കൽ നിരാകരണം';
      case 'bn': return 'চিকিৎসা সংক্রান্ত ডিসক্লেমার';
      case 'mr': return 'वैद्यकीय डिस्क्लेमर';
      case 'gu': return 'તબીબી ડિસ્ક્લેમર';
      case 'pa': return 'ਡਾਕਟਰੀ ਬੇਦਾਅਵਾ';
      case 'ur': return 'طبی دستبرداری';
      case 'es': return 'Aviso médico';
      case 'fr': return 'Avertissement médical';
      case 'de': return 'Medizinischer Haftungsausschluss';
      case 'pt': return 'Aviso legal médico';
      case 'it': return 'Esclusione di responsabilità medica';
      case 'zh': return '医疗免责声明';
      case 'ja': return '免責事項（医療に関する注意）';
      case 'ko': return '의학적 면책 조항';
      case 'ar': return 'إخلاء المسؤولية الطبية';
      default: return 'Medical Disclaimer';
    }
  }

  String get privacySection10Content {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion चिकित्सा स्थितियों का निदान या उपचार नहीं करता है। परिणाम केवल शैक्षणिक और सहायक उद्देश्यों के लिए हैं।';
      case 'te': return 'CareCompanion వైద్య పరిస్థితులను నిర్ధారించదు లేదా చికిత్స చేయదు. ఫలితాలు కేవలం విద్యా ప్రయోజనాల కోసం మాత్రమే.';
      case 'ta': return 'CareCompanion மருத்துவ நிலைமைகளைக் கண்டறிவதில்லை அல்லது சிகிச்சை அளிப்பதில்லை. முடிவுகள் கல்வி நோக்கங்களுக்காக மட்டுமே.';
      case 'kn': return 'CareCompanion ವೈದ್ಯಕೀಯ ಪರಿಸ್ಥಿತಿಗಳನ್ನು ಪತ್ತೆಹಚ್ಚುವುದಿಲ್ಲ ಅಥವಾ ಚಿಕಿತ್ಸೆ ನೀಡುವುದಿಲ್ಲ. ಫಲಿತಾಂಶಗಳು ಶೈಕ್ಷಣಿಕ ಉದ್ದೇಶಕ್ಕಾಗಿ ಮಾತ್ರ.';
      case 'ml': return 'CareCompanion മെഡിക്കൽ രോഗനിർണയം നടത്തുകയോ ചികിത്സിക്കുകയോ ചെയ്യുന്നില്ല. വിവരങ്ങൾ വിദ്യാഭ്യാസപരമായ ആവശ്യങ്ങൾക്ക് മാത്രമാണ്.';
      case 'bn': return 'CareCompanion কোনো রোগ নির্ণয় বা চিকিৎসা প্রদান করে না। ফলাফল কেবল শিক্ষামূলক উদ্দেশ্যে ব্যবহার্য।';
      case 'mr': return 'CareCompanion वैद्यकीय निदान किंवा उपचार करत नाही. माहिती केवळ शैक्षणिक आणि सहाय्यक हेतूसाठी आहे.';
      case 'gu': return 'CareCompanion તબીબી પરિસ્થિતિઓનું નિદાન કે સારવાર કરતું નથી. પરિણામો માત્ર શૈક્ષણિક હેતુઓ માટે છે.';
      case 'pa': return 'CareCompanion ਬਿਮਾਰੀਆਂ ਦਾ ਨਿਦਾਨ ਜਾਂ ਇਲਾਜ ਨਹੀਂ ਕਰਦਾ। ਸਿਰਫ਼ ਵਿਦਿਅਕ ਅਤੇ ਸਹਾਇਕ ਮੰਤਵਾਂ ਲਈ ਹੈ।';
      case 'ur': return 'CareCompanion طبی حالات کی تشخیص یا علاج نہیں کرتا۔ معلومات صرف تعلیمی اور معاون مقاصد کے لیے ہیں۔';
      case 'es': return 'CareCompanion no diagnostica ni trata condiciones médicas. Toda la información es solo con fines educativos.';
      case 'fr': return 'CareCompanion ne fournit aucun diagnostic médical. Les informations sont données à titre éducatif uniquement.';
      case 'de': return 'CareCompanion diagnostiziert oder behandelt keine Krankheiten. Ergebnisse dienen nur zu Bildungszwecken.';
      case 'pt': return 'O CareCompanion não diagnostica nem trata condições médicas. As informações são apenas educativas.';
      case 'it': return 'CareCompanion non diagnostica né cura patologie. Tutte le informazioni hanno scopo puramente educativo.';
      case 'zh': return 'CareCompanion 不诊断、治疗、治愈或预防医疗状况。应用提供的评估结果仅用于教育和支持目的。';
      case 'ja': return 'CareCompanion は 疾病の診断や治療を行うものではありません。情報は教育目的のみに提供されます。';
      case 'ko': return 'CareCompanion은 의학적 상태를 진단하거나 치료하지 않습니다. 제시된 정보는 교육적 목적에 한합니다.';
      case 'ar': return 'لا يقدم CareCompanion تشخيصًا طبيًا ولا علاجًا. المعلومات لأغراض تعليمية وداعمة فقط.';
      default: return 'CareCompanion does not diagnose, treat, cure, or prevent medical conditions. Information and assessment results provided by the app are intended for educational and supportive purposes only. If you have concerning or persistent symptoms, consult a qualified healthcare professional.';
    }
  }

  String get privacySection11Title {
    switch (locale.languageCode) {
      case 'hi': return 'इस नीति में परिवर्तन';
      case 'te': return 'ఈ విధానంలో మార్పులు';
      case 'ta': return 'இந்தக் கொள்கையில் மாற்றங்கள்';
      case 'kn': return 'ಈ ನೀತಿಯಲ್ಲಿ ಬದಲಾವಣೆಗಳು';
      case 'ml': return 'ഈ നയത്തിലെ മാറ്റങ്ങൾ';
      case 'bn': return 'এই নীতিতে পরিবর্তন';
      case 'mr': return 'या धोरणातील बदल';
      case 'gu': return 'આ નીતિમાં ફેરફારો';
      case 'pa': return 'ਇਸ ਨੀਤੀ ਵਿੱਚ ਬਦਲਾਅ';
      case 'ur': return 'اس پالیسی میں تبدیلیاں';
      case 'es': return 'Cambios a esta política';
      case 'fr': return 'Modifications de cette politique';
      case 'de': return 'Änderungen dieser Richtlinie';
      case 'pt': return 'Alterações a esta política';
      case 'it': return 'Modifiche a questa informativa';
      case 'zh': return '本政策的变更';
      case 'ja': return '本ポリシーの変更';
      case 'ko': return '본 정책의 변경';
      case 'ar': return 'التغييرات على هذه السياسة';
      default: return 'Changes to This Policy';
    }
  }

  String get privacySection11Content {
    switch (locale.languageCode) {
      case 'hi': return 'यह गोपनीयता नीति CareCompanion के विकास और सुविधाओं के बदलने के साथ अपडेट की जा सकती है।';
      case 'te': return 'CareCompanion అభివృద్ధి చెందుతున్న కొద్దీ ఈ గోప్యతా విధానం నవీకరించబడవచ్చు.';
      case 'ta': return 'CareCompanion மேம்படும் போது இந்த தனியுரிமைக் கொள்கை புதுப்பிக்கப்படலாம்.';
      case 'kn': return 'CareCompanion ಬೆಳೆದಂತೆ ಈ ಗೌಪ್ಯತಾ ನೀತಿಯನ್ನು ನವೀಕರಿಸಬಹುದು.';
      case 'ml': return 'CareCompanion വികസിക്കുന്നതിനനുസരിച്ച് ഈ സ്വകാര്യതാ നയം പുതുക്കിയേക്കാം.';
      case 'bn': return 'CareCompanion-এর উন্নতির সাথে সাথে এই গোপনীয়তা নীতি হালনাগাদ হতে পারে।';
      case 'mr': return 'CareCompanion विकसित होत असताना हे गोपनीयता धोरण अद्ययावत केले जाऊ शकते.';
      case 'gu': return 'CareCompanion વિકસિત થાય તેમ આ ગોપનીયતા નીતિ અપડેટ થઈ શકે છે.';
      case 'pa': return 'CareCompanion ਦੇ ਵਿਕਾਸ ਨਾਲ ਇਹ ਪ੍ਰਾਈਵੇਸੀ ਨੀਤੀ ਅਪਡੇਟ ਕੀਤੀ ਜਾ ਸਕਦੀ ਹੈ।';
      case 'ur': return 'CareCompanion کے جدید ہونے پر اس پرائیویسی پالیسی کو اپ ڈیٹ کیا جا سکتا ہے۔';
      case 'es': return 'Esta Política de Privacidad se actualizará a medida que CareCompanion evolucione.';
      case 'fr': return 'Cette politique de confidentialité peut être mise à jour avec l\'évolution de l\'application.';
      case 'de': return 'Diese Datenschutzrichtlinie kann im Zuge der Weiterentwicklung von CareCompanion aktualisiert werden.';
      case 'pt': return 'Esta Política de Privacidade pode ser atualizada conforme o CareCompanion evolui.';
      case 'it': return 'La presente informativa sulla privacy potrebbe essere aggiornata con lo sviluppo dell\'app.';
      case 'zh': return '随着 CareCompanion 的日常发展及其功能的更新，本隐私政策可能会进行更新。';
      case 'ja': return '本プライバシーポリシーは、アプリの機能追加等に伴い更新される場合があります。';
      case 'ko': return '본 개인정보 처리방침은 CareCompanion의 기능 변화에 따라 업데이트될 수 있습니다.';
      case 'ar': return 'قد يتم تحديث سياسة الخصوصية هذه معพัฒนา CareCompanion وتغيير ميزاته.';
      default: return 'This Privacy Policy may be updated as CareCompanion develops and its features change. Any updated version should be made available within the application.';
    }
  }

  String get privacySection12Content {
    switch (locale.languageCode) {
      case 'hi': return 'यदि आपके पास गोपनीयता के बारे में प्रश्न हैं, तो कृपया सेटिंग्स में उपलब्ध हमसे संपर्क करें अनुभाग का उपयोग करें।';
      case 'te': return 'గోప్యత గురించి మీకు ప్రశ్నలు ఉంటే, దయచేసి సెట్టింగ్‌లలోని మమ్మల్ని సంప్రదించండి విభాగాన్ని ఉపయోగించండి.';
      case 'ta': return 'தனியுரிமை குறித்து கேள்விகள் இருந்தால், அமைப்புகளில் உள்ள எங்களைத் தொடர்பு கொள்ளவும் பகுதியைப் பயன்படுத்தவும்.';
      case 'kn': return 'ಗೌಪ್ಯತೆ ಕುರಿತು ಪ್ರಶ್ನೆಗಳಿದ್ದರೆ, ದಯವಿಟ್ಟು ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಲಭ್ಯವಿರುವ ನಮ್ಮನ್ನು ಸಂಪರ್ಕಿಸಿ ಬಳಸಿ.';
      case 'ml': return 'സ്വകാര്യത സംബന്ധിച്ച് ചോദ്യങ്ങളുണ്ടെങ്കിൽ, ക്രമീകരണങ്ങളിലെ ഞങ്ങളെ ബന്ധപ്പെടുക ഉപയോഗിക്കുക.';
      case 'bn': return 'গোপনীয়তা সম্পর্কে প্রশ্ন থাকলে সেটিংসে যোগাযোগের মাধ্যম ব্যবহার করুন।';
      case 'mr': return 'गोपनीयतेबाबत प्रश्न असल्यास कृपया सेटिंग्जमधील आमच्याशी संपर्क साधा विभाग वापरा.';
      case 'gu': return 'ગોપનીયતા વિશે પ્રશ્નો હોય તો કૃપા કરીને સેટિંગ્સમાં અમારો સંપર્ક કરો વિભાગનો ઉપયોગ કરો.';
      case 'pa': return 'ਜੇਕਰ ਪ੍ਰਾਈਵੇਸੀ ਬਾਰੇ ਸਵਾਲ ਹਨ, ਤਾਂ ਕਿਰਪਾ ਕਰਕੇ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਸਾਡੇ ਨਾਲ ਸੰਪਰਕ ਕਰੋ ਵਰਤੋ।';
      case 'ur': return 'اگر پرائیویسی کے بارے میں سوالات ہیں، تو براہ کرم سیٹنگز میں ہم سے رابطہ کریں استعمال کریں۔';
      case 'es': return 'Si tiene preguntas sobre la privacidad, utilice la sección Contáctenos disponible en Ajustes.';
      case 'fr': return 'Pour toute question sur la confidentialité, veuillez utiliser la section Contactez-nous dans les Paramètres.';
      case 'de': return 'Wenn Sie Fragen zum Datenschutz haben, nutzen Sie bitte den Bereich Kontakt in den Einstellungen.';
      case 'pt': return 'Se você tiver dúvidas sobre privacidade, use a seção Fale Conosco disponível nas Configurações.';
      case 'it': return 'Per domande sulla privacy, utilizza la sezione Contattaci disponibile nelle Impostazioni.';
      case 'zh': return '如果您对隐私有疑问，请使用“设置”中的“联系我们”部分。';
      case 'ja': return 'プライバシーに関するご質問は、設定の「お問い合わせ」をご利用ください。';
      case 'ko': return '개인정보 관련 문의는 설정의 문의하기 섹션을 이용해 주세요.';
      case 'ar': return 'إذا كانت لديك أسئلة حول الخصوصية، يرجى استخدام قسم اتصل بنا المتاح في الإعدادات.';
      default: return 'If you have questions or concerns about privacy or the information handled by CareCompanion, please use the Contact Us section available in Settings.';
    }
  }

  String get privacyMattersTitle {
    switch (locale.languageCode) {
      case 'hi': return 'गोपनीयता मायने रखती है';
      case 'te': return 'గోప్యత ముఖ్యం';
      case 'ta': return 'தனியுரிமை முக்கியமானது';
      case 'kn': return 'ಗೌಪ್ಯತೆ ಮುಖ್ಯವಾಗಿದೆ';
      case 'ml': return 'സ്വകാര്യത പ്രധാനമാണ്';
      case 'bn': return 'গোপনীয়তা গুরুত্বপূর্ণ';
      case 'mr': return 'गोपनीयता महत्त्वाची आहे';
      case 'gu': return 'ગોપનીયતા મહત્વની છે';
      case 'pa': return 'ਪ੍ਰਾਈਵੇਸੀ ਮਹੱਤਵਪੂਰਨ ਹੈ';
      case 'ur': return 'پرائیویسی اہم ہے';
      case 'es': return 'La privacidad importa';
      case 'fr': return 'La confidentialité compte';
      case 'de': return 'Datenschutz ist wichtig';
      case 'pt': return 'Privacidade importa';
      case 'it': return 'La privacy è importante';
      case 'zh': return '隐私至关重要';
      case 'ja': return 'プライバシーを尊重します';
      case 'ko': return '개인정보 보호는 중요합니다';
      case 'ar': return 'الخصوصية تهمنا';
      default: return 'Privacy matters';
    }
  }

  String get privacyMattersDesc {
    switch (locale.languageCode) {
      case 'hi': return 'कृपया केवल वही जानकारी प्रदान करें जिसे आप एप्लिकेशन में संग्रहीत करने में सहज हैं।';
      case 'te': return 'యాప్‌లో నిల్వ చేయడానికి మీరు సౌకర్యవంతంగా భావించే సమాచారాన్ని మాత్రమే అందించండి.';
      case 'ta': return 'செயலியில் சேமிக்க வசதியாக இருக்கும் தகவலை மட்டுமே வழங்கவும்.';
      case 'kn': return 'ಅಪ್ಲಿಕೇಶನ್‌ನಲ್ಲಿ ಸಂಗ್ರಹಿಸಲು ನಿಮಗೆ ಅನುಕೂಲಕರವಾದ ಮಾಹಿತಿಯನ್ನು ಮಾತ್ರ ನೀಡಿ.';
      case 'ml': return 'ആപ്പിൽ സൂക്ഷിക്കാൻ നിങ്ങൾക്ക് താല്പര്യമുള്ള വിവരങ്ങൾ മാത്രം നൽകുക.';
      case 'bn': return 'অনুগ্রহ করে কেবল সেই তথ্য সরবরাহ করুন যা অ্যাপ্লিকেশনটিতে সংরক্ষণ করতে আপনি স্বাচ্ছন্দ্য বোধ করেন।';
      case 'mr': return 'कृपया फक्त तीच माहिती द्या जी अ‍ॅपमध्ये साठवणे तुम्हाला योग्य वाटते.';
      case 'gu': return 'કૃપા કરીને માત્ર તે જ માહિતી આપો જે એપ્લિકેશનમાં સંગ્રહિત કરવામાં તમને અનુકૂળ હોય.';
      case 'pa': return 'ਕਿਰਪਾ ਕਰਕੇ ਸਿਰਫ਼ ਉਹ ਜਾਣਕਾਰੀ ਦਿਓ ਜੋ ਐਪ ਵਿੱਚ ਸਟੋਰ ਕਰਨ ਲਈ ਤੁਸੀਂ ਸਹਿਜ ਹੋ।';
      case 'ur': return 'براہ کرم صرف وہی معلومات فراہم کریں جسے آپ ایپ میں محفوظ کرنے میں آرام دہ ہوں۔';
      case 'es': return 'Por favor, proporcione solo información que se sienta cómodo almacenando en la aplicación.';
      case 'fr': return 'Veuillez ne fournir que les informations que vous êtes à l\'aise de conserver dans l\'application.';
      case 'de': return 'Bitte geben Sie nur Informationen an, die Sie gerne in der Anwendung speichern möchten.';
      case 'pt': return 'Por favor, forneça apenas informações que você se sinta confortável em armazenar no aplicativo.';
      case 'it': return 'Fornisci solo le informazioni che desideri memorizzare nell\'applicazione.';
      case 'zh': return '请仅提供您满意的并愿意在应用程序中存储的信息。';
      case 'ja': return 'アプリに保存しても差し支えのない情報のみを入力してください。';
      case 'ko': return '앱에 저장하는 데 동의하는 정보만 입력해 주세요.';
      case 'ar': return 'يرجى تقديم المعلومات التي تشعر بالارتياح لتخزينها في التطبيق فقط.';
      default: return 'Please only provide information that you are comfortable storing in the application.';
    }
  }

  String get lastUpdatedSeptember2026 {
    switch (locale.languageCode) {
      case 'hi': return 'अंतिम अपडेट: सितंबर 2026';
      case 'te': return 'చివరిగా నవీకరించబడింది: సెప్టెంబర్ 2026';
      case 'ta': return 'கடைசியாக புதுப்பிக்கப்பட்டது: செப்டம்பர் 2026';
      case 'kn': return 'ಕೊನೆಯದಾಗಿ ನವೀಕರಿಸಲಾಗಿದೆ: ಸೆಪ್ಟೆಂಬರ್ 2026';
      case 'ml': return 'അവസാനം പുതുക്കിയത്: സെപ്റ്റംബർ 2026';
      case 'bn': return 'সর্বশেষ আপডেট: সেপ্টেম্বর ২০২৬';
      case 'mr': return 'अंतिम अद्यतन: सप्टेंबर २०२६';
      case 'gu': return 'છેલ્લે અપડેટ કર્યું: સપ્ટેમ્બર 2026';
      case 'pa': return 'ਅੰਤਿਮ ਅਪਡੇਟ: ਸਤੰਬਰ 2026';
      case 'ur': return 'آخری تازہ کاری: ستمبر 2026';
      case 'es': return 'Última actualización: septiembre de 2026';
      case 'fr': return 'Dernière mise à jour : septembre 2026';
      case 'de': return 'Zuletzt aktualisiert: September 2026';
      case 'pt': return 'Última atualização: setembro de 2026';
      case 'it': return 'Ultimo aggiornamento: settembre 2026';
      case 'zh': return '最后更新：2026年9月';
      case 'ja': return '最終更新日: 2026年9月';
      case 'ko': return '최종 수정일: 2026년 9월';
      case 'ar': return 'آخر تحديث: سبتمبر 2026';
      default: return 'Last updated: September 2026';
    }
  }

  // TERMS OF SERVICE

  String get termsIntroSubtitle {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion का उपयोग करने से पहले कृपया इन शर्तों को पढ़ें।';
      case 'te': return 'CareCompanionని ఉపయోగించే ముందు దయచేసి ఈ నిబంధనలను చదవండి.';
      case 'ta': return 'CareCompanion ஐப் பயன்படுத்துவதற்கு முன்பு இந்த விதிகளைப் படிக்கவும்.';
      case 'kn': return 'CareCompanion ಬಳಸುವ ಮೊದಲು ದಯವಿಟ್ಟು ಈ ನಿಯಮಗಳನ್ನು ಓದಿ.';
      case 'ml': return 'CareCompanion ഉപയോഗിക്കുന്നതിന് മുമ്പ് ഈ നിബന്ധനകൾ വായിക്കുക.';
      case 'bn': return 'CareCompanion ব্যবহার করার আগে অনুগ্রহ করে এই শর্তাবলী পড়ুন।';
      case 'mr': return 'CareCompanion वापरण्यापूर्वी कृपया या अटी वाचा.';
      case 'gu': return 'CareCompanion નો ઉપયોગ કરતા પહેલા કૃપા કરીને આ શરતો વાંચો.';
      case 'pa': return 'CareCompanion ਦੀ ਵਰਤੋਂ ਕਰਨ ਤੋਂ ਪਹਿਲਾਂ ਕਿਰਪਾ ਕਰਕੇ ਇਹ ਸਰਤਾਂ ਪੜ੍ਹੋ।';
      case 'ur': return 'CareCompanion استعمال کرنے سے پہلے براہ کرم یہ شرائط پڑھیں۔';
      case 'es': return 'Lea estos términos antes de usar CareCompanion.';
      case 'fr': return 'Veuillez lire ces conditions avant d\'utiliser CareCompanion.';
      case 'de': return 'Bitte lesen Sie diese Bedingungen, bevor Sie CareCompanion nutzen.';
      case 'pt': return 'Leia estes termos antes de usar o CareCompanion.';
      case 'it': return 'Si prega di leggere questi termini prima di utilizzare CareCompanion.';
      case 'zh': return '在使用 CareCompanion 之前，请阅读这些条款。';
      case 'ja': return 'CareCompanion をご利用になる前に、本規約をお読みください。';
      case 'ko': return 'CareCompanion을 사용하기 전에 이 약관을 읽어주세요.';
      case 'ar': return 'يرجى قراءة هذه الشروط قبل استخدام CareCompanion.';
      default: return 'Please read these terms before using CareCompanion.';
    }
  }

  String get termsSection1Title {
    switch (locale.languageCode) {
      case 'hi': return 'शर्तों की स्वीकृति';
      case 'te': return 'నిబంధనల అంగీకారం';
      case 'ta': return 'விதிகளின் ஏற்பு';
      case 'kn': return 'ನಿಯಮಗಳ ಸ್ವೀಕಾರ';
      case 'ml': return 'നിബന്ധനകൾ അംഗീകരിക്കൽ';
      case 'bn': return 'শর্তাবলীর সম্মতি';
      case 'mr': return 'अटींची स्वीकृती';
      case 'gu': return 'શરતોની સ્વીકૃતિ';
      case 'pa': return 'ਸਰਤਾਂ ਦੀ ਪ੍ਰਵਾਨਗੀ';
      case 'ur': return 'شرائط کی قبولیت';
      case 'es': return 'Aceptación de los términos';
      case 'fr': return 'Acceptation des conditions';
      case 'de': return 'Zustimmung zu den Bedingungen';
      case 'pt': return 'Aceitação dos termos';
      case 'it': return 'Accettazione dei termini';
      case 'zh': return '接受条款';
      case 'ja': return '利用規約の同意';
      case 'ko': return '약관 동의';
      case 'ar': return 'قبول الشروط';
      default: return 'Acceptance of Terms';
    }
  }

  String get termsSection1Content {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion का उपयोग करके, आप इन सेवा शर्तों के अनुसार जिम्मेदारी से एप्लिकेशन का उपयोग करने के लिए सहमत होते हैं।';
      case 'te': return 'CareCompanion ని ఉపయోగించడం ద్వారా, మీరు ఈ సేవా నిబంధనలకు అనుగుణంగా యాప్‌ను ఉపయోగించడానికి అంగీకరిస్తున్నారు.';
      case 'ta': return 'CareCompanion ஐப் பயன்படுத்துவதன் மூலம், இந்த சேவை விதிகளுக்கு ஏற்ப பயன்பாட்டைப் பயன்படுத்த ஒப்புக்கொள்கிறீர்கள்.';
      case 'kn': return 'CareCompanion ಬಳಸುವ ಮೂಲಕ, ನೀವು ಈ ಸೇವಾ ನಿಯಮಗಳಿಗೆ ಅನುಗುಣವಾಗಿ ಅಪ್ಲಿಕೇಶನ್ ಬಳಸಲು ಒಪ್ಪುತ್ತೀರಿ.';
      case 'ml': return 'CareCompanion ഉപയോഗിക്കുന്നതിലൂടെ, ഈ സേവന നിബന്ധനകൾക്ക് വിധേയമായി ആപ്പ് ഉപയോഗിക്കാൻ നിങ്ങൾ സമ്മതിക്കുന്നു.';
      case 'bn': return 'CareCompanion ব্যবহার করে আপনি এই পরিষেবার শর্তাবলী মেনে চলতে সম্মত হচ্ছেন।';
      case 'mr': return 'CareCompanion वापरून तुम्ही या सेवा अटींनुसार अ‍ॅप वापरण्यास सहमती दर्शवता.';
      case 'gu': return 'CareCompanion નો ઉપયોગ કરીને, તમે આ સેવા શરતો અનુસાર ઉપયોગ કરવા સંમત થાઓ છો.';
      case 'pa': return 'CareCompanion ਦੀ ਵਰਤੋਂ ਕਰਕੇ, ਤੁਸੀਂ ਇਹਨਾਂ ਸਰਤਾਂ ਅਨੁਸਾਰ ਐਪ ਦੀ ਵਰਤੋਂ ਕਰਨ ਲਈ ਸਹਿਮਤ ਹੁੰਦੇ ਹੋ।';
      case 'ur': return 'CareCompanion استعمال کر کے، آپ ان سروس کی شرائط کے مطابق ایپ استعمال کرنے پر رضامند ہوتے ہیں۔';
      case 'es': return 'Al usar CareCompanion, acepta utilizar la aplicación de manera responsable y de acuerdo con estos Términos de Servicio.';
      case 'fr': return 'En utilisant CareCompanion, vous acceptez d\'utiliser l\'application conformément à ces conditions.';
      case 'de': return 'Durch die Nutzung von CareCompanion erklären Sie sich damit einverstanden, die Anwendung gemäß diesen Bedingungen zu nutzen.';
      case 'pt': return 'Ao usar o CareCompanion, você concorda em usar o aplicativo de acordo com estes Termos de Serviço.';
      case 'it': return 'Utilizzando CareCompanion, accetti di utilizzare l\'applicazione in conformità con questi Termini.';
      case 'zh': return '使用 CareCompanion 即表示您同意负责任地并按照本服务条款使用该应用程序。';
      case 'ja': return 'CareCompanion を利用することにより、本利用規約に従ってアプリを利用することに同意したものとみなされます。';
      case 'ko': return 'CareCompanion을 사용함으로써 귀하는 본 서비스 약관에 따라 애플리케이션을 책임감 있게 사용하는 데 동의하게 됩니다.';
      case 'ar': return 'باستخدام CareCompanion، فإنك توافق على استخدام التطبيق بمسؤولية ووفقًا لشروط الخدمة هذه.';
      default: return 'By using CareCompanion, you agree to use the application responsibly and in accordance with these Terms of Service. If you do not agree with these terms, please do not use the application.';
    }
  }

  String get termsSection2Title {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion का उद्देश्य';
      case 'te': return 'CareCompanion ఉద్దేశ్యం';
      case 'ta': return 'CareCompanion இன் நோக்கம்';
      case 'kn': return 'CareCompanion ಉದ್ದೇಶ';
      case 'ml': return 'CareCompanion ലക്ഷ്യം';
      case 'bn': return 'CareCompanion-এর উদ্দেশ্য';
      case 'mr': return 'CareCompanion चा उद्देश';
      case 'gu': return 'CareCompanion નો હેતુ';
      case 'pa': return 'CareCompanion ਦਾ ਉਦੇਸ਼';
      case 'ur': return 'CareCompanion کا مقصد';
      case 'es': return 'Propósito de CareCompanion';
      case 'fr': return 'Objectif de CareCompanion';
      case 'de': return 'Zweck von CareCompanion';
      case 'pt': return 'Propósito do CareCompanion';
      case 'it': return 'Scopo di CareCompanion';
      case 'zh': return 'CareCompanion 的宗旨';
      case 'ja': return 'CareCompanion の目的';
      case 'ko': return 'CareCompanion의 목적';
      case 'ar': return 'الغرض من CareCompanion';
      default: return 'Purpose of CareCompanion';
    }
  }

  String get termsSection2Content {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion को शैक्षणिक जानकारी, कल्याण सहायता और स्वास्थ्य जागरूकता संसाधन प्रदान करने के लिए डिज़ाइन किया गया है।';
      case 'te': return 'CareCompanion విద్యా సమాచారం, సంక్షేమ మద్దతు మరియు ఆరోగ్య అవగాహన వనరులను అందించడానికి రూపొందించబడింది.';
      case 'ta': return 'CareCompanion கல்வித் தகவல்கள், நல்வாழ்வு ஆதரவு மற்றும் சுகாதார விழிப்புணர்வு வளங்களை வழங்க வடிவமைக்கப்பட்டுள்ளது.';
      case 'kn': return 'CareCompanion ಶೈಕ್ಷಣಿಕ ಮಾಹಿತಿ, ಕ್ಷೇಮ ಬೆಂಬಲ ಮತ್ತು ಆರೋಗ್ಯ ಜಾಗೃತಿ ಸಂಪನ್ಮೂಲಗಳನ್ನು ಒದಗಿಸಲು ವಿನ್ಯಾಸಗೊಳಿಸಲಾಗಿದೆ.';
      case 'ml': return 'വിദ്യാഭ്യാസ വിവരങ്ങളും ക്ഷേമ പിന്തുണയും ആരോഗ്യ ബോധവൽക്കരണവും നൽകാനാണ് CareCompanion രൂപകൽപ്പന ചെയ്തിരിക്കുന്നത്.';
      case 'bn': return 'CareCompanion শিক্ষামূলক তথ্য, কল্যাণ সহায়তা এবং স্বাস্থ্য সচেতনতামূলক সংস্থান প্রদানের জন্য তৈরি।';
      case 'mr': return 'CareCompanion शैक्षणिक माहिती, कल्याण सहाय्य आणि आरोग्य जागरूकता संसाधने प्रदान करण्यासाठी डिझाइन केलेले आहे.';
      case 'gu': return 'CareCompanion શૈક્ષણિક માહિતી, સુખાકારી સહાય અને આરોગ્ય જાગૃતિ સંસાધનો પૂરા પાડવા માટે બનાવાયેલ છે.';
      case 'pa': return 'CareCompanion ਵਿਦਿਅਕ ਜਾਣਕਾਰੀ, ਤੰਦਰੁਸਤੀ ਸਹਾਇਤਾ ਅਤੇ ਸਿਹਤ ਜਾਗਰੂਕਤਾ ਪ੍ਰਦਾਨ ਕਰਨ ਲਈ ਬਣਾਇਆ ਗਿਆ ਹੈ।';
      case 'ur': return 'CareCompanion کا مقصد تعلیمی معلومات، بہبود کی مدد اور صحت کی آگاہی کے وسائل فراہم کرنا ہے۔';
      case 'es': return 'CareCompanion está diseñado para proporcionar información educativa, apoyo de bienestar y recursos de salud.';
      case 'fr': return 'CareCompanion est conçu pour fournir des informations éducatives et un soutien au bien-être.';
      case 'de': return 'CareCompanion dient der Bereitstellung von Bildungsinformationen und Unterstützung des Wohlbefindens.';
      case 'pt': return 'O CareCompanion foi projetado para fornecer informações educacionais e suporte ao bem-estar.';
      case 'it': return 'CareCompanion è progettato per fornire informazioni educative e supporto al benessere.';
      case 'zh': return 'CareCompanion 旨在提供教育信息、心理健康支持、健康意识资源以及支持服务。';
      case 'ja': return 'CareCompanion は教育情報、ウェルビーイング支援、健康啓発リソースを提供する目的で設計されています。';
      case 'ko': return 'CareCompanion은 교육 정보, 웰빙 지원, 건강 인식 리소스를 제공하기 위해 설계되었습니다.';
      case 'ar': return 'تم تصميم CareCompanion لتوفير معلومات تعليمية ودعم الرفاهية وموارد التوعية الصحية.';
      default: return 'CareCompanion is designed to provide educational information, wellbeing support, health awareness resources, and access to support services. The application is not a replacement for professional medical care.';
    }
  }

  String get termsSection3Title {
    switch (locale.languageCode) {
      case 'hi': return 'कोई चिकित्सा निदान नहीं';
      case 'te': return 'వైద్య నిర్ధారణ లేదు';
      case 'ta': return 'மருத்துவ நோயறிதல் இல்லை';
      case 'kn': return 'ವೈದ್ಯಕೀಯ ರೋಗನಿರ್ಣಯವಿಲ್ಲ';
      case 'ml': return 'മെഡിക്കൽ രോഗനിർണയമില്ല';
      case 'bn': return 'কোনো চিকিৎসা নির্ণয় নয়';
      case 'mr': return 'वैद्यकीय निदान नाही';
      case 'gu': return 'કોઈ તબીબી નિદાન નથી';
      case 'pa': return 'ਕੋਈ ਡਾਕਟਰੀ ਨਿਦਾਨ ਨਹੀਂ';
      case 'ur': return 'کوئی طبی تشخیص نہیں';
      case 'es': return 'Sin diagnóstico médico';
      case 'fr': return 'Aucun diagnostic médical';
      case 'de': return 'Keine medizinische Diagnose';
      case 'pt': return 'Nenhum diagnóstico médico';
      case 'it': return 'Nessuna diagnosi medica';
      case 'zh': return '非医疗诊断';
      case 'ja': return '医療的診断の非提供';
      case 'ko': return '의학적 진단 미제공';
      case 'ar': return 'لا تشخيص طبي';
      default: return 'No Medical Diagnosis';
    }
  }

  String get termsSection3Content {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion चिकित्सा स्थितियों का निदान नहीं करता है और न ही इलाज प्रदान करता है। जानकारी केवल सहायता के लिए है।';
      case 'te': return 'CareCompanion వైద్య పరిస్థితులను నిర్ధారించదు లేదా చికిత్సను అందించదు. సమాచారం కేవలం సహాయం కోసం మాత్రమే.';
      case 'ta': return 'CareCompanion மருத்துவ நிலைமைகளைக் கண்டறிவதில்லை அல்லது சிகிச்சையை வழங்குவதில்லை. தகவல்கள் ஆதரவிற்காக மட்டுமே.';
      case 'kn': return 'CareCompanion ವೈದ್ಯಕೀಯ ಪರಿಸ್ಥಿತಿಗಳನ್ನು ಪತ್ತೆಹಚ್ಚುವುದಿಲ್ಲ ಅಥವಾ ಚಿಕಿತ್ಸೆಯನ್ನು ನೀಡುವುದಿಲ್ಲ.';
      case 'ml': return 'CareCompanion രോഗനിർണയം നടത്തുകയോ ചികിത്സ നൽകുകയോ ചെയ്യുന്നില്ല. വിവരങ്ങൾ പിന്തുണയ്ക്ക് മാത്രമാണ്.';
      case 'bn': return 'CareCompanion রোগ নির্ণয় বা চিকিৎসা প্রদান করে না। তথ্য কেবল সহায়তার জন্য।';
      case 'mr': return 'CareCompanion वैद्यकीय निदान किंवा उपचार करत नाही. माहिती केवळ सहाय्यासाठी आहे.';
      case 'gu': return 'CareCompanion નિદાન કે સારવાર કરતું નથી. માહિતી માત્ર સહાય માટે છે.';
      case 'pa': return 'CareCompanion ਨਿਦਾਨ ਜਾਂ ਇਲਾਜ ਨਹੀਂ ਪ੍ਰਦਾਨ ਕਰਦਾ। ਜਾਣਕਾਰੀ ਸਿਰਫ਼ ਸਹਾਇਤਾ ਲਈ ਹੈ।';
      case 'ur': return 'CareCompanion طبی حالات کی تشخیص یا علاج فراہم نہیں کرتا۔ معلومات صرف مدد کے لیے ہیں۔';
      case 'es': return 'CareCompanion no diagnostica afecciones médicas ni proporciona tratamientos. La información es solo educativa.';
      case 'fr': return 'CareCompanion ne fournit aucun diagnostic ni traitement médical. Les informations sont éducatives.';
      case 'de': return 'CareCompanion diagnostiziert oder behandelt keine medizinischen Zustände. Alle Daten sind rein informativ.';
      case 'pt': return 'O CareCompanion não diagnostica nem trata condições médicas. As informações são apenas para suporte.';
      case 'it': return 'CareCompanion non diagnostica né cura condizioni mediche. Le informazioni sono solo di supporto.';
      case 'zh': return 'CareCompanion 不诊断医疗状况，也不提供医疗服务。通过评估和文章提供的信息仅用于教育目的。';
      case 'ja': return 'CareCompanion は病気の診断や治療を行いません。コンテンツはすべて支援目的で提供されます。';
      case 'ko': return 'CareCompanion은 질환을 진단하거나 치료를 제공하지 않습니다. 정보는 오직 참고용입니다.';
      case 'ar': return 'لا يشخص CareCompanion الحالات الطبية ولا يقدم علاجًا طبيًا. المعلومات لأغراض تعليمية وداعمة.';
      default: return 'CareCompanion does not diagnose medical conditions and does not provide medical treatment. Information provided through breast health assessments, wellbeing features, articles, and other resources is intended for educational and supportive purposes.';
    }
  }

  String get termsSection4Title {
    switch (locale.languageCode) {
      case 'hi': return 'आपातकालीन स्थितियां';
      case 'te': return 'అత్యవసర పరిస్థితులు';
      case 'ta': return 'அவசர நிலைகள்';
      case 'kn': return 'ತುರ್ತು ಪರಿಸ್ಥಿತಿಗಳು';
      case 'ml': return 'അടിയന്തിര സാഹചര്യങ്ങൾ';
      case 'bn': return 'জরুরি পরিস্থিতি';
      case 'mr': return 'तातडीच्या परिस्थिती';
      case 'gu': return 'ઇમરજન્સી પરિસ્થિતિઓ';
      case 'pa': return 'ਐਮਰਜੈਂਸੀ ਸਥਿਤੀਆਂ';
      case 'ur': return 'ہنگامی حالات';
      case 'es': return 'Situaciones de emergencia';
      case 'fr': return 'Situations d\'urgence';
      case 'de': return 'Notfallsituationen';
      case 'pt': return 'Situações de emergência';
      case 'it': return 'Situazioni di emergenza';
      case 'zh': return '紧急情况';
      case 'ja': return '緊急時の supported 対応';
      case 'ko': return '응급 상황';
      case 'ar': return 'حالات الطوارئ';
      default: return 'Emergency Situations';
    }
  }

  String get termsSection4Content {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion एक आपातकालीन चिकित्सा सेवा नहीं है। आपात स्थिति में तुरंत स्थानीय आपातकालीन सेवाओं से संपर्क करें।';
      case 'te': return 'CareCompanion అత్యవసర వైద్య సేవ కాదు. అత్యవసర పరిస్థితిలో స్థానిక అత్యవసర సేవను సంప్రదించండి.';
      case 'ta': return 'CareCompanion அவசர மருத்துவ சேவை அல்ல. அவசர நிலையில் உடனடியாக உள்ளூர் அவசர சேவையைத் தொடர்பு கொள்ளவும்.';
      case 'kn': return 'CareCompanion ತುರ್ತು ವೈದ್ಯಕೀಯ ಸೇವೆಯಲ್ಲ. ತುರ್ತು ಪರಿಸ್ಥಿತಿಯಲ್ಲಿ ಸ್ಥಳೀಯ ತುರ್ತು ಸೇವೆಯನ್ನು ಸಂಪರ್ಕಿಸಿ.';
      case 'ml': return 'CareCompanion ഒരു എമർജൻസി മെഡിക്കൽ സേവനമല്ല. അടിയന്തിര ഘട്ടങ്ങളിൽ പ്രാദേശിക എമർജൻസി സേവനങ്ങളെ സമീപിക്കുക.';
      case 'bn': return 'CareCompanion কোনো জরুরি চিকিৎসা সেবা নয়। জরুরি পরিস্থিতিতে অবিলম্বে স্থানীয় জরুরি সেবায় যোগাযোগ করুন।';
      case 'mr': return 'CareCompanion ही तातडीची वैद्यकीय सेवा नाही. तातडीच्या प्रसंगी स्थानिक आपत्कालीन सेवेशी संपर्क साधा.';
      case 'gu': return 'CareCompanion ઇમરજન્સી સેવા નથી. ઇમરજન્સીમાં స్థానిక ઇમરજન્સી સેવાનો સંપર્ક કરો.';
      case 'pa': return 'CareCompanion ਐਮਰਜੈਂਸੀ ਸੇਵਾ ਨਹੀਂ ਹੈ। ਐਮਰਜੈਂਸੀ ਵਿੱਚ ਤੁਰੰਤ ਸਥਾਨਕ ਐਮਰਜੈਂਸੀ ਸੇਵਾ ਨਾਲ ਸੰਪਰਕ ਕਰੋ।';
      case 'ur': return 'CareCompanion کوئی ہنگامی طبی سروس نہیں ہے۔ ہنگامی صورتحال میں فوری طور پر مقامی سروس سے رابطہ کریں۔';
      case 'es': return 'CareCompanion no es un servicio médico de emergencia. Si tiene una emergencia, llame a su servicio local.';
      case 'fr': return 'CareCompanion n\'est pas un service médical d\'urgence. En cas d\'urgence, contactez les secours locaux.';
      case 'de': return 'CareCompanion ist kein medizinischer Notdienst. In Notfällen wenden Sie sich an den Notruf.';
      case 'pt': return 'O CareCompanion não é um serviço médico de emergência. Em caso de emergência, contate os serviços locais.';
      case 'it': return 'CareCompanion non è un servizio medico di emergenza. In caso di emergenza, contatta i servizi locali.';
      case 'zh': return 'CareCompanion 不是紧急医疗服务机构。如果您遇到医疗紧急情况，请立即联系当地紧急服务机构。';
      case 'ja': return 'CareCompanion は救急医療サービスではありません。緊急時は直ちに医療機関または救急車をお呼びください。';
      case 'ko': return 'CareCompanion은 응급 의료 서비스가 아닙니다. 응급 상황 시 즉시 119 등 응급 서비스에 연락하세요.';
      case 'ar': return 'CareCompanion ليس خدمة طبية طارئة. إذا كنت تواجه حالة طوارئ، اتصل بالخدمات المحلية فورا.';
      default: return 'CareCompanion is not an emergency medical service. If you are experiencing a medical emergency, contact your local emergency service or seek immediate assistance from a qualified healthcare professional.';
    }
  }

  String get termsSection5Title {
    switch (locale.languageCode) {
      case 'hi': return 'स्वास्थ्य जानकारी का उपयोग';
      case 'te': return 'ఆరోగ్య సమాచారం ఉపయోగం';
      case 'ta': return 'சுகாதாரத் தகவலின் பயன்பாடு';
      case 'kn': return 'ಆರೋಗ್ಯ ಮಾಹಿತಿಯ ಬಳಕೆ';
      case 'ml': return 'ആരോഗ്യ വിവരങ്ങൾ ഉപയോഗിക്കൽ';
      case 'bn': return 'স্বাস্থ্য তথ্যের ব্যবহার';
      case 'mr': return 'आरोग्य माहितीचा वापर';
      case 'gu': return 'આરોગ્ય માહિતીનો ઉપયોગ';
      case 'pa': return 'ਸਿਹਤ ਜਾਣਕਾਰੀ ਦੀ ਵਰਤੋਂ';
      case 'ur': return 'صحت کی معلومات کا استعمال';
      case 'es': return 'Uso de la información de salud';
      case 'fr': return 'Utilisation des informations de santé';
      case 'de': return 'Nutzung von Gesundheitsdaten';
      case 'pt': return 'Uso de informações de saúde';
      case 'it': return 'Uso delle informazioni sulla salute';
      case 'zh': return '健康信息的使用';
      case 'ja': return '健康情報の利用';
      case 'ko': return '건강 정보의 활용';
      case 'ar': return 'استخدام المعلومات الصحية';
      default: return 'Use of Health Information';
    }
  }

  String get termsSection5Content {
    switch (locale.languageCode) {
      case 'hi': return 'कुछ सुविधाएं आपको अपने स्वास्थ्य के बारे में जानकारी दर्ज करने की अनुमति देती हैं। जानकारी दर्ज करने का निर्णय आपका है।';
      case 'te': return 'కొన్ని ఫీచర్‌లు మీ ఆరోగ్యం గురించి సమాచారాన్ని నమోదు చేయడానికి అనుమతిస్తాయి.';
      case 'ta': return 'சில அம்சங்கள் உங்கள் உடல்நலம் பற்றிய தகவல்களை உள்ளிட உங்களை அனுமதிக்கின்றன.';
      case 'kn': return 'ಕೆಲವು ವೈಶಿಷ್ಟ್ಯಗಳು ನಿಮ್ಮ ಆರೋಗ್ಯದ ಕುರಿತು ಮಾಹಿತಿಯನ್ನು ನಮೂದಿಸಲು ಅವಕಾಶ ನೀಡುತ್ತವೆ.';
      case 'ml': return 'ചില ഫീച്ചറുകൾ നിങ്ങളുടെ ആരോഗ്യ വിവരങ്ങൾ നൽകാൻ സഹായിക്കുന്നു.';
      case 'bn': return 'কিছু ফিচার আপনাকে আপনার স্বাস্থ্য তথ্য প্রবেশ করতে দেয়। তথ্য প্রবেশের সিদ্ধান্ত আপনার।';
      case 'mr': return 'काही वैशिष्ट्ये तुम्हाला आरोग्याची माहिती प्रविष्ट करण्याची अनुमती देतात.';
      case 'gu': return 'કેટલીક સુવિધાઓ તમને આરોગ્ય માહિતી દાખલ કરવા દે છે.';
      case 'pa': return 'ਕੁਝ ਫੀਚਰ ਤੁਹਾਨੂੰ ਆਪਣੀ ਸਿਹਤ ਬਾਰੇ ਜਾਣਕਾਰੀ ਦਰਜ ਕਰਨ ਦੀ ਇਜਾਜ਼ਤ ਦਿੰਦੇ ਹਨ।';
      case 'ur': return 'کچھ خصوصیات آپ کو اپنی صحت کے بارے میں معلومات درج کرنے کی اجازت دیتی ہیں۔';
      case 'es': return 'Usted es responsable de decidir qué información de salud elige ingresar en la aplicación.';
      case 'fr': return 'Vous êtes responsable de décider des informations de santé que vous saisissez dans l\'application.';
      case 'de': return 'Sie entscheiden selbst, welche Gesundheitsdaten Sie in die Anwendung eingeben möchten.';
      case 'pt': return 'Você é responsável por decidir quais informações de saúde optar por inserir no aplicativo.';
      case 'it': return 'Sei responsabile di decidere quali informazioni sulla salute inserire nell\'applicazione.';
      case 'zh': return '某些功能允许您提供有关您的健康、症状和福祉的信息。由您决定要输入哪些信息。';
      case 'ja': return '健康状態や症状に関する情報の入力はユーザー自身の判断で行われます。';
      case 'ko': return '사용자는 앱에 어떤 건강 정보를 입력할지 결정할 책임이 있습니다.';
      case 'ar': return 'أنت مسؤول عن تحديد المعلومات التي تختار أدخالها في التطبيق بشأن صحتك.';
      default: return 'Some features allow you to provide information about your health, symptoms, wellbeing, and personal circumstances. You are responsible for deciding what information you choose to enter into the application.';
    }
  }

  String get termsSection6Title {
    switch (locale.languageCode) {
      case 'hi': return 'खाता जानकारी';
      case 'te': return 'ఖాతా సమాచారం';
      case 'ta': return 'கணக்குத் தகவல்';
      case 'kn': return 'ಖಾತೆ ಮಾಹಿತಿ';
      case 'ml': return 'അക്കൗണ്ട് വിവരങ്ങൾ';
      case 'bn': return 'অ্যাকাউন্ট তথ্য';
      case 'mr': return 'खाते माहिती';
      case 'gu': return 'ખાતા માહિતી';
      case 'pa': return 'ਖਾਤਾ ਜਾਣਕਾਰੀ';
      case 'ur': return 'اکاؤنٹ کی معلومات';
      case 'es': return 'Información de la cuenta';
      case 'fr': return 'Informations du compte';
      case 'de': return 'Konto-Informationen';
      case 'pt': return 'Informações da conta';
      case 'it': return 'Informazioni sull\'account';
      case 'zh': return '账户信息';
      case 'ja': return 'アカウント情報';
      case 'ko': return '계정 정보';
      case 'ar': return 'معلومات الحساب';
      default: return 'Account Information';
    }
  }

  String get termsSection6Content {
    switch (locale.languageCode) {
      case 'hi': return 'सटीक जानकारी प्रदान करने और अपने खाते की पहुंच को सुरक्षित रखने के लिए आप जिम्मेदार हैं।';
      case 'te': return 'ఖచ్చితమైన సమాచారాన్ని అందించడానికి మరియు ఖాతా భద్రతను కాపాడుకోవడానికి మీరు బాధ్యులవుతారు.';
      case 'ta': return 'துல்லியமான தகவலை வழங்குவதற்கும் கணக்கு பாதுகாப்பைப் பேணுவதற்கும் நீங்கள் பொறுப்பாவீர்கள்.';
      case 'kn': return 'ನಿಖರವಾದ ಮಾಹಿತಿಯನ್ನು ಒದಗಿಸಲು ಮತ್ತು ಖಾತೆಯ ಸುರಕ್ಷತೆಯನ್ನು ಕಾಯ್ದುಕೊಳ್ಳಲು ನೀವು ಜವಾಬ್ದಾರರಾಗಿರುತ್ತೀರಿ.';
      case 'ml': return 'കൃത്യമായ വിവരങ്ങൾ നൽകുന്നതിനും അക്കൗണ്ട് സുരക്ഷിതമായി സൂക്ഷിക്കുന്നതിനും നിങ്ങൾ ബാധ്യസ്ഥനാണ്.';
      case 'bn': return 'সঠিক তথ্য প্রদান এবং আপনার অ্যাকাউন্টের অ্যাক্সেস সুরক্ষিত রাখার দায়িত্ব আপনার।';
      case 'mr': return 'अचूक माहिती देणे आणि खात्याची सुरक्षितता राखणे ही तुमची जबाबदारी आहे.';
      case 'gu': return 'સચોટ માહિતી આપવા અને ખાતાની સુરક્ષા જાળવવા માટે તમે જવાબદાર છો.';
      case 'pa': return 'ਸਹੀ ਜਾਣਕਾਰੀ ਦੇਣ ਅਤੇ ਆਪਣੇ ਖਾਤੇ ਦੀ ਸੁਰੱਖਿਆ ਰੱਖਣ ਲਈ ਤੁਸੀਂ ਜ਼ਿੰਮੇਵਾਰ ਹੋ।';
      case 'ur': return 'صحیح معلومات فراہم کرنے اور اپنے اکاؤنٹ کی رسائی کو محفوظ رکھنے کے ذمہ دار آپ ہیں۔';
      case 'es': return 'Usted es responsable de proporcionar información precisa al configurar su perfil y mantener su cuenta segura.';
      case 'fr': return 'Vous êtes responsable de fournir des informations exactes et de maintenir la sécurité de votre compte.';
      case 'de': return 'Sie sind dafür verantwortlich, genaue Angaben zu machen und Ihr Konto zu schützen.';
      case 'pt': return 'Você é responsável por fornecer informações precisas e manter seu acesso seguro.';
      case 'it': return 'Sei responsabile di fornire informazioni accurate e di mantenere sicuro il tuo account.';
      case 'zh': return '您有责任在设置个人资料时提供准确的信息，并保持您的账户访问权限安全。';
      case 'ja': return '正確なプロフィール情報の入力および account のセキュリティ維持はユーザーの責任となります。';
      case 'ko': return '귀하는 프로필 설정 시 정확한 정보를 제공하고 계정 접근 권한을 안전하게 유지할 책임이 있습니다.';
      case 'ar': return 'أنت مسؤول عن تقديم معلومات دقيقة عند إعداد ملفك الشخصي والحفاظ على أمان حسابك.';
      default: return 'You are responsible for providing accurate information when setting up your profile and for keeping your account access secure. You should notify the appropriate support channel if you believe your account has been accessed without authorization.';
    }
  }

  String get termsSection7Title {
    switch (locale.languageCode) {
      case 'hi': return 'स्वीकार्य उपयोग';
      case 'te': return 'అంగీకారయోగ్యమైన ఉపయోగం';
      case 'ta': return 'ஏற்புடைய பயன்பாடு';
      case 'kn': return 'ಸ್ವೀಕಾರಾರ್ಹ ಬಳಕೆ';
      case 'ml': return 'സ്വീകാര്യമായ ഉപയോഗം';
      case 'bn': return 'গ্রহনযোগ্য ব্যবহার';
      case 'mr': return 'स्वीकार्य वापर';
      case 'gu': return 'સ્વીકાર્ય ઉપયોગ';
      case 'pa': return 'ਸਵੀਕਾਰਯੋਗ ਵਰਤੋਂ';
      case 'ur': return 'قابل قبول استعمال';
      case 'es': return 'Uso aceptable';
      case 'fr': return 'Utilisation acceptable';
      case 'de': return 'Zulässige Nutzung';
      case 'pt': return 'Uso aceitável';
      case 'it': return 'Uso accettabile';
      case 'zh': return '可接受的使用';
      case 'ja': return '利用上の rules';
      case 'ko': return '올바른 이용 수칙';
      case 'ar': return 'الاستخدام المقبول';
      default: return 'Acceptable Use';
    }
  }

  String get termsSection7Content {
    switch (locale.languageCode) {
      case 'hi': return 'आप एप्लिकेशन का दुरुपयोग न करने, इसके संचालन में हस्तक्षेप न करने या गैर-कानूनी उद्देश्यों के लिए उपयोग न करने के लिए सहमत हैं।';
      case 'te': return 'యాప్‌ను దుర్వినియోగం చేయకూడదని లేదా చట్టవిరుద్ధమైన ప్రయోజనాల కోసం ఉపయోగించకూడదని మీరు అంగీకరిస్తున్నారు.';
      case 'ta': return 'பயன்பாட்டைத் தவறாகப் பயன்படுத்தவோ அல்லது சட்டவிரோத நோக்கங்களுக்காகப் பயன்படுத்தவோ கூடாது என ஒப்புக்கொள்கிறீர்கள்.';
      case 'kn': return 'ಅಪ್ಲಿಕೇಶನ್ ಅನ್ನು ದುರುಪಯೋಗಪಡಿಸಿಕೊಳ್ಳದಿರಲು ಅಥವಾ ಕಾನೂನುಬಾಹಿರ ಉದ್ದೇಶಗಳಿಗಾಗಿ ಬಳಸದಿರಲು ನೀವು ಒಪ್ಪುತ್ತೀರಿ.';
      case 'ml': return 'ആപ്പ് ദുരുപയോഗം ചെയ്യുകയോ നിയമവിരുദ്ധ ആവശ്യങ്ങൾക്ക് ഉപയോഗിക്കുകയോ ഇല്ലെന്ന് നിങ്ങൾ സമ്മതിക്കുന്നു.';
      case 'bn': return 'আপনি অ্যাপ্লিকেশনটির অপব্যবহার না করতে বা বেআইনি উদ্দেশ্যে ব্যবহার না করতে সম্মত হচ্ছেন।';
      case 'mr': return 'अ‍ॅपचा गैरवापर न करण्यास किंवा बेकायदेशीर हेतूंसाठी न वापरण्यास तुम्ही सहमती दर्शवता.';
      case 'gu': return 'તમે એપ્લિકેશનનો દુરુપયોગ ન કરવા અથવા ગેરકાયદેસર હેતુઓ માટે ઉપયોગ ન કરવા સંમત થાઓ છો.';
      case 'pa': return 'ਤੁਸੀਂ ਐਪ ਦੀ ਦੁਰਵਰਤੋਂ ਨਾ ਕਰਨ ਅਤੇ ਗੈਰ-ਕਾਨੂੰਨੀ ਮੰਤਵਾਂ ਲਈ ਵਰਤੋਂ ਨਾ ਕਰਨ ਲਈ ਸਹਿਮਤ ਹੁੰਦੇ ਹੋ।';
      case 'ur': return 'آپ ایپلیکیشن ਦਾ غلط استعمال نہ کرنے اور غیر قانونی مقاصد کے لیے استعمال نہ کرنے پر متفق ہیں۔';
      case 'es': return 'Acepta no hacer un uso indebido de la aplicación ni utilizarla para fines ilegales.';
      case 'fr': return 'Vous acceptez de ne pas utiliser l\'application à des fins illégales ou inappropriées.';
      case 'de': return 'Sie stimmen zu, die Anwendung nicht zu missbrauchen oder für rechtswidrige Zwecke zu nutzen.';
      case 'pt': return 'Você concorda em não usar indevidamente o aplicativo nem usá-lo para fins ilegais.';
      case 'it': return 'Accetti di non abusare dell\'applicazione e di non utilizzarla per scopi illeciti.';
      case 'zh': return '您同意不滥用应用程序、不干涉其运行、不尝试未经授权的访问，也不将应用程序用于非法目的。';
      case 'ja': return 'アプリの不正利用、運営の妨害、違法な目的での利用を行わないことに同意するものとします。';
      case 'ko': return '귀하는 앱을 오용하거나 운영을 방해하거나 불법적인 목적으로 사용하지 않는 데 동의합니다.';
      case 'ar': return 'أنت توافق على عدم إساءة استخدام التطبيق أو تعطيل عمله أو استخدامه لأغراض غير قانونية.';
      default: return 'You agree not to misuse the application, interfere with its operation, attempt unauthorized access, or use the application for unlawful purposes.';
    }
  }

  String get termsSection8Title {
    switch (locale.languageCode) {
      case 'hi': return 'तृतीय-पक्ष सेवाएं';
      case 'te': return 'మూడవ పక్ష సేవల';
      case 'ta': return 'மூன்றாம் தரப்பு சேவைகள்';
      case 'kn': return 'ಮೂರನೇ ವ್ಯಕ್ತಿಯ ಸೇವೆಗಳು';
      case 'ml': return 'മൂന്നാം കക്ഷി സേവനങ്ങൾ';
      case 'bn': return 'তৃতীয় পক্ষের পরিষেবা';
      case 'mr': return 'तृतीय-पक्ष सेवा';
      case 'gu': return 'તૃતીય-પક્ષ સેવાઓ';
      case 'pa': return 'ਤੀਜੀ-ਧਿਰ ਦੀਆਂ ਸੇਵਾਵਾਂ';
      case 'ur': return 'تھرڈ پارٹی سروسز';
      case 'es': return 'Servicios de terceros';
      case 'fr': return 'Services tiers';
      case 'de': return 'Dienste von Drittanbietern';
      case 'pt': return 'Serviços de terceiros';
      case 'it': return 'Servizi di terze parti';
      case 'zh': return '第三方服务';
      case 'ja': return 'サードパーティサービス';
      case 'ko': return '제3자 서비스';
      case 'ar': return 'خدمات الطرف الثالث';
      default: return 'Third-Party Services';
    }
  }

  String get termsSection8Content {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion कुछ कार्यात्मकताओं के लिए बैकएंड स्टोरेज जैसी तृतीय-पक्ष सेवाओं पर निर्भर हो सकता है।';
      case 'te': return 'CareCompanion బ్యాకెండ్ స్టోరేజ్ వంటి సేవలకు మూడవ పక్ష సేవలపై ఆధారపడవచ్చు.';
      case 'ta': return 'CareCompanion சேமிப்பகம் போன்ற செயல்பாடுகளுக்கு மூன்றாம் தரப்பு சேவைகளை நம்பியிருக்கலாம்.';
      case 'kn': return 'CareCompanion ಕೆಲವು ವೈಶಿಷ್ಟ್ಯಗಳಿಗಾಗಿ ಮೂರನೇ ವ್ಯಕ್ತಿಯ ಸೇವೆಗಳನ್ನು ಅವಲಂಬಿಸಿರಬಹುದು.';
      case 'ml': return 'CareCompanion ചില ഫീച്ചറുകൾക്കായി മൂന്നാം കക്ഷി സേവനങ്ങളെ ആശ്രയിച്ചേക്കാം.';
      case 'bn': return 'CareCompanion কিছু কার্যকারিতার জন্য তৃতীয় পক্ষের পরিষেবার ওপর নির্ভর করতে পারে।';
      case 'mr': return 'CareCompanion काही कार्यांसाठी तृतीय-पक्ष सेवांवर अवलंबून असू शकते.';
      case 'gu': return 'CareCompanion અમુક કાર્યો માટે તૃતીય-પક્ષ સેવાઓ પર આધાર રાખી શકે છે.';
      case 'pa': return 'CareCompanion ਕੁਝ ਵਿਸ਼ੇਸ਼ਤਾਵਾਂ ਲਈ ਤੀਜੀ-ਧਿਰ ਦੀਆਂ ਸੇਵਾਵਾਂ \'ਤੇ ਨਿਰਭਰ ਕਰ ਸਕਦਾ ਹੈ।';
      case 'ur': return 'CareCompanion بعض خصوصیات کے لیے تھرڈ پارٹی سروسز پر انحصار کر سکتا ہے۔';
      case 'es': return 'CareCompanion puede depender de servicios de terceros para almacenamiento u otras funciones.';
      case 'fr': return 'CareCompanion peut s\'appuyer sur des services tiers pour certaines fonctionnalités.';
      case 'de': return 'CareCompanion kann für bestimmte Funktionen auf Dienste von Drittanbietern angewiesen sein.';
      case 'pt': return 'O CareCompanion pode depender de serviços de terceiros para fornecer certas funcionalidades.';
      case 'it': return 'CareCompanion può fare affidamento su servizi di terze parti per determinate funzionalità.';
      case 'zh': return 'CareCompanion 可能会依赖第三方服务（如后端存储、地图、网站）来提供某些功能。';
      case 'ja': return 'CareCompanion はストレージやマップなどの一部機能でサードパーティサービスを利用する場合があります。';
      case 'ko': return 'CareCompanion은 백엔드 저장소 등 특정 기능을 제공하기 위해 제3자 서비스에 의존할 수 있습니다.';
      case 'ar': return 'قد يعتمد CareCompanion على خدمات الطرف الثالث لتقديم بعض الوظائف مثل التخزين.';
      default: return 'CareCompanion may rely on third-party services to provide certain functionality, such as backend storage, maps, websites, or communication services. Use of those services may also be subject to their respective terms and policies.';
    }
  }

  String get termsSection9Title {
    switch (locale.languageCode) {
      case 'hi': return 'बाहरी संसाधन';
      case 'te': return 'బాహ్య వనరులు';
      case 'ta': return 'வெளிப்புற வளங்கள்';
      case 'kn': return 'ಬಾಹ್ಯ ಸಂಪನ್ಮೂಲಗಳು';
      case 'ml': return 'ബാഹ്യ ഉറവിടങ്ങൾ';
      case 'bn': return 'বাহ্যিক সংস্থানসমূহ';
      case 'mr': return 'बाहेरचे स्त्रोत';
      case 'gu': return 'બાહ્ય સંસાધનો';
      case 'pa': return 'ਬਾਹਰੀ ਸਰੋਤ';
      case 'ur': return 'بیرونی وسائل';
      case 'es': return 'Recursos externos';
      case 'fr': return 'Ressources externes';
      case 'de': return 'Externe Ressourcen';
      case 'pt': return 'Recursos externos';
      case 'it': return 'Risorse esterne';
      case 'zh': return '外部资源';
      case 'ja': return '外部リソース';
      case 'ko': return '외부 리소스';
      case 'ar': return 'الموارد الخارجية';
      default: return 'External Resources';
    }
  }

  String get termsSection9Content {
    switch (locale.languageCode) {
      case 'hi': return 'स्वास्थ्य सेवा प्रदाताओं, हॉटलाइन और अस्पतालों के लिंक केवल सुविधा के लिए प्रदान किए जाते हैं।';
      case 'te': return 'ఆరోగ్య సంరక్షణ ప్రదాతలు మరియు హాట్‌లైన్‌ల లింక్‌లు సౌలభ్యం కోసం మాత్రమే అందించబడతాయి.';
      case 'ta': return 'சுகாதார மையங்கள் மற்றும் உதவி எண்களுக்கான இணைப்புகள் வசதிக்காகவே வழங்கப்படுகின்றன.';
      case 'kn': return 'ಆರೋಗ್ಯ ಪೂರೈಕೆದಾರರು ಮತ್ತು ಸಹಾಯವಾಣಿಗಳ ಲಿಂಕ್‌ಗಳನ್ನು ಅನುಕೂಲಕ್ಕಾಗಿ ಒದಗಿಸಲಾಗಿದೆ.';
      case 'ml': return 'ആരോഗ്യ കേന്ദ്രങ്ങളുടെയും ഹെൽപ്പ് ലൈനുകളുടെയും ലിങ്കുകൾ സൗകര്യത്തിനായി നൽകിയിട്ടുള്ളതാണ്.';
      case 'bn': return 'স্বাস্থ্যসেবা প্রদানকারী এবং হটলাইনের লিংকসমূহ সুবিধার জন্য প্রদান করা হয়েছে।';
      case 'mr': return 'आरोग्य सेवा प्रदाते आणि हॉटलाइनच्या लिंक्स सोयीसाठी दिल्या आहेत.';
      case 'gu': return 'આરોગ્ય પ્રદાતાઓ અને હોટલાઇન્સની લિંક્સ સુવિધા માટે આપવામાં આવી છે.';
      case 'pa': return 'ਹਸਪਤਾਲਾਂ ਅਤੇ ਹੌਟਲਾਈਨਾਂ ਦੇ ਲਿੰਕ ਸਿਰਫ਼ ਸਹੂਲਤ ਲਈ ਦਿੱਤੇ ਗਏ ਹਨ।';
      case 'ur': return 'ہیلتھ کیئر فراہم کنندگان اور ہاٹ لائنز کے لنکس صرف سہولت کے لیے فراہم کیے گئے ہیں۔';
      case 'es': return 'Los enlaces a proveedores de atención médica u organizaciones externas se brindan por conveniencia.';
      case 'fr': return 'Les liens vers des prestataires de soins ou des hotlines sont fournis pour votre commodité.';
      case 'de': return 'Links zu Gesundheitsdienstleistern und Hotlines werden lediglich als Service bereitgestellt.';
      case 'pt': return 'Links para profissionais de saúde e linhas diretas são fornecidos apenas para conveniência.';
      case 'it': return 'I link a fornitori sanitari e numeri utili sono forniti per praticità.';
      case 'zh': return '提供有关医疗保健提供者、热线、医院和其他机构的链接和信息是为了方便用户。';
      case 'ja': return '医療機関やホットライン等の外部リンクは利便性のために提供されています。';
      case 'ko': return '의료 기관 및 핫라인 링크는 편의를 위해 제공됩니다.';
      case 'ar': return 'يتم توفير الروابط والمعلومات المتعلقة بمزودي الرعاية الصحية والخطوط الساخنة للملاءمة فقط.';
      default: return 'Links and information about healthcare providers, hotlines, hospitals, blood donation services, and other organizations are provided for convenience. Availability and information provided by external organizations may change, and users should verify details when necessary.';
    }
  }

  String get termsSection10Title {
    switch (locale.languageCode) {
      case 'hi': return 'जिम्मेदारी की सीमा';
      case 'te': return 'బాధ్యత పరిమితి';
      case 'ta': return 'பொறுப்பு வரம்பு';
      case 'kn': return 'ಜವಾಬ್ದಾರಿಯ ಮಿತಿ';
      case 'ml': return 'ഉത്തരവാദിത്ത പരിധി';
      case 'bn': return 'দায়বদ্ধতার সীমাবদ্ধতা';
      case 'mr': return 'जबाबदारीची मर्यादा';
      case 'gu': return 'જવાબદારીની મર્યાદા';
      case 'pa': return 'ਜ਼ਿੰਮੇਵਾਰੀ ਦੀ ਸੀਮਾ';
      case 'ur': return 'ذمہ داری کی حد';
      case 'es': return 'Limitación de responsabilidad';
      case 'fr': return 'Limitation de responsabilité';
      case 'de': return 'Haftungsbeschränkung';
      case 'pt': return 'Limitação de responsabilidade';
      case 'it': return 'Limitazione di responsabilità';
      case 'zh': return '责任限制';
      case 'ja': return '責任の制限';
      case 'ko': return '책임의 한계';
      case 'ar': return 'حدود المسؤولية';
      default: return 'Limitation of Responsibility';
    }
  }

  String get termsSection10Content {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion को एक सहायक और शैक्षणिक मंच के रूप में प्रदान किया जाता है। चिकित्सीय निर्णय डॉक्टर के परामर्श से लिए जाने चाहिए।';
      case 'te': return 'CareCompanion ఒక విద్యా మరియు సహాయక వేదికగా అందించబడుతుంది. వైద్య నిర్ణయాలు వైద్యుడి సంప్రదింపులతో తీసుకోవాలి.';
      case 'ta': return 'CareCompanion ஒரு ஆதரவு மற்றும் கல்வி தளமாக வழங்கப்படுகிறது. மருத்துவ முடிவுகள் மருத்துவருடன் கலந்தாலோசித்து எடுக்கப்பட வேண்டும்.';
      case 'kn': return 'CareCompanion ಅನ್ನು ಬೆಂಬಲ ಮತ್ತು ಶೈಕ್ಷಣಿಕ ವೇದಿಕೆಯಾಗಿ ನೀಡಲಾಗುತ್ತದೆ. ವೈದ್ಯಕೀಯ નિર્ણFloatಗಳನ್ನು ವೈದ್ಯರೊಂದಿಗೆ ತೆಗೆದುಕೊಳ್ಳಬೇಕು.';
      case 'ml': return 'CareCompanion ഒരു പിന്തുണയും വിദ്യാഭ്യാസ പ്ലാറ്റ്‌ഫോവുമാണ്. മെഡിക്കൽ തീരുമാനങ്ങൾ ഡോക്ടറുമായി ആലോചിക്കണം.';
      case 'bn': return 'CareCompanion একটি সহায়ক ও শিক্ষামূলক প্ল্যাটফর্ম। চিকিৎসা সিদ্ধান্তসমূহ ডাক্তারের পরামর্শে নেওয়া উচিত।';
      case 'mr': return 'CareCompanion हे सहाय्यक आणि शैक्षणिक प्लॅटफॉर्म आहे. वैद्यकीय निर्णय डॉक्टरांच्या सल्ल्याने घ्यावेत.';
      case 'gu': return 'CareCompanion એક શૈક્ષણિક મંચ તરીકે પૂરું પાડવામાં આવે છે. તબીબી નિર્ણયો તબીબની સલાહ સાથે લેવા જોઈએ.';
      case 'pa': return 'CareCompanion ਇੱਕ ਵਿਦਿਅਕ ਪਲੇਟਫਾਰਮ ਵਜੋਂ ਪ੍ਰਦਾਨ ਕੀਤਾ ਜਾਂਦਾ ਹੈ। ਡਾਕਟਰੀ ਫੈਸਲੇ ਡਾਕਟਰ ਦੀ ਸਲਾਹ ਨਾਲ ਲਏ ਜਾਣੇ ਚਾਹੀਦੇ ਹਨ।';
      case 'ur': return 'CareCompanion ایک تعلیمی پلیٹ فارم کے طور پر فراہم کیا جاتا ہے۔ طبی فیصلے ڈاکٹر کے مشورے سے کیے جانے چاہئیں۔';
      case 'es': return 'CareCompanion se proporciona como una plataforma de apoyo y educación. Las decisiones médicas deben consultarse con un profesional.';
      case 'fr': return 'CareCompanion est une plateforme éducative. Les décisions médicales doivent être prises avec un médecin.';
      case 'de': return 'CareCompanion wird als Unterstützungsplattform bereitgestellt. Medizinische Entscheidungen gehören in ärztliche Hand.';
      case 'pt': return 'O CareCompanion é fornecido como uma plataforma educativa. Decisões médicas devem ser tomadas com um médico.';
      case 'it': return 'CareCompanion è fornito come piattaforma educativa. Le decisioni mediche vanno prese con un medico.';
      case 'zh': return 'CareCompanion 是一个支持性与教育性平台。医疗决定应与合格的医疗专业人员共同做出。';
      case 'ja': return 'CareCompanion は教育支援プラットフォームです。 医療上の決定は必ず医師にご相談ください。';
      case 'ko': return 'CareCompanion은 지원 및 교육용 플랫폼입니다. 의학적 결정은 반드시 전문 의료진과 상의하세요.';
      case 'ar': return 'يُقدم CareCompanion كمنصة تعليمية وداعمة. يجب اتخاذ القرارات الطبية بالتنسيق مع طبيب مختص.';
      default: return 'CareCompanion is provided as a supportive and educational platform. We do not guarantee that all information will always be complete, current, or suitable for every individual situation. Medical decisions should be made with an appropriately qualified healthcare professional.';
    }
  }

  String get termsSection11Title {
    switch (locale.languageCode) {
      case 'hi': return 'सेवा में परिवर्तन';
      case 'te': return 'సేవలో మార్పులు';
      case 'ta': return 'சேவையில் மாற்றங்கள்';
      case 'kn': return 'ಸೇವೆಯಲ್ಲಿ ಬದಲಾವಣೆಗಳು';
      case 'ml': return 'സേവനത്തിൽ മാറ്റങ്ങൾ';
      case 'bn': return 'পরিষেবায় পরিবর্তন';
      case 'mr': return 'सेवेत बदल';
      case 'gu': return 'સેવામાં ફેરફારો';
      case 'pa': return 'ਸੇਵਾ ਵਿੱਚ ਬਦਲਾਅ';
      case 'ur': return 'سروس میں تبدیلیاں';
      case 'es': return 'Cambios en el servicio';
      case 'fr': return 'Modifications du service';
      case 'de': return 'Änderungen am Dienst';
      case 'pt': return 'Alterações no serviço';
      case 'it': return 'Modifiche al servizio';
      case 'zh': return '服务的变更';
      case 'ja': return 'サービス内容の変更';
      case 'ko': return '서비스 변경';
      case 'ar': return 'التغييرات على الخدمة';
      default: return 'Changes to the Service';
    }
  }

  String get termsSection11Content {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion को समय के साथ अद्यतन, संशोधित या विस्तारित किया जा सकता है।';
      case 'te': return 'CareCompanion కాలక్రమేణా నవీకరించబడవచ్చు లేదా విస్తరించబడవచ్చు.';
      case 'ta': return 'CareCompanion காலப்போக்கில் புதுப்பிக்கப்படலாம் அல்லது விரிவுபடுத்தப்படலாம்.';
      case 'kn': return 'CareCompanion ಅನ್ನು ಕಾಲಾನಂತರದಲ್ಲಿ ನವೀಕರಿಸಬಹುದು ಅಥವಾ ವಿಸ್ತರಿಸಬಹುದು.';
      case 'ml': return 'CareCompanion കാലക്രമേണ പുതുക്കുകയോ മാറ്റുകയോ ചെയ്യാം.';
      case 'bn': return 'CareCompanion সময়ের সাথে সাথে হালনাগাদ বা পরিবর্তন হতে পারে।';
      case 'mr': return 'CareCompanion वेळेनुसार अद्ययावत किंवा विस्तारित केले जाऊ शकते.';
      case 'gu': return 'CareCompanion ਸਮય સાથે અપડેટ અથવા વિસ્તારિત થઈ શકે છે.';
      case 'pa': return 'CareCompanion ਸਮੇਂ ਦੇ ਨਾਲ ਅਪਡੇਟ ਕੀਤਾ ਜਾ ਸਕਦਾ ਹੈ।';
      case 'ur': return 'CareCompanion کو وقت کے ساتھ اپ ڈیٹ یا توسیع دی جا سکتی ہے۔';
      case 'es': return 'CareCompanion puede actualizarse, modificarse o ampliarse con el tiempo.';
      case 'fr': return 'CareCompanion peut être mis à jour, modifié ou étendu au fil du temps.';
      case 'de': return 'CareCompanion kann im Laufe der Zeit aktualisiert oder erweitert werden.';
      case 'pt': return 'O CareCompanion pode ser atualizado, modificado ou expandido ao longo do tempo.';
      case 'it': return 'CareCompanion potrebbe essere aggiornato o modificato nel tempo.';
      case 'zh': return 'CareCompanion 可能会随着时间的推移进行更新、修改或扩展。';
      case 'ja': return 'CareCompanion は開発に伴い内容の更新や機能拡張が行われることがあります。';
      case 'ko': return 'CareCompanion은 시간이 지남에 따라 업데이트되거나 확장될 수 있습니다.';
      case 'ar': return 'قد يتم تحديث CareCompanion أو تعديله أو توسيعه بمرور الوقت.';
      default: return 'CareCompanion may be updated, modified, or expanded over time. Features and content may change as the application develops.';
    }
  }

  String get termsSection12Title {
    switch (locale.languageCode) {
      case 'hi': return 'इन शर्तों में परिवर्तन';
      case 'te': return 'ఈ నిబంధనలలో మార్పులు';
      case 'ta': return 'இந்த விதிகளில் மாற்றங்கள்';
      case 'kn': return 'ಈ ನಿಯಮಗಳಲ್ಲಿ ಬದಲಾವಣೆಗಳು';
      case 'ml': return 'ഈ നിബന്ധനകളിൽ മാറ്റങ്ങൾ';
      case 'bn': return 'এই শর্তাবলীতে পরিবর্তন';
      case 'mr': return 'या अटींमधील बदल';
      case 'gu': return 'આ શરતોમાં ફેરફારો';
      case 'pa': return 'ਇਹਨਾਂ ਸਰਤਾਂ ਵਿੱਚ ਬਦਲਾਅ';
      case 'ur': return 'ان شرائط میں تبدیلیاں';
      case 'es': return 'Cambios a estos términos';
      case 'fr': return 'Modifications de ces conditions';
      case 'de': return 'Änderungen dieser Bedingungen';
      case 'pt': return 'Alterações a estes termos';
      case 'it': return 'Modifiche a questi termini';
      case 'zh': return '本条款的变更';
      case 'ja': return '利用規約の改定';
      case 'ko': return '약관의 변경';
      case 'ar': return 'التغييرات على هذه الشروط';
      default: return 'Changes to These Terms';
    }
  }

  String get termsSection12Content {
    switch (locale.languageCode) {
      case 'hi': return 'आवश्यक होने पर इन सेवा शर्तों को अपडेट किया जा सकता है। ऐप का निरंतर उपयोग नई शर्तों की स्वीकृति माना जाएगा।';
      case 'te': return 'అవసరమైనప్పుడు ఈ సేవా నిబంధనలు నవీకరించబడవచ్చు. ఉపయోగించడం కొనసాగించడం అంగీకారంగా పరిగణించబడుతుంది.';
      case 'ta': return 'தேவைப்படும் போது இந்த சேவை விதிகள் புதுப்பிக்கப்படலாம்.';
      case 'kn': return 'ಅಗತ್ಯವಿದ್ದಾಗ ಈ ಸೇವಾ ನಿಯಮಗಳನ್ನು ನವೀಕರಿಸಬಹುದು.';
      case 'ml': return 'ആവശ്യമുള്ളപ്പോൾ ഈ നിബന്ധനകൾ പുതുക്കിയേക്കാം.';
      case 'bn': return 'প্রয়োজনে এই শর্তাবলী হালনাগাদ করা হতে পারে।';
      case 'mr': return 'आवश्यकतेनुसार या अटी अद्ययावत केल्या जाऊ शकतात.';
      case 'gu': return 'જરૂર પડે ત્યારે આ શરતો અપડેટ થઈ શકે છે.';
      case 'pa': return 'ਲੋੜ ਪੈਣ \'ਤੇ ਇਹ ਸਰਤਾਂ ਅਪਡੇਟ ਕੀਤੀਆਂ ਜਾ ਸਕਦੀਆਂ ਹਨ।';
      case 'ur': return 'ضرورت پڑنے پر ان شرائط کو اپ ڈیٹ کیا جا سکتا ہے۔';
      case 'es': return 'Estos Términos de Servicio pueden actualizarse cuando sea necesario.';
      case 'fr': return 'Ces conditions d\'utilisation peuvent être mises à jour si nécessaire.';
      case 'de': return 'Diese Nutzungsbedingungen können bei Bedarf aktualisiert werden.';
      case 'pt': return 'Estes Termos de Serviço podem ser atualizados quando necessário.';
      case 'it': return 'Questi Termini di Servizio possono essere aggiornati quando necessario.';
      case 'zh': return '必要时可更新本服务条款。在更新版本可用后继续使用即表示接受更新后的条款。';
      case 'ja': return '本利用規約は必要に応じて改定されることがあります。継続利用をもって同意とみなします。';
      case 'ko': return '본 약관은 필요 시 수정될 수 있으며 지속적 사용은 약관 동의로 간주됩니다.';
      case 'ar': return 'قد يتم تحديث شروط الخدمة هذه عند الضرورة.';
      default: return 'These Terms of Service may be updated when necessary. Continued use of CareCompanion after an updated version is made available indicates acceptance of the updated terms.';
    }
  }

  String get termsSection13Content {
    switch (locale.languageCode) {
      case 'hi': return 'यदि आपके पास इन सेवा शर्तों के बारे में प्रश्न हैं, तो कृपया सेटिंग्स में उपलब्ध हमसे संपर्क करें का उपयोग करें।';
      case 'te': return 'ఈ నిబంధనల గురించి ప్రశ్నలు ఉంటే, దయచేసి మమ్మల్ని సంప్రదించండి విభాగాన్ని ఉపయోగించండి.';
      case 'ta': return 'இந்த விதிகளைப் பற்றி கேள்விகள் இருந்தால், எங்களைத் தொடர்பு கொள்ளவும் பகுதியைப் பயன்படுத்தவும்.';
      case 'kn': return 'ಈ ನಿಯಮಗಳ ಬಗ್ಗೆ ಪ್ರಶ್ನೆಗಳಿದ್ದರೆ, ದಯವಿಟ್ಟು ನಮ್ಮನ್ನು ಸಂಪರ್ಕಿಸಿ ಬಳಸಿ.';
      case 'ml': return 'ഈ നിബന്ധനകളെക്കുറിച്ച് സംശയങ്ങളുണ്ടെങ്കിൽ ഞങ്ങളെ ബന്ധപ്പെടുക ഉപയോഗിക്കുക.';
      case 'bn': return 'এই শর্তাবলী সম্পর্কিত প্রশ্নের জন্য অনুগ্রহ করে আমাদের সাথে যোগাযোগ করুন।';
      case 'mr': return 'या अटींबाबत प्रश्न असल्यास कृपया आमच्याशी संपर्क साधा वापरा.';
      case 'gu': return 'આ શરતો વિશે પ્રશ્નો હોય તો અમારો સંપર્ક કરો નો ઉપયોગ કરો.';
      case 'pa': return 'ਜੇਕਰ ਇਹਨਾਂ ਸਰਤਾਂ ਬਾਰੇ ਸਵਾਲ ਹਨ, ਤਾਂ ਸਾਡੇ ਨਾਲ ਸੰਪਰਕ ਕਰੋ ਵਰਤੋ।';
      case 'ur': return 'ان شرائط کے بارے میں سوالات کے لیے ہم سے رابطہ کریں استعمال کریں۔';
      case 'es': return 'Si tiene preguntas sobre estos Términos, utilice la sección Contáctenos en Ajustes.';
      case 'fr': return 'Si vous avez des questions sur ces conditions, utilisez la section Contactez-nous.';
      case 'de': return 'Wenn Sie Fragen zu diesen Bedingungen haben, nutzen Sie bitte den Bereich Kontakt.';
      case 'pt': return 'Se você tiver dúvidas sobre estes Termos, use a seção Fale Conosco em Configurações.';
      case 'it': return 'Per domande su questi Termini, utilizza la sezione Contattaci nelle Impostazioni.';
      case 'zh': return '如果您对本服务条款有疑问，请使用 CareCompanion 设置中提供的“联系我们”部分。';
      case 'ja': return '本規約に関するご質問は、設定の「お問い合わせ」よりご連絡ください。';
      case 'ko': return '본 약관에 대한 문의 사항은 설정의 문의하기를 이용해 주세요.';
      case 'ar': return 'إذا كانت لديك أسئلة حول شروط الخدمة هذه، يرجى استخدام قسم اتصل بنا في الإعدادات.';
      default: return 'If you have questions about these Terms of Service, please use the Contact Us section available in the CareCompanion Settings.';
    }
  }

  String get useCareCompanionResponsiblyTitle {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion का जिम्मेदारी से उपयोग करें';
      case 'te': return 'CareCompanion ని బాధ్యతాయుతంగా ఉపయోగించండి';
      case 'ta': return 'CareCompanion ஐப் பொறுப்புடன் பயன்படுத்தவும்';
      case 'kn': return 'CareCompanion ಅನ್ನು ಜವಾಬ್ದಾರಿಯಿಂದ ಬಳಸಿ';
      case 'ml': return 'CareCompanion ഉത്തരവാദിത്തത്തോടെ ഉപയോഗിക്കുക';
      case 'bn': return 'CareCompanion দায়িত্বশীলভাবে ব্যবহার করুন';
      case 'mr': return 'CareCompanion जबाबदारीने वापरा';
      case 'gu': return 'CareCompanion નો જવાબદારીપૂર્વક ઉપયોગ કરો';
      case 'pa': return 'CareCompanion ਦੀ ਜ਼ਿੰਮੇਵਾਰੀ ਨਾਲ ਵਰਤੋਂ ਕਰੋ';
      case 'ur': return 'CareCompanion کا ذمہ داری سے استعمال کریں';
      case 'es': return 'Use CareCompanion de manera responsable';
      case 'fr': return 'Utilisez CareCompanion de manière responsable';
      case 'de': return 'Nutzen Sie CareCompanion veranwortungsvoll';
      case 'pt': return 'Use o CareCompanion de forma responsável';
      case 'it': return 'Usa CareCompanion in modo responsabile';
      case 'zh': return '负责任地使用 CareCompanion';
      case 'ja': return 'CareCompanion を適切にご利用ください';
      case 'ko': return 'CareCompanion을 책임감 있게 사용하세요';
      case 'ar': return 'استخدم CareCompanion بمسؤولية';
      default: return 'Use CareCompanion responsibly';
    }
  }

  String get useCareCompanionResponsiblyDesc {
    switch (locale.languageCode) {
      case 'hi': return 'चिकित्सीय चिंताओं के लिए, हमेशा एक योग्य स्वास्थ्य देखभाल पेशेवर की सलाह पर भरोसा करें।';
      case 'te': return 'వైద్యపరమైన ఆందోళనల కోసం, ఎల్లప్పుడూ అర్హత కలిగిన డాక్టర్ సలహాపై ఆధారపడండి.';
      case 'ta': return 'மருத்துவ கவலைகளுக்கு, எப்போதும் தகுதியுள்ள மருத்துவ நிபுணரின் ஆலோசனையை நாடுங்கள்.';
      case 'kn': return 'ವೈದ್ಯಕೀಯ ಕಳವಳಗಳಿಗಾಗಿ, ಯಾವಾಗಲೂ ನುರಿತ ವೈದ್ಯರ ಸಲಹೆಯನ್ನು ಪಡೆಯಿರಿ.';
      case 'ml': return 'ആരോഗ്യപരമായ കാര്യങ്ങൾക്ക് എപ്പോഴും ഒരു ഡോക്ടറുടെ ഉപദേശം തേടുക.';
      case 'bn': return 'চিকিৎসা সংক্রান্ত যেকোনো উদ্বেগের জন্য সর্বদা একজন যোগ্য চিকিৎসকের পরামর্শ নিন।';
      case 'mr': return 'वैद्यकीय समस्यांसाठी नेहमी तज्ज्ञ डॉक्टरांच्या सल्ल्यावर विश्वास ठेवा.';
      case 'gu': return 'તબીબી ચિંતાઓ માટે, હંમેશા યોગ્ય તબીબી નિષ્ણાતની સલાહ પર આધાર રાખો.';
      case 'pa': return 'ਡਾਕਟਰੀ ਚਿੰਤਾਵਾਂ ਲਈ, ਹਮੇਸ਼ਾ ਯੋਗ ਡਾਕਟਰ ਦੀ ਸਲਾਹ ਲਓ।';
      case 'ur': return 'طبی تشویش کے لیے ہمیشہ کسی قابل ہیلتھ کیئر پروفیشنل کی ہدایت پر عمل کریں۔';
      case 'es': return 'Para problemas médicos, confíe siempre en el consejo de un profesional calificado.';
      case 'fr': return 'Pour les questions médicales, fiez-vous toujours aux conseils d\'un professionnel.';
      case 'de': return 'Verlassen Sie sich bei medizinischen Bedenken immer auf den Rat eines Facharztes.';
      case 'pt': return 'Para preocupações médicas, confie sempre nos conselhos de um profissional qualificado.';
      case 'it': return 'Per problemi medici, affidati sempre al parere di un medico qualificato.';
      case 'zh': return '对于医疗问题，请始终依赖合格医疗专业人员的建议。';
      case 'ja': return '懸念される症状については、必ず専門の医療従事者にご相談ください。';
      case 'ko': return '의학적 우려 사항은 항상 자격을 갖춘 의료 전문가의 조언에 의존하세요.';
      case 'ar': return 'بخصوص المخاوف الطبية، اعتمد دائمًا على نصيحة أخصائي رعاية صحية مؤهل.';
      default: return 'For medical concerns, always rely on advice from a qualified healthcare professional.';
    }
  }

  // ---------------------------------------------------------------------------
  // HELP CENTER FAQ
  // ---------------------------------------------------------------------------

  String get faq1Question {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion क्या है?';
      case 'te': return 'CareCompanion అంటే ఏమిటి?';
      case 'ta': return 'CareCompanion என்றால் என்ன?';
      case 'kn': return 'CareCompanion ಎಂದರೇನು?';
      case 'ml': return 'CareCompanion എന്നാൽ എന്താണ്?';
      case 'bn': return 'CareCompanion কী?';
      case 'mr': return 'CareCompanion म्हणजे काय?';
      case 'gu': return 'CareCompanion શું છે?';
      case 'pa': return 'CareCompanion ਕੀ ਹੈ?';
      case 'ur': return 'CareCompanion کیا ہے؟';
      case 'es': return '¿Qué es CareCompanion?';
      case 'fr': return 'Qu\'est-ce que CareCompanion ?';
      case 'de': return 'Was ist CareCompanion?';
      case 'pt': return 'O que é o CareCompanion?';
      case 'it': return 'Cos\'è CareCompanion?';
      case 'zh': return '什么是 CareCompanion？';
      case 'ja': return 'CareCompanion とは何ですか？';
      case 'ko': return 'CareCompanion이란 무엇인가요?';
      case 'ar': return 'ما هو CareCompanion؟';
      default: return 'What is CareCompanion?';
    }
  }

  String get faq1Answer {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion एक सहायक स्वास्थ्य और कल्याण मंच है जिसे स्तन स्वास्थ्य जागरूकता, शैक्षणिक संसाधन और मानसिक कल्याण सहायता प्रदान करने के लिए डिज़ाइन किया गया है।';
      case 'te': return 'CareCompanion అనేది రొమ్ము ఆరోగ్య అవగాహన, విద్యా వనరులు మరియు మానసిక సంక్షేమ మద్దతును అందించడానికి రూపొందించబడిన ఆరోగ్య మరియు సంక్షేమ వేదిక.';
      case 'ta': return 'CareCompanion என்பது மார்பக சுகாதார விழிப்புணர்வு, கல்வி வளங்கள் மற்றும் மன நல்வாழ்வு ஆதரவை வழங்க வடிவமைக்கப்பட்ட ஒரு சுகாதார தளமாகும்.';
      case 'kn': return 'CareCompanion ಎನ್ನುವುದು ಸ್ತನ ಆರೋಗ್ಯ ಜಾಗೃತಿ, ಶೈಕ್ಷಣಿಕ ಸಂಪನ್ಮೂಲಗಳು ಮತ್ತು ಮಾನಸಿಕ ಕ್ಷೇಮ ಬೆಂಬಲವನ್ನು ಒದಗಿಸಲು ವಿನ್ಯಾಸಗೊಳಿಸಲಾದ ಆರೋಗ್ಯ ಮತ್ತು ಕ್ಷೇಮ ವೇದಿಕೆಯಾಗಿದೆ.';
      case 'ml': return 'സ്തനാ രോഗ അവബോധം, വിദ്യാഭ്യാസ ഉറവിടങ്ങൾ, മാനസികാരോഗ്യ പിന്തുണ എന്നിവ നൽകുന്ന ഒരു പിന്തുണ പ്ലാറ്റ്‌ഫോമാണ് CareCompanion.';
      case 'bn': return 'CareCompanion হলো একটি স্বাস্থ্য ও মানসিক কল্যাণ সহায়ক প্ল্যাটফর্ম যা স্তন স্বাস্থ্য সচেতনতা, শিক্ষামূলক সংস্থান এবং সহায়তা প্রদান করে।';
      case 'mr': return 'CareCompanion हे एक सहाय्यक आरोग्य आणि कल्याण प्लॅटफॉर्म आहे जे सस्तन आरोग्य जागरूकता आणि शैक्षणिक संसाधने प्रदान करते.';
      case 'gu': return 'CareCompanion એ સ્તનના આરોગ્યની જાગૃતિ અને શૈક્ષણિક સંસાધનો પૂરા પાડવા માટે રચાયેલ આરોગ્ય મંચ છે.';
      case 'pa': return 'CareCompanion ਇੱਕ ਸਹਾਇਕ ਸਿਹਤ ਪਲੇਟਫਾਰਮ ਹੈ ਜੋ ਛਾਤੀ ਦੀ ਸਿਹਤ ਜਾਗਰੂਕਤਾ ਅਤੇ ਵਿਦਿਅਕ ਸਰੋਤ ਪ੍ਰਦਾਨ ਕਰਦਾ ਹੈ।';
      case 'ur': return 'CareCompanion ایک معاون صحت اور بہبود کا پلیٹ فارم ہے جو چھاتی کی صحت کی آگاہی اور تعلیمی وسائل فراہم کرتا ہے۔';
      case 'es': return 'CareCompanion es una plataforma de apoyo y salud diseñada para brindar concienciación sobre la salud mamaria y recursos educativos.';
      case 'fr': return 'CareCompanion est une plateforme de soutien et de santé conçue pour sensibiliser à la santé des seins et fournir des ressources.';
      case 'de': return 'CareCompanion ist eine unterstützende Gesundheitsplattform zur Förderung des Bewusstseins für Brustgesundheit und Wohlbefinden.';
      case 'pt': return 'CareCompanion é uma plataforma de apoio e saúde projetada para fornecer conscientização sobre a saúde das mamas e recursos educacionais.';
      case 'it': return 'CareCompanion è una piattaforma di supporto alla salute progettata per fornire sensibilizzazione sulla salute del seno e risorse educative.';
      case 'zh': return 'CareCompanion 是一个支持性的健康与福祉平台，旨在提供乳房健康意识、教育资源、心理健康支持以及相关支持服务的访问。';
      case 'ja': return 'CareCompanion は、乳房の健康意識の向上、教育リソース、メンタルウェルビーイング支援を提供するヘルスケアプラットフォームです。';
      case 'ko': return 'CareCompanion은 유방 건강 인식, 교육 리소스, 정신 건강 지원 및 관련 서비스를 제공하도록 설계된 건강 지원 플랫폼입니다.';
      case 'ar': return 'CareCompanion هو منصة داعمة للصحة والرفاهية تم تصميمها للتوعية بصحة الثدي وتوفير الموارد التعليمية ودعم الرفاهية النفسية.';
      default: return 'CareCompanion is a supportive health and wellbeing platform designed to provide breast health awareness, educational resources, mental wellbeing support, and access to relevant support services.';
    }
  }

  String get faq2Question {
    switch (locale.languageCode) {
      case 'hi': return 'क्या CareCompanion स्तन कैंसर का निदान करता है?';
      case 'te': return 'CareCompanion రొమ్ము క్యాన్సర్‌ను నిర్ధారిస్తుందా?';
      case 'ta': return 'CareCompanion மார்பகப் புற்றுநோயைக் கண்டறியுமா?';
      case 'kn': return 'CareCompanion ಸ್ತನ ಕ್ಯಾನ್ಸರ್ ಅನ್ನು ಪತ್ತೆಹಚ್ಚುತ್ತದೆಯೇ?';
      case 'ml': return 'CareCompanion സ്തനാർബുദം നിർണ്ണയിക്കുമോ?';
      case 'bn': return 'CareCompanion কি স্তন ক্যান্সার নির্ণয় করে?';
      case 'mr': return 'CareCompanion सस्तन कर्करोगाचे निदान करते का?';
      case 'gu': return 'શું CareCompanion સ્તન કેન્સરનું નિદાન કરે છે?';
      case 'pa': return 'ਕੀ CareCompanion ਛਾਤੀ ਦੇ ਕੈਂਸਰ ਦਾ ਨਿਦਾਨ ਕਰਦਾ ਹੈ?';
      case 'ur': return 'کیا CareCompanion چھاتی کے کینسر کی تشخیص کرتا ہے؟';
      case 'es': return '¿CareCompanion diagnostica el cáncer de mama?';
      case 'fr': return 'CareCompanion diagnostique-t-il le cancer du sein ?';
      case 'de': return 'Diagnostiziert CareCompanion Brustkrebs?';
      case 'pt': return 'O CareCompanion diagnostica câncer de mama?';
      case 'it': return 'CareCompanion diagnostica il cancro al seno?';
      case 'zh': return 'CareCompanion 是否诊断乳腺癌？';
      case 'ja': return 'CareCompanion は乳がんを診断しますか？';
      case 'ko': return 'CareCompanion은 유방암을 진단하나요?';
      case 'ar': return 'هل يشخص CareCompanion سرطان الثدي؟';
      default: return 'Does CareCompanion diagnose breast cancer?';
    }
  }

  String get faq2Answer {
    switch (locale.languageCode) {
      case 'hi': return 'नहीं। CareCompanion स्तन कैंसर या किसी अन्य स्थिति का निदान नहीं करता है। प्रश्नावली केवल एक शैक्षणिक उपकरण है।';
      case 'te': return 'లేదు. CareCompanion రొమ్ము క్యాన్సర్‌ను నిర్ధారించదు. ఈ ప్రశ్నావళి కేవలం విద్యా సాధనం మాత్రమే.';
      case 'ta': return 'இல்லை. CareCompanion மார்பகப் புற்றுநோயைக் கண்டறிவதில்லை. இந்த வினாடி வினா ஒரு கல்வி கருவி மட்டுமே.';
      case 'kn': return 'ಇಲ್ಲ. CareCompanion ಸ್ತನ ಕ್ಯಾನ್ಸರ್ ಅನ್ನು ಪತ್ತೆಹಚ್ಚುವುದಿಲ್ಲ. ಈ ಪ್ರಶ್ನಾವಳಿಯು ಶೈಕ್ಷಣಿಕ ಸಾಧನವಾಗಿದೆ.';
      case 'ml': return 'അല്ല. CareCompanion രോഗനിർണയം നടത്തുന്നില്ല. ഈ ചോദ്യവലി ഒരു വിദ്യാഭ്യാസ ഉപകരണം മാത്രമാണ്.';
      case 'bn': return 'না। CareCompanion স্তন ক্যান্সার বা অন্য কোনো রোগ নির্ণয় করে না। প্রশ্নাবলীটি একটি শিক্ষামূলক টুল মাত্র।';
      case 'mr': return 'नाही. CareCompanion सस्तन कर्करोगाचे निदान करत नाही. प्रश्नावली हे केवळ शैक्षणिक साधन आहे.';
      case 'gu': return 'ના. CareCompanion નિદાન કરતું નથી. આ પ્રશ્નાવલી માત્ર એક શૈક્ષણિક સાધન છે.';
      case 'pa': return 'ਨਹੀਂ। CareCompanion ਨਿਦਾਨ ਨਹੀਂ ਕਰਦਾ। ਇਹ ਪ੍ਰਸ਼ਨਮਾਲਾ ਸਿਰਫ਼ ਵਿਦਿਅਕ ਸਾਧਨ ਹੈ।';
      case 'ur': return 'نہیں، CareCompanion کینسر کی تشخیص نہیں کرتا۔ سوالنامہ صرف ایک تعلیمی ٹول ہے۔';
      case 'es': return 'No. CareCompanion no diagnostica cáncer de mama ni ninguna otra afección médica. El cuestionario es solo una herramienta educativa.';
      case 'fr': return 'Non. CareCompanion ne diagnostique aucun cancer du sein. Le questionnaire est un outil éducatif uniquement.';
      case 'de': return 'Nein. CareCompanion diagnostiziert keinen Brustkrebs. Der Fragebogen ist ein reines Bildungsinstrument.';
      case 'pt': return 'Não. O CareCompanion não diagnostica câncer de mama. O questionário é apenas uma ferramenta educacional.';
      case 'it': return 'No. CareCompanion non diagnostica il cancro al seno. Il questionnaire è solo uno strumento educativo.';
      case 'zh': return '不。CareCompanion 不诊断乳腺癌或任何其他医疗状况。乳房健康问卷是一个教育工具，不应用作医疗诊断。如发现异常请就医。';
      case 'ja': return 'いいえ。CareCompanion は乳がんやその他の疾患の診断は行いません。質問票は教育目的のツールです。';
      case 'ko': return '아니요. CareCompanion은 유방암이나 어떠한 질환도 진단하지 않습니다. 설문은 교육용 도구입니다.';
      case 'ar': return 'لا. لا يشخص CareCompanion سرطان الثدي أو أي حالة طبية أخرى. الاستبيان أداة تعليمية فقط.';
      default: return 'No. CareCompanion does not diagnose breast cancer or any other medical condition. The breast health questionnaire is an educational tool and should not be used as a medical diagnosis. If you notice a new or persistent breast change, consult a qualified healthcare professional.';
    }
  }

  String get faq3Question {
    switch (locale.languageCode) {
      case 'hi': return 'स्तन स्वास्थ्य प्रश्नावली कैसे काम करती है?';
      case 'te': return 'రొమ్ము ఆరోగ్య ప్రశ్నావళి ఎలా పనిచేస్తుంది?';
      case 'ta': return 'மார்பக சுகாதார கேள்வித்தாள் எவ்வாறு செயல்படுகிறது?';
      case 'kn': return 'ಸ್ತನ ಆರೋಗ್ಯ ಪ್ರಶ್ನಾವಳಿ ಹೇಗೆ ಕೆಲಸ ಮಾಡುತ್ತದೆ?';
      case 'ml': return 'സ്തനാ രോഗ ചോദ്യവലി എങ്ങനെ പ്രവർത്തിക്കുന്നു?';
      case 'bn': return 'স্তন স্বাস্থ্য প্রশ্নাবলী কীভাবে কাজ করে?';
      case 'mr': return 'सस्तन आरोग्य प्रश्नावली कशी काम करते?';
      case 'gu': return 'સ્તન આરોગ્ય પ્રશ્નાવલી કેવી રીતે કામ કરે છે?';
      case 'pa': return 'ਛਾਤੀ ਦੀ ਸਿਹਤ ਪ੍ਰਸ਼ਨਮਾਲਾ ਕਿਵੇਂ ਕੰਮ ਕਰਦੀ ਹੈ?';
      case 'ur': return 'چھاتی کی صحت کا سوالنامہ کیسے کام کرتا ہے؟';
      case 'es': return '¿Cómo funciona el cuestionario de salud mamaria?';
      case 'fr': return 'Comment fonctionne le questionnaire sur la santé des seins ?';
      case 'de': return 'Wie funktioniert der Fragebogen zur Brustgesundheit?';
      case 'pt': return 'Como funciona o questionário de saúde das mamas?';
      case 'it': return 'Come funziona il questionario sulla salute del seno?';
      case 'zh': return '乳房健康问卷是如何工作的？';
      case 'ja': return '乳房の健康質問票はどのように機能しますか？';
      case 'ko': return '유방 건강 설문지는 어떻게 작동하나요?';
      case 'ar': return 'كيف يعمل استبيان صحة الثدي؟';
      default: return 'How does the breast health questionnaire work?';
    }
  }

  String get faq3Answer {
    switch (locale.languageCode) {
      case 'hi': return 'प्रश्नावली आपकी आयु, लक्षण, पिछली स्थितियों और पारिवारिक इतिहास के बारे में प्रश्न पूछती है।';
      case 'te': return 'ప్రశ్నావళి మీ వయస్సు, లక్షణాలు మరియు కుటుంబ చరిత్ర గురించి ప్రశ్నలను అడుగుతుంది.';
      case 'ta': return 'கேள்வித்தாள் உங்கள் வயது, அறிகுறிகள் மற்றும் குடும்ப வரலாறு பற்றிய கேள்விகளைக் கேட்கிறது.';
      case 'kn': return 'ಪ್ರಶ್ನಾವಳಿಯು ನಿಮ್ಮ ವಯಸ್ಸು, ರೋಗಲಕ್ಷಣಗಳು ಮತ್ತು ಕುಟುಂಬದ ಇತಿಹಾಸದ ಬಗ್ಗೆ ಪ್ರಶ್ನೆಗಳನ್ನು ಕೇಳುತ್ತದೆ.';
      case 'ml': return 'ചോദ്യവലി നിങ്ങളുടെ വയസ്സ്, ലക്ഷണങ്ങൾ, കുടുംബ ചരിത്രം എന്നിവയെക്കുറിച്ച് ചോദിക്കുന്നു.';
      case 'bn': return 'প্রশ্নাবলীটি আপনার বয়স, লক্ষণ এবং পারিবারিক ইতিহাস সম্পর্কে প্রশ্ন জিজ্ঞাসা করে।';
      case 'mr': return 'प्रश्नावली तुमच्या वयाबद्दल, लक्षणांबद्दल आणि कौटुंबिक इतिहासाबद्दल विचारते.';
      case 'gu': return 'પ્રશ્નાવલી તમારી ઉંમર, લક્ષણો અને કૌટુંબિક ઇતિહાસ વિશે પ્રશ્નો પૂછે છે.';
      case 'pa': return 'ਪ੍ਰਸ਼ਨਮਾਲਾ ਤੁਹਾਡੀ ਉਮਰ, ਲੱਛਣਾਂ ਅਤੇ ਪਿਛਲੇ ਇਤਿਹਾਸ ਬਾਰੇ ਸਵਾਲ ਪੁੱਛਦੀ ਹੈ।';
      case 'ur': return 'سوالنامہ آپ کی عمر، علامات اور خاندانی تاریخ کے بارے میں سوالات پوچھتا ہے۔';
      case 'es': return 'El cuestionario realiza preguntas sobre su edad, síntomas, antecedentes y factores de riesgo.';
      case 'fr': return 'Le questionnaire pose une série de questions sur votre âge, vos symptômes et vos antécédents.';
      case 'de': return 'Der Fragebogen stellt Fragen zu Ihrem Alter, Symptomen und Ihrer Krankengeschichte.';
      case 'pt': return 'O questionário faz perguntas sobre sua idade, sintomas e histórico familiar.';
      case 'it': return 'Il questionario pone domande su età, sintomi e storia familiare.';
      case 'zh': return '问卷围绕您的年龄、症状、过往乳房状况、家族史、月经与生育史等提出一系列问题。';
      case 'ja': return '年齢、症状、既往歴、家族歴などに関する一连の質問に回答する形式です。';
      case 'ko': return '설문지는 귀하의 연령, 증상, 과거 병력, 가족력 등에 대해 일련의 질문을 제공합니다.';
      case 'ar': return 'يطرح الاستبيان سلسلة من الأسئلة حول عمرك وأعراضك والتاريخ العائلي والحالة الصحية.';
      default: return 'The questionnaire asks a series of questions about your age, symptoms, previous breast conditions, family history, pregnancy history, menopause, hormone replacement therapy, and screening history. Some questions appear based on your previous answers.';
    }
  }

  String get faq4Question {
    switch (locale.languageCode) {
      case 'hi': return 'यदि मुझे कोई चिंताजनक लक्षण है तो मुझे क्या करना चाहिए?';
      case 'te': return 'ఆందోళనకరమైన లక్షణం ఉంటే నేను ఏమి చేయాలి?';
      case 'ta': return 'கவலையளிக்கும் அறிகுறி இருந்தால் நான் என்ன செய்ய வேண்டும்?';
      case 'kn': return 'ಉದ್ವೇಗಕಾರಿ ರೋಗಲಕ್ಷಣವಿದ್ದರೆ ನಾನು ಏನು ಮಾಡಬೇಕು?';
      case 'ml': return 'ആശങ്കാജനകമായ ലക്ഷണങ്ങളുണ്ടെങ്കിൽ ഞാൻ എന്ത് ചെയ്യണം?';
      case 'bn': return 'আমার কোনো উদ্বেগজনক লক্ষণ থাকলে কী করা উচিত?';
      case 'mr': return 'मला काळजी वाटणारे लक्षण असल्यास मी काय करावे?';
      case 'gu': return 'જો મને ચિંતાજનક લક્ષણ હોય તો મારે શું કરવું જોઈએ?';
      case 'pa': return 'ਜੇਕਰ ਮੈਨੂੰ ਕੋਈ ਚਿੰਤਾਜਨਕ ਲੱਛਣ ਹੈ ਤਾਂ ਮੈਨੂੰ ਕੀ ਕਰਨਾ ਚਾਹੀਦਾ ਹੈ?';
      case 'ur': return 'اگر مجھے تشویشناک علامت ہو تو مجھے کیا کرنا چاہیے؟';
      case 'es': return '¿Qué debo hacer si tengo un síntoma preocupante?';
      case 'fr': return 'Que dois-je faire si j\'ai un symptôme préoccupant ?';
      case 'de': return 'Was sollte ich tun, wenn ich ein besorgniserregendes Symptom habe?';
      case 'pt': return 'O que devo fazer se tiver um sintoma preocupante?';
      case 'it': return 'Cosa devo fare se ho un sintomo preoccupante?';
      case 'zh': return '如果我有令人担心的症状，我该怎么办？';
      case 'ja': return '気になる症状がある場合はどうすればよいですか？';
      case 'ko': return '걱정되는 증상이 있으면 어떻게 해야 하나요?';
      case 'ar': return 'ماذا يجب أن أفعل إذا كان لدي عرض مثير للقلق؟';
      default: return 'What should I do if I have a concerning symptom?';
    }
  }

  String get faq4Answer {
    switch (locale.languageCode) {
      case 'hi': return 'CareCompanion लक्षण का कारण निर्धारित नहीं कर सकता है। यदि आप कोई बदलाव देखते हैं, तो किसी योग्य स्वास्थ्य देखभाल पेशेवर से परामर्श लें।';
      case 'te': return 'CareCompanion లక్షణానికి గల కారణాన్ని నిర్ధారించలేదు. మీరు ఏదైనా మార్పును గమనిస్తే, డాక్టర్‌ను సంప్రదించండి.';
      case 'ta': return 'CareCompanion அறிகுறியின் காரணத்தை தீர்மானிக்க முடியாது. மாற்றத்தைக் கண்டால், மருத்துவரை அணுகவும்.';
      case 'kn': return 'CareCompanion ರೋಗಲಕ್ಷಣದ ಕಾರಣವನ್ನು ನಿರ್ಧರಿಸಲು ಸಾಧ್ಯವಿಲ್ಲ. ವೈದ್ಯರನ್ನು ಸಂಪರ್ಕಿಸಿ.';
      case 'ml': return 'CareCompanion-ന് കാരണം നിർണ്ണയിക്കാനാകില്ല. മാറ്റങ്ങൾ കണ്ടാൽ ഡോക്ടറെ കാണുക.';
      case 'bn': return 'CareCompanion লক্ষণের কারণ নির্ধারণ করতে পারে না। পরিবর্তন লক্ষ্য করলে ডাক্তারের পরামর্শ নিন।';
      case 'mr': return 'CareCompanion लक्षणाचे कारण ठरवू शकत नाही. बदल दिसल्यास डॉक्टरांचा सल्ला घ्या.';
      case 'gu': return 'CareCompanion કારણ નક્કી કરી શકતું નથી. ફેરફાર જણાય તો તબીબની સલાહ લો.';
      case 'pa': return 'CareCompanion ਲੱਛਣ ਦਾ ਕਾਰਨ ਨਹੀਂ ਦੱਸ ਸਕਦਾ। ਤਬਦੀਲੀ ਦੇਖਣ \'ਤੇ ਡਾਕਟਰ ਨੂੰ ਮਿਲੋ।';
      case 'ur': return 'CareCompanion علامت کی وجہ نہیں بتا سکتا۔ اگر تبدیلی محسوس ہو تو ڈاکٹر سے رجوع کریں۔';
      case 'es': return 'Si tiene un cambio mamario inusual o persistente, programe una evaluación con un profesional calificado.';
      case 'fr': return 'Consultez un professionnel de santé qualifié si vous remarquez un changement persistant.';
      case 'de': return 'Konsultieren Sie einen qualifizierten Arzt, wenn Sie eine Veränderung feststellen.';
      case 'pt': return 'Agende uma avaliação com um profissional de saúde se notar alguma alteração persistente.';
      case 'it': return 'Consulta un medico qualificato se noti un cambiamento insolito o persistente.';
      case 'zh': return 'CareCompanion 无法确定症状的原因。如果发现新的或持续存在的乳房变化，请联系合格的医生安排评估。紧急情况请呼叫急救。';
      case 'ja': return 'アプリでは原因を特定できません。変化に気づいた場合は直ちに専門医の診察を受けてください。';
      case 'ko': return 'CareCompanion은 원인을 판단할 수 없습니다. 변화가 관찰되면 전문 의료진의 진료를 받으세요.';
      case 'ar': return 'لا يمكن لـ CareCompanion تحديد سبب العرض. إذا كان لديك تغيرات مستمرة، استشر طبيبًا مختصًا.';
      default: return 'CareCompanion cannot determine the cause of a symptom. If you have a new, unusual, or persistent breast change, arrange an evaluation with a qualified healthcare professional. For a medical emergency, contact your local emergency service immediately.';
    }
  }

  String get faq5Question {
    switch (locale.languageCode) {
      case 'hi': return 'मानसिक कल्याण अनुभाग क्या है?';
      case 'te': return 'మానసిక సంక్షేమ విభాగం అంటే ఏమిటి?';
      case 'ta': return 'மன நல்வாழ்வுப் பகுதி என்றால் என்ன?';
      case 'kn': return 'ಮಾನಸಿಕ ಕ್ಷೇಮ ವಿಭಾಗ ಎಂದರೇನು?';
      case 'ml': return 'മാനസികാരോഗ്യ വിഭാഗം എന്നാൽ എന്താണ്?';
      case 'bn': return 'মানসিক কল্যাণ বিভাগটি কী?';
      case 'mr': return 'मानसिक कल्याण विभाग काय आहे?';
      case 'gu': return 'માનસિક સુખાકારી વિભાગ શું છે?';
      case 'pa': return 'ਮਾਨਸਿਕ ਤੰਦਰੁਸਤੀ ਸੈਕਸ਼ਨ ਕੀ ਹੈ?';
      case 'ur': return 'ذہنی بہبود کا شعبہ کیا ہے؟';
      case 'es': return '¿Qué es la sección de Bienestar Mental?';
      case 'fr': return 'Qu\'est-ce que la section Bien-être mental ?';
      case 'de': return 'Was ist der Bereich Mentales Wohlbefinden?';
      case 'pt': return 'O que é a seção de Bem-Estar Mental?';
      case 'it': return 'Cos\'è la sezione Benessere Mentale?';
      case 'zh': return '心理健康（Mental Wellbeing）部分是什么？';
      case 'ja': return 'メンタルウェルビーイングセクションとは何ですか？';
      case 'ko': return '정신 건강(Mental Wellbeing) 섹션은 무엇인가요?';
      case 'ar': return 'ما هو قسم الرفاهية النفسية؟';
      default: return 'What is the Mental Wellbeing section?';
    }
  }

  String get faq5Answer {
    switch (locale.languageCode) {
      case 'hi': return 'मानसिक कल्याण अनुभाग मनोदशा जांच, श्वास व्यायाम और तनाव मार्गदर्शन सहित सहायक गतिविधियां प्रदान करता है।';
      case 'te': return 'మానసిక సంక్షేమ విభాగం మూడ్ చెక్-ఇన్‌లు, శ్వాస వ్యాయామాలు మరియు ఒత్తిడి మార్గదర్శకాన్ని అందిస్తుంది.';
      case 'ta': return 'மன நல்வாழ்வுப் பகுதி மனநிலை சோதனைகள், சுவாசப் பயிற்சிகள் மற்றும் மன அழுத்த வழிகாட்டுதலை வழங்குகிறது.';
      case 'kn': return 'ಮಾನಸಿಕ ಕ್ಷೇಮ ವಿಭಾಗವು ಮೂಡ್ ಚೆಕ್-ಇನ್‌ಗಳು, ಉಸಿರಾಟದ ವ್ಯಾಯಾಮಗಳನ್ನು ಒದಗಿಸುತ್ತದೆ.';
      case 'ml': return 'മൂഡ് ട്രാക്കിംഗ്, ശ്വസന വ്യായാമങ്ങൾ, സ്ട്രെസ് ഗൈഡൻസ് എന്നിവ ഈ വിഭാഗത്തിൽ ലഭ്യമാണ്.';
      case 'bn': return 'মানসিক কল্যাণ সেকশনটি মুড চেক-ইন, শ্বাস-প্রশ্বাসের ব্যায়াম এবং মানসিক চাপের নির্দেশিকা প্রদান করে।';
      case 'mr': return 'मानसिक कल्याण विभाग मूड चेक-इन, श्वासोच्छवासाचे व्यायाम आणि तणाव मार्गदर्शन प्रदान करतो.';
      case 'gu': return 'આ વિભાગ મૂડ ચેક-ઇન, શ્વાસની કસરતો અને તણાવ માર્ગદર્શન પૂરું પાડે છે.';
      case 'pa': return 'ਮਾਨਸਿਕ ਤੰਦਰੁਸਤੀ ਸੈਕਸ਼ਨ ਮੂਡ ਚੈੱਕ-ਇਨ ਅਤੇ ਸਾਹ ਦੀਆਂ ਕਸਰਤਾਂ ਪ੍ਰਦਾਨ ਕਰਦਾ ਹੈ।';
      case 'ur': return 'ذہنی بہبود کا شعبہ موڈ چیک ان، سانس کی مشقیں اور تناؤ کی رہنمائی فراہم کرتا ہے۔';
      case 'es': return 'La sección de Bienestar Mental ofrece actividades de apoyo, ejercicios de respiración y control del estrés.';
      case 'fr': return 'La section Bien-être mental propose des exercices de respiration et des conseils sur le stress.';
      case 'de': return 'Der Bereich bietet Atemübungen, Stimmungs-Check-ins und Ratschläge zum Stressabbau.';
      case 'pt': return 'A seção oferece check-ins de humor, exercícios de respiração e orientação para o estresse.';
      case 'it': return 'La sezione offre check-in dell\'umore, esercizi di respirazione e consigli sullo stress.';
      case 'zh': return '心理健康部分提供支持性活动和教育资源，包括情绪打卡、呼吸练习、压力指导和专业支持信息。';
      case 'ja': return '気分チェック、呼吸法、ストレス対処法など、心身を整えるための各種アクティビティを提供します。';
      case 'ko': return '정신 건강 섹션은 기분 체크인, 호흡 운동, 스트레스 관리 안내 등의 활동을 제공합니다.';
      case 'ar': return 'يوفر قسم الرفاهية النفسية أنشطة داعمة بما في ذلك تمارين التنفس وإرشادات التعامل مع التوتر.';
      default: return 'The Mental Wellbeing section provides supportive activities and educational resources, including mood check-ins, breathing exercises, stress guidance, anxiety resources, and information about professional support.';
    }
  }

  String get faq6Question {
    switch (locale.languageCode) {
      case 'hi': return 'मैं सहायता सेवा से कैसे संपर्क कर सकता हूं?';
      case 'te': return 'నేను సపోర్ట్ సేవను ఎలా సంప్రదించాలి?';
      case 'ta': return 'ஆதரவு சேவையை நான் எவ்வாறு தொடர்பு கொள்வது?';
      case 'kn': return 'ನಾನು ಬೆಂಬಲ ಸೇವೆಯನ್ನು ಹೇಗೆ ಸಂಪರ್ಕಿಸಲಿ?';
      case 'ml': return 'ഒരു പിന്തുണ സേവനവുമായി എങ്ങനെ ബന്ധപ്പെടാം?';
      case 'bn': return 'আমি কীভাবে কোনো সহায়তা সেবায় যোগাযোগ করব?';
      case 'mr': return 'मी समर्थन सेवेशी कसा संपर्क साधू शकतो?';
      case 'gu': return 'હું સહાયક સેવા સાથે કેવી રીતે સંપર્ક કરી શકું?';
      case 'pa': return 'ਮੈਂ ਸਹਾਇਤਾ ਸੇਵਾ ਨਾਲ ਕਿਵੇਂ ਸੰਪਰਕ ਕਰ ਸਕਦਾ ਹਾਂ?';
      case 'ur': return 'میں سپورٹ سروس سے کیسے رابطہ کروں؟';
      case 'es': return '¿Cómo me pongo en contacto con un servicio de soporte?';
      case 'fr': return 'Comment contacter un service d\'assistance ?';
      case 'de': return 'Wie kontaktiere ich einen Unterstützungsdienst?';
      case 'pt': return 'Como entro em contato com um serviço de suporte?';
      case 'it': return 'Come posso contattare un servizio di supporto?';
      case 'zh': return '我如何联系支持服务？';
      case 'ja': return '支援サービスへの連絡方法は？';
      case 'ko': return '지원 서비스에 어떻게 연락하나요?';
      case 'ar': return 'كيف يمكنني الاتصال بخدمة الدعم؟';
      default: return 'How do I contact a support service?';
    }
  }

  String get faq6Answer {
    switch (locale.languageCode) {
      case 'hi': return 'नेविगेशन से हॉटलाइन अनुभाग खोलें। आप सीधे कॉल, विजिट या नेविगेट बटन का उपयोग कर सकते हैं।';
      case 'te': return 'హాట్‌లైన్ విభాగాన్ని తెరవండి. నేరుగా కాల్, విజిట్ లేదా నావిగేట్ బటన్‌లను ఉపయోగించండి.';
      case 'ta': return 'ஹாட்லைன் பகுதியைத் திறக்கவும். நேரடியாக அழைக்கவும் அல்லது வழிசெலுத்தவும்.';
      case 'kn': return 'ಹಟ್‌ಲೈನ್ ವಿಭಾಗವನ್ನು ತೆರೆಯಿರಿ. ಕರೆ ಅಥವಾ ನ್ಯಾವಿಗೇಟ್ ಬಟನ್‌ಗಳನ್ನು ಬಳಸಿ.';
      case 'ml': return 'ഹോട്ട്‌ലൈൻ വിഭാഗം തുറക്കുക. കോൾ, വിസിറ്റ് ബട്ടണുകൾ ഉപയോഗിക്കാം.';
      case 'bn': return 'হটলাইন সেকশন খুলুন। সরাসরি কল বা নেভিগেট বোতাম ব্যবহার করুন।';
      case 'mr': return 'हॉटलाइन विभाग उघडा. थेट कॉल किंवा नेव्हिगेट बटणे वापरा.';
      case 'gu': return 'હોટલાઇન વિભાગ ખોલો. કોલ અથવા નેવિગેટ બટનનો ઉપયોગ કરો.';
      case 'pa': return 'ਹੌਟਲਾਈਨ ਸੈਕਸ਼ਨ ਖੋਲ੍ਹੋ। ਕਾਲ ਜਾਂ ਨੇਵੀਗੇਟ ਬਟਨਾਂ ਦੀ ਵਰਤੋਂ ਕਰੋ।';
      case 'ur': return 'ہاٹ لائن سیکشن کھولیں۔ کال، وزٹ یا نیویگیٹ کے بٹن استعمال کریں۔';
      case 'es': return 'Abra la sección Línea directa en la navegación inferior para llamar o navegar hasta el servicio.';
      case 'fr': return 'Ouvrez la section Ligne d\'assistance dans la navigation pour appeler ou vous y rendre.';
      case 'de': return 'Öffnen Sie den Bereich Hotline in der unteren Navigation, um den Dienst anzurufen.';
      case 'pt': return 'Abra a seção Linha Direta na navegação inferior para ligar ou navegar até o serviço.';
      case 'it': return 'Apri la sezione Hotline dalla navigazione in basso per chiamare o raggiungere il servizio.';
      case 'zh': return '从底部导航打开“热线”部分。根据服务类型，您可以使用“呼叫”、“访问”或“导航”按钮。';
      case 'ja': return '画面下部のホットラインから、電話、Webサイト訪問、ナビゲーションを利用できます。';
      case 'ko': return '하단 탐색에서 핫라인 섹션을 엽니다. 버튼을 사용하여 바로 전화하거나 안내를 받으세요.';
      case 'ar': return 'افتح قسم الخط الساخن من التنقل السفلي. يمكنك استخدام أزرار الاتصال أو الزيارة.';
      default: return 'Open the Hotline section from the bottom navigation. Depending on the service, you can use the Call, Visit, or Navigate buttons to access the relevant service.';
    }
  }

  String get faq7Question {
    switch (locale.languageCode) {
      case 'hi': return 'क्या मैं अपनी प्रोफ़ाइल जानकारी बदल सकता हूं?';
      case 'te': return 'నేను నా ప్రొఫైల్ సమాచారాన్ని మార్చవచ్చా?';
      case 'ta': return 'என் சுயவிவரத் தகவலை மாற்ற முடியுமா?';
      case 'kn': return 'ನನ್ನ ಪ್ರೊಫೈಲ್ ಮಾಹಿತಿಯನ್ನು ಬದಲಾಯಿಸಬಹುದೇ?';
      case 'ml': return 'എന്റെ പ്രൊഫൈൽ വിവരങ്ങൾ മാറ്റാനാകുമോ?';
      case 'bn': return 'আমি কি আমার প্রোফাইল তথ্য পরিবর্তন করতে পারি?';
      case 'mr': return 'मी माझी प्रोफाइल माहिती बदलू शकतो का?';
      case 'gu': return 'શું હું મારી પ્રોફાઇલ માહિતી બદલી શકું છું?';
      case 'pa': return 'ਕੀ ਮੈਂ ਆਪਣੀ ਪ੍ਰੋਫਾਈਲ ਜਾਣਕਾਰੀ ਬਦਲ ਸਕਦਾ ਹਾਂ?';
      case 'ur': return 'کیا میں اپنی پروفائل کی معلومات تبدیل کر سکتا ہوں؟';
      case 'es': return '¿Puedo cambiar la información de mi perfil?';
      case 'fr': return 'Puis-je modifier les informations de mon profil ?';
      case 'de': return 'Kann ich meine Profilinformationen ändern?';
      case 'pt': return 'Posso alterar as informações do meu perfil?';
      case 'it': return 'Posso modificare le informazioni del mio profilo?';
      case 'zh': return '我可以更改我的个人资料信息吗？';
      case 'ja': return 'プロフィール情報は変更できますか？';
      case 'ko': return '프로필 정보를 변경할 수 있나요?';
      case 'ar': return 'هل يمكنني تغيير معلومات ملفي الشخصي؟';
      default: return 'Can I change my profile information?';
    }
  }

  String get faq7Answer {
    switch (locale.languageCode) {
      case 'hi': return 'हां। प्रोफ़ाइल पर जाएं → सेटिंग्स → प्रोफ़ाइल संपादित करें। आप नाम, आयु, रक्त समूह और ईमेल अपडेट कर सकते हैं।';
      case 'te': return 'అవును. సెట్టింగ్‌లు → ప్రొఫైల్‌ను సవరించండి ఎంచుకోండి. మీరు వివరాలను నవీకరించవచ్చు.';
      case 'ta': return 'ஆம். அமைப்புகள் → சுயவிவரத்தைத் திருத்து என்பதைத் தேர்ந்தெடுக்கவும்.';
      case 'kn': return 'ಹೌದು. සැಟ್ಟಿಂಗ್ಸ್ → ಪ್ರೊಫೈಲ್ ಸಂಪಾದಿಸಿ ಆಯ್ಕೆಮಾಡಿ.';
      case 'ml': return 'അതെ. ക്രമീകരണങ്ങൾ → പ്രൊഫൈൽ എഡിറ്റ് ചെയ്യുക എന്നതിലേക്ക് പോകുക.';
      case 'bn': return 'হ্যাঁ। সেটিংস থেকে এডিট প্রোফাইল নির্বাচন করে আপনার তথ্য হালনাগাদ করতে পারেন।';
      case 'mr': return 'होय. सेटिंग्ज → प्रोफाइल संपादित करा वर जाऊन माहिती अपडेट करा.';
      case 'gu': return 'હા. સેટિંગ્સ → પ્રોફાઇલ સુધારો માં જઈને અપડેટ કરી શકો છો.';
      case 'pa': return 'ਹਾਂ। ਸੈਟਿੰਗਾਂ → ਪ੍ਰੋਫਾਈਲ ਐਡਿਟ ਵਿੱਚ ਜਾ ਕੇ ਅਪਡੇਟ ਕਰੋ।';
      case 'ur': return 'جی ہاں، ترتیبات → ایڈٹ پروفائل پر جا کر معلومات اپ ڈیٹ کر سکتے ہیں۔';
      case 'es': return 'Sí. Abra su perfil, vaya a Ajustes y seleccione Editar perfil para actualizar sus datos.';
      case 'fr': return 'Oui. Allez dans Paramètres → Éditer le profil pour mettre à jour vos informations.';
      case 'de': return 'Ja. Gehen Sie zu Einstellungen → Profil bearbeiten, um Ihre Daten zu aktualisieren.';
      case 'pt': return 'Sim. Vá em Configurações → Editar Perfil para atualizar seus dados.';
      case 'it': return 'Sì. Vai su Impostazioni → Modifica profilo per aggiornare i tuoi dati.';
      case 'zh': return '是的。从右上角个人资料图标打开，转到设置，然后选择“编辑个人资料”。';
      case 'ja': return 'はい。設定画面の「プロフィール編集」から、氏名、年齢、血液型、メールアドレスを更新できます。';
      case 'ko': return '네. 프로필 아이콘에서 설정 → 프로필 수정으로 이동하여 이름, 연령, 이메일 등을 수정하세요.';
      case 'ar': return 'نعم. افتح الملف الشخصي والانتقال إلى الإعدادات ثم تعديل الملف الشخصي لتحديث بياناتك.';
      default: return 'Yes. Open your profile from the top-right profile icon, go to Settings, and select Edit Profile. You can update your name, age, blood group, and email address.';
    }
  }

  String get faq8Question {
    switch (locale.languageCode) {
      case 'hi': return 'क्या मैं अपनी सूचना प्राथमिकताओं को बदल सकता हूं?';
      case 'te': return 'నేను నా నోటిఫికేషన్ ప్రాధాన్యతలను మార్చవచ్చా?';
      case 'ta': return 'என் அறிவிப்பு விருப்பங்களை மாற்ற முடியுமா?';
      case 'kn': return 'ನನ್ನ ಸೂಚನೆ ಪ್ರಾಶಸ್ತ್ಯಗಳನ್ನು ಬದಲಾಯಿಸಬಹುದೇ?';
      case 'ml': return 'അറിയിപ്പ് മുൻഗണനകൾ മാറ്റാനാകുമോ?';
      case 'bn': return 'আমি কি আমার নোটিফিকেশন পছন্দ পরিবর্তন করতে পারি?';
      case 'mr': return 'मी माझ्या सूचना पसंती बदलू शकतो का?';
      case 'gu': return 'શું હું મારી નોટિફિકેશન પસંદગીઓ બદલી શકું છું?';
      case 'pa': return 'ਕੀ ਮੈਂ ਆਪਣੀਆਂ ਨੋਟੀਫਿਕੇਸ਼ਨ ਪਸੰਦਾਂ ਬਦਲ ਸਕਦਾ ਹਾਂ?';
      case 'ur': return 'کیا میں اپنی نوٹیفکیشن کی ترجیحات تبدیل کر سکتا ہوں؟';
      case 'es': return '¿Puedo cambiar mis preferencias de notificación?';
      case 'fr': return 'Puis-je modifier mes préférences de notification ?';
      case 'de': return 'Kann ich meine Benachrichtigungseinstellungen ändern?';
      case 'pt': return 'Posso alterar minhas preferências de notificação?';
      case 'it': return 'Posso modificare le mie preferenze di notifica?';
      case 'zh': return '我可以更改我的通知偏好吗？';
      case 'ja': return '通知設定は変更できますか？';
      case 'ko': return '알림 환경설정을 변경할 수 있나요?';
      case 'ar': return 'هل يمكنني تغيير تفضيلات الإشعارات الخاصة بي؟';
      default: return 'Can I change my notification preferences?';
    }
  }

  String get faq8Answer {
    switch (locale.languageCode) {
      case 'hi': return 'हां। सेटिंग्स → सूचना प्राथमिकताएं पर जाएं और श्रेणियों को नियंत्रित करें।';
      case 'te': return 'అవును. సెట్టింగ్‌లు → నోటిఫికేషన్ ప్రాధాన్యతలకు వెళ్ళండి.';
      case 'ta': return 'ஆம். அமைப்புகள் → அறிவிப்பு விருப்பங்களுக்குச் செல்லவும்.';
      case 'kn': return 'ಹೌದು. ಸ್ಯಾಟಿಂಗ್ಸ್ → ಸೂಚನೆ ಪ್ರಾಶಸ್ತ್ಯಗಳಿಗೆ ಹೋಗಿ.';
      case 'ml': return 'അതെ. ക്രമീകരണങ്ങൾ → അറിയിപ്പ് മുൻഗണനകൾ എന്നതിലേക്ക് പോകുക.';
      case 'bn': return 'হ্যাঁ। সেটিংসে গিয়ে নোটিফিকেশন পছন্দসমূহ পরিবর্তন করতে পারেন।';
      case 'mr': return 'होय. सेटिंग्ज → सूचना पसंती वर जाऊन बदल करा.';
      case 'gu': return 'હા. સેટિંગ્સ → નોટિફિકેશન પસંદગીઓ પર જાઓ.';
      case 'pa': return 'ਹਾਂ। ਸੈਟਿੰਗਾਂ → ਨੋਟੀਫਿਕੇਸ਼ਨ ਪਸੰਦਾਂ \'ਤੇ ਜਾਓ।';
      case 'ur': return 'جی ہاں، ترتیبات → نوٹیفکیشن کی ترجیحات پر جائیں۔';
      case 'es': return 'Sí. Vaya a Ajustes → Preferencias de notificación para controlar lo que recibe.';
      case 'fr': return 'Oui. Allez dans Paramètres → Préférences de notification.';
      case 'de': return 'Ja. Gehen Sie zu Einstellungen → Benachrichtigungseinstellungen.';
      case 'pt': return 'Sim. Vá em Configurações → Preferências de Notificação.';
      case 'it': return 'Sì. Vai su Impostazioni → Preferenze di notifica.';
      case 'zh': return '是的。转到设置 → 通知偏好。您可以控制应用中可用的通知类别。';
      case 'ja': return 'はい。「設定」→「通知設定」から、受け取る通知の种类を個別に設定できます。';
      case 'ko': return '네. 설정 → 알림 환경설정으로 이동하여 원하는 알림 항목을 켜고 끌 수 있습니다.';
      case 'ar': return 'نعم. انتقل إلى الإعدادات ← تفضيلات الإشعارات لتخصيص الفئات التي تفضلها.';
      default: return 'Yes. Go to Settings → Notification Preferences. You can control the notification categories available in the app.';
    }
  }

  String get faq9Question {
    switch (locale.languageCode) {
      case 'hi': return 'मैं भाषा कैसे बदलूं?';
      case 'te': return 'నేను భాషను ఎలా మార్చాలి?';
      case 'ta': return 'மொழியை எவ்வாறு மாற்றுவது?';
      case 'kn': return 'ನಾನು ಭಾಷೆಯನ್ನು ಹೇಗೆ ಬದಲಾಯಿಸಲಿ?';
      case 'ml': return 'ഭാഷ എങ്ങനെ മാറ്റാം?';
      case 'bn': return 'আমি কীভাবে ভাষা পরিবর্তন করব?';
      case 'mr': return 'मी भाषा कशी बदलू शकतो?';
      case 'gu': return 'હું ભાષા કેવી રીતે બદલી શકું?';
      case 'pa': return 'ਮੈਂ ਭਾਸ਼ਾ ਕਿਵੇਂ ਬਦਲਾਂ?';
      case 'ur': return 'میں زبان کیسے تبدیل کروں؟';
      case 'es': return '¿Cómo cambio el idioma?';
      case 'fr': return 'Comment changer de langue ?';
      case 'de': return 'Wie ändere ich die Sprache?';
      case 'pt': return 'Como mudo o idioma?';
      case 'it': return 'Come cambio la lingua?';
      case 'zh': return '我如何更改语言？';
      case 'ja': return '言語はどのように変更しますか？';
      case 'ko': return '언어를 어떻게 변경하나요?';
      case 'ar': return 'كيف أغير اللغة؟';
      default: return 'How do I change the language?';
    }
  }

  String get faq9Answer {
    switch (locale.languageCode) {
      case 'hi': return 'सेटिंग्स → भाषा पर जाएं और अपनी पसंदीदा भाषा चुनें।';
      case 'te': return 'సెట్టింగ్‌లు → భాషకు వెళ్లి మీ భాషను ఎంచుకోండి.';
      case 'ta': return 'அமைப்புகள் → மொழி என்பதற்குச் சென்று உங்கள் மொழியைத் தேர்ந்தெடுக்கவும்.';
      case 'kn': return 'ಸ್ಯಾಟಿಂಗ್ಸ್ → ಭಾಷೆಗೆ ಹೋಗಿ ನಿಮ್ಮ ಭಾಷೆಯನ್ನು ಆಯ್ಕೆಮಾಡಿ.';
      case 'ml': return 'ക്രമീകരണങ്ങൾ → ഭാഷ എന്നതിലേക്ക് പോയി തിരഞ്ഞെടുക്കുക.';
      case 'bn': return 'সেটিংস → ভাষা সেকশনে গিয়ে পছন্দের ভাষা চয়ন করুন।';
      case 'mr': return 'सेटिंग्ज → भाषा वर जाऊन तुमची भाषा निवडा.';
      case 'gu': return 'સેટિંગ્સ → ભાષા પર જાઓ અને ભાષા પસંદ કરો.';
      case 'pa': return 'ਸੈਟਿੰਗਾਂ → ਭਾਸ਼ਾ \'ਤੇ ਜਾ ਕੇ ਆਪਣੀ ਭਾਸ਼ਾ ਚੁਣੋ।';
      case 'ur': return 'ترتیبات → زبان پر جائیں اور اپنی پسندیدہ زبان منتخب کریں۔';
      case 'es': return 'Vaya a Ajustes → Idioma y seleccione su idioma preferido.';
      case 'fr': return 'Allez dans Paramètres → Langue et choisissez votre langue.';
      case 'de': return 'Gehen Sie zu Einstellungen → Sprache und wählen Sie Ihre Sprache.';
      case 'pt': return 'Vá em Configurações → Idioma e selecione seu idioma preferido.';
      case 'it': return 'Vai su Impostazioni → Lingua e seleziona la lingua preferita.';
      case 'zh': return '转到设置 → 语言，然后选择您的首选语言。您的选择将保存在设备上。';
      case 'ja': return '「設定」→「言語」に進み、お好みの言語を選択してください。設定は自動保存されます。';
      case 'ko': return '설정 → 언어로 이동하여 원하는 언어를 선택하세요. 선택 사항이 저장됩니다.';
      case 'ar': return 'انتقل إلى الإعدادات ← اللغة واختر لغتك المفضلة وسيتم حفظ التفضيل.';
      default: return 'Go to Settings → Language and select your preferred language. Your selection is saved on the device.';
    }
  }

  String get faq10Question {
    switch (locale.languageCode) {
      case 'hi': return 'क्या स्थान अनुमति आवश्यक है?';
      case 'te': return 'స్థాన అనుమతి అవసరమా?';
      case 'ta': return 'இருப்பிட அனுமதி தேவையா?';
      case 'kn': return 'ಸ್ಥಳದ ಅನುಮತಿ ಅಗತ್ಯವಿದೆಯೇ?';
      case 'ml': return 'ലൊക്കേഷൻ അനുമതി ആവശ്യമുണ്ടോ?';
      case 'bn': return 'অবস্থান অনুমতি কি প্রয়োজন?';
      case 'mr': return 'स्थान परवानगी आवश्यक आहे का?';
      case 'gu': return 'શું સ્થાન પરવાનગી જરૂરી છે?';
      case 'pa': return 'ਕੀ ਸਥਾਨ ਦੀ ਇਜਾਜ਼ਤ ਦੀ ਲੋੜ ਹੈ?';
      case 'ur': return 'کیا لوکیشن کی اجازت ضروری ہے؟';
      case 'es': return '¿Es obligatorio el permiso de ubicación?';
      case 'fr': return 'La permission de localisation est-elle obligatoire ?';
      case 'de': return 'Ist die Standortberechtigung erforderlich?';
      case 'pt': return 'A permissão de localização é obrigatória?';
      case 'it': return 'L\'autorizzazione di posizione è obbligatoria?';
      case 'zh': return '是否需要位置权限？';
      case 'ja': return '位置情報の許可は必須ですか？';
      case 'ko': return '위치 권한이 필수인가요?';
      case 'ar': return 'هل إذن الموقع مطلوب؟';
      default: return 'Is location permission required?';
    }
  }

  String get faq10Answer {
    switch (locale.languageCode) {
      case 'hi': return 'नहीं। स्थान पहुंच वैकल्पिक है। सक्षम होने पर यह पास के स्वास्थ्य केंद्र ढूंढने में मदद करता है।';
      case 'te': return 'లేదు. స్థాన ప్రాప్యత ఐచ్ఛికం. ఇది సమీపంలోని ఆసుపత్రులను కనుగొనడంలో సహాయపడుతుంది.';
      case 'ta': return 'இல்லை. இருப்பிட அணுகல் விருப்பமானது. இது அருகிலுள்ள மருத்துவமனைகளைக் கண்டறிய உதவும்.';
      case 'kn': return 'ಇಲ್ಲ. ಸ್ಥಳದ ಪ್ರವೇಶ ಐಚ್ಛಿಕವಾಗಿದೆ. ಇದು ಸಮೀಪದ ಕೇಂದ್ರಗಳನ್ನು ಹುಡುಕಲು ನೆರವಾಗುತ್ತದೆ.';
      case 'ml': return 'അല്ല. ലൊക്കേഷൻ ആക്സസ് ഐച്ഛികമാണ്.';
      case 'bn': return 'না। অবস্থান অনুমতি ঐচ্ছিক। এটি কাছাকাছি কেন্দ্রগুলো খুঁজে পেতে সহায়তা করে।';
      case 'mr': return 'नाही. स्थान प्रवेश ऐच्छिक आहे.';
      case 'gu': return 'ના. સ્થાન એક્સેસ વૈકલ્પિક છે.';
      case 'pa': return 'ਨਹੀਂ। ਸਥਾਨ ਪਹੁੰਚ ਚੋਣਵੀਂ ਹੈ।';
      case 'ur': return 'نہیں، لوکیشن تک رسائی اختیاری ہے۔';
      case 'es': return 'No. El acceso a la ubicación es opcional y ayuda a encontrar servicios de salud cercanos.';
      case 'fr': return 'Non. L\'accès à la localisation est facultatif et aide à trouver des services proches.';
      case 'de': return 'Nein. Der Standortzugriff ist optional und hilft bei der Suche nach Einrichtungen.';
      case 'pt': return 'Não. O acesso à localização é opcional e ajuda a encontrar instalações próximas.';
      case 'it': return 'No. L\'accesso alla posizione è opzionale e aiuta a trovare strutture sanitarie vicine.';
      case 'zh': return '不。位置访问是可选的。如果启用，它可以帮助查找附近的医疗设施。您可以通过设备设置管理权限。';
      case 'ja': return 'いいえ、任意です。許可すると周辺の医療機関の検索などに役立ちます。';
      case 'ko': return '아니요. 위치 접근은 선택 사항입니다. 주변 의료 시설 검색에 도움을 줍니다.';
      case 'ar': return 'لا. الوصول إلى الموقع اختياري ويمكن أن يساعد في العثور على المراكز القريبة.';
      default: return 'No. Location access is optional. If enabled, it can help with finding nearby healthcare facilities and relevant services. You can manage location permissions through your device settings.';
    }
  }

  String get faq11Question {
    switch (locale.languageCode) {
      case 'hi': return 'मैं लॉग आउट कैसे करूं?';
      case 'te': return 'నేను లాగ్ అవుట్ ఎలా చేయాలి?';
      case 'ta': return 'நான் வெளியேறுவது எப்படி?';
      case 'kn': return 'ನಾನು ಲಾಗ್ ಔಟ್ ಮಾಡುವುದು ಹೇಗೆ?';
      case 'ml': return 'എങ്ങനെ ലോഗ് ഔട്ട് ചെയ്യാം?';
      case 'bn': return 'আমি কীভাবে লগ আউট করব?';
      case 'mr': return 'मी लॉग आउट कसे करू?';
      case 'gu': return 'હું લોગ આઉટ કેવી રીતે કરું?';
      case 'pa': return 'ਮੈਂ ਲੌਗ ਆਉਟ ਕਿਵੇਂ ਕਰਾਂ?';
      case 'ur': return 'میں لاگ آؤٹ کیسے کروں؟';
      case 'es': return '¿Cómo me desconecto?';
      case 'fr': return 'Comment me déconnecter ?';
      case 'de': return 'Wie melde ich mich ab?';
      case 'pt': return 'Como faço para sair?';
      case 'it': return 'Come posso disconnettermi?';
      case 'zh': return '我如何退出登录？';
      case 'ja': return 'ログアウトするにはどうすればよいですか？';
      case 'ko': return '로그아웃은 어떻게 하나요?';
      case 'ar': return 'كيف أسجل الخروج؟';
      default: return 'How do I log out?';
    }
  }

  String get faq11Answer {
    switch (locale.languageCode) {
      case 'hi': return 'सेटिंग्स खोलें और लॉग आउट चुनें। सत्र समाप्त होने से पहले आपसे पुष्टि करने के लिए कहा जाएगा।';
      case 'te': return 'సెట్టింగ్‌లను తెరిచి లాగ్ అవుట్ ఎంచుకోండి.';
      case 'ta': return 'அமைப்புகளைத் திறந்து வெளியேறு என்பதைத் தேர்ந்தெடுக்கவும்.';
      case 'kn': return 'ಸ್ಯಾಟಿಂಗ್ಸ್ ತೆರೆದು ಲಾಗ್ ಔಟ್ ಆಯ್ಕೆಮಾಡಿ.';
      case 'ml': return 'ക്രമീകരണങ്ങൾ തുറന്ന് ലോഗ് ഔട്ട് തിരഞ്ഞെടുക്കുക.';
      case 'bn': return 'সেটিংস থেকে লগ আউট বিকল্পটি বেছে নিন।';
      case 'mr': return 'सेटिंग्ज उघडा आणि लॉग आउट निवडा.';
      case 'gu': return 'સેટિંગ્સ ખોલો અને લોગ આઉટ પસંદ કરો.';
      case 'pa': return 'ਸੈਟਿੰਗਾਂ ਖੋਲ੍ਹੋ ਅਤੇ ਲੌਗ ਆਉਟ ਚੁਣੋ।';
      case 'ur': return 'ترتیبات کھولیں اور لاگ آؤٹ منتخب کریں۔';
      case 'es': return 'Abra Ajustes desde su perfil y seleccione Cerrar sesión.';
      case 'fr': return 'Ouvrez les Paramètres et sélectionnez Déconnexion.';
      case 'de': return 'Öffnen Sie die Einstellungen und wählen Sie Abmelden.';
      case 'pt': return 'Abra as Configurações e selecione Sair.';
      case 'it': return 'Apri Impostazioni e seleziona Disconnetti.';
      case 'zh': return '从右上角个人资料图标打开“设置”，然后选择“退出登录”。在结束会话之前，系统会提示您确认。';
      case 'ja': return 'プロフィールから「設定」を開き、「ログアウト」を選択します。確認画面が表示されます。';
      case 'ko': return '프로필에서 설정을 열고 로그아웃을 선택하세요. 확인 팝업창이 표시됩니다.';
      case 'ar': return 'افتح الإعدادات من أيقونة الملف الشخصي واختر تسجيل الخروج.';
      default: return 'Open Settings from your profile icon and select Logout. You will be asked to confirm before your session is ended.';
    }
  }

  // ---------------------------------------------------------------------------
  // EDIT PROFILE SNACKBARS
  // ---------------------------------------------------------------------------

  String get pleaseLogInAgainToUpdateProfilePicture {
    switch (locale.languageCode) {
      case 'hi': return 'अपनी प्रोफ़ाइल छवि अपडेट करने के लिए कृपया फिर से लॉग इन करें।';
      case 'te': return 'మీ ప్రొఫైల్ చిత్రాన్ని నవీకరించడానికి దయచేసి మళ్లీ లాగిన్ అవ్వండి.';
      case 'ta': return 'உங்கள் சுயவிவரப் படத்தைப் புதுப்பிக்க மீண்டும் உள்நுழையவும்.';
      case 'kn': return 'ನಿಮ್ಮ ಪ್ರೊಫೈಲ್ ಚಿತ್ರವನ್ನು ನವೀಕರಿಸಲು ದಯವಿಟ್ಟು ಮತ್ತೆ ಲಾಗ್ ಇನ್ ಮಾಡಿ.';
      case 'ml': return 'പ്രൊഫൈൽ ചിത്രം പുതുക്കാൻ ദയവായി വീണ്ടും ലോഗിൻ ചെയ്യുക.';
      case 'bn': return 'আপনার প্রোফাইল ছবি আপডেট করতে দয়া করে আবার লগ ইন করুন।';
      case 'mr': return 'तुमचे प्रोफाइल चित्र अपडेट करण्यासाठी कृपया पुन्हा लॉग इन करा.';
      case 'gu': return 'તમારી પ્રોફાઇલ છબી અપડેટ કરવા માટે કૃપા કરીને ફરીથી લોગ ઇન કરો.';
      case 'pa': return 'ਆਪਣੀ ਪ੍ਰੋਫਾਈਲ ਤਸਵੀਰ ਅਪਡੇਟ ਕਰਨ ਲਈ ਕਿਰਪਾ ਕਰਕੇ ਮੁੜ ਲੌਗ ਇਨ ਕਰੋ।';
      case 'ur': return 'اپنی پروفائل تصویر اپ ڈیٹ کرنے کے لیے براہ کرم دوبارہ لاگ ان ہوں۔';
      case 'es': return 'Por favor, inicie sesión de nuevo para actualizar su foto de perfil.';
      case 'fr': return 'Veuillez vous reconnecter pour mettre à jour votre photo de profil.';
      case 'de': return 'Bitte melden Sie sich erneut an, um Ihr Profilbild zu aktualisieren.';
      case 'pt': return 'Por favor, faça login novamente para atualizar sua foto de perfil.';
      case 'it': return 'Si prega di effettuare nuovamente il login per aggiornare l\'immagine del profilo.';
      case 'zh': return '请重新登录以更新您的个人资料照片。';
      case 'ja': return 'プロフィール画像を更新するには、再度ログインしてください。';
      case 'ko': return '프로필 사진을 업데이트하려면 다시 로그인해 주세요.';
      case 'ar': return 'يرجى تسجيل الدخول مرة أخرى لتحديث صورة ملفك الشخصي.';
      default: return 'Please log in again to update your profile picture.';
    }
  }

  String get pleaseLogInAgainToUpdateProfile {
    switch (locale.languageCode) {
      case 'hi': return 'अपनी प्रोफ़ाइल अपडेट करने के लिए कृपया फिर से लॉग इन करें।';
      case 'te': return 'మీ ప్రొఫైల్‌ను నవీకరించడానికి దయచేసి మళ్లీ లాగిన్ అవ్వండి.';
      case 'ta': return 'உங்கள் சுயவிவரத்தைப் புதுப்பிக்க மீண்டும் உள்நுழையவும்.';
      case 'kn': return 'ನಿಮ್ಮ ಪ್ರೊಫೈಲ್ ಅನ್ನು ನವೀಕರಿಸಲು ದಯವಿಟ್ಟು ಮತ್ತೆ ಲಾಗ್ ಇನ್ ಮಾಡಿ.';
      case 'ml': return 'നിങ്ങളുടെ പ്രൊഫൈൽ പുതുക്കാൻ ദയവായി വീണ്ടും ലോഗിൻ ചെയ്യുക.';
      case 'bn': return 'আপনার প্রোফাইল আপডেট করতে দয়া করে আবার লগ ইন করুন।';
      case 'mr': return 'तुमचे प्रोफाइल अपडेट करण्यासाठी कृपया पुन्हा लॉग इन करा.';
      case 'gu': return 'તમારી પ્રોફાઇલ અપડેટ કરવા માટે કૃપા કરીને ફરીથી લોગ ઇન કરો.';
      case 'pa': return 'ਆਪਣੀ ਪ੍ਰੋਫਾਈਲ ਅਪਡੇਟ ਕਰਨ ਲਈ ਕਿਰਪਾ ਕਰਕੇ ਮੁੜ ਲੌਗ ਇਨ ਕਰੋ।';
      case 'ur': return 'اپنی پروفائل اپ ڈیٹ کرنے کے لیے براہ کرم دوبارہ لاگ ان ہوں۔';
      case 'es': return 'Por favor, inicie sesión de nuevo para actualizar su perfil.';
      case 'fr': return 'Veuillez vous reconnecter pour mettre à jour votre profil.';
      case 'de': return 'Bitte melden Sie sich erneut an, um Ihr Profil zu aktualisieren.';
      case 'pt': return 'Por favor, faça login novamente para atualizar seu perfil.';
      case 'it': return 'Si prega di effettuare nuovamente il login per aggiornare il profilo.';
      case 'zh': return '请重新登录以更新您的个人资料。';
      case 'ja': return 'プロフィールを更新するには、再度ログインしてください。';
      case 'ko': return '프로필을 업데이트하려면 다시 로그인해 주세요.';
      case 'ar': return 'يرجى تسجيل الدخول مرة أخرى لتحديث ملفك الشخصي.';
      default: return 'Please log in again to update your profile.';
    }
  }

  String get profilePictureCouldNotBeSaved {
    switch (locale.languageCode) {
      case 'hi': return 'प्रोफ़ाइल चित्र सहेजा नहीं जा सका। कृपया पुनः प्रयास करें।';
      case 'te': return 'ప్రొఫైల్ చిత్రం భద్రపరచబడలేదు. దయచేసి మళ్లీ ప్రయత్నించండి.';
      case 'ta': return 'சுயவிவரப் படத்தை சேமிக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';
      case 'kn': return 'ಪ್ರೊಫೈಲ್ ಚಿತ್ರವನ್ನು ಉಳಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ದಯವಿಟ್ಟು ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';
      case 'ml': return 'പ്രൊഫൈൽ ചിത്രം സൂക്ഷിക്കാൻ കഴിഞ്ഞില്ല. വീണ്ടും ശ്രമിക്കുക.';
      case 'bn': return 'প্রোফাইল ছবি সংরক্ষণ করা যায়নি। আবার চেষ্টা করুন।';
      case 'mr': return 'प्रोफाइल चित्र जतन करता आले नाही. कृपया पुन्हा प्रयत्न करा.';
      case 'gu': return 'પ્રોફાઇલ ચિત્ર સાચવી શકાયું નથી. કૃપા કરીને ફરી પ્રયાસ કરો.';
      case 'pa': return 'ਪ੍ਰੋਫਾਈਲ ਤਸਵੀਰ ਸੰਭਾਲੀ ਨਹੀਂ ਜਾ ਸਕੀ। ਕਿਰਪਾ ਕਰਕੇ ਮੁੜ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';
      case 'ur': return 'پروفائل تصویر محفوظ نہیں ہو سکی۔ براہ کرم دوبارہ کوشش کریں۔';
      case 'es': return 'No se pudo guardar la foto de perfil. Inténtelo de nuevo.';
      case 'fr': return 'Impossible d\'enregistrer la photo de profil. Veuillez réessayer.';
      case 'de': return 'Profilbild konnte nicht gespeichert werden. Bitte versuchen Sie es erneut.';
      case 'pt': return 'Não foi possível salvar a foto de perfil. Tente novamente.';
      case 'it': return 'Impossibile salvare l\'immagine del profilo. Riprova.';
      case 'zh': return '无法保存个人资料照片。请重试。';
      case 'ja': return 'プロフィール画像を保存できませんでした。もう一度お試しください。';
      case 'ko': return '프로필 사진을 저장할 수 없습니다. 다시 시도해 주세요.';
      case 'ar': return 'تعذر حفظ صورة الملف الشخصي. يرجى المحاولة مرة أخرى.';
      default: return 'Profile picture could not be saved. Please try again.';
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