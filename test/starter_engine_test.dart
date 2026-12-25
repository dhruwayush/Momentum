import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/engine/classifier/task_classifier.dart';
import 'package:momentum/engine/generator/starter_generator.dart';
import 'package:momentum/engine/validator/starter_validator.dart';
import 'package:momentum/types/index.dart';

Future<String> starterFor(String task) async => (await StarterGenerator().generate(task)).action;

Future<List<String>> shrinkAll(String action) async {
  final generator = StarterGenerator();
  final steps = <String>[];
  while (!StarterGenerator.isSmallest(action)) {
    action = (await generator.makeSmaller(currentAction: action)).action;
    steps.add(action);
    if (steps.length > 10) fail('Never reached the smallest step: $steps');
  }
  return steps;
}

void main() {
  group('suggestions', () {
    const expected = {
      // The home screen presets
      'Study chapter notes': 'Open your study material.',
      'Draft email outline': 'Open a blank document and write the title.',
      'Clear desk clutter': 'Pick up one thing that\'s out of place.',
      'Fix single unit test': 'Open the test file.',
      // Ambiguous words give way to clearer ones
      'run unit tests': 'Open the test file.',
      'review pull request': 'Open the pull request.',
      'pay phone bill': 'Open your banking app.',
      'edit video': 'Open your video editor.',
      'play guitar': 'Pick up your guitar.',
      'write my resume': 'Open your resume document.',
      'read research paper': 'Open your research document.',
      'read an article': 'Open what you need to read.',
      'book a doctor appointment': 'Open your calendar.',
      'commit to going to the gym': 'Pack your gym bag.',
      // Word endings
      'studying math': 'Open your mathematics notes.',
      'go running': 'Put on your running shoes.',
      'cooking dinner': 'Open the recipe.',
      'file taxes': 'Open your tax documents.',
      'do 20 push-ups': 'Get into pushup position.',
      // Rules that used to need two alternatives at once
      'update my cv': 'Open your resume document.',
      'buy groceries': 'Open your shopping list.',
      // Specific starters instead of a vague fallback
      'finish project report': 'Open the report document.',
      'update the documentation': 'Open the document.',
      'take out the trash': 'Pick up the trash bag.',
      'prepare for interview': 'Open the job description.',
      'text back Sam': 'Open the messaging app.',
      // Still right
      'go for a run': 'Put on your running shoes.',
      'run 5k': 'Put on your running shoes.',
      'call mom': 'Open your phone app.',
      'clean my room': 'Pick up five things from the floor.',
      'read a book': 'Pick up the book.',
      'write an email to my boss': 'Open your email composer.',
      'prepare presentation': 'Open your presentation software.',
    };
    expected.forEach((task, starter) {
      test('"$task" → $starter', () async => expect(await starterFor(task), starter));
    });

    test('a word that depends on context does not decide alone', () {
      for (final task in ['run errands', 'play chess', 'push the sofa', 'phone broke']) {
        expect(TaskClassifier.classify(task), TaskCategory.unknown, reason: task);
      }
    });

    test('words that only look alike do not match', () {
      for (final task in ['reach the summit', 'contest entry', 'pressing issue']) {
        expect(TaskClassifier.classify(task), TaskCategory.unknown, reason: task);
      }
    });

    test('tasks in other scripts reach the AI', () async {
      String? asked;
      final generator = StarterGenerator(aiGenerator: (task, _) async {
        asked = task;
        return const StarterAction(action: 'किताब खोलो');
      });
      await generator.generate('पढ़ाई करनी है');
      expect(asked, 'पढ़ाई करनी है');
    });
  });

  group('validator', () {
    String validated(String action) =>
        StarterValidator.validate(StarterAction(action: action)).action;

    test('keeps large words that are not the instruction', () {
      expect(validated('Open the complete guide'), 'Open the complete guide.');
    });

    test('turns a whole task into opening it', () {
      expect(validated('Finish the entire essay'), 'Open the essay.');
      expect(validated('Study Chapter 4'), 'Open Chapter 4.');
    });
  });

  group('smaller steps', () {
    test('stay on the task first, then get smaller each time', () async {
      expect(await shrinkAll('Open your study material.'), [
        'Find your study material.',
        'Stand up from where you are.',
        'Put your phone down for a moment.',
        'Take one deep breath.',
        'Count slowly to three.',
      ]);
    });

    const firstSteps = {
      'Put on your running shoes.': 'Find your running shoes.',
      'Pick up five things from the floor.': 'Pick up one thing from the floor.',
      'Open a blank document and write the title.': 'Open a blank document.',
      'Put one dish in the sink.': 'Find one dish.',
      'Sit down and close your eyes.': 'Sit down.',
      'Sit down.': 'Put your phone down for a moment.',
      'Take 3 slow deep breaths right now.': 'Take one deep breath.',
    };
    firstSteps.forEach((action, smaller) {
      test('"$action" → $smaller', () async => expect((await shrinkAll(action)).first, smaller));
    });

    test('never repeat a step', () async {
      for (final task in ['study', 'clean', 'tidy', 'yoga', 'stretch', 'meditate', 'debug', 'pack']) {
        final first = await starterFor(task);
        final steps = [first, ...await shrinkAll(first)];
        expect(steps.toSet(), hasLength(steps.length), reason: '$steps');
      }
    });

    test('ask the AI about the action and the task', () async {
      final generator = StarterGenerator(
        aiShrinker: (action, task) async => StarterAction(action: 'Touch it: $action $task'),
      );
      final smaller = await generator.makeSmaller(currentAction: 'Open it.', rawTask: 'Taxes');
      expect(smaller.action, 'Touch it: Open it. Taxes.');
    });

    test('ignore AI replies that are vague or change nothing', () async {
      for (final reply in ['Think about it', 'Open your notes.']) {
        final generator = StarterGenerator(
          aiShrinker: (_, __) async => StarterAction(action: reply),
        );
        final smaller = await generator.makeSmaller(currentAction: 'Open your notes.');
        expect(smaller.action, 'Find your notes.', reason: reply);
      }
    });
  });
}
