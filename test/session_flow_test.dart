import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

const _keepGoing = 'KEEP GOING (+10:00)';

void main() {
  testWidgets('a full session is saved with its real duration', (tester) async {
    final storage = await launchApp(tester);
    await startTimer(tester);
    expect(storage.getSessions(), isEmpty);

    await runTimer(tester, 120);
    await settle(tester);

    expect(find.text('Study math • 02:00 completed'), findsOneWidget);
    expect(find.text('2 min Micro-Commitment Met'), findsOneWidget);
    expect(find.text('1 Start'), findsOneWidget);
    expect(find.text('1 registered'), findsOneWidget);

    final session = storage.getSessions().single;
    expect(session.durationSeconds, 120);
    expect(session.continued, isFalse);
  });

  testWidgets('home and history update without a restart', (tester) async {
    await launchApp(tester);
    expect(find.text('0 starts recorded'), findsOneWidget);

    await startTimer(tester);
    await runTimer(tester, 120);
    await settle(tester);
    await tapText(tester, 'I\'M DONE FOR NOW');

    expect(find.text('1 starts recorded'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.history_rounded));
    await settle(tester);
    expect(find.text('Study math'), findsOneWidget);
  });

  testWidgets('finishing early reports the time actually spent', (tester) async {
    final storage = await launchApp(tester);
    await startTimer(tester);
    await runTimer(tester, 5);
    await tapText(tester, 'Done! I Started');

    final seconds = storage.getSessions().single.durationSeconds;
    expect(seconds, inInclusiveRange(5, 6));
    expect(find.text('Study math • 00:0$seconds completed'), findsOneWidget);
    expect(find.text('First Step Taken'), findsOneWidget);
    expect(find.textContaining('Micro-Commitment Met'), findsNothing);
  });

  testWidgets('paused time is not counted', (tester) async {
    final storage = await launchApp(tester);
    await startTimer(tester);
    await runTimer(tester, 5);
    await tapText(tester, 'Pause');
    await runTimer(tester, 60);
    await tapText(tester, 'Done! I Started');

    expect(storage.getSessions().single.durationSeconds, inInclusiveRange(5, 6));
  });

  for (final (label, start, seconds) in [
    (_keepGoing, '10:00', 600),
    ('GO DEEPER (+25:00)', '25:00', 1500),
  ]) {
    testWidgets('"$label" runs a second timer in the same session', (tester) async {
      final storage = await launchApp(tester);
      await startTimer(tester);
      await runTimer(tester, 120);
      await settle(tester);

      await tapText(tester, label);
      expect(find.text(start), findsOneWidget);
      expect(storage.getSessions().single.continued, isTrue);

      await runTimer(tester, seconds);
      await settle(tester);

      final session = storage.getSessions().single;
      expect(session.durationSeconds, 120 + seconds);
      expect(session.continued, isTrue);
      expect(find.text('1 Start'), findsOneWidget);
    });
  }

  testWidgets('keep going works several times in a row', (tester) async {
    final storage = await launchApp(tester);
    await startTimer(tester);
    await runTimer(tester, 120);
    await settle(tester);

    for (var i = 0; i < 2; i++) {
      await tapText(tester, _keepGoing);
      await runTimer(tester, 600);
      await settle(tester);
    }

    expect(storage.getSessions().single.durationSeconds, 120 + 2 * 600);
  });

  testWidgets('leaving a continued session keeps the extra time', (tester) async {
    final storage = await launchApp(tester);
    await startTimer(tester);
    await runTimer(tester, 120);
    await settle(tester);
    await tapText(tester, _keepGoing);
    await runTimer(tester, 30);

    await tester.tap(find.byIcon(Icons.close_rounded));
    await settle(tester);
    await tapText(tester, 'Leave');

    expect(find.text('JUST START'), findsOneWidget);
    expect(storage.getSessions().single.durationSeconds, inInclusiveRange(150, 152));
  });

  for (final (minutes, clock) in [(2, '02:00'), (5, '05:00'), (10, '10:00')]) {
    testWidgets('choosing $minutes min on home carries through', (tester) async {
      await launchApp(tester);
      await tapText(tester, '$minutes min');
      await tester.enterText(find.byType(TextField), 'Study math');
      await tapText(tester, 'JUST START');

      expect(find.text(clock), findsOneWidget);
      expect(find.text('Just $minutes min. You can stop anytime.'), findsOneWidget);
      await tapText(tester, 'START $minutes MIN');
      expect(find.text(clock), findsOneWidget);
    });
  }
}
