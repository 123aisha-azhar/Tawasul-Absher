import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['en', 'ar'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? enText = '',
    String? arText = '',
  }) =>
      [enText, arText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // Welcome
  {
    'igndeb97': {
      'en': 'Welcome',
      'ar': 'مرحباً',
    },
    '405jn84l': {
      'en': 'Choose your preferred language to continue',
      'ar': 'اختر لغتك المفضلة للمتابعة',
    },
    '9mt7wgz6': {
      'en': 'العربية',
      'ar': 'العربية',
    },
    '2ecck5vp': {
      'en': 'English',
      'ar': 'إنجليزي',
    },
  },
  // Login
  {
    'eeyq3ala': {
      'en': 'Enter your phone number',
      'ar': 'أدخل رقم هاتفك',
    },
    'b605qb7a': {
      'en': 'We\'ll send you a verification code to confirm your number',
      'ar': 'سنرسل إليك رمز تحقق لتأكيد رقمك',
    },
    '005qxzwd': {
      'en': 'Phone number',
      'ar': 'رقم التليفون',
    },
    'pu5sdckd': {
      'en': 'Send Code',
      'ar': 'إرسال الرمز',
    },
    'zi5omc5f': {
      'en':
          'By continuing, you agree to our Terms of Service and Privacy Policy',
      'ar': 'بمتابعتك، فإنك توافق على شروط الخدمة وسياسة الخصوصية الخاصة بنا.',
    },
  },
  // codematch
  {
    'oyahqizn': {
      'en': 'Enter Verification Code',
      'ar': 'أدخل رمز التحقق',
    },
    'uokkfg3a': {
      'en':
          'We\'ve sent a 6-digit verification code to your phone number. Please enter it below to continue.',
      'ar':
          'لقد أرسلنا رمز تحقق مكون من 6 أرقام إلى رقم هاتفك. يرجى إدخاله أدناه للمتابعة.',
    },
    'nm67hcs7': {
      'en': 'Didn\'t receive the code?',
      'ar': 'ألم تستلم الرمز؟',
    },
    'dz2wxwlt': {
      'en': 'Resend Code',
      'ar': 'إعادة إرسال الرمز',
    },
    '94wiqjh0': {
      'en': 'Verify Code',
      'ar': 'رمز التحقق',
    },
  },
  // Profilee
  {
    'kp58enwe': {
      'en': 'Ali',
      'ar': 'علي',
    },
    'ah5xli13': {
      'en': 'Verified',
      'ar': 'تم التحقق',
    },
    'y4761h6o': {
      'en': 'Personal Information',
      'ar': 'معلومات شخصية',
    },
    '737yaub2': {
      'en': 'Update your profile details',
      'ar': 'قم بتحديث بيانات ملفك الشخصي',
    },
    'dtvun3q8': {
      'en': 'Phone Number',
      'ar': 'رقم التليفون',
    },
    'hdujl4cu': {
      'en': 'Manage your phone number',
      'ar': 'إدارة رقم هاتفك',
    },
    'xfh8njed': {
      'en': 'Privacy & Security',
      'ar': 'الخصوصية والأمان',
    },
    'uk1n1ufn': {
      'en': 'Manage your privacy settings',
      'ar': 'إدارة إعدادات الخصوصية الخاصة بك',
    },
    '1u81p4cv': {
      'en': 'Help & Support',
      'ar': 'المساعدة والدعم',
    },
    'gi0qxaqe': {
      'en': 'Get help and contact support',
      'ar': 'احصل على المساعدة واتصل بالدعم',
    },
    '6zboxgvw': {
      'en': 'Sign Out',
      'ar': 'تسجيل الخروج',
    },
    'lmyvd6ul': {
      'en': 'Profile',
      'ar': 'حساب تعريفي',
    },
  },
  // Home
  {
    'xf7bdq3u': {
      'en': 'Search conversations...',
      'ar': 'ابحث عن المحادثات...',
    },
    '23szqkl8': {
      'en': 'immigration',
      'ar': 'الهجرة',
    },
    'ztp8ytkd': {
      'en': 'Hey! Are we still on for lunch today?',
      'ar': 'مرحباً! هل ما زلنا على موعد الغداء اليوم؟',
    },
    'a8aad2m8': {
      'en': '10:30 AM',
      'ar': '10:30 صباحاً',
    },
    'oqddud4t': {
      'en': '2',
      'ar': '',
    },
    'pnwlisk8': {
      'en':
          '• When can I renew my passport?\n• What are the fees for issuing or renewing a passport?\n• Can I renew my child’s passport? \\n• What are the travel requirements for a specific country?\n • How do I renew my residency permit (Iqama)?  Why is the system rejecting my Iqama renewal?',
      'ar':
          '• متى يمكنني تجديد جواز سفري؟\n\n• ما هي رسوم إصدار أو تجديد جواز السفر؟\n\n• هل يمكنني تجديد جواز سفر طفلي؟\n\n• ما هي متطلبات السفر إلى دولة معينة؟\n\n• كيف أجدد إقامتي (الإقامة)؟\n\n• لماذا يرفض النظام طلب تجديد إقامتي؟',
    },
    'x89okkl5': {
      'en': 'Traffic Department',
      'ar': 'إدارة المرور',
    },
    '7tifzhal': {
      'en': 'Thanks for the project update!',
      'ar': 'شكراً على تحديث المشروع!',
    },
    'sqw6zweu': {
      'en': 'Yesterday',
      'ar': 'أمس',
    },
    'bwq3wzpi': {
      'en':
          '• How do I pay traffic violations?\n• What are the requirements for issuing a driver’s license?\n• Can I transfer vehicle ownership online?\n• How do I check traffic violations?\\n • Why are my vehicle details not showing in Absher?\n• How do I renew the vehicle registration (Istimara)?',
      'ar':
          '• كيف أدفع مخالفات المرور؟\n\nما هي متطلبات إصدار رخصة القيادة؟\n\nهل يمكنني نقل ملكية المركبة إلكترونيًا؟\n\nكيف أتحقق من مخالفات المرور؟\n\nلماذا لا تظهر بيانات مركبتي في تطبيق أبشر؟\n\nكيف أجدد تسجيل المركبة (الاسترة)؟',
    },
    'soq69ndq': {
      'en': 'Civil Affairs',
      'ar': 'الشؤون المدنية',
    },
    'xpkiimk7': {
      'en': 'Can you send me the meeting notes?',
      'ar': 'هل يمكنك إرسال ملاحظات الاجتماع إليّ؟',
    },
    'u7g2uny2': {
      'en': 'Tuesday',
      'ar': 'يوم الثلاثاء',
    },
    '14xcspy2': {
      'en':
          '• How do I issue a new national ID card?\\n\n• Do I need an appointment?\n• What documents are required for renewal?\n• How do I add a newborn?\n• How do I update my name or family information?\n• What are the photo requirements and age conditions for the ID?',
      'ar':
          '• كيف أحصل على بطاقة هوية وطنية جديدة؟\n\n• هل أحتاج إلى حجز موعد؟\n\n• ما هي المستندات المطلوبة للتجديد؟\n\n• كيف أضيف مولودًا جديدًا؟\n\n• كيف أُحدّث اسمي أو بيانات عائلتي؟\n\n• ما هي متطلبات الصورة وشروط السن للحصول على بطاقة الهوية؟',
    },
    'f3h0zaea': {
      'en': 'Prisons',
      'ar': 'السجون',
    },
    'hi50nhpd': {
      'en': 'Great job on the presentation!',
      'ar': 'عرض تقديمي رائع!',
    },
    'uqcgvoh3': {
      'en': 'Monday',
      'ar': 'الاثنين',
    },
    '85t4wrwb': {
      'en': 'Public Security / Reports',
      'ar': 'الأمن العام / التقارير',
    },
    'p1qb79k5': {
      'en': 'Let\'s schedule a call for next week',
      'ar': 'لنحدد موعدًا لمكالمة هاتفية للأسبوع القادم',
    },
    'xec9eb97': {
      'en': 'Last week',
      'ar': 'الأسبوع الماضي',
    },
    'r5j1t68b': {
      'en': 'Civil Defense',
      'ar': 'الدفاع المدني',
    },
    '3sfycnnd': {
      'en': 'Let\'s schedule a call for next week',
      'ar': 'لنحدد موعدًا لمكالمة هاتفية للأسبوع القادم',
    },
    'g6rdmhlq': {
      'en': 'Last week',
      'ar': 'الأسبوع الماضي',
    },
    'bkqc307j': {
      'en': 'Drug Control',
      'ar': 'مكافحة المخدرات',
    },
    '2sh5knbr': {
      'en': 'Let\'s schedule a call for next week',
      'ar': 'لنحدد موعدًا لمكالمة هاتفية للأسبوع القادم',
    },
    '35j5bnvi': {
      'en': 'Last week',
      'ar': 'الأسبوع الماضي',
    },
    'exp15ly3': {
      'en': 'Labor Services (Qiwa + Passports)',
      'ar': 'خدمات العمالة (قوة + الجوازات)',
    },
    'ymxl10pg': {
      'en': 'Let\'s schedule a call for next week',
      'ar': 'لنحدد موعدًا لمكالمة هاتفية للأسبوع القادم',
    },
    'qj696azp': {
      'en': 'Last week',
      'ar': 'الأسبوع الماضي',
    },
  },
  // InMeet
  {
    'hk2hsgeu': {
      'en': 'Team Meeting',
      'ar': 'اجتماع الفريق',
    },
    'esj4i1gh': {
      'en': '4 participants',
      'ar': '4 مشاركين',
    },
    '69zmm2kc': {
      'en': 'John Smith',
      'ar': 'جون سميث',
    },
    'ix265i9p': {
      'en': 'Host',
      'ar': 'يستضيف',
    },
    'd8jj0s7e': {
      'en': 'Sarah Wilson',
      'ar': 'سارة ويلسون',
    },
    'ts37zcat': {
      'en': 'Mike Chen',
      'ar': 'مايك تشين',
    },
    'fje7xj95': {
      'en': 'Emma Davis',
      'ar': 'إيما ديفيس',
    },
    'cuu36p2q': {
      'en': 'Add participant',
      'ar': 'إضافة مشارك',
    },
  },
  // meeting
  {
    'wkjfwfws': {
      'en': 'Good morning, Ali',
      'ar': 'صباح الخير يا علي',
    },
    'yc7fk0u0': {
      'en': 'Ready to connect with your team?',
      'ar': 'هل أنت مستعد للتواصل مع فريقك؟',
    },
    'thsqprc0': {
      'en': 'New Meeting',
      'ar': 'اجتماع جديد',
    },
    '2df2q0y9': {
      'en': 'Join Meeting',
      'ar': 'انضم إلى الاجتماع',
    },
    'rjuh106j': {
      'en': 'Schedule',
      'ar': 'جدول',
    },
    'gyk9asna': {
      'en': 'Share Screen',
      'ar': 'مشاركة الشاشة',
    },
    'gbdi9w55': {
      'en': 'Upcoming Meetings',
      'ar': 'الاجتماعات القادمة',
    },
    'qj1gh4s2': {
      'en': 'Team Standup',
      'ar': 'فريق الوقوف',
    },
    '914lypjk': {
      'en': 'Daily sync with development team',
      'ar': 'التواصل اليومي مع فريق التطوير',
    },
    'mjp5ajk6': {
      'en': '9:00 AM - 9:30 AM',
      'ar': '9:00 صباحاً - 9:30 صباحاً',
    },
    'rkkzsnai': {
      'en': 'Join',
      'ar': 'ينضم',
    },
    '3hoq629h': {
      'en': 'Client Presentation',
      'ar': 'عرض تقديمي للعميل',
    },
    'y1e43u3c': {
      'en': 'Q4 results review with stakeholders',
      'ar': 'مراجعة نتائج الربع الرابع مع أصحاب المصلحة',
    },
    'snd0r5hw': {
      'en': '2:00 PM - 3:00 PM',
      'ar': 'من الساعة 2:00 مساءً إلى الساعة 3:00 مساءً',
    },
    '9bm4yiqt': {
      'en': 'Join',
      'ar': 'ينضم',
    },
    'n6qbhb8a': {
      'en': 'Recent Meetings',
      'ar': 'الاجتماعات الأخيرة',
    },
    'zfioaxzo': {
      'en': 'Marketing Review',
      'ar': 'مراجعة التسويق',
    },
    'g0x2kcz9': {
      'en': 'Yesterday, 3:00 PM',
      'ar': 'أمس، الساعة 3:00 مساءً',
    },
    '7f6u5rie': {
      'en': 'Product Demo',
      'ar': 'عرض توضيحي للمنتج',
    },
    'dmcczzk2': {
      'en': 'Monday, 11:00 AM',
      'ar': 'الاثنين، الساعة 11:00 صباحاً',
    },
    'dkoqml2i': {
      'en': 'All Hands Meeting',
      'ar': 'اجتماع عام',
    },
    'afcht1r4': {
      'en': 'Last Friday, 4:00 PM',
      'ar': 'الجمعة الماضية، الساعة 4:00 مساءً',
    },
    '945xnm69': {
      'en': 'Meet',
      'ar': 'يقابل',
    },
    '7o6pkk5n': {
      'en': 'Personal Meeting Room',
      'ar': 'غرفة اجتماعات خاصة',
    },
  },
  // Notifications
  {
    'cl1927zr': {
      'en': 'New message from Sarah',
      'ar': 'رسالة جديدة من سارة',
    },
    'augcjjjt': {
      'en': 'Hey! Are we still on for lunch tomorrow?',
      'ar': 'مرحباً! هل ما زلنا على موعد الغداء غداً؟',
    },
    '4p7vwh4q': {
      'en': '2 minutes ago',
      'ar': 'قبل دقيقتين',
    },
    'ucqhryu9': {
      'en': 'App update available',
      'ar': 'تحديث التطبيق متاح',
    },
    'hn42msll': {
      'en': 'Version 2.1.0 is now available with new features and bug fixes',
      'ar': 'الإصدار 2.1.0 متوفر الآن مع ميزات جديدة وإصلاحات للأخطاء.',
    },
    'nfa68m8e': {
      'en': '3 hours ago',
      'ar': 'قبل 3 ساعات',
    },
    '96xo8jy3': {
      'en': 'Meeting reminder',
      'ar': 'تذكير بالاجتماع',
    },
    'vi18jjo2': {
      'en': 'Team standup meeting starts in 30 minutes',
      'ar': 'يبدأ اجتماع الفريق الصباحي بعد 30 دقيقة',
    },
    'mlmc0rqy': {
      'en': 'Yesterday',
      'ar': 'أمس',
    },
    'w2anp3jj': {
      'en': 'Security alert',
      'ar': 'تنبيه أمني',
    },
    '09ox9er5': {
      'en': 'New login detected from unknown device',
      'ar': 'تم رصد عملية تسجيل دخول جديدة من جهاز غير معروف',
    },
    '89ypb3x1': {
      'en': '2 days ago',
      'ar': 'قبل يومين',
    },
    'vr640rz7': {
      'en': 'New feature available',
      'ar': 'ميزة جديدة متاحة',
    },
    'doanczat': {
      'en': 'Check out the new dark mode theme in settings',
      'ar': 'اطلع على سمة الوضع الداكن الجديدة في الإعدادات',
    },
    '40erxu3n': {
      'en': '1 week ago',
      'ar': 'قبل أسبوع',
    },
    'n4mw726k': {
      'en': 'Notifications',
      'ar': 'إشعارات',
    },
  },
  // ChatPage
  {
    'rpuyre0q': {
      'en': 'Needs more help try connecting with live agent now.',
      'ar':
          'إذا كنت بحاجة إلى مزيد من المساعدة، فحاول الاتصال بوكيل خدمة عملاء مباشر الآن.',
    },
    'i07wl2e6': {
      'en': 'Chat with Agent',
      'ar': 'تواصل مع الوكيل',
    },
    'eu2chdf9': {
      'en': '9:30 AM',
      'ar': '9:30 صباحاً',
    },
    'pxadpcws': {
      'en': 'Need Help',
      'ar': 'أحتاج إلى مساعدة',
    },
    'k9zd17d0': {
      'en': '9:31 AM',
      'ar': '9:31 صباحاً',
    },
    'vyz4218g': {
      'en': 'Type your message...',
      'ar': 'اكتب رسالتك...',
    },
    'wr05xebx': {
      'en': 'AI Assistant',
      'ar': 'مساعد الذكاء الاصطناعي',
    },
    'ity1sdgm': {
      'en': 'Online',
      'ar': 'متصل',
    },
  },
  // Miscellaneous
  {
    'rcbrji91': {
      'en': '',
      'ar': '',
    },
    '26olaj31': {
      'en': '',
      'ar': '',
    },
    'fe4mqtw2': {
      'en': '',
      'ar': '',
    },
    'xsug5s46': {
      'en': '',
      'ar': '',
    },
    'd7yz4qa2': {
      'en': '',
      'ar': '',
    },
    'zue35vtz': {
      'en': '',
      'ar': '',
    },
    'm0jt1xro': {
      'en': '',
      'ar': '',
    },
    '9y56ssl1': {
      'en': '',
      'ar': '',
    },
    'h90mwlv7': {
      'en': '',
      'ar': '',
    },
    'd08uu6cd': {
      'en': '',
      'ar': '',
    },
    'g8a8mkzk': {
      'en': '',
      'ar': '',
    },
    '3viwlfgz': {
      'en': '',
      'ar': '',
    },
    'x6n47vlp': {
      'en': '',
      'ar': '',
    },
    '4rt4h67p': {
      'en': '',
      'ar': '',
    },
    'o97dyowg': {
      'en': '',
      'ar': '',
    },
    'mer8x5vi': {
      'en': '',
      'ar': '',
    },
    'j9rmgxk3': {
      'en': '',
      'ar': '',
    },
    'z82hwova': {
      'en': '',
      'ar': '',
    },
    'l9am5oh3': {
      'en': '',
      'ar': '',
    },
    '2bwlaqr4': {
      'en': '',
      'ar': '',
    },
    '3zk8imej': {
      'en': '',
      'ar': '',
    },
    'saay57w3': {
      'en': '',
      'ar': '',
    },
    '3ncv820o': {
      'en': '',
      'ar': '',
    },
    'flqbn4ca': {
      'en': '',
      'ar': '',
    },
    '31ktx3pp': {
      'en': '',
      'ar': '',
    },
  },
].reduce((a, b) => a..addAll(b));
