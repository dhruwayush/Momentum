import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:momentum/app.dart';
import 'package:momentum/core/providers/app_providers.dart';
import 'package:momentum/core/services/browser.dart';
import 'package:momentum/core/storage/local_storage_service.dart';
import 'package:momentum/features/home/presentation/widgets/install_hint.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Starts the app with [saved] in storage, for someone who has already seen the
/// onboarding unless [newUser] is set.
Future<LocalStorageService> launchApp(
  WidgetTester tester, {
  MockClient? client,
  bool newUser = false,
  Map<String, Object> saved = const {},
  // Tall enough that every control is on screen.
  Size size = const Size(800, 1600),
  double textScale = 1,
  InstallPlace? installPlace,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

  SharedPreferences.setMockInitialValues({
    if (!newUser) 'momentum_onboarding_v2_done': true,
    ...saved,
  });
  final storage = await LocalStorageService.create();

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        localStorageServiceProvider.overrideWithValue(storage),
        installPlaceProvider.overrideWithValue(installPlace),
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
  await tester.ensureVisible(find.text(text));
  await settle(tester);
  await tester.tap(find.text(text));
  await settle(tester);
}

/// Pumps through a page transition in under a second of fake time.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 9; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// Sends the system back button.
Future<void> pressBack(WidgetTester tester) async {
  await tester.binding.handlePopRoute();
  await settle(tester);
}

/// Opens the stats screen from home.
Future<void> openStats(WidgetTester tester) async {
  await tester.tap(find.byIcon(Icons.bar_chart_rounded));
  await settle(tester);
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
