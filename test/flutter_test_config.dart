import 'dart:async';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/core/services/daily_reminder.dart';
import 'package:momentum/core/services/home_widget.dart';
import 'package:momentum/core/services/timer_alerts.dart';
import 'package:momentum/core/theme/app_typography.dart';

/// Loads the app's real font. Flutter's test font is about twice as wide, which
/// would report overflows that do not happen on a device.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final loader = FontLoader(AppTypography.fontFamily);
  for (final file in Directory('assets/fonts').listSync().whereType<File>()) {
    if (file.path.endsWith('.ttf')) {
      loader.addFont(file.readAsBytes().then((bytes) => ByteData.sublistView(bytes)));
    }
  }
  await loader.load();

  // Answer like a platform without the Android code. Tests can override this.
  setUp(() {
    for (final channel in [TimerAlerts.channel, DailyReminder.channel, HomeWidget.channel]) {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
        channel,
        (_) => throw MissingPluginException(),
      );
    }
  });
  await testMain();
}
