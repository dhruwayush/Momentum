import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:momentum/engine/generator/starter_generator.dart';
import 'package:momentum/engine/rules/other_steps.dart';
import 'package:momentum/engine/validator/starter_validator.dart';
import 'package:momentum/types/index.dart';

import 'helpers.dart';

Future<void> openStep(WidgetTester tester, String task) async {
  await tester.enterText(find.byType(TextField), task);
  await tapText(tester, 'JUST START');
}

Future<void> writeOwnStep(WidgetTester tester, String step) async {
  await tester.tap(find.byIcon(Icons.edit_rounded));
  await settle(tester);
  await tester.enterText(
    find.descendant(of: find.byType(AlertDialog), matching: find.byType(TextField)),
    step,
  );
  await tapText(tester, 'Save');
}

Future<void> finishEarly(WidgetTester tester) async {
  await runTimer(tester, 2);
  await tapText(tester, 'Done! I Started');
  await tapText(tester, 'I\'M DONE FOR NOW');
}

void main() {
  group('"Not this"', () {
    test('offers every fitting step once before repeating', () async {
      final generator = StarterGenerator();
      final seen = [(await generator.generate('going out')).action];
      for (var i = 0; i < 7; i++) {
        seen.add((await generator.another('going out', seen: seen)).action);
      }
      expect(seen, [
        'Put on your shoes.',
        'Pick up your keys.',
        'Put on your jacket.',
        'Open the front door.',
        ...OtherSteps.forAnything,
      ]);
      expect((await generator.another('going out', seen: seen)).action, 'Put on your shoes.');
    });

    test('always gives something different', () async {
      final generator = StarterGenerator();
      for (final task in ['xyzzy', 'study math', 'call the gym', 'work', 'clean my room', 'buy milk', '跑步']) {
        final seen = [(await generator.generate(task)).action];
        for (var i = 0; i < 12; i++) {
          final next = (await generator.another(task, seen: seen)).action;
          expect(next, isNot(seen.last), reason: task);
          seen.add(next);
        }
      }
    });

    test('built-in steps follow the rules for a first step', () {
      for (final step in [...OtherSteps.similar.values.expand((s) => s), ...OtherSteps.forAnything]) {
        expect(StarterValidator.validate(StarterAction(action: step)).action, step);
      }
    });

    test('Gemini hears which steps were turned down', () async {
      List<String>? turnedDown;
      final generator = StarterGenerator(aiGenerator: (_, seen) async {
        turnedDown = seen;
        return const StarterAction(action: 'Text Sam');
      });
      expect((await generator.another('going out', seen: ['A.'])).action, 'Text Sam.');
      expect(turnedDown, ['A.']);
      // Repeating itself does not count as something different.
      expect((await generator.another('going out', seen: ['Text Sam.'])).action, 'Put on your shoes.');
    });

    testWidgets('changes the step, and the new one is remembered', (tester) async {
      final storage = await launchApp(tester);
      await openStep(tester, 'going out');
      await tapText(tester, 'Not this');
      expect(find.text('Pick up your keys.'), findsOneWidget);
      expect(storage.getStep('going out'), isNull, reason: 'not used yet');
      await tapText(tester, 'START 2 MIN');
      await finishEarly(tester);

      await openStep(tester, 'Going out!');
      expect(find.text('Pick up your keys.'), findsOneWidget);
    });

    testWidgets('also works during the timer', (tester) async {
      final storage = await launchApp(tester);
      await startTimer(tester, task: 'going out');
      await tapText(tester, 'I\'m stuck');
      await tapText(tester, 'Don\'t know where to start');
      expect(find.text('Pick up your keys.'), findsOneWidget);
      expect(find.text('TIME LEFT'), findsOneWidget);
      expect(storage.getStep('going out'), 'Pick up your keys.');
    });
  });

  group('your own step', () {
    testWidgets('is used, saved and offered next time', (tester) async {
      final storage = await launchApp(tester);
      await openStep(tester, 'going out');
      await writeOwnStep(tester, '  Text Sam that I am coming ');
      expect(find.text('Text Sam that I am coming'), findsOneWidget);
      await tapText(tester, 'START 2 MIN');
      await finishEarly(tester);
      expect(storage.getSessions().single.starterAction, 'Text Sam that I am coming');

      await tester.tap(find.byType(ActionChip));
      await settle(tester);
      expect(find.text('TIME LEFT'), findsOneWidget);
      expect(find.text('Text Sam that I am coming'), findsOneWidget);
    });

    testWidgets('an empty one changes nothing', (tester) async {
      await launchApp(tester);
      await openStep(tester, 'going out');
      await writeOwnStep(tester, '   ');
      expect(find.text('Put on your shoes.'), findsOneWidget);
    });

    testWidgets('making it smaller does not replace it', (tester) async {
      final storage = await launchApp(tester);
      await openStep(tester, 'going out');
      await tapText(tester, 'Smaller');
      await tapText(tester, 'START 2 MIN');
      expect(find.text('Find your shoes.'), findsOneWidget);
      expect(storage.getStep('going out'), 'Put on your shoes.');
    });
  });

  testWidgets('a remembered step needs no Gemini request', (tester) async {
    var requests = 0;
    await launchApp(
      tester,
      saved: {
        'momentum_gemini_api_key': 'key',
        'momentum_steps_v1': jsonEncode({'going out': 'Find my hat.'}),
      },
      client: MockClient((_) async {
        requests++;
        return http.Response('', 500);
      }),
    );
    await openStep(tester, 'going out');
    expect(find.text('Find my hat.'), findsOneWidget);
    expect(requests, 0);
  });

  testWidgets('damaged remembered steps are ignored', (tester) async {
    final storage = await launchApp(tester, saved: {'momentum_steps_v1': '["nonsense"]'});
    await openStep(tester, 'going out');
    expect(find.text('Put on your shoes.'), findsOneWidget);
    await storage.setStep('a', 'b');
    expect(storage.getStep('a'), 'b');
  });

  testWidgets('only the latest steps are kept', (tester) async {
    final storage = await launchApp(tester);
    for (var i = 0; i < 201; i++) {
      await storage.setStep('task $i', 'step $i');
    }
    expect(storage.getStep('task 0'), isNull);
    expect(storage.getStep('task 1'), 'step 1');
    expect(storage.getStep('task 200'), 'step 200');
  });
}
