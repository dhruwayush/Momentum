import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';
import 'restart_test.dart' show sessionsFor;

void main() {
  testWidgets('opens on home with the app name', (tester) async {
    await launchApp(tester);
    expect(find.text('Momentum'), findsOneWidget);
    expect(find.text('JUST START'), findsOneWidget);
  });

  group('onboarding', () {
    const pages = ['Say what you\'re avoiding', 'Get one tiny first step', 'Start for two minutes'];

    testWidgets('comes first, with a way forward and back', (tester) async {
      final storage = await launchApp(tester, newUser: true);
      expect(find.text(pages[0]), findsOneWidget);
      await tapText(tester, 'Next');
      expect(find.text(pages[1]), findsOneWidget);
      await tapText(tester, 'Next');
      expect(find.text(pages[2]), findsOneWidget);
      await pressBack(tester);
      expect(find.text(pages[1]), findsOneWidget);
      expect(storage.isOnboardingDone(), isFalse);

      await tapText(tester, 'Next');
      await tapText(tester, 'I\'m ready to start');
      expect(find.text('JUST START'), findsOneWidget);
      expect(storage.isOnboardingDone(), isTrue);
    });

    testWidgets('can be swiped and skipped', (tester) async {
      final storage = await launchApp(tester, newUser: true);
      await tester.fling(find.byType(PageView), const Offset(-400, 0), 1000);
      await settle(tester);
      expect(find.text(pages[1]), findsOneWidget);
      await tapText(tester, 'Skip');
      expect(find.text('JUST START'), findsOneWidget);
      expect(storage.isOnboardingDone(), isTrue);
    });

    testWidgets('is shown once to people who update', (tester) async {
      await launchApp(tester, newUser: true, saved: {
        'momentum_onboarding_done': true,
        ...sessionsFor(['Gym']),
      });
      expect(find.text(pages[0]), findsOneWidget);
    });

    testWidgets('can be opened again from stats', (tester) async {
      await launchApp(tester);
      expect(find.text(pages[0]), findsNothing);
      await openStats(tester);
      await tapText(tester, 'How Momentum works');
      expect(find.text(pages[0]), findsOneWidget);
      await tapText(tester, 'Skip');
      expect(find.text('Your stats'), findsOneWidget);
    });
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
