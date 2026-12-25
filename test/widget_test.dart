import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

void main() {
  testWidgets('opens on home with the app name', (tester) async {
    await launchApp(tester);
    expect(find.text('Momentum'), findsOneWidget);
    expect(find.text('JUST START'), findsOneWidget);
  });

  testWidgets('new users see the onboarding once', (tester) async {
    final storage = await launchApp(tester, newUser: true);
    expect(find.text('JUST START'), findsNothing);
    await tapText(tester, 'I’m Ready to Start');
    expect(find.text('JUST START'), findsOneWidget);
    expect(storage.isOnboardingDone(), isTrue);
  });

  testWidgets('the clear button appears with text and removes it', (tester) async {
    await launchApp(tester);
    final clear = find.byIcon(Icons.close_rounded);
    expect(clear, findsNothing);
    await tester.enterText(find.byType(TextField), 'Call mom');
    await tester.pump();
    await tester.tap(clear);
    await tester.pump();
    expect(find.text('Call mom'), findsNothing);
    expect(clear, findsNothing);
  });

  testWidgets('starting without a task focuses the field', (tester) async {
    await launchApp(tester);
    await tapText(tester, 'JUST START');
    expect(tester.widget<TextField>(find.byType(TextField)).focusNode!.hasFocus, isTrue);
  });
}
