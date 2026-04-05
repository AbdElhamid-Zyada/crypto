import 'package:shared_preferences/shared_preferences.dart';

class PreferencesHelper {
  static const String _keyIsLoggedIn = 'is_logged_in';
  static const String _keyHasSeenOnboarding = 'has_seen_onboarding';
  static const String _keyUserIdentifier = 'user_identifier';

  static final PreferencesHelper _instance = PreferencesHelper._internal();
  SharedPreferences? _prefs;

  factory PreferencesHelper() {
    return _instance;
  }

  PreferencesHelper._internal();

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<void> setLoggedIn(bool value) async {
    await _prefs?.setBool(_keyIsLoggedIn, value);
  }

  bool isLoggedIn() {
    return _prefs?.getBool(_keyIsLoggedIn) ?? false;
  }

  Future<void> setHasSeenOnboarding(bool value) async {
    await _prefs?.setBool(_keyHasSeenOnboarding, value);
  }

  bool hasSeenOnboarding() {
    return _prefs?.getBool(_keyHasSeenOnboarding) ?? false;
  }

  Future<void> setUserIdentifier(String value) async {
    await _prefs?.setString(_keyUserIdentifier, value);
  }

  String? getUserIdentifier() {
    return _prefs?.getString(_keyUserIdentifier);
  }
}
