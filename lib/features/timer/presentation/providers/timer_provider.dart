import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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

  /// Time actually spent, excluding pauses.
  int get elapsedSeconds => totalSeconds - remainingSeconds;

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
  Timer? _timer;

  TimerNotifier(int initialDurationSeconds)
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
    state.isRunning ? pause() : resume();
  }

  void pause() {
    _timer?.cancel();
    state = state.copyWith(isRunning: false);
  }

  void resume() {
    if (state.isRunning || state.isFinished) return;
    state = state.copyWith(isRunning: true);
    _startTimer();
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

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

final timerProvider = StateNotifierProvider.family.autoDispose<TimerNotifier, TimerStateData, int>(
  (ref, durationSeconds) => TimerNotifier(durationSeconds),
);
