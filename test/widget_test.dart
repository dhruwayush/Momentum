import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:momentum/app.dart';
import 'package:momentum/core/providers/app_providers.dart';
import 'package:momentum/core/storage/local_storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('MomentumApp smoke test', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final storage = await LocalStorageService.create();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          localStorageServiceProvider.overrideWithValue(storage),
        ],
        child: const MomentumApp(),
      ),
    );

    await tester.pumpAndSettle();
    expect(find.text('StartNow'), findsOneWidget);
  });
}
