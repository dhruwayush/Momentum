import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/core/storage/local_storage_service.dart';
import 'package:momentum/types/index.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers.dart';

SessionRecord sessionOn(DateTime day, {String? id}) => SessionRecord(
      id: id ?? '$day',
      taskId: 'task',
      taskName: 'Task',
      starterAction: 'Start.',
      startedAt: day,
      durationSeconds: 60,
      continued: false,
      completed: true,
    );

final damagedSessions = [
  jsonEncode(sessionOn(DateTime.now(), id: 'good')),
  '{"id":"no other fields"}',
  'not json',
  '[]',
];

void main() {
  test('damaged records are skipped and the rest are kept', () async {
    SharedPreferences.setMockInitialValues({'momentum_sessions_v1': damagedSessions});
    final storage = await LocalStorageService.create();
    expect(storage.getSessions().map((s) => s.id), ['good']);

    await storage.saveSession(sessionOn(DateTime.now(), id: 'new'));
    expect(storage.getSessions().map((s) => s.id), unorderedEquals(['good', 'new']));
  });

  testWidgets('the app opens with damaged records', (tester) async {
    await launchApp(tester, saved: {'momentum_sessions_v1': damagedSessions});
    await openStats(tester);
    expect(find.text('Task'), findsOneWidget);
  });

  group('streak', () {
    Future<int> streakFor(List<int> daysAgo) async {
      SharedPreferences.setMockInitialValues({});
      final storage = await LocalStorageService.create();
      final now = DateTime.now();
      for (final days in daysAgo) {
        await storage.saveSession(sessionOn(DateTime(now.year, now.month, now.day - days)));
      }
      return storage.getActiveStreakDays();
    }

    test('counts days in a row', () async {
      expect(await streakFor([]), 0);
      expect(await streakFor([0]), 1);
      expect(await streakFor([0, 1, 2, 4]), 3);
      expect(await streakFor([1, 2]), 2, reason: 'today is not over yet');
      expect(await streakFor([2, 3]), 0);
    });

    test('is not broken by clock changes', () async {
      expect(await streakFor(List.generate(400, (i) => i)), 400);
    });
  });
}
