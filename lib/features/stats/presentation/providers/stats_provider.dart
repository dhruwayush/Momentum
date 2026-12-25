import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/app_providers.dart';

class MomentumStats {
  final int totalStarts;
  final int completedStarts;
  final int continuedStarts;
  final double continuationRate;
  final int activeStreakDays;

  const MomentumStats({
    required this.totalStarts,
    required this.completedStarts,
    required this.continuedStarts,
    required this.continuationRate,
    required this.activeStreakDays,
  });
}

final statsProvider = Provider<MomentumStats>((ref) {
  final storage = ref.watch(localStorageServiceProvider);
  return MomentumStats(
    totalStarts: storage.getTotalStarts(),
    completedStarts: storage.getCompletedStarts(),
    continuedStarts: storage.getContinuedCount(),
    continuationRate: storage.getContinuationRate(),
    activeStreakDays: storage.getActiveStreakDays(),
  );
});
