import 'dart:math' as math;
import '../../types/index.dart';
import '../../core/utils/string_utils.dart';
import '../classifier/task_classifier.dart';
import '../rules/everyday_rules.dart';
import '../rules/other_steps.dart';
import '../rules/starter_rules.dart';
import '../validator/starter_validator.dart';

/// Orchestrates starter generation.
///
/// Pipeline: Normalize → Classify → Local rules → (AI) → Everyday rules → Fallbacks
///
/// AI is pluggable — the generator works fully offline via local rules.
class StarterGenerator {
  /// Optional AI generation function. Set externally when AI is available.
  /// Takes the task and the steps the user turned down.
  Future<StarterAction?> Function(String task, List<String> turnedDown)? aiGenerator;

  /// Optional AI function that makes an action smaller.
  /// Takes (currentAction, task) and returns a StarterAction.
  Future<StarterAction?> Function(String currentAction, String task)? aiShrinker;

  StarterGenerator({this.aiGenerator, this.aiShrinker});

  /// Generate a starter action for the given raw task input.
  ///
  /// Priority:
  /// 1. Local rule match → instant, offline
  /// 2. AI generation → if available and online
  /// 3. Everyday rule match → offline
  /// 4. Category fallback → when only the kind of task is known
  /// 5. Global fallback → last resort
  Future<StarterAction> generate(String rawTask) async {
    // Step 1: Normalize
    final normalized = normalizeTask(rawTask);
    if (normalized.isEmpty) {
      return StarterAction.fallback;
    }

    // Step 2: Classify
    final category = TaskClassifier.classify(rawTask);

    // Step 3: Try local rules first (instant, no API)
    final localMatch =
        EverydayRules.findByFirstWord(rawTask) ?? StarterRules.findMatch(rawTask, category);
    if (localMatch != null) {
      return StarterValidator.validate(localMatch);
    }

    // Step 4: Try AI if available
    if (aiGenerator != null) {
      try {
        final aiResult = await aiGenerator!(rawTask, const []);
        if (aiResult != null) {
          return StarterValidator.validate(aiResult);
        }
      } catch (_) {
        // AI failed — fall through to category fallback
      }
    }

    // Step 5: Everyday tasks that fit no category
    final everydayMatch = EverydayRules.findMatch(rawTask, category);
    if (everydayMatch != null) return everydayMatch;

    // Step 6: Category-level fallback
    final categoryFallback = StarterRules.categoryFallbacks[category];
    if (categoryFallback != null) {
      return StarterValidator.validate(categoryFallback);
    }

    // Step 7: Global fallback
    return StarterAction.fallback;
  }

  /// A different step, for when the user turns one down ("Not this").
  ///
  /// [seen] holds the steps shown so far, latest last. Once every step has been
  /// shown, it starts again from the oldest one.
  Future<StarterAction> another(String rawTask, {required List<String> seen}) async {
    if (aiGenerator != null) {
      try {
        final aiResult = await aiGenerator!(rawTask, seen);
        if (aiResult != null) {
          final step = StarterValidator.validate(aiResult);
          if (!seen.contains(step.action)) return step;
        }
      } catch (_) {
        // Fall through to the built-in steps
      }
    }

    final next = _optionsFor(rawTask)
        .reduce((a, b) => seen.lastIndexOf(b) < seen.lastIndexOf(a) ? b : a);
    return StarterAction(action: next, starterType: 'another_step', confidence: 0.7);
  }

  /// Every built-in step for a task, best first.
  static List<String> _optionsFor(String rawTask) {
    final category = TaskClassifier.classify(rawTask);
    final matches = StarterRules.allMatches(rawTask, category);
    final fitting = [
      if (EverydayRules.findByFirstWord(rawTask) case final first?) first.action,
      ...matches,
      if (matches.isEmpty) ...EverydayRules.allMatches(rawTask, category),
      if (category != TaskCategory.unknown) StarterRules.categoryFallbacks[category]!.action,
    ];
    return {
      for (final step in fitting) ...[step, ...?OtherSteps.similar[step]],
      ...OtherSteps.forAnything,
    }.toList();
  }

  /// Generate an even smaller action (for "I'm stuck").
  ///
  /// Uses AI if available, then falls back to local decomposition.
  Future<StarterAction> makeSmaller({
    required String currentAction,
    String rawTask = '',
  }) async {
    if (aiShrinker != null) {
      try {
        final aiResult = await aiShrinker!(currentAction, rawTask);
        if (aiResult != null) {
          final smaller = StarterValidator.validate(aiResult);
          // Ignore replies that were too vague to use or that change nothing.
          if (smaller.action != StarterAction.fallback.action &&
              smaller.action != currentAction) {
            return smaller;
          }
        }
      } catch (_) {
        // Fall through to local decomposition
      }
    }

    return StarterAction(
      action: _shrinkLocally(currentAction),
      estimatedSeconds: 10,
      starterType: 'micro_action',
      confidence: 0.6,
    );
  }

  /// Whether [action] is the end of the local steps.
  static bool isSmallest(String action) => action == _resetSteps.last;

  /// Used once an action cannot be cut down any further, smallest last.
  static const _resetSteps = [
    'Stand up from where you are.',
    'Put your phone down for a moment.',
    'Take one deep breath.',
    'Count slowly to three.',
  ];

  /// Makes the action itself smaller while that is possible, so the next step is
  /// still about the task, then moves on to [_resetSteps].
  static String _shrinkLocally(String current) {
    final step = _resetSteps.indexOf(current);
    if (step >= 0) return _resetSteps[math.min(step + 1, _resetSteps.length - 1)];

    // "Pick up one item and put it away." → "Pick up one item."
    final and = current.indexOf(' and ');
    if (and > 0) return '${current.substring(0, and)}.';

    // "Pick up five things from the floor." → "Pick up one thing from the floor."
    final several = RegExp(r'^Pick up (three|five) things\b');
    if (several.hasMatch(current)) {
      return current.replaceFirst(several, 'Pick up one thing');
    }

    // "Put one dish in the sink." → "Find one dish."
    final moveOne = RegExp(r'^(?:Put|Remove) (one .+?) (?:in|from) ').firstMatch(current);
    if (moveOne != null) return 'Find ${moveOne[1]}.';

    if (current.startsWith('Write down')) return 'Pick up a pen.';

    // "Open your notes." → "Find your notes."
    final prepare = RegExp(
      r'^(Open(?! the fridge)|Put on|Pick up|Take out|Set up|Lay out|Pack|Wash|Fill|Get out|Get(?= (?:the|one|a) ))\b',
    );
    if (prepare.hasMatch(current)) return current.replaceFirst(prepare, 'Find');

    // Already standing, sitting or breathing, so skip the steps before that.
    if (current.startsWith('Stand up') || current.startsWith('Sit')) return _resetSteps[1];
    if (current.contains('breath')) return _resetSteps[2];
    return _resetSteps.first;
  }
}
