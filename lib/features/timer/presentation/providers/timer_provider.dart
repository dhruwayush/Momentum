import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/app_providers.dart';
import '../../../../types/index.dart';

class TimerStateData {
  final int totalSeconds;
  final int remainingSeconds;
  final bool isRunning;
  final bool isFinished;

  const TimerStateData({
    required this.totalSeconds,
    required this.remainingSeconds,
    required this.isRunning,
    required this.isFinished,
  });

  double get progress => totalSeconds == 0 ? 0.0 : remainingSeconds / totalSeconds;

  TimerStateData copyWith({
    int? totalSeconds,
    int? remainingSeconds,
    bool? isRunning,
    bool? isFinished,
  }) {
    return TimerStateData(
      totalSeconds: totalSeconds ?? this.totalSeconds,
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      isRunning: isRunning ?? this.isRunning,
      isFinished: isFinished ?? this.isFinished,
    );
  }
}

class TimerNotifier extends StateNotifier<TimerStateData> {
  final Ref _ref;
  Timer? _timer;

  TimerNotifier(this._ref, int initialDurationSeconds)
      : super(TimerStateData(
          totalSeconds: initialDurationSeconds,
          remainingSeconds: initialDurationSeconds,
          isRunning: true,
          isFinished: false,
        )) {
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.remainingSeconds > 1) {
        state = state.copyWith(remainingSeconds: state.remainingSeconds - 1);
      } else {
        _timer?.cancel();
        state = state.copyWith(
          remainingSeconds: 0,
          isRunning: false,
          isFinished: true,
        );
      }
    });
  }

  void togglePause() {
    if (state.isRunning) {
      _timer?.cancel();
      state = state.copyWith(isRunning: false);
    } else {
      state = state.copyWith(isRunning: true);
      _startTimer();
    }
  }

  void addTime(int seconds) {
    state = state.copyWith(
      totalSeconds: state.totalSeconds + seconds,
      remainingSeconds: state.remainingSeconds + seconds,
      isFinished: false,
      isRunning: true,
    );
    _startTimer();
  }

  Future<void> recordCompletion({
    required String taskName,
    required String starterAction,
    required bool continued,
    String? exitReason,
  }) async {
    final storage = _ref.read(localStorageServiceProvider);
    final now = DateTime.now();
    final elapsedSeconds = state.totalSeconds - state.remainingSeconds;

    final session = SessionRecord(
      id: '${now.millisecondsSinceEpoch}',
      taskId: '${now.microsecondsSinceEpoch}',
      taskName: taskName,
      starterAction: starterAction,
      startedAt: now.subtract(Duration(seconds: elapsedSeconds)),
      endedAt: now,
      durationSeconds: elapsedSeconds,
      continued: continued,
      completed: true,
      exitReason: exitReason,
    );

    await storage.saveSession(session);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

final timerProvider = StateNotifierProvider.family.autoDispose<TimerNotifier, TimerStateData, int>(
  (ref, durationSeconds) => TimerNotifier(ref, durationSeconds),
);
