import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/core/services/daily_reminder.dart';
import 'package:momentum/core/services/home_widget.dart';

import 'helpers.dart';
import 'restart_test.dart' show sessionsFor;

void main() {
  final calls = <(String, Object?)>[];

  void mock(MethodChannel channel, Object? Function(MethodCall call) answer) {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      channel,
      (call) async {
        calls.add((call.method, call.arguments));
        return answer(call);
      },
    );
  }

  setUp(calls.clear);

  group('daily reminder', () {
    Future<void> tapSwitch(WidgetTester tester) async {
      await tester.tap(find.byType(Switch));
      await settle(tester);
    }

    testWidgets('can be turned on and off', (tester) async {
      mock(DailyReminder.channel, (call) => call.method == 'turnOn' ? true : null);
      final storage = await launchApp(tester);
      await openStats(tester);
      await tapSwitch(tester);
      await tapText(tester, 'OK');
      expect(calls.single.$1, 'turnOn');
      expect(calls.single.$2, {'minutes': 540});
      expect(storage.getReminder(), 540);
      expect(find.text('Every day at 9:00 AM'), findsOneWidget);

      await tapSwitch(tester);
      expect(calls.last.$1, 'turnOff');
      expect(storage.getReminder(), isNull);
      expect(find.textContaining('Every day at'), findsNothing);
    });

    testWidgets('stays off when the time is not picked', (tester) async {
      mock(DailyReminder.channel, (_) => true);
      final storage = await launchApp(tester);
      await openStats(tester);
      await tapSwitch(tester);
      await tapText(tester, 'Cancel');
      expect(calls, isEmpty);
      expect(storage.getReminder(), isNull);
    });

    testWidgets('stays off and says why when notifications are blocked', (tester) async {
      mock(DailyReminder.channel, (_) => false);
      final storage = await launchApp(tester);
      await openStats(tester);
      await tapSwitch(tester);
      await tapText(tester, 'OK');
      expect(find.textContaining('Notifications are off'), findsOneWidget);
      expect(storage.getReminder(), isNull);
      expect(tester.widget<Switch>(find.byType(Switch)).value, isFalse);
    });
  });

  group('home screen widget', () {
    Future<void> tapWidget(WidgetTester tester, String task) async {
      await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
        HomeWidget.channel.name,
        const StandardMethodCodec().encodeMethodCall(MethodCall('openTask', task)),
        (_) {},
      );
      await settle(tester);
    }

    List<Object?> shown() => [
          for (final (method, arguments) in calls)
            if (method == 'show') (arguments! as Map)['tasks'],
        ];

    testWidgets('gets the recent tasks, now and when they change', (tester) async {
      mock(HomeWidget.channel, (_) => null);
      await launchApp(tester, saved: sessionsFor(['Gym']));
      expect(shown(), [
        ['Gym'],
      ]);
      await openStats(tester);
      await tester.tap(find.byTooltip('Delete Gym'));
      await settle(tester);
      expect(shown().last, isEmpty);
    });

    testWidgets('opens the app on the first step', (tester) async {
      mock(HomeWidget.channel, (call) => call.method == 'launchTask' ? 'Gym' : null);
      await launchApp(tester, saved: sessionsFor(['Gym']));
      expect(find.text('Pack your gym bag.'), findsOneWidget);
      await pressBack(tester);
      expect(find.text('JUST START'), findsOneWidget);
    });

    testWidgets('works from any screen while the app is open', (tester) async {
      await launchApp(tester, saved: sessionsFor(['Gym', 'Taxes']));
      await openStats(tester);
      await tapWidget(tester, 'Gym');
      expect(find.text('Pack your gym bag.'), findsOneWidget);
      await tapWidget(tester, 'Taxes');
      expect(find.text('Open your tax documents.'), findsOneWidget);
      await pressBack(tester);
      expect(find.text('JUST START'), findsOneWidget);
    });

    testWidgets('never throws away a timer, even a paused one', (tester) async {
      await launchApp(tester, saved: sessionsFor(['Gym']));
      await startTimer(tester);
      await tapWidget(tester, 'Gym');
      expect(find.text('TIME LEFT'), findsOneWidget);
      await tapText(tester, 'Pause');
      await tapWidget(tester, 'Gym');
      expect(find.text('PAUSED'), findsOneWidget);
    });
  });

  testWidgets('the iPhone app has the reminder too', (tester) async {
    await launchApp(tester);
    await openStats(tester);
    expect(find.text('Daily reminder'), findsOneWidget);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  test('the Android parts are registered', () {
    final manifest = File('android/app/src/main/AndroidManifest.xml').readAsStringSync();
    for (final part in ['.DailyReminderReceiver', '.RecentTasksWidget', 'RECEIVE_BOOT_COMPLETED', 'BOOT_COMPLETED"/>']) {
      expect(manifest, contains(part));
    }
  });
}
