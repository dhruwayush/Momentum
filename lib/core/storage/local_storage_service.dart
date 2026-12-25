import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../types/index.dart';

/// Local persistence service for Momentum using SharedPreferences JSON storage.
class LocalStorageService {
  static const String _keyTasks = 'momentum_tasks_v1';
  static const String _keySessions = 'momentum_sessions_v1';
  static const String _keyApiKey = 'momentum_gemini_api_key';
  static const String _keyOnboardingDone = 'momentum_onboarding_done';

  final SharedPreferences _prefs;

  LocalStorageService(this._prefs);

  static Future<LocalStorageService> create() async {
    final prefs = await SharedPreferences.getInstance();
    return LocalStorageService(prefs);
  }

  // --- Tasks ---

  List<TaskRecord> getTasks() {
    final jsonList = _prefs.getStringList(_keyTasks) ?? [];
    return jsonList
        .map((item) => TaskRecord.fromJson(jsonDecode(item) as Map<String, dynamic>))
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  Future<void> saveTask(TaskRecord task) async {
    final tasks = getTasks();
    tasks.removeWhere((t) => t.id == task.id);
    tasks.insert(0, task);
    final jsonList = tasks.map((t) => jsonEncode(t.toJson())).toList();
    await _prefs.setStringList(_keyTasks, jsonList);
  }

  // --- Sessions ---

  List<SessionRecord> getSessions() {
    final jsonList = _prefs.getStringList(_keySessions) ?? [];
    return jsonList
        .map((item) => SessionRecord.fromJson(jsonDecode(item) as Map<String, dynamic>))
        .toList()
      ..sort((a, b) => b.startedAt.compareTo(a.startedAt));
  }

  Future<void> saveSession(SessionRecord session) async {
    final sessions = getSessions();
    sessions.removeWhere((s) => s.id == session.id);
    sessions.insert(0, session);
    final jsonList = sessions.map((s) => jsonEncode(s.toJson())).toList();
    await _prefs.setStringList(_keySessions, jsonList);
  }

  // --- Stats Calculations ---

  int getTotalStarts() => getSessions().length;

  int getCompletedStarts() =>
      getSessions().where((s) => s.completed || s.continued).length;

  int getContinuedCount() => getSessions().where((s) => s.continued).length;

  double getContinuationRate() {
    final total = getTotalStarts();
    if (total == 0) return 0.0;
    return (getContinuedCount() / total) * 100.0;
  }

  int getActiveStreakDays() {
    final sessions = getSessions();
    if (sessions.isEmpty) return 0;

    final today = DateTime.now();
    final todayDay = DateTime(today.year, today.month, today.day);

    final sessionDays = sessions
        .map((s) => DateTime(s.startedAt.year, s.startedAt.month, s.startedAt.day))
        .toSet()
        .toList()
      ..sort((a, b) => b.compareTo(a));

    if (sessionDays.isEmpty) return 0;

    final latest = sessionDays.first;
    final diffFromToday = todayDay.difference(latest).inDays;
    if (diffFromToday > 1) return 0; // Streak broken

    int streak = 0;
    var checkDay = latest;

    for (final day in sessionDays) {
      if (checkDay.difference(day).inDays == 0) {
        streak++;
        checkDay = checkDay.subtract(const Duration(days: 1));
      } else {
        break;
      }
    }
    return streak;
  }

  // --- Config / Settings ---

  String? getApiKey() => _prefs.getString(_keyApiKey);

  Future<void> setApiKey(String key) async {
    await _prefs.setString(_keyApiKey, key.trim());
  }

  bool isOnboardingDone() => _prefs.getBool(_keyOnboardingDone) ?? false;

  Future<void> setOnboardingDone(bool done) async {
    await _prefs.setBool(_keyOnboardingDone, done);
  }
}
