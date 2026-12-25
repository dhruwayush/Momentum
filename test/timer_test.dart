import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/core/services/timer_alerts.dart';

import 'helpers.dart';

/// Lets time pass without running any timers, like a locked phone.
void lockPhoneFor(Duration duration) {
  (TestWidgetsFlutterBinding.instance as AutomatedTestWidgetsFlutterBinding)
      .elapseBlocking(duration);
}

Future<void> returnToApp(WidgetTester tester) async {
  for (final state in [
    AppLifecycleState.inactive,
    AppLifecycleState.hidden,
    AppLifecycleState.paused,
    AppLifecycleState.hidden,
    AppLifecycleState.inactive,
    AppLifecycleState.resumed,
  ]) {
    tester.binding.handleAppLifecycleStateChanged(state);
  }
  await tester.pump();
}

/// Records what the app asks Android to do.
List<String> recordAlerts(WidgetTester tester) {
  final calls = <String>[];
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(TimerAlerts.channel, (call) async {
    calls.add(call.arguments == null ? call.method : '${call.method} ${call.arguments}');
    return null;
  });
  addTearDown(() => tester.binding.defaultBinaryMessenger
      .setMockMethodCallHandler(TimerAlerts.channel, null));
  return calls;
}

void main() {
  testWidgets('the timer keeps the right time while the phone is locked', (tester) async {
    await launchApp(tester);
    await startTimer(tester);
    lockPhoneFor(const Duration(seconds: 65));
    await returnToApp(tester);

    final clock = find.textContaining(RegExp(r'^00:5\d$'));
    expect(clock, findsOneWidget);
  });

  testWidgets('a timer that ran out while locked finishes on return', (tester) async {
    final storage = await launchApp(tester);
    await startTimer(tester);
    lockPhoneFor(const Duration(hours: 1));
    await returnToApp(tester);
    await settle(tester);

    expect(find.text('You started. 🔥'), findsOneWidget);
    expect(storage.getSessions().single.durationSeconds, 120);
  });

  testWidgets('time does not pass while paused and locked', (tester) async {
    await launchApp(tester);
    await startTimer(tester);
    await tapText(tester, 'Pause');
    lockPhoneFor(const Duration(hours: 1));
    await returnToApp(tester);
    await tapText(tester, 'Resume');
    expect(find.textContaining(RegExp(r'^01:5\d$')), findsOneWidget);
  });

  testWidgets('the screen stays on only while the timer runs, then it alerts', (tester) async {
    final calls = recordAlerts(tester);
    await launchApp(tester);
    await startTimer(tester);
    expect(calls, ['keepScreenOn true']);

    await tapText(tester, 'Pause');
    expect(calls.last, 'keepScreenOn false');
    await tapText(tester, 'Resume');
    expect(calls.last, 'keepScreenOn true');
    expect(calls, isNot(contains('finished')));

    await runTimer(tester, 120);
    await settle(tester);
    expect(calls.where((c) => c == 'finished'), hasLength(1));
    expect(calls.last, 'keepScreenOn false');
  });

  testWidgets('ending early does not play the alert', (tester) async {
    final calls = recordAlerts(tester);
    await launchApp(tester);
    await startTimer(tester);
    await runTimer(tester, 5);
    await tapText(tester, 'Done! I Started');
    expect(calls, isNot(contains('finished')));
    expect(calls.last, 'keepScreenOn false');
  });

  group('leaving early', () {
    final ways = <String, (String, Future<void> Function(WidgetTester))>{
      'the close button': (
        'left_early',
        (tester) async {
          await tester.tap(find.byIcon(Icons.close_rounded));
          await settle(tester);
          await tapText(tester, 'Leave');
        },
      ),
      'the system back button': (
        'left_early',
        (tester) async {
          await pressBack(tester);
          await tapText(tester, 'Leave');
        },
      ),
      'low energy': (
        'low_energy',
        (tester) async {
          await tapText(tester, 'I\'m stuck');
          await tapText(tester, 'Just low energy right now');
        },
      ),
    };

    ways.forEach((name, way) {
      final (reason, leave) = way;
      testWidgets('with $name still counts as a start', (tester) async {
        final storage = await launchApp(tester);
        await startTimer(tester);
        await runTimer(tester, 20);
        await leave(tester);

        expect(find.text('That\'s okay. You started.'), findsOneWidget);
        expect(find.text('1 start recorded'), findsOneWidget);
        final session = storage.getSessions().single;
        expect(session.durationSeconds, inInclusiveRange(20, 24));
        expect(session.completed, isFalse);
        expect(session.exitReason, reason);
      });
    });

    testWidgets('back can be cancelled', (tester) async {
      final storage = await launchApp(tester);
      await startTimer(tester);
      await pressBack(tester);
      await tapText(tester, 'Keep Going');
      expect(find.text('SPARK PHASE'), findsOneWidget);
      expect(storage.getSessions(), isEmpty);
    });
  });

  testWidgets('back from the completion screen goes home', (tester) async {
    await launchApp(tester);
    await startTimer(tester);
    await runTimer(tester, 120);
    await settle(tester);
    await pressBack(tester);
    expect(find.text('JUST START'), findsOneWidget);
  });
}
