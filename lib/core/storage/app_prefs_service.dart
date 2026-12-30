import 'package:shared_preferences/shared_preferences.dart';

class AppPrefsService {
  AppPrefsService(this._prefs);

  final SharedPreferences _prefs;

  static const _onboardingKey = 'onboarding_completed';
  static const _authKey = 'is_authorized';

  bool get isOnboardingCompleted => _prefs.getBool(_onboardingKey) ?? false;

  bool get isAuthorized => _prefs.getBool(_authKey) ?? false;

  Future<void> setOnboardingCompleted() async {
    await _prefs.setBool(_onboardingKey, true);
  }

  Future<void> setAuthorized(bool value) async {
    await _prefs.setBool(_authKey, value);
  }
}
