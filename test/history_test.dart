import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';
import 'restart_test.dart' show sessionsFor;

void main() {
  const steps = {'momentum_steps_v1': '{"gym":"Pack your gym bag.","taxes":"Find one receipt."}'};
  Finder deleteButton(String task) => find.byTooltip('Delete $task');

  testWidgets('a session can be deleted and brought back', (tester) async {
    final storage = await launchApp(tester, saved: {...sessionsFor(['Gym', 'Taxes']), ...steps});
    await openStats(tester);
    await tester.tap(deleteButton('Gym'));
    await settle(tester);
    expect(find.text('Gym'), findsNothing);
    expect(storage.getSessions().map((s) => s.taskName), ['Taxes']);
    expect(storage.getStep('gym'), isNull);

    await tapText(tester, 'Undo');
    expect(find.text('Gym'), findsOneWidget);
    expect(storage.getSessions().map((s) => s.taskName), ['Gym', 'Taxes']);
    expect(storage.getStep('gym'), 'Pack your gym bag.');
  });

  testWidgets('deleting one of two keeps the remembered step', (tester) async {
    final storage = await launchApp(tester, saved: {...sessionsFor(['Gym', 'gym']), ...steps});
    await openStats(tester);
    await tester.tap(deleteButton('Gym'));
    await settle(tester);
    expect(storage.getStep('gym'), 'Pack your gym bag.');
  });

  testWidgets('deleting everything empties home too', (tester) async {
    final storage = await launchApp(tester, saved: {...sessionsFor(['Gym', 'Taxes']), ...steps});
    await openStats(tester);
    await tapText(tester, 'Delete all');
    await tapText(tester, 'Cancel');
    expect(storage.getSessions(), hasLength(2));

    await tapText(tester, 'Delete all');
    await tester.tap(find.text('Delete all').last);
    await settle(tester);
    expect(storage.getSessions(), isEmpty);
    expect(storage.getStep('taxes'), isNull);
    expect(find.text('Everything you start shows up here.'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded));
    await settle(tester);
    expect(find.text('Try:'), findsOneWidget);
  });

  testWidgets('long history is shown bit by bit', (tester) async {
    await launchApp(tester, saved: sessionsFor([for (var i = 0; i < 30; i++) 'Task $i']));
    await openStats(tester);
    expect(find.text('Task 4'), findsOneWidget);
    expect(find.text('Task 5'), findsNothing);
    await tapText(tester, 'Show more');
    await tapText(tester, 'Show more');
    expect(find.text('Task 29'), findsOneWidget);
    expect(find.text('Show more'), findsNothing);
  });
}
