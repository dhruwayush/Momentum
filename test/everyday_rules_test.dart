import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/engine/generator/starter_generator.dart';
import 'package:momentum/types/index.dart';

import 'helpers.dart';

void main() {
  const expected = {
    // Going places
    'going out': 'Put on your shoes.',
    'Going Out!!': 'Put on your shoes.',
    'go out with friends': 'Put on your shoes.',
    'leave the house': 'Put on your shoes.',
    'go to work': 'Put on your shoes.',
    'go to the bank': 'Put on your shoes.',
    'run errands': 'Put on your shoes.',
    'go to a party': 'Take out the clothes you will wear.',
    'going to the dentist': 'Find the clinic\'s phone number.',
    'driving': 'Pick up your car keys.',
    // Looking after yourself
    'get out of bed': 'Sit up and put your feet on the floor.',
    'wake up early': 'Set one alarm for the morning.',
    'go to bed': 'Turn off one light.',
    'take a shower': 'Turn on the shower.',
    'brush my teeth': 'Pick up your toothbrush.',
    'eat breakfast': 'Open the fridge.',
    'stop scrolling': 'Put your phone face down.',
    'stop smoking': 'Take one deep breath.',
    // Home and paperwork
    'make the bed': 'Pull up the blanket.',
    'chores': 'Pick up one thing that\'s out of place.',
    'water the plants': 'Fill the watering can.',
    'fix the bathroom sink': 'Get out one tool you need.',
    'clean the litter box': 'Pick up the litter scoop.',
    'renew passport': 'Find your passport.',
    'water bill': 'Open your banking app.',
    // People
    'talk to my boss': 'Write down the first sentence you want to say.',
    'birthday gift': 'Write down one gift idea.',
    // Work and planning
    'work': 'Open the first file you need.',
    'plan my week': 'Write down one thing that needs to happen.',
    'get my life together': 'Write down one thing on your mind.',
    // Broad words give way to clearer ones
    'work on my essay': 'Open a blank document.',
    'work out': 'Put on your workout clothes.',
    'write about going out': 'Open a blank document.',
    'going out to buy milk': 'Open your shopping list.',
    'train for a marathon': 'Put on your running shoes.',
    'stop by the store': 'Put on your shoes.',
    'return to work': 'Put on your shoes.',
    'tax return': 'Open your tax documents.',
    'meet the deadline': 'Open the first file you need.',
    'present my project': 'Write down the first sentence you want to say.',
    // The first word decides
    'call the gym': 'Open your phone app.',
    'cancel gym membership': 'Find out where to cancel it.',
  };
  expected.forEach((task, starter) {
    test('"$task" → $starter', () async {
      expect((await StarterGenerator().generate(task)).action, starter);
    });
  });

  test('an unknown task gets a first step that suits anything', () async {
    expect((await StarterGenerator().generate('xyzzy')).action, 'Get one thing you need for this.');
  });

  test('Gemini goes first when it is set up', () async {
    final generator = StarterGenerator(
      aiGenerator: (_, __) async => const StarterAction(action: 'Text Sam that you are coming.'),
    );
    expect((await generator.generate('going out')).action, 'Text Sam that you are coming.');
  });

  test('everyday steps can be made smaller', () async {
    Future<String> smaller(String action) async =>
        (await StarterGenerator().makeSmaller(currentAction: action)).action;
    expect(await smaller('Put on your shoes.'), 'Find your shoes.');
    expect(await smaller('Write down one gift idea.'), 'Pick up a pen.');
    expect(await smaller('Get out a bucket.'), 'Find a bucket.');
    expect(await smaller('Open the fridge.'), 'Stand up from where you are.');
  });

  testWidgets('"going out" shows a fitting first step in the app', (tester) async {
    await launchApp(tester);
    await tester.enterText(find.byType(TextField), 'going out');
    await tapText(tester, 'JUST START');
    expect(find.text('Put on your shoes.'), findsOneWidget);
  });
}
