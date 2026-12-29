import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {
  const AppPreferences({
    this.themeMode = ThemeMode.system,
    this.textScale = 1.0,
    this.notificationsEnabled = true,
  });

  final ThemeMode themeMode;
  final double textScale;
  final bool notificationsEnabled;

  AppPreferences copyWith({
    ThemeMode? themeMode,
    double? textScale,
    bool? notificationsEnabled,
  }) {
    return AppPreferences(
      themeMode: themeMode ?? this.themeMode,
      textScale: textScale ?? this.textScale,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    );
  }
}

class AppPreferencesNotifier extends StateNotifier<AppPreferences> {
  AppPreferencesNotifier() : super(const AppPreferences()) {
    _load();
  }

  static const String _themeKey = 'ws_theme_mode';
  static const String _scaleKey = 'ws_text_scale';
  static const String _notifKey = 'ws_notifications_enabled';

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final themeIndex = prefs.getInt(_themeKey) ?? 0;
    final scale = prefs.getDouble(_scaleKey) ?? 1.0;
    final notif = prefs.getBool(_notifKey) ?? true;
    state = AppPreferences(
      themeMode: ThemeMode.values[themeIndex.clamp(0, 2)],
      textScale: scale.clamp(0.9, 1.3),
      notificationsEnabled: notif,
    );
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = state.copyWith(themeMode: mode);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_themeKey, mode.index);
  }

  Future<void> setTextScale(double scale) async {
    final clamped = scale.clamp(0.9, 1.3);
    state = state.copyWith(textScale: clamped);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_scaleKey, clamped);
  }

  Future<void> setNotificationsEnabled(bool enabled) async {
    state = state.copyWith(notificationsEnabled: enabled);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_notifKey, enabled);
  }
}

final appPreferencesProvider =
    StateNotifierProvider<AppPreferencesNotifier, AppPreferences>(
  (ref) => AppPreferencesNotifier(),
);
