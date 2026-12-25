import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final timerAlertsProvider = Provider<TimerAlerts>((ref) => const TimerAlerts());

/// Screen, sound and vibration while a timer runs. Handled natively on Android
/// (see MainActivity), with a simpler sound and tap elsewhere.
class TimerAlerts {
  static const channel = MethodChannel('momentum/timer');

  const TimerAlerts();

  /// Stops the screen locking by itself, so the end of the timer is noticed.
  Future<void> keepScreenOn(bool on) async {
    try {
      await channel.invokeMethod<void>('keepScreenOn', on);
    } on MissingPluginException {
      // Not supported on this platform.
    } on PlatformException {
      // The timer still works if the screen turns off.
    }
  }

  /// Plays the notification sound and vibrates.
  Future<void> finished() async {
    try {
      await channel.invokeMethod<void>('finished');
    } on MissingPluginException {
      await _simpleAlert();
    } on PlatformException {
      await _simpleAlert();
    }
  }

  Future<void> _simpleAlert() async {
    await HapticFeedback.heavyImpact();
    await SystemSound.play(SystemSoundType.alert);
  }
}
