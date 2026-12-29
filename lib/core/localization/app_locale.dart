import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppLanguage {
  english('en', 'English', 'English'),
  tamil('ta', 'தமிழ்', 'Tamil');

  const AppLanguage(this.code, this.nativeLabel, this.englishLabel);

  final String code;
  final String nativeLabel;
  final String englishLabel;

  Locale get locale => Locale(code);

  static AppLanguage fromCode(String? code) {
    return code == 'ta' ? AppLanguage.tamil : AppLanguage.english;
  }
}

class AppLocaleNotifier extends StateNotifier<AppLanguage> {
  AppLocaleNotifier() : super(AppLanguage.english) {
    _loadSavedLanguage();
  }

  static const String _prefKey = 'womenscope_language_code';

  Future<void> _loadSavedLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString(_prefKey);
    if (code != null) {
      state = AppLanguage.fromCode(code);
    }
  }

  Future<void> setLanguage(AppLanguage language) async {
    state = language;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefKey, language.code);
  }
}

final appLocaleProvider =
    StateNotifierProvider<AppLocaleNotifier, AppLanguage>((ref) {
  return AppLocaleNotifier();
});

/// Reviewed English & Tamil strings for interface, navigation,
/// essential support information, and legal terminology.
class AppStrings {
  const AppStrings(this.language);

  final AppLanguage language;

  bool get _isTamil => language == AppLanguage.tamil;

  String get appName => 'WomenScope';

  // Navigation
  String get navHome => _isTamil ? 'முகப்பு' : 'Home';
  String get navExplore => _isTamil ? 'ஆராய்' : 'Explore';
  String get navLearn => _isTamil ? 'கற்றுக்கொள்' : 'Learn';
  String get navSaved => _isTamil ? 'சேமித்தவை' : 'Saved';
  String get navProfile => _isTamil ? 'சுயவிவரம்' : 'Profile';

  // Actions
  String get skip => _isTamil ? 'தவிர்' : 'Skip';
  String get next => _isTamil ? 'அடுத்து' : 'Next';
  String get getStarted => _isTamil ? 'தொடங்குங்கள்' : 'Get Started';
  String get search => _isTamil ? 'தேடு' : 'Search';
  String get chooseLanguage =>
      _isTamil ? 'மொழியைத் தேர்ந்தெடுக்கவும்' : 'Choose Language';

  // Onboarding
  String get rightsTitle => _isTamil ? 'சட்ட உரிமைகள்' : 'Know Your Legal Rights';
  String get rightsBody => _isTamil
      ? 'உங்கள் உரிமைகளை எளிமையான, தெளிவான மொழியில் அறிந்துகொள்ளுங்கள்.'
      : 'Understand your legal protections in simple, clear language made for everyday life.';

  String get learnTitle => _isTamil ? 'கற்றல் அம்சங்கள்' : 'Learn at Your Pace';
  String get learnBody => _isTamil
      ? 'குறுகிய பாடங்கள், வழிகாட்டிகள் மற்றும் உதவிகரமான தகவல்கள்.'
      : 'Explore bite-sized guides, checklists, and practical knowledge designed for clarity.';

  String get supportTitle =>
      _isTamil ? 'உதவி வளங்கள்' : 'Trusted Support Resources';
  String get supportBody => _isTamil
      ? 'அவசர உதவி எண்கள் மற்றும் நம்பகமான ஆதரவு மையங்களை விரைவாக அணுகுங்கள்.'
      : 'Quickly find helplines, legal aid contacts, and trusted local support when you need them.';

  String get privacyTitle =>
      _isTamil ? 'தனியுரிமை & பாதுகாப்பு' : 'Your Privacy Comes First';
  String get privacyBody => _isTamil
      ? 'உங்கள் தகவல்கள் பாதுகாப்பாகவும் தனிப்பட்டதாகவும் இருக்கும்.'
      : 'WomenScope is built to keep your personal choices private and under your control.';

  // Settings
  String get settingsTitle => _isTamil ? 'அமைப்புகள்' : 'Settings';
  String get languageLabel => _isTamil ? 'மொழி' : 'Language';
  String get languageSubtitle => _isTamil
      ? 'பயன்பாட்டு மொழியை எப்போது வேண்டுமானாலும் மாற்றலாம்.'
      : 'Switch between English and Tamil anytime.';

  // Essential Support & Emergency
  String get emergencyWarning => _isTamil
      ? 'நீங்கள் உடனடி ஆபத்தில் இருந்தால் 112 என்ற எண்ணை உடனடியாக அழைக்கவும். WomenScope ஒரு தகவல் செயலி மட்டுமே.'
      : 'If you are in immediate physical danger, call 112 right away. WomenScope is an information app only.';

  String get womenHelpline => _isTamil ? 'பெண்கள் உதவி எண் 181' : 'Women Helpline 181';
  String get cyberHelpline =>
      _isTamil ? 'இணையக் குற்ற உதவி எண் 1930' : 'Cyber Crime Helpline 1930';

  // Reviewed Legal Terminology
  String get termConstitution => _isTamil ? 'இந்திய அரசியலமைப்பு' : 'Constitution of India';
  String get termDomesticViolence =>
      _isTamil ? 'குடும்ப வன்முறை பாதுகாப்பு' : 'Protection from Domestic Violence';
  String get termWorkplaceHarassment =>
      _isTamil ? 'பணியிட பாலியல் துன்புறுத்தல் தடுப்பு (POSH)' : 'Workplace Sexual Harassment Prevention (POSH)';
  String get termZeroFir => _isTamil ? 'பூஜ்ஜிய முதல் தகவல் அறிக்கை (Zero FIR)' : 'Zero FIR (BNSS s. 173)';
  String get termMaintenance => _isTamil ? 'பராமரிப்புத் தொகை உரிமை' : 'Right to Maintenance';
  String get termLegalAid => _isTamil ? 'இலவச சட்ட உதவி' : 'Free Legal Aid';
}
