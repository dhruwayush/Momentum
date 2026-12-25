import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/app_providers.dart';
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
      state = state.copyWith(
        isLoading: false,
        currentAction: action,
        cascadeDepth: 0,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        currentAction: StarterAction.fallback,
        error: e.toString(),
      );
    }
  }

  Future<void> makeSmaller() async {
    if (state.currentAction == null) return;
    state = state.copyWith(isLoading: true);

    try {
      final generator = _ref.read(starterGeneratorProvider);
      final nextDepth = state.cascadeDepth + 1;
      final smallerAction = await generator.makeSmaller(
        currentAction: state.currentAction!.action,
        rawTask: task,
        cascadeDepth: nextDepth,
      );

      state = state.copyWith(
        isLoading: false,
        currentAction: smallerAction,
        cascadeDepth: nextDepth,
      );
    } catch (_) {
      state = state.copyWith(isLoading: false);
    }
  }
}

final starterProvider = StateNotifierProvider.family.autoDispose<StarterNotifier, StarterState, String>(
  (ref, task) => StarterNotifier(ref, task),
);
