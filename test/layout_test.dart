import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/types/index.dart';

import 'helpers.dart';

/// Opens every screen. Any overflow fails the test by itself.
void main() {
  final saved = {
    'momentum_reminder_minutes': 540,
    'momentum_sessions_v1': [
      for (var i = 0; i < 120; i++)
        jsonEncode(SessionRecord(
          id: '$i',
          taskId: '$i',
          taskName: 'Finish the quarterly report for the finance team',
          starterAction: 'Open the report document.',
          startedAt: DateTime.now().subtract(Duration(hours: i * 5)),
          durationSeconds: 1500,
          continued: true,
          completed: true,
        )),
    ],
  };

  for (final size in const [Size(320, 568), Size(360, 640), Size(412, 915), Size(740, 360)]) {
    for (final textScale in [1.0, 1.3, 2.0]) {
      final name = '${size.width.round()}x${size.height.round()} at ${textScale}x text';

      testWidgets('onboarding fits $name', (tester) async {
        await launchApp(tester, size: size, textScale: textScale, newUser: true);
        await tapText(tester, 'Next');
        await tapText(tester, 'Next');
        await tapText(tester, 'I\'m ready to start');
        expect(find.text('JUST START'), findsOneWidget);
      });

      testWidgets('every screen fits $name', (tester) async {
        await launchApp(tester, size: size, textScale: textScale, saved: saved);

        await openStats(tester);
        await tapText(tester, 'Show more');
        await tapText(tester, 'Delete all');
        await tapText(tester, 'Cancel');
        await tapText(tester, 'Every day at 9:00 AM');
        await tapText(tester, 'Cancel');
        await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded));
        await settle(tester);

        await tester.enterText(find.byType(TextField), 'Call the insurance company about the claim');
        await tapText(tester, 'JUST START');
        await tapText(tester, 'Not this');
        await tester.ensureVisible(find.byIcon(Icons.edit_rounded));
        await tester.pumpAndSettle();
        await tester.tap(find.byIcon(Icons.edit_rounded));
        await settle(tester);
        await tapText(tester, 'Cancel');
        await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded));
        await settle(tester);

        await startTimer(
          tester,
          task: 'Finish writing the very long quarterly report for the finance team before Friday',
        );
        await tapText(tester, 'I\'m stuck');
        await tapText(tester, 'Don\'t know where to start');
        await runTimer(tester, 120);
        await settle(tester);
        expect(find.text('You started.'), findsOneWidget);
        await tapText(tester, 'I\'M DONE FOR NOW');
        expect(find.text('JUST START'), findsOneWidget);
      });
    }
  }
}
