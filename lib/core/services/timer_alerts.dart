import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'browser.dart';

final timerAlertsProvider = Provider<TimerAlerts>((ref) => const TimerAlerts());

/// Tells the user when the timer ends. On Android and iOS this also works while
/// the phone is locked (see TimerAlarm.kt and TimerAlarm.swift). In a browser it is a sound, if the page
/// is open. Elsewhere it is a simple sound.
class TimerAlerts {
  static const channel = MethodChannel('momentum/timer');

  const TimerAlerts();

  /// Asks to send notifications, the first time only. Completes once the user
  /// has answered.
  Future<void> askToNotify() => _call('askToNotify');

  /// Keeps the screen on and sets an alarm for [endsAt].
  Future<void> started({required DateTime endsAt, required String taskName}) async {
    if (kIsWeb) return browserTimerStarted();
    await _call('started', {'endsAt': endsAt.millisecondsSinceEpoch, 'taskName': taskName});
  }

  /// Lets the screen turn off and cancels the alarm.
  Future<void> stopped() async {
    if (kIsWeb) return browserTimerStopped();
    await _call('stopped');
  }

  /// Plays a sound and vibrates, unless the alarm already did.
  Future<void> finished({required String taskName}) async {
    if (kIsWeb) return browserTimerFinished();
    if (await _call('finished', {'taskName': taskName})) return;
    await HapticFeedback.heavyImpact();
    await SystemSound.play(SystemSoundType.alert);
  }

  /// Whether the phone handled [method]. The timer still works if it did not.
  Future<bool> _call(String method, [Map<String, Object>? arguments]) async {
    try {
      await channel.invokeMethod<void>(method, arguments);
      return true;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }
}
