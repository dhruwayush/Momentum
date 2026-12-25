import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/app_providers.dart';
import '../../../history/presentation/providers/history_provider.dart';

class DailyStarts {
  final DateTime day;
  final int count;

  const DailyStarts(this.day, this.count);
}

class MomentumStats {
  final int totalStarts;
  final int completedStarts;
  final int continuedStarts;
  final double continuationRate;
  final int activeStreakDays;
  final int totalSeconds;

  /// Starts per day for the last 7 days, oldest first. Today is last.
  final List<DailyStarts> lastSevenDays;

  const MomentumStats({
    required this.totalStarts,
    required this.completedStarts,
    required this.continuedStarts,
    required this.continuationRate,
    required this.activeStreakDays,
    required this.totalSeconds,
    required this.lastSevenDays,
  });

  int get startsToday => lastSevenDays.last.count;
}

final statsProvider = Provider<MomentumStats>((ref) {
  final storage = ref.watch(localStorageServiceProvider);
  // Recalculate whenever a session is saved.
  final sessions = ref.watch(historySessionsProvider);
  final now = DateTime.now();

  final lastSevenDays = List.generate(7, (i) {
    final day = DateTime(now.year, now.month, now.day - 6 + i);
    final count = sessions.where((s) {
      final start = s.startedAt;
      return start.year == day.year && start.month == day.month && start.day == day.day;
    }).length;
    return DailyStarts(day, count);
  });

  return MomentumStats(
    totalStarts: storage.getTotalStarts(),
    completedStarts: storage.getCompletedStarts(),
    continuedStarts: storage.getContinuedCount(),
    continuationRate: storage.getContinuationRate(),
    activeStreakDays: storage.getActiveStreakDays(),
    totalSeconds: sessions.fold(0, (sum, s) => sum + s.durationSeconds),
    lastSevenDays: lastSevenDays,
  );
});
