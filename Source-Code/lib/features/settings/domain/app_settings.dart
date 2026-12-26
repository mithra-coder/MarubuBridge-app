import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppSettings {
  const AppSettings({
    required this.themeMode,
    required this.lessonReminders,
    required this.mentorshipAlerts,
    required this.language,
    required this.largeText,
    required this.highContrast,
    required this.reduceMotion,
  });

  final ThemeMode themeMode;
  final bool lessonReminders;
  final bool mentorshipAlerts;
  final String language;
  final bool largeText;
  final bool highContrast;
  final bool reduceMotion;

  static const AppSettings defaults = AppSettings(
    themeMode: ThemeMode.system,
    lessonReminders: true,
    mentorshipAlerts: true,
    language: 'English',
    largeText: false,
    highContrast: false,
    reduceMotion: false,
  );

  AppSettings copyWith({
    ThemeMode? themeMode,
    bool? lessonReminders,
    bool? mentorshipAlerts,
    String? language,
    bool? largeText,
    bool? highContrast,
    bool? reduceMotion,
  }) {
    return AppSettings(
      themeMode: themeMode ?? this.themeMode,
      lessonReminders: lessonReminders ?? this.lessonReminders,
      mentorshipAlerts: mentorshipAlerts ?? this.mentorshipAlerts,
      language: language ?? this.language,
      largeText: largeText ?? this.largeText,
      highContrast: highContrast ?? this.highContrast,
      reduceMotion: reduceMotion ?? this.reduceMotion,
    );
  }

  Map<String, dynamic> toJson() => {
        'themeMode': themeMode.name,
        'lessonReminders': lessonReminders,
        'mentorshipAlerts': mentorshipAlerts,
        'language': language,
        'largeText': largeText,
        'highContrast': highContrast,
        'reduceMotion': reduceMotion,
      };

  factory AppSettings.fromJson(Map<String, dynamic> json) {
    final modeName = json['themeMode'] as String?;
    final parsedMode = ThemeMode.values.firstWhere(
      (m) => m.name == modeName,
      orElse: () => ThemeMode.system,
    );
    return AppSettings(
      themeMode: parsedMode,
      lessonReminders: (json['lessonReminders'] as bool?) ?? true,
      mentorshipAlerts: (json['mentorshipAlerts'] as bool?) ?? true,
      language: (json['language'] as String?) ?? 'English',
      largeText: (json['largeText'] as bool?) ?? false,
      highContrast: (json['highContrast'] as bool?) ?? false,
      reduceMotion: (json['reduceMotion'] as bool?) ?? false,
    );
  }
}

const List<String> kSupportedLanguages = [
  'English',
  'தமிழ் (Tamil)',
  'हिन्दी (Hindi)',
  'മലയാളം (Malayalam)',
  'ಕನ್ನಡ (Kannada)',
];

/// Persistent store for theme, notifications, language, and accessibility.
class AppSettingsStore extends ChangeNotifier {
  static const String _storageKey = 'marabubridge_app_settings_v1';

  SharedPreferences? _prefs;
  AppSettings _settings = AppSettings.defaults;

  AppSettings get settings => _settings;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    final raw = _prefs!.getString(_storageKey);
    if (raw != null && raw.isNotEmpty) {
      try {
        _settings = AppSettings.fromJson(
          jsonDecode(raw) as Map<String, dynamic>,
        );
      } catch (_) {
        _settings = AppSettings.defaults;
      }
    } else {
      await _persist();
    }
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _settings = _settings.copyWith(themeMode: mode);
    notifyListeners();
    await _persist();
  }

  Future<void> setLessonReminders(bool enabled) async {
    _settings = _settings.copyWith(lessonReminders: enabled);
    notifyListeners();
    await _persist();
  }

  Future<void> setMentorshipAlerts(bool enabled) async {
    _settings = _settings.copyWith(mentorshipAlerts: enabled);
    notifyListeners();
    await _persist();
  }

  Future<void> setLanguage(String language) async {
    _settings = _settings.copyWith(language: language);
    notifyListeners();
    await _persist();
  }

  Future<void> setLargeText(bool enabled) async {
    _settings = _settings.copyWith(largeText: enabled);
    notifyListeners();
    await _persist();
  }

  Future<void> setHighContrast(bool enabled) async {
    _settings = _settings.copyWith(highContrast: enabled);
    notifyListeners();
    await _persist();
  }

  Future<void> setReduceMotion(bool enabled) async {
    _settings = _settings.copyWith(reduceMotion: enabled);
    notifyListeners();
    await _persist();
  }

  Future<void> resetDefaults() async {
    _settings = AppSettings.defaults;
    notifyListeners();
    await _persist();
  }

  Future<void> _persist() async {
    await _prefs?.setString(_storageKey, jsonEncode(_settings.toJson()));
  }
}
