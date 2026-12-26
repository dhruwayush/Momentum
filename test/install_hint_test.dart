import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/core/services/browser.dart';
import 'helpers.dart';

void main() {
  const title = 'Keep Momentum on your phone';

  testWidgets('is not shown in the Android app', (tester) async {
    await launchApp(tester);
    expect(find.text(title), findsNothing);
  });

  testWidgets('says how to add the app in a browser, until closed', (tester) async {
    await launchApp(tester, installPlace: InstallPlace.browser);
    expect(find.text(title), findsOneWidget);
    expect(find.textContaining('Tap Share'), findsOneWidget);

    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(find.text(title), findsNothing);
  });

  testWidgets('stays closed the next time', (tester) async {
    final storage = await launchApp(tester, installPlace: InstallPlace.browser);
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(storage.isInstallHintClosed(), isTrue);

    await tester.pumpWidget(const SizedBox());
    await launchApp(
      tester,
      installPlace: InstallPlace.browser,
      saved: {'momentum_install_hint_closed': true},
    );
    expect(find.text(title), findsNothing);
  });

  testWidgets('sends people inside another app to Safari first', (tester) async {
    await launchApp(tester, installPlace: InstallPlace.insideAnotherApp);
    expect(find.textContaining('in Safari first'), findsOneWidget);
  });

  testWidgets('fits a small phone with large text', (tester) async {
    await launchApp(
      tester,
      installPlace: InstallPlace.insideAnotherApp,
      size: const Size(320, 568),
      textScale: 2,
    );
    expect(tester.takeException(), isNull);
    expect(find.text(title), findsOneWidget);
  });
}
