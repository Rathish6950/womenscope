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

/// Lightweight localized strings for English and Tamil.
class AppStrings {
  const AppStrings(this.language);

  final AppLanguage language;

  bool get _isTamil => language == AppLanguage.tamil;

  String get appName => 'WomenScope';

  String get skip => _isTamil ? 'தவிர்' : 'Skip';
  String get next => _isTamil ? 'அடுத்து' : 'Next';
  String get getStarted => _isTamil ? 'தொடங்குங்கள்' : 'Get Started';
  String get chooseLanguage => _isTamil ? 'மொழியைத் தேர்ந்தெடுக்கவும்' : 'Choose Language';

  String get rightsTitle => _isTamil ? 'சட்ட உரிமைகள்' : 'Know Your Legal Rights';
  String get rightsBody => _isTamil
      ? 'உங்கள் உரிமைகளை எளிமையான, தெளிவான மொழியில் அறிந்துகொள்ளுங்கள்.'
      : 'Understand your legal protections in simple, clear language made for everyday life.';

  String get learnTitle => _isTamil ? 'கற்றல் அம்சங்கள்' : 'Learn at Your Pace';
  String get learnBody => _isTamil
      ? 'குறுகிய பாடங்கள், வழிகாட்டிகள் மற்றும் உதவிகரமான தகவல்கள்.'
      : 'Explore bite-sized guides, checklists, and practical knowledge designed for clarity.';

  String get supportTitle => _isTamil ? 'உதவி வளங்கள்' : 'Trusted Support Resources';
  String get supportBody => _isTamil
      ? 'அவசர உதவி எண்கள் மற்றும் நம்பகமான ஆதரவு மையங்களை விரைவாக அணுகுங்கள்.'
      : 'Quickly find helplines, legal aid contacts, and trusted local support when you need them.';

  String get privacyTitle => _isTamil ? 'தனியுரிமை & பாதுகாப்பு' : 'Your Privacy Comes First';
  String get privacyBody => _isTamil
      ? 'உங்கள் தகவல்கள் பாதுகாப்பாகவும் தனிப்பட்டதாகவும் இருக்கும்.'
      : 'WomenScope is built to keep your personal choices private and under your control.';

  String get settingsTitle => _isTamil ? 'அமைப்புகள்' : 'Settings';
  String get languageLabel => _isTamil ? 'மொழி' : 'Language';
  String get languageSubtitle => _isTamil
      ? 'பயன்பாட்டு மொழியை எப்போது வேண்டுமானாலும் மாற்றலாம்.'
      : 'Switch between English and Tamil anytime.';
}
