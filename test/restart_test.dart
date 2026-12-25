import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/types/index.dart';

import 'helpers.dart';

Map<String, Object> sessionsFor(List<String> tasks) => {
      'momentum_sessions_v1': [
        for (final (index, task) in tasks.indexed)
          jsonEncode(SessionRecord(
            id: '$index',
            taskId: '$index',
            taskName: task,
            starterAction: 'Start.',
            startedAt: DateTime.now().subtract(Duration(hours: index)),
            durationSeconds: 120,
            continued: false,
            completed: true,
          )),
      ],
    };

void main() {
  Iterable<String> chips(WidgetTester tester) => tester
      .widgetList<Text>(find.descendant(of: find.byType(ActionChip), matching: find.byType(Text)))
      .map((text) => text.data!);

  testWidgets('new users see examples', (tester) async {
    await launchApp(tester);
    expect(find.text('Try:'), findsOneWidget);
    expect(chips(tester), ['Study', 'Write', 'Clean', 'Go out']);
  });

  testWidgets('recent tasks are listed once each, newest first, five at most', (tester) async {
    await launchApp(
      tester,
      saved: sessionsFor(['Gym', 'Call mom', 'gym ', 'Taxes', 'Essay', 'Dishes', 'Laundry']),
    );
    expect(find.text('Recent:'), findsOneWidget);
    expect(chips(tester), ['Gym', 'Call mom', 'Taxes', 'Essay', 'Dishes']);
  });

  testWidgets('a finished task becomes a recent task', (tester) async {
    await launchApp(tester);
    await startTimer(tester);
    await runTimer(tester, 3);
    await tapText(tester, 'Done! I Started');
    await tapText(tester, 'I\'M DONE FOR NOW');
    expect(chips(tester), ['Study math']);
  });

  testWidgets('a recent task without a known step shows one first', (tester) async {
    final storage = await launchApp(tester, saved: sessionsFor(['Gym', 'Call mom']));
    await tapText(tester, '5 min');
    await tapText(tester, 'Call mom');
    await tapText(tester, 'START 5 MIN');
    await runTimer(tester, 3);
    await tapText(tester, 'Done! I Started');
    expect(storage.getSessions(), hasLength(3));
    expect(storage.getSessions().first.taskName, 'Call mom');
  });

  testWidgets('a recent task with a known step starts in one tap', (tester) async {
    await launchApp(tester, saved: {
      ...sessionsFor(['Gym', 'Call mom']),
      'momentum_steps_v1': '{"call mom":"Find her number."}',
    });
    await tapText(tester, '5 min');
    await tapText(tester, 'Call mom');
    expect(find.text('TIME LEFT'), findsOneWidget);
    expect(find.text('Find her number.'), findsOneWidget);
    expect(find.textContaining(RegExp(r'^(05:00|04:59)$')), findsOneWidget);
  });

  testWidgets('a past session starts again as a new start', (tester) async {
    final storage = await launchApp(tester, saved: sessionsFor(['Gym', 'Call mom']));
    await openStats(tester);
    await tapText(tester, 'Call mom');
    await tapText(tester, 'START 2 MIN');
    await runTimer(tester, 3);
    await tapText(tester, 'Done! I Started');

    expect(storage.getSessions(), hasLength(3));
    expect(storage.getSessions().first.taskName, 'Call mom');
    await tapText(tester, 'I\'M DONE FOR NOW');
    await openStats(tester);
    expect(find.text('3'), findsOneWidget);
  });
}
