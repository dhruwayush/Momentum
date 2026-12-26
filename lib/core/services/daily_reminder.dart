import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/app_providers.dart';

/// When the daily reminder comes, in minutes after midnight. Null when off.
/// Android and iOS show it (see DailyReminder.kt and DailyReminder.swift).
final dailyReminderProvider = StateNotifierProvider<DailyReminder, int?>(DailyReminder.new);

class DailyReminder extends StateNotifier<int?> {
  static const channel = MethodChannel('momentum/reminder');

  final Ref _ref;

  DailyReminder(this._ref) : super(_ref.read(localStorageServiceProvider).getReminder());

  static bool get isSupported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android || defaultTargetPlatform == TargetPlatform.iOS);

  /// Returns false if the user does not allow notifications.
  Future<bool> turnOn(int minutes) async {
    final bool allowed;
    try {
      allowed = await channel.invokeMethod<bool>('turnOn', {'minutes': minutes}) ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
    if (allowed) await _save(minutes);
    return allowed;
  }

  Future<void> turnOff() async {
    await _save(null);
    try {
      await channel.invokeMethod<void>('turnOff');
    } on MissingPluginException {
      // Nothing to turn off here.
    }
  }

  Future<void> _save(int? minutes) async {
    await _ref.read(localStorageServiceProvider).setReminder(minutes);
    if (mounted) state = minutes;
  }
}
