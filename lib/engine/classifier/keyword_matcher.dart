import '../../core/utils/string_utils.dart';

/// Finds keywords in a task, including common endings.
///
/// "study" matches "studies" and "studying", "run" matches "running", and a
/// phrase such as "unit test" matches "unit tests".
class KeywordMatcher {
  final List<String> words;

  KeywordMatcher(String task)
      : words = normalizeTask(task).split(' ').where((w) => w.isNotEmpty).toList();

  bool contains(String keyword) {
    final parts = keyword.split(' ');
    for (var start = 0; start + parts.length <= words.length; start++) {
      var matches = true;
      for (var i = 0; i < parts.length && matches; i++) {
        matches = isFormOf(words[start + i], parts[i]);
      }
      if (matches) return true;
    }
    return false;
  }

  /// Whether [word] is [keyword] or that keyword with a common ending.
  static bool isFormOf(String word, String keyword) {
    if (word == keyword) return true;
    if (!word.startsWith(keyword.substring(0, keyword.length - 1))) return false;

    final last = keyword[keyword.length - 1];
    final stem = keyword.substring(0, keyword.length - 1);
    return [
      for (final ending in const ['s', 'es', 'ed', 'ing']) '$keyword$ending',
      // run → running, plan → planned
      for (final ending in const ['ed', 'ing']) '$keyword$last$ending',
      // write → writing, revise → revised
      if (last == 'e') ...['${stem}ing', '${stem}ed'],
      // study → studies, studied
      if (last == 'y') ...['${stem}ies', '${stem}ied'],
    ].contains(word);
  }
}
