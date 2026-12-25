/// Momentum app-wide constants.
class AppConstants {
  AppConstants._();

  // ─── App Identity ────────────────────────────────────
  static const String appName = 'Momentum';

  // ─── Timer Durations (seconds) ───────────────────────
  static const int initialTimerSeconds = 120;      // 2 minutes
  static const int continueTimerSeconds = 600;     // 10 minutes
  static const int longContinueTimerSeconds = 1500; // 25 minutes

  // ─── Speed Targets ───────────────────────────────────
  /// Longest we wait for Gemini before using a local starter instead.
  static const int maxStarterGenerationMs = 5000;

  // ─── Limits ──────────────────────────────────────────
  static const int maxTaskLength = 200;
  static const int maxStarterLength = 100;
  static const int maxStuckCascadeDepth = 5;
}
