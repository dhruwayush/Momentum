import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:momentum/engine/ai/gemini_service.dart';

import 'helpers.dart';

http.Response reply(List<Map<String, dynamic>> parts) => http.Response.bytes(
      utf8.encode(jsonEncode({
        'candidates': [
          {
            'content': {'parts': parts},
          },
        ],
      })),
      200,
    );

http.Response actionReply(String action) => reply([
      {'text': jsonEncode({'action': action, 'estimatedSeconds': 12})},
    ]);

/// The body the live API returns for an invalid key, which is a 400.
final badKey = http.Response(
  '{"error":{"code":400,"status":"INVALID_ARGUMENT",'
  '"details":[{"reason":"API_KEY_INVALID"}]}}',
  400,
);

Matcher failsWith(String text) => throwsA(
      isA<GeminiException>().having((e) => e.message, 'message', contains(text)),
    );

void main() {
  group('GeminiService', () {
    GeminiService service(MockClientHandler handler, {String? key = 'key'}) => GeminiService(
          apiKey: key,
          client: MockClient(handler),
          timeout: const Duration(milliseconds: 50),
        );

    test('sends the key as a header and reads the action', () async {
      late http.Request sent;
      final action = await service((request) async {
        sent = request;
        return actionReply('Pick up the café menu');
      }, key: ' key ').generateStarter('Plan lunch');

      expect(action!.action, 'Pick up the café menu');
      expect(action.estimatedSeconds, 12);
      expect(action.isFromAI, isTrue);
      expect(sent.url.path, endsWith('/${GeminiService.model}:generateContent'));
      expect(sent.headers['x-goog-api-key'], 'key');
      expect(sent.url.query, isEmpty);
      expect(sent.body, contains('Plan lunch'));
    });

    test('ignores thought parts', () async {
      final action = await service((_) async => reply([
            {'text': 'Hmm, let me think', 'thought': true},
            {'text': '{"action":"Sit down","estimatedSeconds":5}'},
          ])).generateStarter('x');
      expect(action!.action, 'Sit down');
    });

    test('makes no request without a key', () async {
      final gemini = service((_) async => fail('should not be called'), key: '  ');
      expect(await gemini.generateStarter('x'), isNull);
    });

    test('explains each kind of failure', () async {
      expect(service((_) async => badKey).verifyKey(), failsWith('rejected this API key'));
      expect(service((_) async => http.Response('', 404)).verifyKey(), failsWith('not available'));
      expect(service((_) async => http.Response('', 429)).verifyKey(), failsWith('limit'));
      expect(service((_) async => http.Response('', 503)).verifyKey(), failsWith('503'));
      expect(
        service((_) async => throw http.ClientException('offline')).verifyKey(),
        failsWith('Could not reach'),
      );
      expect(
        service((_) => Future.delayed(const Duration(seconds: 1), () => actionReply('Late')))
            .generateStarter('x'),
        failsWith('too long'),
      );
      expect(
        service((_) async => http.Response('{"candidates":[]}', 200)).generateStarter('x'),
        failsWith('could not read'),
      );
    });
  });

  // No local rule matches this task, so it is one Gemini would handle.
  const unusualTask = 'Sharpen the lawnmower';
  const offlineStarter = 'Open the material you need for this task.';

  Future<void> saveKey(WidgetTester tester) async {
    await tester.tap(find.byIcon(Icons.bar_chart_rounded));
    await settle(tester);
    await tester.enterText(find.byType(TextField), 'key');
    await tapText(tester, 'Save Key');
  }

  Future<void> backHomeAndAsk(WidgetTester tester) async {
    await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded));
    await settle(tester);
    await tester.enterText(find.byType(TextField), unusualTask);
    await tapText(tester, 'JUST START');
  }

  testWidgets('a new key is used without a restart', (tester) async {
    await launchApp(
      tester,
      client: MockClient((request) async => request.method == 'GET'
          ? http.Response('{}', 200)
          : actionReply('Touch the mower handle')),
    );
    await saveKey(tester);
    expect(find.text('Key saved. Gemini is connected.'), findsOneWidget);

    await backHomeAndAsk(tester);
    expect(find.text('Touch the mower handle.'), findsOneWidget);
  });

  testWidgets('a rejected key is reported and offline starters still work', (tester) async {
    await launchApp(tester, client: MockClient((_) async => badKey));
    await saveKey(tester);
    expect(find.textContaining('Gemini rejected this API key.'), findsOneWidget);

    await backHomeAndAsk(tester);
    expect(find.text(offlineStarter), findsOneWidget);
  });

  test('release builds are allowed to use the network', () {
    final manifest = File('android/app/src/main/AndroidManifest.xml').readAsStringSync();
    expect(manifest, contains('android.permission.INTERNET'));
  });
}
