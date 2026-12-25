import 'dart:async';
import 'dart:convert';
import 'package:clock/clock.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/core/services/timer_alerts.dart';
import 'package:momentum/types/index.dart';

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
List<MethodCall> recordAlerts(WidgetTester tester) {
  final calls = <MethodCall>[];
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(TimerAlerts.channel, (call) async {
    calls.add(call);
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

    expect(find.text('You started.'), findsOneWidget);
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

  testWidgets('an alarm is set while the timer runs, and the end is announced once', (tester) async {
    final calls = recordAlerts(tester);
    await launchApp(tester);
    await startTimer(tester);
    expect(calls.map((c) => c.method), ['askToNotify', 'started']);
    expect(calls.last.arguments['taskName'], 'Study math');
    final timeLeft = DateTime.fromMillisecondsSinceEpoch(calls.last.arguments['endsAt'] as int)
        .difference(clock.now());
    expect(timeLeft.inSeconds, inInclusiveRange(117, 120));

    await tapText(tester, 'Pause');
    expect(calls.last.method, 'stopped');
    final firstEnd = calls[1].arguments['endsAt'] as int;
    await runTimer(tester, 30);
    await tapText(tester, 'Resume');
    expect(calls.last.method, 'started');
    expect(calls.last.arguments['endsAt'] as int, greaterThan(firstEnd + 29000));

    await runTimer(tester, 120);
    await settle(tester);
    expect(calls.where((c) => c.method == 'finished'), hasLength(1));
    expect(calls.last.method, 'stopped');
  });

  testWidgets('ending early cancels the alarm silently', (tester) async {
    final calls = recordAlerts(tester);
    await launchApp(tester);
    await startTimer(tester);
    await runTimer(tester, 5);
    await tapText(tester, 'Done! I Started');
    expect(calls.map((c) => c.method), isNot(contains('finished')));
    expect(calls.last.method, 'stopped');
  });

  testWidgets('the timer waits for the answer about notifications', (tester) async {
    final answer = Completer<void>();
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(TimerAlerts.channel, (call) async {
      if (call.method == 'askToNotify') await answer.future;
      return null;
    });
    addTearDown(() => tester.binding.defaultBinaryMessenger
        .setMockMethodCallHandler(TimerAlerts.channel, null));

    await launchApp(tester);
    await startTimer(tester);
    await tapText(tester, 'START 2 MIN');
    expect(find.text('TIME LEFT'), findsNothing);
    answer.complete();
    await settle(tester);
    expect(find.text('TIME LEFT'), findsOneWidget);
  });

  group('when Android closes the app during a timer', () {
    /// What the app leaves in storage, [ago] after starting a 2 minute timer.
    Map<String, Object> savedTimer(Duration ago, {String? sessionId}) {
      final startedAt = clock.now().subtract(ago);
      return {
        'momentum_active_timer_v1': jsonEncode(ActiveTimer(
          taskName: 'Study math',
          starterAction: 'Open your notes.',
          startedAt: startedAt,
          endsAt: startedAt.add(const Duration(minutes: 2)),
          durationSeconds: 120,
          sessionId: sessionId,
        )),
      };
    }

    testWidgets('a running timer is saved, and removed when it stops', (tester) async {
      final storage = await launchApp(tester);
      await startTimer(tester);
      final saved = storage.getActiveTimer()!;
      expect(saved.taskName, 'Study math');
      expect(saved.endsAt.difference(saved.startedAt).inSeconds, 120);

      await tapText(tester, 'Pause');
      expect(storage.getActiveTimer(), isNull);
      await tapText(tester, 'Resume');
      expect(storage.getActiveTimer(), isNotNull);
      await tapText(tester, 'Done! I Started');
      expect(storage.getActiveTimer(), isNull);
    });

    testWidgets('it opens on the timer with the right time left', (tester) async {
      final calls = recordAlerts(tester);
      final storage = await launchApp(tester, saved: savedTimer(const Duration(seconds: 50)));
      expect(find.text('Open your notes.'), findsOneWidget);
      expect(find.textContaining(RegExp(r'^01:(0\d|10)$')), findsOneWidget);
      expect(calls.single.method, 'started');

      await runTimer(tester, 72);
      await settle(tester);
      expect(find.text('You started.'), findsOneWidget);
      expect(storage.getSessions().single.durationSeconds, 120);
    });

    testWidgets('it opens on the finished session, without a second alert', (tester) async {
      final calls = recordAlerts(tester);
      final storage = await launchApp(tester, saved: savedTimer(const Duration(minutes: 20)));
      await settle(tester);
      expect(find.text('You started.'), findsOneWidget);
      expect(storage.getSessions().single.taskName, 'Study math');
      expect(storage.getSessions().single.durationSeconds, 120);
      expect(storage.getActiveTimer(), isNull);
      expect(calls.map((c) => c.method), isNot(contains('finished')));

      await tapText(tester, 'I\'M DONE FOR NOW');
      await openStats(tester);
      expect(find.text('start'), findsOneWidget);
    });

    testWidgets('extra time goes to the session it belongs to', (tester) async {
      final storage = await launchApp(tester, saved: {
        ...savedTimer(const Duration(minutes: 20), sessionId: 'first'),
        'momentum_sessions_v1': [
          jsonEncode(SessionRecord(
            id: 'first',
            taskId: 'first',
            taskName: 'Study math',
            starterAction: 'Open your notes.',
            startedAt: DateTime.now(),
            durationSeconds: 60,
            continued: true,
            completed: true,
          )),
        ],
      });
      await settle(tester);
      expect(storage.getSessions().single.durationSeconds, 180);
    });

    testWidgets('a damaged saved timer is ignored', (tester) async {
      await launchApp(tester, saved: {'momentum_active_timer_v1': '{"taskName":1}'});
      expect(find.text('JUST START'), findsOneWidget);
    });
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
          await tapText(tester, 'I\'m too tired right now');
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
        await openStats(tester);
        expect(find.text('start'), findsOneWidget);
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
      expect(find.text('TIME LEFT'), findsOneWidget);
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
