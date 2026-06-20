import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppState extends ChangeNotifier {
  static const _languageKey = 'selected_language';
  static const _onboardingCompletedKey = 'onboarding_completed';
  static const _trustedHelperSetupKey = 'trusted_helper_setup_completed';
  static const _helperNameKey = 'trusted_helper_name';
  static const _lessonProgressKey = 'lesson_progress';
  static const _practiceProgressKey = 'practice_progress';
  static const _notificationsEnabledKey = 'notifications_enabled';

  SharedPreferences? _prefs;

  String selectedLanguage = 'Hindi';
  bool onboardingCompleted = false;
  bool trustedHelperSetupCompleted = false;
  String trustedHelperName = 'Ravi Kumar';
  int lessonProgress = 0;
  int practiceProgress = 0;
  bool notificationsEnabled = true;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _prefs = prefs;
    selectedLanguage = prefs.getString(_languageKey) ?? selectedLanguage;
    onboardingCompleted =
        prefs.getBool(_onboardingCompletedKey) ?? onboardingCompleted;
    trustedHelperSetupCompleted =
        prefs.getBool(_trustedHelperSetupKey) ?? trustedHelperSetupCompleted;
    trustedHelperName = prefs.getString(_helperNameKey) ?? trustedHelperName;
    lessonProgress = prefs.getInt(_lessonProgressKey) ?? lessonProgress;
    practiceProgress = prefs.getInt(_practiceProgressKey) ?? practiceProgress;
    notificationsEnabled =
        prefs.getBool(_notificationsEnabledKey) ?? notificationsEnabled;
    notifyListeners();
  }

  SharedPreferences get _store {
    final prefs = _prefs;
    if (prefs == null) {
      throw StateError('AppState.load must finish before state is changed.');
    }
    return prefs;
  }

  Future<void> selectLanguage(String language) async {
    selectedLanguage = language;
    await _store.setString(_languageKey, language);
    notifyListeners();
  }

  Future<void> completeOnboarding() async {
    onboardingCompleted = true;
    await _store.setBool(_onboardingCompletedKey, true);
    notifyListeners();
  }

  Future<void> completeTrustedHelperSetup({String? helperName}) async {
    trustedHelperSetupCompleted = true;
    if (helperName != null && helperName.trim().isNotEmpty) {
      trustedHelperName = helperName.trim();
      await _store.setString(_helperNameKey, trustedHelperName);
    }
    await _store.setBool(_trustedHelperSetupKey, true);
    notifyListeners();
  }

  Future<void> markLessonComplete() async {
    lessonProgress = lessonProgress < 1 ? 1 : lessonProgress;
    await _store.setInt(_lessonProgressKey, lessonProgress);
    notifyListeners();
  }

  Future<void> advancePractice() async {
    practiceProgress += 1;
    await _store.setInt(_practiceProgressKey, practiceProgress);
    notifyListeners();
  }

  Future<void> completePractice() async {
    practiceProgress = practiceProgress < 5 ? 5 : practiceProgress;
    await _store.setInt(_practiceProgressKey, practiceProgress);
    notifyListeners();
  }

  Future<void> resetPractice() async {
    practiceProgress = 0;
    await _store.setInt(_practiceProgressKey, practiceProgress);
    notifyListeners();
  }

  Future<void> toggleNotifications() async {
    notificationsEnabled = !notificationsEnabled;
    await _store.setBool(_notificationsEnabledKey, notificationsEnabled);
    notifyListeners();
  }
}

class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required AppState appState,
    required super.child,
  }) : super(notifier: appState);

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'No AppStateScope found in context.');
    return scope!.notifier!;
  }
}
