import '../../types/index.dart';

/// Analyzes past sessions to adapt starter strategies and observe user friction points.
class PatternEngine {
  final List<SessionRecord> _sessions;

  PatternEngine(this._sessions);

  /// Calculate completion rate by category.
  Map<String, double> getCategorySuccessRates() {
    final counts = <String, int>{};
    final successes = <String, int>{};

    for (final s in _sessions) {
      counts[s.taskName] = (counts[s.taskName] ?? 0) + 1;
      if (s.completed || s.continued) {
        successes[s.taskName] = (successes[s.taskName] ?? 0) + 1;
      }
    }

    final rates = <String, double>{};
    for (final key in counts.keys) {
      rates[key] = ((successes[key] ?? 0) / counts[key]!) * 100;
    }
    return rates;
  }

  /// Suggests whether the user benefits from even smaller actions based on stuck exits.
  bool recommendsMicroActions() {
    if (_sessions.length < 3) return false;
    final stuckExits = _sessions.where((s) => s.exitReason != null).length;
    return (stuckExits / _sessions.length) > 0.4;
  }
}
