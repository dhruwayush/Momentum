import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/core/providers/app_providers.dart';
import 'package:momentum/core/storage/local_storage_service.dart';
import 'package:momentum/features/stats/presentation/providers/stats_provider.dart';
import 'package:momentum/types/index.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers.dart';

Future<MomentumStats> statsFor(List<(int daysAgo, int seconds)> sessions) async {
  SharedPreferences.setMockInitialValues({});
  final storage = await LocalStorageService.create();
  final now = DateTime.now();
  for (final (index, (daysAgo, seconds)) in sessions.indexed) {
    await storage.saveSession(SessionRecord(
      id: '$index',
      taskId: '$index',
      taskName: 'Task',
      starterAction: 'Start.',
      startedAt: DateTime(now.year, now.month, now.day - daysAgo),
      durationSeconds: seconds,
      continued: false,
      completed: true,
    ));
  }
  final container = ProviderContainer(
    overrides: [localStorageServiceProvider.overrideWithValue(storage)],
  );
  addTearDown(container.dispose);
  return container.read(statsProvider);
}

void main() {
  test('a new user has no activity', () async {
    final stats = await statsFor([]);
    expect(stats.lastSevenDays.map((d) => d.count), everyElement(0));
    expect(stats.lastSevenDays, hasLength(7));
    expect(stats.totalSeconds, 0);
    expect(stats.startsToday, 0);
  });

  test('starts are counted on the day they happened', () async {
    final stats = await statsFor([(0, 60), (0, 120), (2, 30), (6, 10), (7, 5)]);
    expect(stats.lastSevenDays.map((d) => d.count), [1, 0, 0, 0, 1, 0, 2]);
    expect(stats.startsToday, 2);
    expect(stats.totalStarts, 5);
    expect(stats.totalSeconds, 225);
  });

  testWidgets('the stats screen shows no invented numbers', (tester) async {
    await launchApp(tester);
    await tester.tap(find.byIcon(Icons.bar_chart_rounded));
    await settle(tester);

    expect(find.text('0 sec'), findsOneWidget);
    expect(find.text('11s'), findsNothing);
    expect(find.text('ACTIVATION SPEED'), findsNothing);
  });
}
