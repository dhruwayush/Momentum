import '../../types/index.dart';
import '../../core/utils/string_utils.dart';
import '../classifier/task_classifier.dart';
import '../rules/starter_rules.dart';
import '../validator/starter_validator.dart';

/// Orchestrates starter generation.
///
/// Pipeline: Normalize → Classify → Local rules → (AI fallback) → Validate
///
/// AI is pluggable — the generator works fully offline via local rules.
class StarterGenerator {
  /// Optional AI generation function. Set externally when AI is available.
  /// Takes (task, category) and returns a StarterAction.
  Future<StarterAction?> Function(String task, TaskCategory category)?
      aiGenerator;

  StarterGenerator({this.aiGenerator});

  /// Generate a starter action for the given raw task input.
  ///
  /// Priority:
  /// 1. Local rule match → instant, offline
  /// 2. AI generation → if available and online
  /// 3. Category fallback → always available
  /// 4. Global fallback → last resort
  Future<StarterAction> generate(String rawTask) async {
    // Step 1: Normalize
    final normalized = normalizeTask(rawTask);
    if (normalized.isEmpty) {
      return StarterAction.fallback;
    }

    // Step 2: Classify
    final category = TaskClassifier.classify(rawTask);

    // Step 3: Try local rules first (instant, no API)
    final localMatch = StarterRules.findMatch(normalized, category);
    if (localMatch != null) {
      return StarterValidator.validate(localMatch);
    }

    // Step 4: Try AI if available
    if (aiGenerator != null) {
      try {
        final aiResult = await aiGenerator!(rawTask, category);
        if (aiResult != null) {
          return StarterValidator.validate(aiResult);
        }
      } catch (_) {
        // AI failed — fall through to category fallback
      }
    }

    // Step 5: Category-level fallback
    final categoryFallback = StarterRules.categoryFallbacks[category];
    if (categoryFallback != null) {
      return StarterValidator.validate(categoryFallback);
    }

    // Step 6: Global fallback
    return StarterAction.fallback;
  }

  /// Generate an even smaller action (for "I'm stuck").
  ///
  /// Takes the current action and makes it even more minimal.
  Future<StarterAction> makeSmaller({
    required String currentAction,
    String rawTask = '',
    String? stuckReason,
    int cascadeDepth = 0,
  }) async {
    // Try AI first for intelligent decomposition
    if (aiGenerator != null) {
      try {
        final aiResult = await aiGenerator!(
          'Make this action even smaller. Current: "$currentAction". '
          'Stuck reason: ${stuckReason ?? "unknown"}. '
          'Cascade depth: $cascadeDepth. '
          'Original task: "$rawTask"',
          TaskClassifier.classify(rawTask),
        );
        if (aiResult != null) {
          return StarterValidator.validate(aiResult);
        }
      } catch (_) {
        // Fall through to local decomposition
      }
    }

    // Local decomposition strategy
    return _localDecompose(currentAction, cascadeDepth);
  }

  /// Simple local decomposition — progressively smaller actions.
  StarterAction _localDecompose(String currentAction, int depth) {
    final lower = currentAction.toLowerCase();

    // Progressive decomposition
    if (depth == 0) {
      // Level 1: If "open X", → "find X"
      if (lower.startsWith('open')) {
        return StarterAction(
          action: currentAction
              .replaceFirst(RegExp(r'^[Oo]pen'), 'Find')
              .trim(),
          starterType: 'decomposed',
          confidence: 0.7,
        );
      }
      // If "put on X", → "get X"
      if (lower.startsWith('put on') || lower.startsWith('put your')) {
        return StarterAction(
          action: currentAction
              .replaceFirst(RegExp(r'^[Pp]ut on'), 'Get')
              .replaceFirst(RegExp(r'^[Pp]ut your'), 'Get your')
              .trim(),
          starterType: 'decomposed',
          confidence: 0.7,
        );
      }
    }

    if (depth == 1) {
      // Level 2: "Stand up."
      return const StarterAction(
        action: 'Stand up from where you are.',
        starterType: 'micro_action',
        confidence: 0.6,
      );
    }

    if (depth == 2) {
      // Level 3: "Put your phone down."
      return const StarterAction(
        action: 'Put your phone down for a moment.',
        starterType: 'micro_action',
        confidence: 0.5,
      );
    }

    // Level 4+: absolute minimum
    return const StarterAction(
      action: 'Take one deep breath.',
      starterType: 'micro_action',
      confidence: 0.4,
    );
  }
}
