import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/providers/app_providers.dart';
import '../../../../engine/generator/starter_generator.dart';
import '../../../../types/index.dart';

class StarterState {
  /// The step to show. Null only until the first one is ready.
  final StarterAction? currentAction;
  final bool isLoading;

  /// How many times this step was made smaller.
  final int cascadeDepth;

  const StarterState({this.currentAction, this.isLoading = false, this.cascadeDepth = 0});

  /// False once there is no smaller step left to offer.
  bool get canGoSmaller =>
      cascadeDepth < AppConstants.maxStuckCascadeDepth &&
      !StarterGenerator.isSmallest(currentAction?.action ?? '');
}

class StarterNotifier extends StateNotifier<StarterState> {
  final Ref _ref;
  final String task;

  /// Steps shown so far, latest last.
  final List<String> _seen = [];

  /// The step before it was made smaller. This is the one worth remembering.
  String _fullStep = '';

  StarterNotifier(this._ref, this.task) : super(const StarterState(isLoading: true)) {
    _loadFirst();
  }

  StarterGenerator get _generator => _ref.read(starterGeneratorProvider);

  Future<void> _loadFirst() async {
    final remembered = _ref.read(localStorageServiceProvider).getStep(task);
    _show(remembered == null
        ? await _generator.generate(task)
        : StarterAction(action: remembered, starterType: 'remembered'));
  }

  void _show(StarterAction action) {
    if (!mounted) return;
    _seen.add(action.action);
    _fullStep = action.action;
    state = StarterState(currentAction: action);
  }

  void _showLoading() {
    state = StarterState(
      currentAction: state.currentAction,
      cascadeDepth: state.cascadeDepth,
      isLoading: true,
    );
  }

  /// "Not this": shows a different step.
  Future<void> another() async {
    if (state.isLoading) return;
    _showLoading();
    _show(await _generator.another(task, seen: _seen));
  }

  /// Uses the user's own words as the step.
  void useOwn(String step) {
    if (step.trim().isEmpty) return;
    _show(StarterAction(action: step.trim(), starterType: 'own'));
  }

  Future<void> makeSmaller() async {
    if (state.isLoading || !state.canGoSmaller) return;
    _showLoading();
    final smaller = await _generator.makeSmaller(
      currentAction: state.currentAction!.action,
      rawTask: task,
    );
    if (!mounted) return;
    state = StarterState(currentAction: smaller, cascadeDepth: state.cascadeDepth + 1);
  }

  /// Offers this step first the next time the user picks this task.
  Future<void> remember() => _ref.read(localStorageServiceProvider).setStep(task, _fullStep);
}

final starterProvider = StateNotifierProvider.family.autoDispose<StarterNotifier, StarterState, String>(
  (ref, task) => StarterNotifier(ref, task),
);
