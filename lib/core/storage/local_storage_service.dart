import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../types/index.dart';
import '../utils/string_utils.dart';

/// Local persistence service for Momentum using SharedPreferences JSON storage.
class LocalStorageService {
  static const String _keyActiveTimer = 'momentum_active_timer_v1';
  static const String _keySessions = 'momentum_sessions_v1';
  static const String _keySteps = 'momentum_steps_v1';
  static const String _keyReminder = 'momentum_reminder_minutes';
  static const String _keyInstallHintClosed = 'momentum_install_hint_closed';
  static const String _keyApiKey = 'momentum_gemini_api_key';
  // v2: the three-page onboarding, which everyone sees once.
  static const String _keyOnboardingDone = 'momentum_onboarding_v2_done';

  final SharedPreferences _prefs;

  LocalStorageService(this._prefs);

  static Future<LocalStorageService> create() async {
    final prefs = await SharedPreferences.getInstance();
    return LocalStorageService(prefs);
  }

  /// Reads every record it can, skipping damaged ones so that a single bad
  /// entry cannot stop the app from opening.
  List<T> _readAll<T>(String key, T Function(Map<String, dynamic>) fromJson) {
    final records = <T>[];
    for (final item in _prefs.getStringList(key) ?? const <String>[]) {
      try {
        records.add(fromJson(jsonDecode(item) as Map<String, dynamic>));
      } catch (e) {
        debugPrint('Skipped a damaged record in $key: $e');
      }
    }
    return records;
  }

  // --- Sessions ---

  List<SessionRecord> getSessions() {
    return _readAll(_keySessions, SessionRecord.fromJson)
      ..sort((a, b) => b.startedAt.compareTo(a.startedAt));
  }

  Future<void> saveSession(SessionRecord session) async {
    final sessions = getSessions();
    sessions.removeWhere((s) => s.id == session.id);
    sessions.insert(0, session);
    final jsonList = sessions.map((s) => jsonEncode(s.toJson())).toList();
    await _prefs.setStringList(_keySessions, jsonList);
  }

  Future<void> deleteSession(String id) async {
    final sessions = getSessions()..removeWhere((s) => s.id == id);
    await _prefs.setStringList(
      _keySessions,
      sessions.map((s) => jsonEncode(s.toJson())).toList(),
    );
  }

  /// Deletes every session and remembered step. Settings are kept.
  Future<void> deleteHistory() async {
    await _prefs.remove(_keySessions);
    await _prefs.remove(_keySteps);
  }

  // --- Home screen hint (web version) ---

  bool isInstallHintClosed() => _prefs.getBool(_keyInstallHintClosed) ?? false;

  Future<void> closeInstallHint() => _prefs.setBool(_keyInstallHintClosed, true);

  // --- First step last used for each task ---

  static const int _maxSteps = 200;

  Map<String, String> _getSteps() {
    final saved = _prefs.getString(_keySteps);
    if (saved == null) return {};
    try {
      return Map<String, String>.from(jsonDecode(saved) as Map);
    } catch (e) {
      debugPrint('Skipped damaged first steps: $e');
      return {};
    }
  }

  String? getStep(String task) => _getSteps()[normalizeTask(task)];

  /// Remembers [step] for [task], or forgets it if [step] is null.
  Future<void> setStep(String task, String? step) async {
    final key = normalizeTask(task);
    if (key.isEmpty) return;
    // Re-adding moves it to the end, so the oldest are dropped first.
    final steps = _getSteps()..remove(key);
    if (step != null) steps[key] = step;
    while (steps.length > _maxSteps) {
      steps.remove(steps.keys.first);
    }
    await _prefs.setString(_keySteps, jsonEncode(steps));
  }

  // --- Running timer ---

  ActiveTimer? getActiveTimer() {
    final saved = _prefs.getString(_keyActiveTimer);
    if (saved == null) return null;
    try {
      return ActiveTimer.fromJson(jsonDecode(saved) as Map<String, dynamic>);
    } catch (e) {
      debugPrint('Skipped a damaged running timer: $e');
      return null;
    }
  }

  Future<void> setActiveTimer(ActiveTimer? timer) async {
    if (timer == null) {
      await _prefs.remove(_keyActiveTimer);
    } else {
      await _prefs.setString(_keyActiveTimer, jsonEncode(timer.toJson()));
    }
  }

  // --- Stats Calculations ---

  int getTotalStarts() => getSessions().length;

  int getContinuedCount() => getSessions().where((s) => s.continued).length;

  double getContinuationRate() {
    final total = getTotalStarts();
    if (total == 0) return 0.0;
    return (getContinuedCount() / total) * 100.0;
  }

  int getActiveStreakDays() {
    final sessions = getSessions();
    if (sessions.isEmpty) return 0;

    final days = {
      for (final s in sessions)
        DateTime(s.startedAt.year, s.startedAt.month, s.startedAt.day),
    };

    // Step by calendar day: subtracting 24 hours goes wrong when clocks change.
    DateTime dayBefore(DateTime day) => DateTime(day.year, day.month, day.day - 1);

    final now = DateTime.now();
    var day = DateTime(now.year, now.month, now.day);
    // A streak is still alive if today has no start yet.
    if (!days.contains(day)) day = dayBefore(day);

    var streak = 0;
    while (days.contains(day)) {
      streak++;
      day = dayBefore(day);
    }
    return streak;
  }

  // --- Config / Settings ---

  /// When the daily reminder comes, in minutes after midnight. Null when off.
  int? getReminder() => _prefs.getInt(_keyReminder);

  Future<void> setReminder(int? minutes) async {
    if (minutes == null) {
      await _prefs.remove(_keyReminder);
    } else {
      await _prefs.setInt(_keyReminder, minutes);
    }
  }

  String? getApiKey() => _prefs.getString(_keyApiKey);

  Future<void> setApiKey(String key) async {
    await _prefs.setString(_keyApiKey, key.trim());
  }

  bool isOnboardingDone() => _prefs.getBool(_keyOnboardingDone) ?? false;

  Future<void> setOnboardingDone(bool done) async {
    await _prefs.setBool(_keyOnboardingDone, done);
  }
}
