import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/router/app_router.dart';
import 'core/services/browser.dart';
import 'core/services/home_widget.dart';
import 'core/theme/app_theme.dart';
import 'features/history/presentation/providers/history_provider.dart';

class MomentumApp extends ConsumerStatefulWidget {
  const MomentumApp({super.key});

  @override
  ConsumerState<MomentumApp> createState() => _MomentumAppState();
}

class _MomentumAppState extends ConsumerState<MomentumApp> {
  late final HomeWidget _homeWidget;

  @override
  void initState() {
    super.initState();
    _homeWidget = ref.read(homeWidgetProvider);
    ref.listenManual(
      recentTasksProvider,
      (_, tasks) => _homeWidget.show(tasks),
      fireImmediately: true,
    );
    _homeWidget.listen(_openTask);
    onBrowserBack(() => ref.read(appRouterProvider).routerDelegate.popRoute());
  }

  @override
  void dispose() {
    _homeWidget.stopListening();
    super.dispose();
  }

  void _openTask(String task) {
    if (!mounted) return;
    final router = ref.read(appRouterProvider);
    final matches = router.routerDelegate.currentConfiguration.matches;
    // Never throw away a timer that is running or paused.
    if (matches.isNotEmpty && matches.last.matchedLocation == AppRoutes.timer) return;
    router.go(AppRoutes.home);
    router.push(AppRoutes.starter, extra: {'task': task});
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Momentum',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      routerConfig: ref.watch(appRouterProvider),
    );
  }
}
