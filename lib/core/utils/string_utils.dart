/// Normalize task input for classification.
///
/// - Lowercase
/// - Trim whitespace
/// - Remove excessive punctuation
/// - Collapse multiple spaces
String normalizeTask(String input) {
  return input
      .trim()
      .toLowerCase()
      .replaceAll(
        // Keep letters and marks from every script, not only a-z.
        RegExp(r'[^\p{L}\p{M}\p{N}_\s]', unicode: true),
        ' ',
      )
      .replaceAll(RegExp(r'\s+'), ' ')       // Collapse spaces
      .trim();
}

/// Capitalize the first letter of a string.
String capitalize(String input) {
  if (input.isEmpty) return input;
  return input[0].toUpperCase() + input.substring(1);
}

/// Truncate a string to a max length with ellipsis.
String truncate(String input, int maxLength) {
  if (input.length <= maxLength) return input;
  return '${input.substring(0, maxLength - 1)}…';
}

/// Generate a simple UUID v4 (no external dependency).
String generateId() {
  final now = DateTime.now().microsecondsSinceEpoch;
  return '${now.toRadixString(36)}-${_randomHex(8)}-${_randomHex(4)}';
}

String _randomHex(int length) {
  const chars = '0123456789abcdef';
  final buffer = StringBuffer();
  final random = DateTime.now().microsecondsSinceEpoch;
  for (var i = 0; i < length; i++) {
    buffer.write(chars[(random + i * 7) % chars.length]);
  }
  return buffer.toString();
}
