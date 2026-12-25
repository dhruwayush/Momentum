import '../../types/index.dart';
import '../classifier/keyword_matcher.dart';

/// First steps for everyday life: going out, looking after yourself, errands,
/// home and people. Used when no category rule fits the task.
class EverydayRules {
  EverydayRules._();

  /// The first rule with a match wins, so special cases come before general
  /// ones. "make + bed" needs both, in any order.
  static const List<(List<String>, String)> _rules = [
    // ─── Would be misread further down ─────────────────
    (['stop by', 'return + work', 'back to work'], 'Put on your shoes.'),
    (['deadline'], 'Open the first file you need.'),
    (['relationship', 'marriage'], 'Write down the first sentence you want to say.'),
    (['marathon', 'train for'], 'Put on your running shoes.'),

    // ─── Quitting and focusing ─────────────────────────
    (['scroll', 'social media', 'screen time', 'get off + phone', 'procrastinate', 'productive', 'focus',
        'concentrate'], 'Put your phone face down.'),
    (['drink less', 'alcohol'], 'Get a glass of water.'),
    (['quit job', 'quit + job', 'resign'], 'Write down the first sentence you want to say.'),
    (['stop', 'quit', 'give up', 'cut down', 'fear', 'scared', 'afraid'], 'Take one deep breath.'),

    // ─── Getting up and sleeping ───────────────────────
    (['wake + early', 'get up early', 'alarm'], 'Set one alarm for the morning.'),
    (['get out + bed', 'wake', 'get up', 'get off + couch', 'get off + sofa'], 'Sit up and put your feet on the floor.'),
    (['make + bed'], 'Pull up the blanket.'),
    (['sheet', 'bedding'], 'Take one pillow off the bed.'),
    (['nap', 'rest', 'relax', 'take a break'], 'Sit down somewhere quiet.'),
    (['go to bed', 'sleep', 'bedtime'], 'Turn off one light.'),

    // ─── Looking after yourself ────────────────────────
    (['wash + hair', 'shower'], 'Turn on the shower.'),
    (['bath', 'bathe', 'wash + face'], 'Turn on the tap.'),
    (['teeth', 'tooth', 'floss'], 'Pick up your toothbrush.'),
    (['shave'], 'Pick up your razor.'),
    (['haircut', 'hair cut', 'hairdresser', 'barber', 'salon'], 'Find the number for your hairdresser.'),
    (['hair'], 'Pick up your hairbrush.'),
    (['get dress', 'get ready', 'dress up', 'party', 'date night', 'go on a date', 'wedding'],
        'Take out the clothes you will wear.'),
    (['medicine', 'medication', 'pill', 'vitamin'], 'Get a glass of water.'),
    (['drink + water', 'hydrate'], 'Get a glass.'),
    (['pray', 'prayer'], 'Go somewhere quiet.'),

    // ─── Health visits ─────────────────────────────────
    (['dentist', 'doctor', 'clinic', 'hospital', 'therapy', 'therapist', 'checkup', 'check up',
        'blood test', 'vet', 'physio'], 'Find the clinic\'s phone number.'),

    // ─── Animals, plants and home ──────────────────────
    (['feed', 'dog food', 'cat food'], 'Pick up the food bowl.'),
    (['water + plant', 'water + garden', 'water + flower'], 'Fill the watering can.'),
    (['mow', 'lawn'], 'Put on your outdoor shoes.'),
    (['garden', 'weeding'], 'Put on your gardening gloves.'),
    (['wash + car', 'wash + bike'], 'Get out a bucket.'),
    (['car service', 'service + car', 'mechanic', 'oil change', 'fix + car', 'repair + car'],
        'Find the garage\'s phone number.'),
    (['bulb'], 'Get the new light bulb.'),
    (['computer', 'laptop'], 'Turn on your computer.'),
    (['update + phone', 'fix + phone', 'backup', 'back up', 'password'], 'Open your settings.'),
    (['install + app', 'update + app', 'download'], 'Open the app store.'),
    (['fix', 'repair', 'assemble', 'furniture', 'shelf'], 'Get out one tool you need.'),
    (['iron'], 'Take out the iron.'),
    (['fold', 'clothes', 'wardrobe', 'closet'], 'Pick up one piece of clothing.'),
    (['chore', 'housework'], 'Pick up one thing that\'s out of place.'),
    (['unpack', 'suitcase'], 'Open your suitcase.'),
    (['move house', 'move home', 'move out', 'move flat', 'move apartment'], 'Get out one empty box.'),

    // ─── Food ──────────────────────────────────────────
    (['go out + eat', 'go out + dinner', 'go out + lunch'], 'Put on your shoes.'),
    (['eat', 'breakfast', 'lunch', 'dinner', 'supper', 'snack', 'diet', 'fridge'], 'Open the fridge.'),

    // ─── Trips ─────────────────────────────────────────
    (['flight', 'hotel', 'train ticket', 'book + train', 'book + ticket', 'book + table', 'reservation'],
        'Open the booking site.'),
    (['trip', 'travel', 'vacation', 'holiday'], 'Open a map of where you want to go.'),

    // ─── People ────────────────────────────────────────
    (['wrap'], 'Get out the wrapping paper.'),
    (['gift', 'birthday'], 'Write down one gift idea.'),
    (['pick up + kid', 'pick up + child', 'pick up + children', 'drop off'], 'Pick up your keys.'),
    (['kid', 'child', 'children', 'baby', 'son', 'daughter'], 'Sit down next to them.'),
    (['apologize', 'apologise', 'sorry', 'break up', 'conversation', 'confront', 'talk', 'tell', 'ask',
        'say', 'speak', 'speech', 'present', 'complaint'], 'Write down the first sentence you want to say.'),
    (['invite', 'make friend', 'socialize', 'socialise', 'thank'], 'Open your messages.'),

    // ─── Parcels and paperwork ─────────────────────────
    (['return'], 'Find the item you are returning.'),
    (['parcel', 'package', 'post office'], 'Pick up the parcel.'),
    (['passport', 'visa'], 'Find your passport.'),
    (['license', 'licence'], 'Find your license.'),
    (['insurance'], 'Find your insurance papers.'),
    (['receipt', 'expense'], 'Pick up one receipt.'),
    (['subscription'], 'Open your account page.'),
    (['contract'], 'Open the contract.'),
    (['sell'], 'Take one photo of it.'),
    (['print', 'scan'], 'Turn on the printer.'),

    // ─── Going somewhere ───────────────────────────────
    (['ride'], 'Pick up your helmet.'),
    (['drive', 'commute'], 'Pick up your car keys.'),
    (['go out', 'go outside', 'go outdoors', 'get outside', 'get out', 'leave + house', 'leave + home',
        'leave the flat', 'hang out', 'meet', 'visit', 'errand', 'pick up', 'fresh air',
        'go to the', 'go to a', 'go to work', 'go to school', 'go to college', 'go to class',
        'go to church', 'go to office', 'go to market', 'go into town', 'park', 'beach', 'cinema'],
        'Put on your shoes.'),

    // ─── Money and work ────────────────────────────────
    (['find + apartment', 'find + flat', 'find + house', 'rent + apartment', 'rent + flat'],
        'Open a property site.'),
    (['bank', 'money', 'debt', 'loan', 'rent', 'bill'], 'Open your banking app.'),
    (['linkedin'], 'Open LinkedIn.'),
    (['job', 'career'], 'Open a job site.'),
    (['business', 'startup', 'podcast'], 'Write down your idea in one sentence.'),

    // ─── Hobbies ───────────────────────────────────────
    (['bike', 'bicycle', 'cycle'], 'Pick up your helmet.'),
    (['watch'], 'Open what you want to watch.'),
    (['video', 'vlog', 'picture'], 'Open your camera.'),
    (['dance', 'sing'], 'Put on one song.'),
    (['chess', 'board game', 'puzzle'], 'Set up the board.'),
    (['knit', 'crochet', 'sew'], 'Pick up your needle.'),

    // ─── Choosing ──────────────────────────────────────
    (['decide', 'decision', 'choose'], 'Write down your two best options.'),
  ];

