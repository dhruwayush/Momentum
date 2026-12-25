import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../constants/app_constants.dart';
import '../providers/app_providers.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/starter/presentation/screens/starter_screen.dart';
import '../../features/timer/presentation/screens/timer_screen.dart';
import '../../features/timer/presentation/screens/completion_screen.dart';
import '../../features/stuck/presentation/screens/stuck_screen.dart';
import '../../features/history/presentation/screens/history_screen.dart';
import '../../features/stats/presentation/screens/stats_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';

/// Route names for type-safe navigation.
class AppRoutes {
  AppRoutes._();

  static const String home = '/';
  static const String starter = '/starter';
  static const String timer = '/timer';
  static const String completion = '/completion';
  static const String stuck = '/stuck';
  static const String history = '/history';
  static const String stats = '/stats';
  static const String onboarding = '/onboarding';
}

/// GoRouter configuration for Momentum.
///
/// Navigation flow:
///   Home → Starter → Timer → Completion
///                      ↓
///                    Stuck → Timer (smaller action)
///   Completion → Timer (keep going, same session)
///
/// New users see the onboarding first. Anyone with saved sessions already knows
/// the app, so they skip it. If Android closed the app during a timer, it opens
/// on that timer again.
final appRouterProvider = Provider<GoRouter>((ref) {
  final storage = ref.read(localStorageServiceProvider);
  final running = storage.getActiveTimer();
  final isNewUser = !storage.isOnboardingDone() && storage.getSessions().isEmpty;
  final router = GoRouter(
    initialLocation: running != null
        ? AppRoutes.timer
        : isNewUser
            ? AppRoutes.onboarding
            : AppRoutes.home,
    initialExtra: running == null
        ? null
        : {
            'starterAction': running.starterAction,
            'taskName': running.taskName,
            'durationSeconds': running.durationSeconds,
            'sessionId': running.sessionId,
            'startedAt': running.startedAt,
            'endsAt': running.endsAt,
          },
    routes: _routes,
  );
  ref.onDispose(router.dispose);
  return router;
});

final List<RouteBase> _routes = [
  GoRoute(
    path: AppRoutes.home,
    builder: (context, state) => const HomeScreen(),
  ),
  GoRoute(
    path: AppRoutes.starter,
    builder: (context, state) {
      final args = state.extra as Map<String, dynamic>? ?? {};
      return StarterScreen(
        task: args['task'] as String? ?? '',
        initialSeconds: args['durationSeconds'] as int? ?? AppConstants.initialTimerSeconds,
      );
    },
  ),
  GoRoute(
    path: AppRoutes.timer,
    builder: (context, state) {
      final args = state.extra as Map<String, dynamic>? ?? {};
      return TimerScreen(
        starterAction: args['starterAction'] as String? ?? '',
        taskName: args['taskName'] as String? ?? '',
        durationSeconds: args['durationSeconds'] as int? ?? AppConstants.initialTimerSeconds,
        sessionId: args['sessionId'] as String?,
        startedAt: args['startedAt'] as DateTime?,
        endsAt: args['endsAt'] as DateTime?,
      );
    },
  ),
  GoRoute(
    path: AppRoutes.completion,
    builder: (context, state) {
      final args = state.extra as Map<String, dynamic>? ?? {};
      return CompletionScreen(
        sessionId: args['sessionId'] as String? ?? '',
        reachedEnd: args['reachedEnd'] as bool? ?? false,
      );
    },
  ),
  GoRoute(
    path: AppRoutes.stuck,
    builder: (context, state) {
      final args = state.extra as Map<String, dynamic>? ?? {};
      return StuckScreen(
        currentAction: args['currentAction'] as String? ?? '',
        taskName: args['taskName'] as String? ?? '',
        cascadeDepth: args['cascadeDepth'] as int? ?? 0,
      );
    },
  ),
  GoRoute(
    path: AppRoutes.history,
    builder: (context, state) => const HistoryScreen(),
  ),
  GoRoute(
    path: AppRoutes.stats,
    builder: (context, state) => const StatsScreen(),
  ),
  GoRoute(
    path: AppRoutes.onboarding,
    builder: (context, state) => const OnboardingScreen(),
  ),
];
