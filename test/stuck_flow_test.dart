import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:momentum/core/providers/app_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:momentum/app.dart';

import 'helpers.dart';

const _stuck = 'I\'m stuck';
const _tooBig = 'It\'s too difficult / too big';
final _running = find.text('SPARK PHASE');
final _paused = find.text('PAUSED');

/// Taps the dimmed area above a sheet or dialog.
Future<void> tapOutside(WidgetTester tester) async {
  await tester.tapAt(const Offset(400, 20));
  await settle(tester);
}

Future<void> tapClose(WidgetTester tester) async {
  await tester.tap(find.byIcon(Icons.close_rounded).last);
  await settle(tester);
}

void main() {
  final waysToClose = <String, Future<void> Function(WidgetTester)>{
    'tapping outside': tapOutside,
    'the close button': tapClose,
    'picking a reason': (tester) => tapText(tester, 'I\'m feeling overwhelmed'),
  };

  waysToClose.forEach((name, close) {
    testWidgets('stuck: $name resumes a running timer', (tester) async {
      await launchApp(tester);
      await startTimer(tester);
      await tapText(tester, _stuck);
      expect(_paused, findsOneWidget);
      await close(tester);
      expect(_running, findsOneWidget);
    });

    testWidgets('stuck: $name leaves a paused timer paused', (tester) async {
      await launchApp(tester);
      await startTimer(tester);
      await tapText(tester, 'Pause');
      await tapText(tester, _stuck);
      expect(_paused, findsOneWidget);
      await close(tester);
      expect(_paused, findsOneWidget);
    });
  });

  testWidgets('the leave dialog also restores the timer', (tester) async {
    await launchApp(tester);
    await startTimer(tester);
    await tapClose(tester);
    expect(_paused, findsOneWidget);
    await tapOutside(tester);
    expect(_running, findsOneWidget);

    await tapText(tester, 'Pause');
    await tapClose(tester);
    expect(_paused, findsOneWidget);
    await tapText(tester, 'Keep Going');
    expect(_paused, findsOneWidget);
  });

  testWidgets('each "too big" gives a smaller step until none is left', (tester) async {
    await launchApp(tester);
    await startTimer(tester);
    expect(find.text('Open your mathematics notes.'), findsOneWidget);

    for (final step in [
      'Find your mathematics notes.',
      'Stand up from where you are.',
      'Put your phone down for a moment.',
      'Take one deep breath.',
      'Count slowly to three.',
    ]) {
      await tapText(tester, _stuck);
      await tapText(tester, _tooBig);
      expect(find.text(step), findsOneWidget);
    }
    await tapText(tester, _stuck);
    expect(find.text(_tooBig), findsNothing);
  });

  testWidgets('the timer carries on from a step already made smaller', (tester) async {
    await launchApp(tester);
    await tester.enterText(find.byType(TextField), 'Study math');
    await tapText(tester, 'JUST START');
    await tapText(tester, 'Make smaller');
    await tapText(tester, 'Even smaller micro-step');
    await tapText(tester, 'START 2 MIN');
    await tapText(tester, _stuck);
    await tapText(tester, _tooBig);
    expect(find.text('Put your phone down for a moment.'), findsOneWidget);
  });

  testWidgets('the starter screen stops at the smallest step', (tester) async {
    await launchApp(tester);
    await tester.enterText(find.byType(TextField), 'Study math');
    await tapText(tester, 'JUST START');
    await tapText(tester, 'Make smaller');
    for (var i = 0; i < 5; i++) {
      await tapText(tester, 'Even smaller micro-step');
    }
    expect(find.text('Count slowly to three.'), findsOneWidget);
    expect(find.textContaining('as small as it gets'), findsOneWidget);
  });

  group('while Gemini is thinking', () {
    late Completer<http.Response> reply;
    late http.Request request;

    Future<void> askForSmaller(WidgetTester tester) async {
      reply = Completer();
      final storage = await launchApp(tester);
      await storage.setApiKey('key');
      // Restart so the saved key is picked up.
      await tester.pumpWidget(const SizedBox());
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            localStorageServiceProvider.overrideWithValue(storage),
            httpClientProvider.overrideWithValue(MockClient((r) {
              request = r;
              return reply.future;
            })),
          ],
          child: const MomentumApp(),
        ),
      );
      await tester.pumpAndSettle();
      await startTimer(tester);
      await tapText(tester, _stuck);
      await tapText(tester, _tooBig);
      expect(find.text('Finding a smaller step...'), findsOneWidget);
      expect(_paused, findsOneWidget);
    }

    void answer() => reply.complete(http.Response(
          jsonEncode({
            'candidates': [
              {
                'content': {
                  'parts': [
                    {'text': '{"action":"Touch your notebook","estimatedSeconds":5}'},
                  ],
                },
              },
            ],
          }),
          200,
        ));

    testWidgets('the timer waits, then resumes with the new step', (tester) async {
      await askForSmaller(tester);
      answer();
      await settle(tester);
      expect(find.text('Touch your notebook.'), findsOneWidget);
      expect(_running, findsOneWidget);
      expect(request.body, contains('Open your mathematics notes.'));
      expect(request.body, contains('Study math'));
    });

    testWidgets('an open leave dialog keeps the timer paused', (tester) async {
      await askForSmaller(tester);
      await tapClose(tester);
      answer();
      await settle(tester);
      expect(_paused, findsOneWidget);
      await tapText(tester, 'Keep Going');
      expect(_running, findsOneWidget);
    });

    testWidgets('leaving before the reply is safe', (tester) async {
      await askForSmaller(tester);
      await tapClose(tester);
      await tapText(tester, 'Leave');
      answer();
      await settle(tester);
      expect(tester.takeException(), isNull);
      expect(find.text('JUST START'), findsOneWidget);
    });
  });
}
