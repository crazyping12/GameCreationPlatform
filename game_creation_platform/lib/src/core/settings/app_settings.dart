/// Game Creation Platform
/// Settings service — persists user preferences using shared_preferences.
library;

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../logging/app_logger.dart';

final _log = AppLogger.named('Settings');

/// Keys for all stored preferences.
abstract class SettingsKeys {
  static const String hasCompletedOnboarding = 'has_completed_onboarding';
  static const String creatorName = 'creator_name';
  static const String soundEnabled = 'sound_enabled';
  static const String ambientEnabled = 'ambient_enabled';
  static const String locale = 'locale';
  static const String companionVisible = 'companion_visible';
}

/// Application settings service.
///
/// Initialise once at startup by calling [AppSettings.init].
/// Access anywhere via [AppSettings.instance].
class AppSettings extends ChangeNotifier {
  AppSettings._();

  static AppSettings? _instance;
  static AppSettings get instance {
    assert(
      _instance != null,
      'AppSettings has not been initialised. Call AppSettings.init() first.',
    );
    return _instance!;
  }

  late SharedPreferences _prefs;

  static Future<AppSettings> init() async {
    if (_instance != null) return _instance!;
    final settings = AppSettings._();
    settings._prefs = await SharedPreferences.getInstance();
    _instance = settings;
    _log.i('Settings initialised');
    return settings;
  }

  // ---------------------------------------------------------------------------
  // Accessors
  // ---------------------------------------------------------------------------

  bool get hasCompletedOnboarding =>
      _prefs.getBool(SettingsKeys.hasCompletedOnboarding) ?? false;

  Future<void> setHasCompletedOnboarding(bool value) async {
    await _prefs.setBool(SettingsKeys.hasCompletedOnboarding, value);
    notifyListeners();
  }

  String? get creatorName => _prefs.getString(SettingsKeys.creatorName);

  Future<void> setCreatorName(String name) async {
    await _prefs.setString(SettingsKeys.creatorName, name);
    notifyListeners();
  }

  bool get soundEnabled => _prefs.getBool(SettingsKeys.soundEnabled) ?? true;

  Future<void> setSoundEnabled(bool value) async {
    await _prefs.setBool(SettingsKeys.soundEnabled, value);
    notifyListeners();
  }

  bool get ambientEnabled =>
      _prefs.getBool(SettingsKeys.ambientEnabled) ?? true;

  Future<void> setAmbientEnabled(bool value) async {
    await _prefs.setBool(SettingsKeys.ambientEnabled, value);
    notifyListeners();
  }

  bool get companionVisible =>
      _prefs.getBool(SettingsKeys.companionVisible) ?? true;

  Future<void> setCompanionVisible(bool value) async {
    await _prefs.setBool(SettingsKeys.companionVisible, value);
    notifyListeners();
  }

  String get locale => _prefs.getString(SettingsKeys.locale) ?? 'en';

  Future<void> setLocale(String localeCode) async {
    await _prefs.setString(SettingsKeys.locale, localeCode);
    notifyListeners();
  }
}
