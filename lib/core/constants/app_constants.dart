/// Momentum app-wide constants.
class AppConstants {
  AppConstants._();

  // ─── App Identity ────────────────────────────────────
  static const String appName = 'Momentum';
  static const String tagline = 'You don\'t need to finish. You only need to start.';
  static const String homePrompt = 'What are you avoiding?';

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

  // ─── Encouraging Messages ────────────────────────────
  static const List<String> timerMessages = [
    'You\'re doing it.',
    'One step at a time.',
    'Just keep going.',
    'Focus on this moment.',
    'You\'ve already started.',
  ];

  static const List<String> completionMessages = [
    'You started. 🔥',
    'Look at you go. 🔥',
    'That\'s momentum. 🔥',
    'You showed up. 🔥',
    'First step — done. 🔥',
  ];

  static const List<String> quitMessages = [
    'That\'s okay. You started.',
    'You showed up. That counts.',
    'Every start matters.',
    'You can always come back.',
    'Starting is the hardest part — you did it.',
  ];

  // ─── Stuck Reasons ───────────────────────────────────
  static const List<String> stuckReasons = [
    'Don\'t know where to start',
    'It\'s too difficult',
    'I\'m overwhelmed',
    'I\'m distracted',
    'I don\'t feel like doing it',
  ];
}