  /// Words too broad to go against a clear category: "work on my essay" is
  /// writing, but "work" alone has nothing better.
  static const List<(List<String>, String)> _broadRules = [
    (['work', 'project', 'task'], 'Open the first file you need.'),
    (['plan', 'list', 'goal', 'schedule', 'prepare'], 'Write down one thing that needs to happen.'),
    (['everything', 'life', 'adult'], 'Write down one thing on your mind.'),
  ];

  /// First words that say what to do, whatever comes after them: "call the gym"
  /// is a call, not exercise.
  static const _firstWords = {
    'call': 'Open your phone app.',
    'cancel': 'Find out where to cancel it.',
  };

  static StarterAction? findByFirstWord(String rawTask) {
    final words = KeywordMatcher(rawTask).words;
    final action = words.isEmpty ? null : _firstWords[words.first];
    return action == null ? null : _starter(action);
  }

  static StarterAction? findMatch(String rawTask, TaskCategory category) {
    final action = _matches(rawTask, category).firstOrNull;
    return action == null ? null : _starter(action);
  }

  /// Every step that fits the task, best first.
  static List<String> allMatches(String rawTask, TaskCategory category) =>
      _matches(rawTask, category).toList();

  static Iterable<String> _matches(String rawTask, TaskCategory category) sync* {
    final task = KeywordMatcher(rawTask);
    final isUnclear = category == TaskCategory.unknown || category == TaskCategory.personal;
    for (final (triggers, action) in [..._rules, if (isUnclear) ..._broadRules]) {
      if (triggers.any((trigger) => trigger.split(' + ').every(task.contains))) yield action;
    }
  }

  static StarterAction _starter(String action) => StarterAction(
        action: action,
        starterType: 'everyday_rule',
        confidence: 0.8,
        isFromAI: false,
      );
}
