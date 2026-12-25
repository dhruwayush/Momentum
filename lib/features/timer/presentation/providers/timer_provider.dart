import 'dart:async';
import 'package:clock/clock.dart';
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
  late DateTime _endsAt;

  /// When the timer ends, if it keeps running.
  DateTime get endsAt => _endsAt;

  /// Pass [endsAt] to carry on with a timer that is already running.
  TimerNotifier(int totalSeconds, {DateTime? endsAt})
      : super(TimerStateData(
          totalSeconds: totalSeconds,
          remainingSeconds: endsAt == null
              ? totalSeconds
              : _secondsUntil(endsAt).clamp(0, totalSeconds).toInt(),
          isRunning: true,
          isFinished: false,
        )) {
    _startTimer(endsAt);
  }

  static int _secondsUntil(DateTime time) =>
      (time.difference(clock.now()).inMilliseconds / 1000).ceil();

  void _startTimer([DateTime? endsAt]) {
    _timer?.cancel();
    _endsAt = endsAt ?? clock.now().add(Duration(seconds: state.remainingSeconds));
    _timer = Timer.periodic(const Duration(milliseconds: 250), (_) => sync());
  }

  /// Updates the time left from the clock.
  ///
  /// Counting ticks would fall behind, because phones suspend the app's timers
  /// while the screen is locked.
  void sync() {
    if (!state.isRunning) return;
    final left = _secondsUntil(_endsAt);
    if (left <= 0) {
      _timer?.cancel();
      state = state.copyWith(
        remainingSeconds: 0,
        isRunning: false,
        isFinished: true,
      );
    } else if (left != state.remainingSeconds) {
      state = state.copyWith(remainingSeconds: left);
    }
  }

  void togglePause() {
    state.isRunning ? pause() : resume();
  }

  void pause() {
    sync();
    if (!state.isRunning) return;
    _timer?.cancel();
    state = state.copyWith(isRunning: false);
  }

  void resume() {
    if (state.isRunning || state.isFinished) return;
    // First, so that listeners see the new end time.
    _startTimer();
    state = state.copyWith(isRunning: true);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

/// Set `endsAt` to carry on with a timer that is already running.
typedef TimerArgs = ({int totalSeconds, DateTime? endsAt});

final timerProvider =
    StateNotifierProvider.family.autoDispose<TimerNotifier, TimerStateData, TimerArgs>(
  (ref, args) => TimerNotifier(args.totalSeconds, endsAt: args.endsAt),
);
