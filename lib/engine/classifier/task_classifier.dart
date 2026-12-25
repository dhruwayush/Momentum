import '../../types/index.dart';
import '../../core/utils/string_utils.dart';

/// Classifies user task input into a [TaskCategory].
///
/// Uses keyword matching with stemming-like normalization.
/// No AI required — runs entirely offline.
class TaskClassifier {
  TaskClassifier._();

  /// Category keyword map. Order matters — first match wins.
  static const Map<TaskCategory, List<List<String>>> _keywords = {
    TaskCategory.exercise: [
      ['run', 'running', 'jog', 'jogging'],
      ['workout', 'work out', 'exercise', 'exercises'],
      ['gym', 'lift', 'lifting', 'weights'],
      ['yoga', 'stretch', 'stretching'],
      ['walk', 'walking', 'hike', 'hiking'],
      ['swim', 'swimming'],
      ['sport', 'sports', 'play', 'football', 'basketball', 'cricket'],
      ['pushup', 'push up', 'situp', 'sit up', 'plank'],
    ],
    TaskCategory.study: [
      ['study', 'studying', 'studies'],
      ['revise', 'revision', 'review'],
      ['learn', 'learning'],
      ['exam', 'test', 'quiz'],
      ['homework', 'assignment', 'coursework'],
      ['chapter', 'lecture', 'notes', 'textbook'],
      ['prepare for', 'prep for'],
      ['practice', 'practise'],
      ['memorize', 'memorise', 'flashcard'],
      ['research', 'thesis', 'dissertation'],
    ],
    TaskCategory.coding: [
      ['code', 'coding', 'program', 'programming'],
      ['develop', 'development', 'dev'],
      ['build app', 'build the app', 'build project'],
      ['fix bug', 'debug', 'debugging'],
      ['deploy', 'deployment'],
      ['refactor', 'refactoring'],
      ['api', 'backend', 'frontend', 'full stack'],
      ['git', 'commit', 'push', 'pull request'],
      ['test', 'testing', 'unit test'],
    ],
    TaskCategory.writing: [
      ['write', 'writing'],
      ['report', 'essay', 'paper'],
      ['article', 'blog', 'post'],
      ['draft', 'outline'],
      ['edit', 'editing', 'proofread'],
      ['document', 'documentation'],
      ['journal', 'diary'],
      ['novel', 'story', 'fiction'],
      ['content', 'copy', 'copywriting'],
    ],
    TaskCategory.communication: [
      ['email', 'emails', 'mail'],
      ['reply', 'respond', 'response'],
      ['call', 'phone'],
      ['message', 'text', 'chat'],
      ['meeting', 'schedule meeting'],
      ['contact', 'reach out'],
      ['feedback', 'follow up'],
    ],
    TaskCategory.cleaning: [
      ['clean', 'cleaning', 'tidy'],
      ['organize', 'organise', 'sort'],
      ['declutter', 'clear out'],
      ['wash', 'laundry', 'dishes'],
      ['vacuum', 'mop', 'sweep'],
      ['room', 'desk', 'kitchen', 'bathroom'],
      ['throw away', 'trash', 'garbage'],
    ],
    TaskCategory.admin: [
      ['tax', 'taxes', 'file taxes'],
      ['bill', 'bills', 'payment', 'pay'],
      ['appointment', 'booking'],
      ['form', 'forms', 'application'],
      ['insurance', 'registration'],
      ['budget', 'finance', 'finances'],
      ['invoice', 'receipt'],
      ['renew', 'renewal'],
    ],
    TaskCategory.creative: [
      ['design', 'designing'],
      ['draw', 'drawing', 'sketch', 'sketching'],
      ['paint', 'painting'],
      ['music', 'song', 'compose', 'composing'],
      ['video', 'film', 'edit video'],
      ['photo', 'photography'],
      ['create', 'making', 'craft'],
      ['animate', 'animation'],
    ],
    TaskCategory.personal: [
      ['meditate', 'meditation', 'mindfulness'],
      ['cook', 'cooking', 'meal', 'recipe'],
      ['read', 'reading', 'book'],
      ['shop', 'shopping', 'grocery', 'groceries'],
      ['pack', 'packing', 'move', 'moving'],
      ['plan', 'planning', 'prepare'],
      ['apply', 'application', 'resume', 'cv'],
    ],
  };

  /// Classify a raw task string into a [TaskCategory].
  static TaskCategory classify(String rawTask) {
    final normalized = normalizeTask(rawTask);

    for (final entry in _keywords.entries) {
      for (final group in entry.value) {
        for (final keyword in group) {
          // Check for whole word or phrase match
          if (_containsWord(normalized, keyword)) {
            return entry.key;
          }
        }
      }
    }

    return TaskCategory.unknown;
  }

  /// Check if [text] contains [word] as a whole word/phrase.
  static bool _containsWord(String text, String word) {
    // For multi-word phrases, check for substring
    if (word.contains(' ')) {
      return text.contains(word);
    }
    // For single words, check word boundaries
    final pattern = RegExp(r'\b' + RegExp.escape(word) + r'\b');
    return pattern.hasMatch(text);
  }
}
