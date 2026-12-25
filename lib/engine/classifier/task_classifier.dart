import '../../types/index.dart';
import 'keyword_matcher.dart';

/// The words that point to a category.
class _Signals {
  /// Clearly about this category. Worth 2 points, or 3 for a phrase.
  final List<String> strong;

  /// Suggest this category, but give way to a clearer word. Worth 1 point.
  final List<String> weak;

  /// Mean nothing by themselves: "run" is exercise in "go for a run" but not in
  /// "run errands". Worth 1 point, and only decide the category when backed up
  /// by another word or when the rest of the task is filler.
  final List<String> contextual;

  const _Signals({
    required this.strong,
    this.weak = const [],
    this.contextual = const [],
  });
}

/// Classifies user task input into a [TaskCategory].
///
/// Scores every category and picks the highest, so one ambiguous word cannot
/// outweigh a clear one. No AI required — runs entirely offline.
class TaskClassifier {
  TaskClassifier._();

  /// Order matters only for ties — the earlier category wins.
  static const Map<TaskCategory, _Signals> _signals = {
    TaskCategory.exercise: _Signals(
      strong: [
        'jog', 'workout', 'exercise', 'gym', 'yoga', 'stretch', 'swim', 'hike',
        'sport', 'football', 'basketball', 'cricket', 'tennis', 'badminton',
        'pushup', 'push up', 'situp', 'sit up', 'plank', 'cardio',
      ],
      weak: ['walk', 'weight', 'work out'],
      contextual: ['run', 'lift', 'play'],
    ),
    TaskCategory.study: _Signals(
      strong: [
        'study', 'revise', 'revision', 'learn', 'exam', 'quiz', 'homework',
        'assignment', 'coursework', 'lecture', 'textbook', 'flashcard',
        'memorize', 'memorise', 'thesis', 'dissertation', 'math',
        'mathematics', 'physics', 'chemistry', 'biology',
      ],
      weak: [
        'review', 'chapter', 'note', 'research', 'practice', 'practise',
        'history', 'prepare for', 'prep for',
      ],
      contextual: ['test'],
    ),
    TaskCategory.coding: _Signals(
      strong: [
        'code', 'debug', 'deploy', 'deployment', 'refactor', 'api', 'backend',
        'frontend', 'full stack', 'git', 'bug', 'dev', 'software', 'repo',
        'unit test', 'pull request', 'code review',
      ],
      weak: ['program', 'develop', 'development', 'app', 'website', 'commit'],
      contextual: ['test', 'push', 'build'],
    ),
    TaskCategory.writing: _Signals(
      strong: [
        'write', 'essay', 'blog', 'draft', 'proofread', 'journal', 'diary',
        'novel', 'fiction', 'copywriting',
      ],
      weak: [
        'report', 'paper', 'article', 'outline', 'edit', 'document',
        'documentation', 'story',
      ],
      contextual: ['post', 'content', 'copy'],
    ),
    TaskCategory.communication: _Signals(
      strong: [
        'email', 'reply', 'respond', 'message', 'meeting', 'follow up',
        'reach out',
      ],
      weak: ['call', 'text', 'mail', 'response', 'chat', 'contact', 'feedback'],
      contextual: ['phone'],
    ),
    TaskCategory.cleaning: _Signals(
      strong: [
        'clean', 'tidy', 'declutter', 'laundry', 'vacuum', 'mop', 'sweep',
        'dish', 'dishwasher', 'trash', 'garbage', 'throw away', 'clear out',
      ],
      weak: [
        'wash', 'organize', 'organise', 'sort', 'clutter', 'room', 'desk',
        'kitchen', 'bathroom',
      ],
    ),
    TaskCategory.admin: _Signals(
      strong: [
        'tax', 'bill', 'payment', 'appointment', 'insurance', 'registration',
        'budget', 'finance', 'invoice', 'receipt', 'renew', 'renewal',
        'expense', 'passport',
      ],
      weak: ['pay', 'booking', 'form', 'application', 'bank', 'license'],
    ),
    TaskCategory.creative: _Signals(
      strong: [
        'design', 'draw', 'sketch', 'paint', 'music', 'song', 'compose',
        'video', 'film', 'photo', 'photography', 'craft', 'animate',
        'animation', 'guitar', 'piano',
      ],
      weak: ['create'],
    ),
    TaskCategory.personal: _Signals(
      strong: [
        'meditate', 'meditation', 'mindfulness', 'cook', 'meal', 'recipe',
        'grocery', 'shop', 'buy', 'pack', 'apply', 'resume', 'cv',
        'presentation', 'interview',
      ],
      weak: ['read', 'book', 'plan', 'prepare'],
      contextual: ['move'],
    ),
  };

  /// Words that do not change what a task is about.
  static const _filler = {
    'a', 'an', 'the', 'my', 'some', 'this', 'that', 'i', 'to', 'for', 'in',
    'on', 'at', 'do', 'go', 'going', 'get', 'have', 'need', 'want', 'should',
    'just', 'start', 'today', 'tomorrow', 'tonight', 'now', 'morning',
    'afternoon', 'evening', 'daily', 'every', 'day', 'quick', 'short', 'long',
    'outside', 'k', 'km', 'mile', 'miles', 'minute', 'minutes', 'min', 'mins',
  };

  /// Classify a raw task string into a [TaskCategory].
  static TaskCategory classify(String rawTask) {
    final task = KeywordMatcher(rawTask);
    var best = TaskCategory.unknown;
    var bestScore = 0;

    for (final MapEntry(key: category, value: signals) in _signals.entries) {
      final score = _score(task, signals);
      if (score > bestScore) {
        best = category;
        bestScore = score;
      }
    }
    return best;
  }

  static int _score(KeywordMatcher task, _Signals signals) {
    var clear = 0;
    for (final keyword in signals.strong.where(task.contains)) {
      clear += keyword.contains(' ') ? 3 : 2;
    }
    clear += signals.weak.where(task.contains).length;

    final contextual = signals.contextual.where(task.contains).toList();
    if (clear == 0 && !_onlyFillerBesides(task, contextual)) return 0;
    return clear + contextual.length;
  }

  static bool _onlyFillerBesides(KeywordMatcher task, List<String> keywords) {
    return task.words.every((word) =>
        _filler.contains(word) ||
        int.tryParse(word) != null ||
        RegExp(r'^\d+(k|km|min|mins)$').hasMatch(word) ||
        keywords.any((keyword) => KeywordMatcher.isFormOf(word, keyword)));
  }
}
