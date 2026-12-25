import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:momentum/app.dart';
import 'package:momentum/core/providers/app_providers.dart';
import 'package:momentum/core/router/app_router.dart';
import 'package:momentum/core/storage/local_storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Starts the app on the home screen with empty storage.
Future<LocalStorageService> launchApp(WidgetTester tester, {MockClient? client}) async {
  // Tall enough that every control is on screen.
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  // Flutter's test font draws every letter as a full square, about twice as wide
  // as a real font, which overflows layouts that are fine on a device. These
  // tests cover behaviour; check layout in a real build.
  tester.platformDispatcher.textScaleFactorTestValue = 0.5;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

  SharedPreferences.setMockInitialValues({});
  final storage = await LocalStorageService.create();
  appRouter.go(AppRoutes.home);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        localStorageServiceProvider.overrideWithValue(storage),
        httpClientProvider.overrideWithValue(
          client ?? MockClient((_) async => http.Response('', 500)),
        ),
      ],
      child: const MomentumApp(),
    ),
  );
  await tester.pumpAndSettle();
  return storage;
}

/// Taps [text] and waits for navigation, without letting a timer run out.
Future<void> tapText(WidgetTester tester, String text) async {
  await tester.tap(find.text(text));
  await settle(tester);
}

/// Pumps through a page transition in under a second of fake time.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 9; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// Lets [seconds] of timer time pass.
Future<void> runTimer(WidgetTester tester, int seconds) async {
  for (var i = 0; i < seconds; i++) {
    await tester.pump(const Duration(seconds: 1));
  }
}

/// Goes from home to a running timer for [task].
Future<void> startTimer(WidgetTester tester, {String task = 'Study math'}) async {
  await tester.enterText(find.byType(TextField), task);
  await tapText(tester, 'JUST START');
  await tapText(tester, 'START 2 MIN');
}
