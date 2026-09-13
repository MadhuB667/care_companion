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

  // ---------------------------------------------------------------------------
  // HOME
  // ---------------------------------------------------------------------------

  String get welcomeToCareCompanion {
    switch (locale.languageCode) {
      case 'hi':
        return 'CareCompanion में आपका स्वागत है';
      case 'te':
        return 'CareCompanion కు స్వాగతం';
      case 'ta':
        return 'CareCompanion-க்கு வரவேற்கிறோம்';
      case 'kn':
        return 'CareCompanion ಗೆ ಸ್ವಾಗತ';
      case 'ml':
        return 'CareCompanion-ലേക്ക് സ്വാഗതം';
      case 'bn':
        return 'CareCompanion-এ স্বাগতম';
      case 'mr':
        return 'CareCompanion मध्ये आपले स्वागत आहे';
      case 'gu':
        return 'CareCompanion માં આપનું સ્વાગત છે';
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
        return 'Benvenuto su CareCompanion';
      case 'zh':
        return '欢迎使用 CareCompanion';
      case 'ja':
        return 'CareCompanionへようこそ';
      case 'ko':
        return 'CareCompanion에 오신 것을 환영합니다';
      case 'ar':
        return 'مرحبًا بك في CareCompanion';
      default:
        return 'Welcome to CareCompanion';
    }
  }

  String get breastHealthMentalWellbeing {
    switch (locale.languageCode) {
      case 'hi':
        return 'स्तन स्वास्थ्य और मानसिक कल्याण के लिए सहायता';
      case 'te':
        return 'రొమ్ము ఆరోగ్యం మరియు మానసిక శ్రేయస్సుకు మద్దతు';
      case 'ta':
        return 'மார்பக ஆரோக்கியம் மற்றும் மனநலத்திற்கான ஆதரவு';
      case 'kn':
        return 'ಸ್ತನ ಆರೋಗ್ಯ ಮತ್ತು ಮಾನಸಿಕ ಯೋಗಕ್ಷೇಮಕ್ಕೆ ಬೆಂಬಲ';
      case 'ml':
        return 'സ്തനാരോഗ്യത്തിനും മാനസിക ക്ഷേമത്തിനുമുള്ള പിന്തുണ';
      case 'bn':
        return 'স্তন স্বাস্থ্য ও মানসিক সুস্থতার জন্য সহায়তা';
      case 'mr':
        return 'स्तन आरोग्य आणि मानसिक आरोग्यासाठी आधार';
      case 'gu':
        return 'સ્તન આરોગ્ય અને માનસિક સુખાકારી માટે સહાય';
      case 'pa':
        return 'ਛਾਤੀ ਦੀ ਸਿਹਤ ਅਤੇ ਮਾਨਸਿਕ ਤੰਦਰੁਸਤੀ ਲਈ ਸਹਾਇਤਾ';
      case 'ur':
        return 'چھاتی کی صحت اور ذہنی بہبود کے لیے معاونت';
      case 'es':
        return 'Apoyo para la salud mamaria y el bienestar mental';
      case 'fr':
        return 'Soutien pour la santé du sein et le bien-être mental';
      case 'de':
        return 'Unterstützung für Brustgesundheit und psychisches Wohlbefinden';
      case 'pt':
        return 'Suporte para a saúde das mamas e o bem-estar mental';
      case 'it':
        return 'Supporto per la salute del seno e il benessere mentale';
      case 'zh':
        return '乳房健康与心理健康支持';
      case 'ja':
        return '乳房の健康と心の健康をサポート';
      case 'ko':
        return '유방 건강 및 정신 건강 지원';
      case 'ar':
        return 'دعم لصحة الثدي والرفاه النفسي';
      default:
        return 'Support for Breast Health & Mental Wellbeing';
    }
  }

  String get latestAssessment {
    switch (locale.languageCode) {
      case 'hi':
        return 'नवीनतम आकलन';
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
        return 'नवीनतम मूल्यांकन';
      case 'gu':
        return 'તાજેતરનું મૂલ્યાંકન';
      case 'pa':
        return 'ਨਵੀਨਤਮ ਮੁਲਾਂਕਣ';
      case 'ur':
        return 'تازہ ترین جائزہ';
      case 'es':
        return 'Evaluación más reciente';
      case 'fr':
        return 'Dernière évaluation';
      case 'de':
        return 'Letzte Bewertung';
      case 'pt':
        return 'Avaliação mais recente';
      case 'it':
        return 'Valutazione più recente';
      case 'zh':
        return '最近的评估';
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

  String get questionnaireSavedSecurely {
    switch (locale.languageCode) {
      case 'hi':
        return 'आपकी प्रश्नावली प्रतिक्रियाएँ सुरक्षित रूप से सहेजी गई हैं।';
      case 'te':
        return 'మీ ప్రశ్నావళి సమాధానాలు సురక్షితంగా సేవ్ చేయబడ్డాయి.';
      case 'ta':
        return 'உங்கள் கேள்வித்தாள் பதில்கள் பாதுகாப்பாக சேமிக்கப்பட்டுள்ளன.';
      case 'kn':
        return 'ನಿಮ್ಮ ಪ್ರಶ್ನಾವಳಿ ಉತ್ತರಗಳನ್ನು ಸುರಕ್ಷಿತವಾಗಿ ಉಳಿಸಲಾಗಿದೆ.';
      case 'ml':
        return 'നിങ്ങളുടെ ചോദ്യാവലി പ്രതികരണങ്ങൾ സുരക്ഷിതമായി സംരക്ഷിച്ചു.';
      case 'bn':
        return 'আপনার প্রশ্নাবলীর উত্তরগুলি নিরাপদে সংরক্ষণ করা হয়েছে।';
      case 'mr':
        return 'तुमच्या प्रश्नावलीतील प्रतिसाद सुरक्षितपणे जतन केले आहेत.';
      case 'gu':
        return 'તમારા પ્રશ્નાવલીના જવાબો સુરક્ષિત રીતે સાચવવામાં આવ્યા છે.';
      case 'pa':
        return 'ਤੁਹਾਡੇ ਪ੍ਰਸ਼ਨਾਵਲੀ ਦੇ ਜਵਾਬ ਸੁਰੱਖਿਅਤ ਢੰਗ ਨਾਲ ਸੁਰੱਖਿਅਤ ਕੀਤੇ ਗਏ ਹਨ।';
      case 'ur':
        return 'آپ کے سوالنامے کے جوابات محفوظ طریقے سے محفوظ کر لیے گئے ہیں۔';
      case 'es':
        return 'Tus respuestas al cuestionario se han guardado de forma segura.';
      case 'fr':
        return 'Vos réponses au questionnaire ont été enregistrées en toute sécurité.';
      case 'de':
        return 'Ihre Fragebogenantworten wurden sicher gespeichert.';
      case 'pt':
        return 'Suas respostas ao questionário foram salvas com segurança.';
      case 'it':
        return 'Le tue risposte al questionario sono state salvate in modo sicuro.';
      case 'zh':
        return '您的问卷回答已安全保存。';
      case 'ja':
        return 'アンケートの回答は安全に保存されました。';
      case 'ko':
        return '설문 응답이 안전하게 저장되었습니다.';
      case 'ar':
        return 'تم حفظ إجابات الاستبيان بأمان.';
      default:
        return 'Your questionnaire responses have been saved securely.';
    }
  }

  String responsesRecorded(int count) {
    switch (locale.languageCode) {
      case 'hi':
        return '$count प्रतिक्रियाएँ दर्ज की गईं';
      case 'te':
        return '$count సమాధానాలు నమోదు చేయబడ్డాయి';
      case 'ta':
        return '$count பதில்கள் பதிவு செய்யப்பட்டன';
      case 'kn':
        return '$count ಉತ್ತರಗಳು ದಾಖಲಾಗಿವೆ';
      case 'ml':
        return '$count പ്രതികരണങ്ങൾ രേഖപ്പെടുത്തി';
      case 'bn':
        return '$countটি উত্তর রেকর্ড করা হয়েছে';
      case 'mr':
        return '$count प्रतिसाद नोंदवले आहेत';
      case 'gu':
        return '$count જવાબો નોંધાયા છે';
      case 'pa':
        return '$count ਜਵਾਬ ਦਰਜ ਕੀਤੇ ਗਏ';
      case 'ur':
        return '$count جوابات ریکارڈ کیے گئے';
      case 'es':
        return '$count respuestas registradas';
      case 'fr':
        return '$count réponses enregistrées';
      case 'de':
        return '$count Antworten erfasst';
      case 'pt':
        return '$count respostas registradas';
      case 'it':
        return '$count risposte registrate';
      case 'zh':
        return '已记录 $count 个回答';
      case 'ja':
        return '$count件の回答を記録しました';
      case 'ko':
        return '$count개의 응답이 기록되었습니다';
      case 'ar':
        return 'تم تسجيل $count من الإجابات';
      default:
        return '$count responses recorded';
    }
  }

  String completedOn(String date) {
    switch (locale.languageCode) {
      case 'hi':
        return '$date को पूरा किया गया';
      case 'te':
        return '$dateన పూర్తి చేయబడింది';
      case 'ta':
        return '$date அன்று முடிக்கப்பட்டது';
      case 'kn':
        return '$date ರಂದು ಪೂರ್ಣಗೊಂಡಿದೆ';
      case 'ml':
        return '$date-ൽ പൂർത്തിയാക്കി';
      case 'bn':
        return '$date তারিখে সম্পন্ন হয়েছে';
      case 'mr':
        return '$date रोजी पूर्ण केले';
      case 'gu':
        return '$date ના રોજ પૂર્ણ થયું';
      case 'pa':
        return '$date ਨੂੰ ਪੂਰਾ ਕੀਤਾ ਗਿਆ';
      case 'ur':
        return '$date کو مکمل کیا گیا';
      case 'es':
        return 'Completado el $date';
      case 'fr':
        return 'Terminé le $date';
      case 'de':
        return 'Abgeschlossen am $date';
      case 'pt':
        return 'Concluído em $date';
      case 'it':
        return 'Completato il $date';
      case 'zh':
        return '完成于 $date';
      case 'ja':
        return '$dateに完了';
      case 'ko':
        return '$date에 완료됨';
      case 'ar':
        return 'تم الإكمال في $date';
      default:
        return 'Completed $date';
    }
  }

  String get healthAwarenessDisclaimer {
    switch (locale.languageCode) {
      case 'hi':
        return 'यह जानकारी स्वास्थ्य जागरूकता और शिक्षा के लिए है। यह चिकित्सीय निदान प्रदान नहीं करती है।';
      case 'te':
        return 'ఈ సమాచారం ఆరోగ్య అవగాహన మరియు విద్య కోసం మాత్రమే. ఇది వైద్య నిర్ధారణను అందించదు.';
      case 'ta':
        return 'இந்தத் தகவல் சுகாதார விழிப்புணர்வு மற்றும் கல்விக்காக மட்டுமே. இது மருத்துவ நோயறிதலை வழங்காது.';
      case 'kn':
        return 'ಈ ಮಾಹಿತಿಯು ಆರೋಗ್ಯ ಜಾಗೃತಿ ಮತ್ತು ಶಿಕ್ಷಣಕ್ಕಾಗಿ ಮಾತ್ರ. ಇದು ವೈದ್ಯಕೀಯ ರೋಗನಿರ್ಣಯವನ್ನು ನೀಡುವುದಿಲ್ಲ.';
      case 'ml':
        return 'ഈ വിവരങ്ങൾ ആരോഗ്യ അവബോധത്തിനും വിദ്യാഭ്യാസത്തിനുമായി മാത്രമാണ്. ഇത് മെഡിക്കൽ രോഗനിർണയം നൽകുന്നില്ല.';
      case 'bn':
        return 'এই তথ্য স্বাস্থ্য সচেতনতা ও শিক্ষার জন্য। এটি কোনো চিকিৎসা নির্ণয় প্রদান করে না।';
      case 'mr':
        return 'ही माहिती आरोग्य जागरूकता आणि शिक्षणासाठी आहे. ती वैद्यकीय निदान देत नाही.';
      case 'gu':
        return 'આ માહિતી આરોગ્ય જાગૃતિ અને શિક્ષણ માટે છે. તે તબીબી નિદાન આપતી નથી.';
      case 'pa':
        return 'ਇਹ ਜਾਣਕਾਰੀ ਸਿਹਤ ਜਾਗਰੂਕਤਾ ਅਤੇ ਸਿੱਖਿਆ ਲਈ ਹੈ। ਇਹ ਡਾਕਟਰੀ ਨਿਦਾਨ ਪ੍ਰਦਾਨ ਨਹੀਂ ਕਰਦੀ।';
      case 'ur':
        return 'یہ معلومات صحت سے متعلق آگاہی اور تعلیم کے لیے ہیں۔ یہ طبی تشخیص فراہم نہیں کرتیں۔';
      case 'es':
        return 'Esta información es para educación y concienciación sobre la salud. No proporciona un diagnóstico médico.';
      case 'fr':
        return 'Ces informations sont destinées à la sensibilisation et à l’éducation en matière de santé. Elles ne fournissent pas de diagnostic médical.';
      case 'de':
        return 'Diese Informationen dienen der Gesundheitsaufklärung. Sie stellen keine medizinische Diagnose dar.';
      case 'pt':
        return 'Estas informações destinam-se à conscientização e educação em saúde. Elas não fornecem um diagnóstico médico.';
      case 'it':
        return 'Queste informazioni sono destinate alla consapevolezza e all’educazione sanitaria. Non forniscono una diagnosi medica.';
      case 'zh':
        return '这些信息仅用于健康意识和教育，不提供医疗诊断。';
      case 'ja':
        return 'この情報は健康に関する啓発と教育を目的としています。医学的な診断を提供するものではありません。';
      case 'ko':
        return '이 정보는 건강 인식과 교육을 위한 것입니다. 의학적 진단을 제공하지 않습니다.';
      case 'ar':
        return 'هذه المعلومات للتوعية الصحية والتثقيف فقط. ولا تقدم تشخيصًا طبيًا.';
      default:
        return 'This information is for health awareness and education. It does not provide a medical diagnosis.';
    }
  }

  String get breastCancerSupport {
    switch (locale.languageCode) {
      case 'hi':
        return 'स्तन कैंसर सहायता';
      case 'te':
        return 'రొమ్ము క్యాన్సర్ సహాయం';
      case 'ta':
        return 'மார்பக புற்றுநோய் ஆதரவு';
      case 'kn':
        return 'ಸ್ತನ ಕ್ಯಾನ್ಸರ್ ಬೆಂಬಲ';
      case 'ml':
        return 'സ്തനാർബുദ പിന്തുണ';
      case 'bn':
        return 'স্তন ক্যান্সার সহায়তা';
      case 'mr':
        return 'स्तन कर्करोग सहाय्य';
      case 'gu':
        return 'સ્તન કેન્સર સહાય';
      case 'pa':
        return 'ਛਾਤੀ ਦੇ ਕੈਂਸਰ ਲਈ ਸਹਾਇਤਾ';
      case 'ur':
        return 'چھاتی کے کینسر کی معاونت';
      case 'es':
        return 'Apoyo para el cáncer de mama';
      case 'fr':
        return 'Soutien pour le cancer du sein';
      case 'de':
        return 'Unterstützung bei Brustkrebs';
      case 'pt':
        return 'Suporte para câncer de mama';
      case 'it':
        return 'Supporto per il tumore al seno';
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
        return 'विशेषज्ञ स्वास्थ्य जानकारी, स्क्रीनिंग ट्रैकर, विशेष संसाधन और आपकी स्वास्थ्य यात्रा के लिए व्यक्तिगत मार्गदर्शन प्राप्त करें।';
      case 'te':
        return 'మీ ఆరోగ్య ప్రయాణం కోసం నిపుణుల ఆరోగ్య సమాచారం, స్క్రీనింగ్ ట్రాకర్లు, ప్రత్యేక వనరులు మరియు వ్యక్తిగత మార్గదర్శకత్వాన్ని పొందండి.';
      case 'ta':
        return 'நிபுணர் சுகாதாரத் தகவல்கள், பரிசோதனை கண்காணிப்புகள், சிறப்பு வளங்கள் மற்றும் உங்கள் நலப் பயணத்திற்கான தனிப்பட்ட வழிகாட்டுதலைப் பெறுங்கள்.';
      case 'kn':
        return 'ತಜ್ಞ ಆರೋಗ್ಯ ಮಾಹಿತಿ, ತಪಾಸಣೆ ಟ್ರ್ಯಾಕರ್‌ಗಳು, ವಿಶೇಷ ಸಂಪನ್ಮೂಲಗಳು ಮತ್ತು ನಿಮ್ಮ ಆರೋಗ್ಯ ಪ್ರಯಾಣಕ್ಕಾಗಿ ವೈಯಕ್ತಿಕ ಮಾರ್ಗದರ್ಶನವನ್ನು ಪಡೆಯಿರಿ.';
      case 'ml':
        return 'വിദഗ്ധ ആരോഗ്യ വിവരങ്ങൾ, സ്ക്രീനിംഗ് ട്രാക്കറുകൾ, പ്രത്യേക വിഭവങ്ങൾ, നിങ്ങളുടെ ആരോഗ്യ യാത്രയ്ക്കുള്ള വ്യക്തിഗത മാർഗ്ഗനിർദ്ദേശം എന്നിവ ലഭ്യമാക്കുക.';
      case 'bn':
        return 'বিশেষজ্ঞ স্বাস্থ্য তথ্য, স্ক্রিনিং ট্র্যাকার, বিশেষ সম্পদ এবং আপনার সুস্থতার যাত্রার জন্য ব্যক্তিগত নির্দেশনা পান।';
      case 'mr':
        return 'तज्ज्ञ आरोग्य माहिती, स्क्रीनिंग ट्रॅकर, विशेष संसाधने आणि तुमच्या आरोग्य प्रवासासाठी वैयक्तिक मार्गदर्शन मिळवा.';
      case 'gu':
        return 'નિષ્ણાત આરોગ્ય માહિતી, સ્ક્રીનિંગ ટ્રેકર્સ, વિશિષ્ટ સંસાધનો અને તમારી સુખાકારીની યાત્રા માટે વ્યક્તિગત માર્ગદર્શન મેળવો.';
      case 'pa':
        return 'ਮਾਹਿਰ ਸਿਹਤ ਜਾਣਕਾਰੀ, ਸਕ੍ਰੀਨਿੰਗ ਟ੍ਰੈਕਰ, ਵਿਸ਼ੇਸ਼ ਸਰੋਤ ਅਤੇ ਤੁਹਾਡੀ ਸਿਹਤ ਯਾਤਰਾ ਲਈ ਵਿਅਕਤੀਗਤ ਮਾਰਗਦਰਸ਼ਨ ਪ੍ਰਾਪਤ ਕਰੋ।';
      case 'ur':
        return 'ماہر صحت کی معلومات، اسکریننگ ٹریکرز، خصوصی وسائل اور آپ کے صحت کے سفر کے لیے ذاتی رہنمائی حاصل کریں۔';
      case 'es':
        return 'Accede a información de salud experta, seguimiento de pruebas, recursos especializados y orientación personalizada para tu bienestar.';
      case 'fr':
        return 'Accédez à des informations de santé fiables, au suivi des dépistages, à des ressources spécialisées et à des conseils personnalisés.';
      case 'de':
        return 'Erhalten Sie fachkundige Gesundheitsinformationen, Screening-Tracker, spezielle Ressourcen und persönliche Unterstützung auf Ihrem Gesundheitsweg.';
      case 'pt':
        return 'Acesse informações especializadas sobre saúde, acompanhamento de exames, recursos especializados e orientação personalizada.';
      case 'it':
        return 'Accedi a informazioni sanitarie esperte, strumenti per il monitoraggio degli screening, risorse specializzate e indicazioni personalizzate.';
      case 'zh':
        return '获取专业健康信息、筛查记录、专门资源以及适合您健康之旅的个性化指导。';
      case 'ja':
        return '専門的な健康情報、検診トラッカー、専門リソース、健康の旅に合わせた個別のガイダンスをご利用いただけます。';
      case 'ko':
        return '전문 건강 정보, 검사 추적, 맞춤형 자료와 건강 여정을 위한 개인화된 안내를 이용하세요.';
      case 'ar':
        return 'احصل على معلومات صحية موثوقة، وتتبع الفحوصات، وموارد متخصصة، وإرشادات مخصصة لرحلتك الصحية.';
      default:
        return 'Access expert health information, screening trackers, specialized resources, and personalized guidance for your wellness journey.';
    }
  }

  String get getStarted {
    switch (locale.languageCode) {
      case 'hi':
        return 'शुरू करें';
      case 'te':
        return 'ప్రారంభించండి';
      case 'ta':
        return 'தொடங்குங்கள்';
      case 'kn':
        return 'ಪ್ರಾರಂಭಿಸಿ';
      case 'ml':
        return 'തുടങ്ങുക';
      case 'bn':
        return 'শুরু করুন';
      case 'mr':
        return 'सुरू करा';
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

  String get mentalHealthSupport {
    switch (locale.languageCode) {
      case 'hi':
        return 'मानसिक स्वास्थ्य सहायता';
      case 'te':
        return 'మానసిక ఆరోగ్య సహాయం';
      case 'ta':
        return 'மனநல ஆதரவு';
      case 'kn':
        return 'ಮಾನಸಿಕ ಆರೋಗ್ಯ ಬೆಂಬಲ';
      case 'ml':
        return 'മാനസികാരോഗ്യ പിന്തുണ';
      case 'bn':
        return 'মানসিক স্বাস্থ্য সহায়তা';
      case 'mr':
        return 'मानसिक आरोग्य सहाय्य';
      case 'gu':
        return 'માનસિક આરોગ્ય સહાય';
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