import '../../types/index.dart';
import '../classifier/keyword_matcher.dart';

/// A single starter rule: keywords → action.
class StarterRule {
  /// Keywords that trigger this rule (all must match).
  final List<String> keywords;

  /// The starter action to present.
  final String action;

  /// Type of starter (for analytics).
  final String starterType;

  const StarterRule({
    required this.keywords,
    required this.action,
    this.starterType = 'local_rule',
  });
}

/// Local starter rules library — 50+ hardcoded rules.
///
/// These provide instant, offline starter generation.
/// No API call needed for common tasks.
class StarterRules {
  StarterRules._();

  static const Map<TaskCategory, List<StarterRule>> rules = {
    // ─── Study ─────────────────────────────────────────
    TaskCategory.study: [
      StarterRule(
        keywords: ['study', 'math'],
        action: 'Open your mathematics notes.',
        starterType: 'open_material',
      ),
      StarterRule(
        keywords: ['study', 'physics'],
        action: 'Open your physics notes.',
        starterType: 'open_material',
      ),
      StarterRule(
        keywords: ['study', 'chemistry'],
        action: 'Open your chemistry notes.',
        starterType: 'open_material',
      ),
      StarterRule(
        keywords: ['study', 'history'],
        action: 'Open your history notes.',
        starterType: 'open_material',
      ),
      StarterRule(
        keywords: ['study', 'biology'],
        action: 'Open your biology notes.',
        starterType: 'open_material',
      ),
      StarterRule(
        keywords: ['study'],
        action: 'Open your study material.',
        starterType: 'open_material',
      ),
      StarterRule(
        keywords: ['revise'],
        action: 'Open the material you last studied.',
        starterType: 'open_material',
      ),
      StarterRule(
        keywords: ['homework'],
        action: 'Open your homework assignment.',
        starterType: 'open_material',
      ),
      StarterRule(
        keywords: ['assignment'],
        action: 'Open the assignment instructions.',
        starterType: 'open_material',
      ),
      StarterRule(
        keywords: ['exam', 'prepare'],
        action: 'Open your exam notes.',
        starterType: 'open_material',
      ),
      StarterRule(
        keywords: ['exam'],
        action: 'Open the material for your exam.',
        starterType: 'open_material',
      ),
      StarterRule(
        keywords: ['learn'],
        action: 'Open the learning material.',
        starterType: 'open_material',
      ),
      StarterRule(
        keywords: ['lecture'],
        action: 'Open the lecture notes.',
        starterType: 'open_material',
      ),
      StarterRule(
        keywords: ['chapter'],
        action: 'Open the chapter you need to read.',
        starterType: 'open_material',
      ),
      StarterRule(
        keywords: ['flashcard'],
        action: 'Open your flashcards.',
        starterType: 'open_material',
      ),
      StarterRule(
        keywords: ['research'],
        action: 'Open your research document.',
        starterType: 'open_material',
      ),
      StarterRule(
        keywords: ['thesis'],
        action: 'Open your thesis document.',
        starterType: 'open_material',
      ),
    ],

    // ─── Exercise ──────────────────────────────────────
    TaskCategory.exercise: [
      StarterRule(
        keywords: ['run'],
        action: 'Put on your running shoes.',
        starterType: 'prepare_gear',
      ),
      StarterRule(
        keywords: ['jog'],
        action: 'Put on your running shoes.',
        starterType: 'prepare_gear',
      ),
      StarterRule(
        keywords: ['workout'],
        action: 'Put on your workout clothes.',
        starterType: 'prepare_gear',
      ),
      StarterRule(
        keywords: ['gym'],
        action: 'Pack your gym bag.',
        starterType: 'prepare_gear',
      ),
      StarterRule(
        keywords: ['yoga'],
        action: 'Lay out your yoga mat.',
        starterType: 'prepare_gear',
      ),
      StarterRule(
        keywords: ['stretch'],
        action: 'Stand up and touch your toes.',
        starterType: 'micro_action',
      ),
      StarterRule(
        keywords: ['walk'],
        action: 'Put on your shoes.',
        starterType: 'prepare_gear',
      ),
      StarterRule(
        keywords: ['swim'],
        action: 'Pack your swim bag.',
        starterType: 'prepare_gear',
      ),
      StarterRule(
        keywords: ['pushup'],
        action: 'Get into pushup position.',
        starterType: 'micro_action',
      ),
      StarterRule(
        keywords: ['push up'],
        action: 'Get into pushup position.',
        starterType: 'micro_action',
      ),
      StarterRule(
        keywords: ['plank'],
        action: 'Get into plank position.',
        starterType: 'micro_action',
      ),
      StarterRule(
        keywords: ['exercise'],
        action: 'Put on your workout clothes.',
        starterType: 'prepare_gear',
      ),
    ],

    // ─── Cleaning ──────────────────────────────────────
    TaskCategory.cleaning: [
      StarterRule(
        keywords: ['litter'],
        action: 'Pick up the litter scoop.',
        starterType: 'prepare_gear',
      ),
      StarterRule(
        keywords: ['clean', 'bathroom'],
        action: 'Pick up a cloth.',
        starterType: 'prepare_gear',
      ),
      StarterRule(
        keywords: ['wash', 'bathroom'],
        action: 'Pick up a cloth.',
        starterType: 'prepare_gear',
      ),
      StarterRule(
        keywords: ['clean', 'fridge'],
        action: 'Take one thing out of the fridge.',
        starterType: 'micro_action',
      ),
      StarterRule(
        keywords: ['trash'],
        action: 'Pick up the trash bag.',
        starterType: 'prepare_gear',
      ),
      StarterRule(
        keywords: ['garbage'],
        action: 'Pick up the trash bag.',
        starterType: 'prepare_gear',
      ),
      StarterRule(
        keywords: ['clean', 'room'],
        action: 'Pick up five things from the floor.',
        starterType: 'micro_action',
      ),
      StarterRule(
        keywords: ['clean', 'desk'],
        action: 'Remove one item from your desk.',
        starterType: 'micro_action',
      ),
      StarterRule(
        keywords: ['clean', 'kitchen'],
        action: 'Put one dish in the sink.',
        starterType: 'micro_action',
      ),
      StarterRule(
        keywords: ['laundry'],
        action: 'Put one piece of clothing in the hamper.',
        starterType: 'micro_action',
      ),
      StarterRule(
        keywords: ['dishes'],
        action: 'Wash one dish.',
        starterType: 'micro_action',
      ),
      StarterRule(
        keywords: ['organize'],
        action: 'Pick up one item and put it where it belongs.',
        starterType: 'micro_action',
      ),
      StarterRule(
        keywords: ['declutter'],
        action: 'Find one thing you don\'t need anymore.',
        starterType: 'micro_action',
      ),
      StarterRule(
        keywords: ['vacuum'],
        action: 'Take out the vacuum cleaner.',
        starterType: 'prepare_gear',
      ),
      StarterRule(
        keywords: ['tidy'],
        action: 'Pick up three things and put them away.',
        starterType: 'micro_action',
      ),
      StarterRule(
        keywords: ['clean'],
        action: 'Pick up one thing that\'s out of place.',
        starterType: 'micro_action',
      ),
    ],

    // ─── Coding ────────────────────────────────────────
    TaskCategory.coding: [
      StarterRule(
        keywords: ['unit test'],
        action: 'Open the test file.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['pull request'],
        action: 'Open the pull request.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['code', 'learn'],
        action: 'Open your code editor.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['build', 'app'],
        action: 'Open the project in your code editor.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['fix', 'bug'],
        action: 'Open the file containing the bug.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['debug'],
        action: 'Open the file with the issue.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['deploy'],
        action: 'Open your terminal.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['refactor'],
        action: 'Open the file you want to refactor.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['commit'],
        action: 'Open your terminal and type git status.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['code'],
        action: 'Open your code editor.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['program'],
        action: 'Open your code editor.',
        starterType: 'open_tool',
      ),
    ],

    // ─── Writing ───────────────────────────────────────
    TaskCategory.writing: [
      StarterRule(
        keywords: ['write', 'report'],
        action: 'Open the report document.',
        starterType: 'open_document',
      ),
      StarterRule(
        keywords: ['write', 'essay'],
        action: 'Open a blank document.',
        starterType: 'open_document',
      ),
      StarterRule(
        keywords: ['write', 'article'],
        action: 'Open a blank document.',
        starterType: 'open_document',
      ),
      StarterRule(
        keywords: ['write', 'resume'],
        action: 'Open your resume document.',
        starterType: 'open_document',
      ),
      StarterRule(
        keywords: ['write', 'cv'],
        action: 'Open your resume document.',
        starterType: 'open_document',
      ),
      StarterRule(
        keywords: ['write', 'email'],
        action: 'Open your email composer.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['read'],
        action: 'Open what you need to read.',
        starterType: 'open_document',
      ),
      StarterRule(
        keywords: ['report'],
        action: 'Open the report document.',
        starterType: 'open_document',
      ),
      StarterRule(
        keywords: ['documentation'],
        action: 'Open the document.',
        starterType: 'open_document',
      ),
      StarterRule(
        keywords: ['blog'],
        action: 'Open your blog editor.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['edit'],
        action: 'Open the document you need to edit.',
        starterType: 'open_document',
      ),
      StarterRule(
        keywords: ['draft'],
        action: 'Open a blank document and write the title.',
        starterType: 'open_document',
      ),
      StarterRule(
        keywords: ['journal'],
        action: 'Open your journal.',
        starterType: 'open_document',
      ),
      StarterRule(
        keywords: ['write'],
        action: 'Open a blank document.',
        starterType: 'open_document',
      ),
      StarterRule(
        keywords: ['document'],
        action: 'Open the document.',
        starterType: 'open_document',
      ),
    ],

    // ─── Communication ─────────────────────────────────
    TaskCategory.communication: [
      StarterRule(
        keywords: ['email', 'reply'],
        action: 'Open the email you need to reply to.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['email'],
        action: 'Open your email.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['reply'],
        action: 'Open the message you need to reply to.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['call'],
        action: 'Open your phone app.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['text'],
        action: 'Open the messaging app.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['message'],
        action: 'Open the messaging app.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['meeting'],
        action: 'Open your calendar.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['follow up'],
        action: 'Open the last conversation.',
        starterType: 'open_tool',
      ),
    ],

    // ─── Admin ─────────────────────────────────────────
    TaskCategory.admin: [
      StarterRule(
        keywords: ['tax'],
        action: 'Open your tax documents.',
        starterType: 'open_document',
      ),
      StarterRule(
        keywords: ['bill', 'pay'],
        action: 'Open your banking app.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['pay'],
        action: 'Open your banking app.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['appointment'],
        action: 'Open your calendar.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['application'],
        action: 'Open the application page.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['form'],
        action: 'Open the form you need to fill out.',
        starterType: 'open_document',
      ),
      StarterRule(
        keywords: ['budget'],
        action: 'Open your budget spreadsheet.',
        starterType: 'open_document',
      ),
      StarterRule(
        keywords: ['invoice'],
        action: 'Open your invoicing tool.',
        starterType: 'open_tool',
      ),
    ],

    // ─── Creative ──────────────────────────────────────
    TaskCategory.creative: [
      StarterRule(
        keywords: ['guitar'],
        action: 'Pick up your guitar.',
        starterType: 'prepare_gear',
      ),
      StarterRule(
        keywords: ['piano'],
        action: 'Sit down at your piano.',
        starterType: 'prepare_gear',
      ),
      StarterRule(
        keywords: ['design'],
        action: 'Open your design tool.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['draw'],
        action: 'Pick up your pencil.',
        starterType: 'prepare_gear',
      ),
      StarterRule(
        keywords: ['sketch'],
        action: 'Open your sketchbook.',
        starterType: 'open_material',
      ),
      StarterRule(
        keywords: ['paint'],
        action: 'Set up your painting supplies.',
        starterType: 'prepare_gear',
      ),
      StarterRule(
        keywords: ['music', 'compose'],
        action: 'Open your music software.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['video', 'edit'],
        action: 'Open your video editor.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['take', 'photo'],
        action: 'Open your camera.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['photo'],
        action: 'Open your photo editor.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['create'],
        action: 'Open your creative tool.',
        starterType: 'open_tool',
      ),
    ],

    // ─── Personal ──────────────────────────────────────
    TaskCategory.personal: [
      StarterRule(
        keywords: ['meditate'],
        action: 'Sit down and close your eyes.',
        starterType: 'micro_action',
      ),
      StarterRule(
        keywords: ['cook'],
        action: 'Open the recipe.',
        starterType: 'open_material',
      ),
      StarterRule(
        keywords: ['meal'],
        action: 'Open the recipe.',
        starterType: 'open_material',
      ),
      StarterRule(
        keywords: ['read'],
        action: 'Pick up the book.',
        starterType: 'prepare_gear',
      ),
      StarterRule(
        keywords: ['grocery'],
        action: 'Open your shopping list.',
        starterType: 'open_material',
      ),
      StarterRule(
        keywords: ['shop'],
        action: 'Open your shopping list.',
        starterType: 'open_material',
      ),
      StarterRule(
        keywords: ['buy'],
        action: 'Open your shopping list.',
        starterType: 'open_material',
      ),
      StarterRule(
        keywords: ['pack'],
        action: 'Get your bag out.',
        starterType: 'prepare_gear',
      ),
      StarterRule(
        keywords: ['resume'],
        action: 'Open your resume document.',
        starterType: 'open_document',
      ),
      StarterRule(
        keywords: ['cv'],
        action: 'Open your resume document.',
        starterType: 'open_document',
      ),
      StarterRule(
        keywords: ['interview'],
        action: 'Open the job description.',
        starterType: 'open_material',
      ),
      StarterRule(
        keywords: ['apply'],
        action: 'Open the application page.',
        starterType: 'open_tool',
      ),
      StarterRule(
        keywords: ['presentation'],
        action: 'Open your presentation software.',
        starterType: 'open_tool',
      ),
    ],
  };

