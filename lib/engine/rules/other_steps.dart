/// Other first steps to offer when the user turns one down.
class OtherSteps {
  OtherSteps._();

  /// Steps that serve the same purpose, by the step that was suggested.
  static const Map<String, List<String>> similar = {
    // Going out
    'Put on your shoes.': ['Pick up your keys.', 'Put on your jacket.', 'Open the front door.'],
    'Take out the clothes you will wear.': ['Turn on the shower.', 'Put on your shoes.'],
    'Pick up your car keys.': ['Put on your shoes.', 'Look up the way there.'],
    'Pick up your keys.': ['Put on your shoes.'],
    'Pick up your helmet.': ['Put on your shoes.', 'Check your tyres.'],
    'Find the clinic\'s phone number.': ['Put on your shoes.', 'Write down what you want to ask.'],
    'Find the number for your hairdresser.': ['Save a photo of a haircut you like.', 'Put on your shoes.'],

    // Getting up, resting and looking after yourself
    'Sit up and put your feet on the floor.': ['Open the curtains.', 'Drink some water.', 'Take the blanket off.'],
    'Turn off one light.': ['Put your phone on the charger.', 'Brush your teeth.'],
    'Set one alarm for the morning.': ['Put your phone on the charger.', 'Turn off one light.'],
    'Sit down somewhere quiet.': ['Put your phone in another room.', 'Close your eyes for a moment.'],
    'Turn on the shower.': ['Get a towel.', 'Walk to the bathroom.'],
    'Turn on the tap.': ['Get a towel.', 'Walk to the bathroom.'],
    'Pick up your toothbrush.': ['Walk to the bathroom.', 'Take the cap off the toothpaste.'],
    'Get a glass of water.': ['Walk to the kitchen.'],
    'Open the fridge.': ['Get out a plate.', 'Drink some water.'],
    'Put your phone face down.': ['Put your phone in another room.', 'Close one app.'],
    'Take one deep breath.': ['Drink some water.', 'Walk to another room.'],

    // Home
    'Pull up the blanket.': ['Put one pillow in its place.'],
    'Get out one tool you need.': ['Take a photo of what is broken.', 'Look up one short video about it.'],
    'Pick up one thing that\'s out of place.': [
      'Throw away one thing.',
      'Put one cup in the sink.',
      'Get a trash bag.',
    ],
    'Pick up five things from the floor.': ['Get a trash bag.', 'Open the window.', 'Clear one chair.'],
    'Put one piece of clothing in the hamper.': ['Get the laundry basket.', 'Open the washing machine.'],
    'Wash one dish.': ['Turn on the tap.', 'Put one dish in the sink.'],
    'Put one dish in the sink.': ['Wipe one surface.', 'Throw away one thing.'],
    'Pick up the trash bag.': ['Get a new trash bag.', 'Put on your shoes.'],

    // People
    'Write down the first sentence you want to say.': ['Open your messages.', 'Ask when they have time to talk.'],
    'Write down one gift idea.': ['Look at your last messages with them.', 'Write down one thing they like.'],
    'Open your phone app.': ['Find their number.', 'Write down what you want to say.'],
    'Open the messaging app.': ['Type just "Hi".', 'Read their last message.'],
    'Open your email.': ['Type just the subject line.', 'Close every other tab.'],

    // Work, study and paperwork
    'Open the first file you need.': ['Clear one thing off your desk.', 'Close every tab you don\'t need.'],
    'Open your study material.': ['Get a pen and paper.', 'Read just the first heading.', 'Clear your desk.'],
    'Open a blank document.': ['Write one bad sentence.', 'Write just the title.'],
    'Open your code editor.': ['Open the last file you changed.', 'Close every tab you don\'t need.'],
    'Open your banking app.': ['Find the latest bill.', 'Write down the amount.'],
    'Open the document you need to work on.': ['Get a pen.', 'Put the papers in one pile.'],
    'Open your resume document.': ['Write down your last job title.', 'Find your old resume.'],
    'Write down one thing that needs to happen.': ['Open your calendar.', 'Get a pen and paper.'],
    'Write down one thing on your mind.': ['Drink some water.', 'Pick up one thing that\'s out of place.'],

    // Exercise and making things
    'Put on your workout clothes.': ['Fill a water bottle.', 'Stand up and touch your toes.', 'Put on one song.'],
    'Put on your running shoes.': ['Fill a water bottle.', 'Put on your running clothes.', 'Open the front door.'],
    'Pack your gym bag.': ['Put on your workout clothes.', 'Fill a water bottle.'],
    'Open your creative tool.': ['Get a pen and paper.', 'Make one rough mark.'],
    'Open the recipe.': ['Get out one pan.', 'Wash your hands.', 'Open the fridge.'],
    'Open your shopping list.': ['Write down one thing to buy.', 'Get your bag.'],
  };

  /// Steps that suit any task.
  static const List<String> forAnything = [
    'Get one thing you need for this.',
    'Go to where you will do this.',
    'Write down the very first thing to do.',
    'Clear a small space to start.',
  ];
}
