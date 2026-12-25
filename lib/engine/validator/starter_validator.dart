import '../../types/index.dart';

/// Validates starter actions to ensure they meet Momentum's quality rules:
/// 1. Single action (not compound)
/// 2. Executable (not vague/abstract)
/// 3. Right-sized (not too big)
/// 4. Specific (not generic hand-wave)
class StarterValidator {
  StarterValidator._();

  /// Words that indicate vague/non-executable starters.
  static const _vagueWords = [
    'think about',
    'consider',
    'reflect on',
    'plan out',
    'figure out',
    'decide',
    'brainstorm',
    'ponder',
    'contemplate',
    'visualize',
    'imagine',
  ];

  /// Words that indicate compound actions.
  static const _compoundSeparators = [
    ' and then ',
    ' then ',
    ', then ',
    '. Then ',
    '. Next,',
    ' after that ',
  ];

  /// Words that indicate the action is too large.
  static const _tooLargeIndicators = [
    'complete',
    'finish',
    'do all',
    'entire',
    'whole',
    'full',
    'everything',
  ];

  /// Validate and potentially fix a starter action.
  ///
  /// Returns the validated (possibly modified) starter, or null if unfixable.
  static StarterAction validate(StarterAction starter) {
    var action = starter.action.trim();

    // 1. Split compound actions — keep only the first
    action = _splitCompound(action);

    // 2. Check for vague actions — replace with fallback
    if (_isVague(action)) {
      return StarterAction.fallback;
    }

    // 3. Simplify too-large actions
    action = _simplifyLarge(action);

    // 4. Ensure it ends with a period
    if (!action.endsWith('.') && !action.endsWith('!')) {
      action = '$action.';
    }

    // 5. Capitalize first letter
    if (action.isNotEmpty) {
      action = action[0].toUpperCase() + action.substring(1);
    }

    return starter.copyWith(action: action);
  }

  /// Split compound actions, return only the first action.
  static String _splitCompound(String action) {
    for (final separator in _compoundSeparators) {
      if (action.toLowerCase().contains(separator.toLowerCase())) {
        final parts = action.split(RegExp(
          RegExp.escape(separator),
          caseSensitive: false,
        ));
        if (parts.isNotEmpty) {
          return parts.first.trim();
        }
      }
    }
    return action;
  }

  /// Check if action is too vague/abstract.
  static bool _isVague(String action) {
    final lower = action.toLowerCase();
    return _vagueWords.any((word) => lower.startsWith(word));
  }

  /// Simplify actions that are too large.
  /// e.g., "Study Chapter 4" → "Open Chapter 4"
  static String _simplifyLarge(String action) {
    final lower = action.toLowerCase();

    for (final indicator in _tooLargeIndicators) {
      if (lower.contains(indicator)) {
        // Try to convert "Complete X" → "Open X"
        return action
            .replaceAll(RegExp(r'\b[Cc]omplete\b'), 'Open')
            .replaceAll(RegExp(r'\b[Ff]inish\b'), 'Open')
            .replaceAll(RegExp(r'\b[Dd]o all\b'), 'Start')
            .replaceAll(RegExp(r'\b[Ss]tudy\b'), 'Open')
            .replaceAll(RegExp(r'\bentire\b'), '')
            .replaceAll(RegExp(r'\bwhole\b'), '')
            .replaceAll(RegExp(r'\s+'), ' ')
            .trim();
      }
    }

    return action;
  }
}