  /// Category-level fallback starters when no specific rule matches.
  static const Map<TaskCategory, StarterAction> categoryFallbacks = {
    TaskCategory.study: StarterAction(
      action: 'Open your study material.',
      starterType: 'open_material',
    ),
    TaskCategory.exercise: StarterAction(
      action: 'Put on your workout clothes.',
      starterType: 'prepare_gear',
    ),
    TaskCategory.cleaning: StarterAction(
      action: 'Pick up one thing that\'s out of place.',
      starterType: 'micro_action',
    ),
    TaskCategory.coding: StarterAction(
      action: 'Open your code editor.',
      starterType: 'open_tool',
    ),
    TaskCategory.writing: StarterAction(
      action: 'Open a blank document.',
      starterType: 'open_document',
    ),
    TaskCategory.communication: StarterAction(
      action: 'Open the app you need to respond in.',
      starterType: 'open_tool',
    ),
    TaskCategory.admin: StarterAction(
      action: 'Open the document you need to work on.',
      starterType: 'open_document',
    ),
    TaskCategory.creative: StarterAction(
      action: 'Open your creative tool.',
      starterType: 'open_tool',
    ),
    TaskCategory.personal: StarterAction(
      action: 'Get the first thing you need.',
      starterType: 'prepare_gear',
    ),
    TaskCategory.unknown: StarterAction.fallback,
  };

  /// The first rule in [category] that fits the task.
  static StarterAction? findMatch(String rawTask, TaskCategory category) {
    final rule = _matches(rawTask, category).firstOrNull;
    if (rule == null) return null;
    return StarterAction(
      action: rule.action,
      starterType: rule.starterType,
      confidence: 0.9,
      isFromAI: false,
    );
  }

  /// Every step that fits the task, best first.
  static List<String> allMatches(String rawTask, TaskCategory category) =>
      [for (final rule in _matches(rawTask, category)) rule.action];

  static Iterable<StarterRule> _matches(String rawTask, TaskCategory category) {
    final task = KeywordMatcher(rawTask);
    return (rules[category] ?? const []).where((rule) => rule.keywords.every(task.contains));
  }
}
