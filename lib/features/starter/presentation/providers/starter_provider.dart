import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/providers/app_providers.dart';
import '../../../../engine/generator/starter_generator.dart';
import '../../../../types/index.dart';

class StarterState {
  final bool isLoading;
  final StarterAction? currentAction;
  final int cascadeDepth;
  final String? error;

  const StarterState({
    required this.isLoading,
    this.currentAction,
    this.cascadeDepth = 0,
    this.error,
  });

  /// False once there is no smaller step left to offer.
  bool get canGoSmaller =>
      cascadeDepth < AppConstants.maxStuckCascadeDepth &&
      !StarterGenerator.isSmallest(currentAction?.action ?? '');

  StarterState copyWith({
    bool? isLoading,
    StarterAction? currentAction,
    int? cascadeDepth,
    String? error,
  }) {
    return StarterState(
      isLoading: isLoading ?? this.isLoading,
      currentAction: currentAction ?? this.currentAction,
      cascadeDepth: cascadeDepth ?? this.cascadeDepth,
      error: error,
    );
  }
}

class StarterNotifier extends StateNotifier<StarterState> {
  final Ref _ref;
  final String task;

  StarterNotifier(this._ref, this.task)
      : super(const StarterState(isLoading: true)) {
    generateInitialAction();
  }

  Future<void> generateInitialAction() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final generator = _ref.read(starterGeneratorProvider);
      final action = await generator.generate(task);
      if (!mounted) return;
      state = state.copyWith(
        isLoading: false,
        currentAction: action,
        cascadeDepth: 0,
      );
    } catch (e) {
      if (!mounted) return;
      state = state.copyWith(
        isLoading: false,
        currentAction: StarterAction.fallback,
        error: e.toString(),
      );
    }
  }

  Future<void> makeSmaller() async {
    if (state.isLoading || state.currentAction == null || !state.canGoSmaller) return;
    state = state.copyWith(isLoading: true);

    try {
      final generator = _ref.read(starterGeneratorProvider);
      final smallerAction = await generator.makeSmaller(
        currentAction: state.currentAction!.action,
        rawTask: task,
      );
      if (!mounted) return;

      state = state.copyWith(
        isLoading: false,
        currentAction: smallerAction,
        cascadeDepth: state.cascadeDepth + 1,
      );
    } catch (_) {
      if (!mounted) return;
      state = state.copyWith(isLoading: false);
    }
  }
}

final starterProvider = StateNotifierProvider.family.autoDispose<StarterNotifier, StarterState, String>(
  (ref, task) => StarterNotifier(ref, task),
);
