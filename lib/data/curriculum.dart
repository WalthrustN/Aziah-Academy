import 'package:flutter/material.dart';

import '../models.dart';
import '../widgets/slot_image.dart';

/// Every subject and level in the app. To add content, add items here.
final List<Subject> subjects = [reading, mathSubject, science, geography];

// ---------------------------------------------------------------- helpers

/// Picks [n] distractors from [pool] that differ from pool[i].
List<String> _others(List<String> pool, int i, int n) {
  final out = <String>[];
  for (var j = 1; j < pool.length && out.length < n; j++) {
    final c = pool[(i + j) % pool.length];
    if (c != pool[i] && !out.contains(c)) out.add(c);
  }
  return out;
}

/// Builds "look at the picture, pick the answer" questions.
/// Each entry is (name, emoji, answer). The picture slot is the slugged name.
List<QuizItem> _quiz(
  List<(String, String, String)> data,
  String Function(String name) prompt, {
  List<String>? answerPool,
}) {
  final pool = answerPool ?? data.map((d) => d.$3).toSet().toList();
  return [
    for (final (name, emoji, answer) in data)
      QuizItem(
        prompt: prompt(name),
        emoji: emoji,
        slot: slug(name),
        choices: [
          Choice(answer),
          ..._others(pool, pool.indexOf(answer), 2).map((s) => Choice(s)),
        ],
      ),
  ];
}

/// Builds "here's a word, pick the picture" questions.
List<QuizItem> _pickPicture(
  List<(String, String)> words,
  String prompt,
  String Function(String word) shown,
) {
  final names = words.map((w) => w.$1).toList();
  final emojiOf = {for (final w in words) w.$1: w.$2};
  Choice pic(String w) => Choice(w, emoji: emojiOf[w], slot: slug(w));
  return [
    for (var i = 0; i < words.length; i++)
      QuizItem(
        prompt: prompt,
        bigText: shown(words[i].$1),
        hideChoiceLabels: true,
        choices: [pic(names[i]), ..._others(names, i, 2).map(pic)],
      ),
  ];
}

// ---------------------------------------------------------------- reading
// Follows the Read Write Inc. groups from Aziah's school sheet.

const _cvcWords = [
  ('cat', '🐈'), ('dog', '🐕'), ('sun', '☀️'), ('pig', '🐷'), ('hat', '🎩'),
  ('bus', '🚌'), ('bed', '🛏️'), ('cup', '☕'), ('fox', '🦊'), ('hen', '🐔'),
];

final reading = Subject(
  id: 'reading',
  name: 'Reading',
  emoji: '📖',
  color: const Color(0xFFE91E63),
  levels: [
    QuizLevel(
      id: 'read_a',
      title: 'Group A: First sounds',
      goal: 'Know the first 16 speed sounds',
      items: _quiz(
        const [
          ('moon', '🌙', 'm'), ('apple', '🍎', 'a'), ('snake', '🐍', 's'),
          ('dog', '🐕', 'd'), ('tiger', '🐯', 't'), ('insect', '🐛', 'i'),
          ('nose', '👃', 'n'), ('pig', '🐷', 'p'), ('goat', '🐐', 'g'),
          ('octopus', '🐙', 'o'), ('cat', '🐈', 'c'), ('kite', '🪁', 'k'),
          ('umbrella', '☂️', 'u'), ('ball', '⚽', 'b'), ('fish', '🐟', 'f'),
          ('egg', '🥚', 'e'),
        ],
        (w) => 'What sound does "$w" start with?',
      ),
    ),
    QuizLevel(
      id: 'read_b',
      title: 'Group B: More sounds + blending',
      goal: 'Know 26 speed sounds and blend sounds into words',
      items: [
        ..._quiz(
          const [
            ('leg', '🦵', 'l'), ('hat', '🎩', 'h'), ('sheep', '🐑', 'sh'),
            ('rabbit', '🐇', 'r'), ('juice', '🧃', 'j'), ('van', '🚐', 'v'),
            ('yo-yo', '🪀', 'y'), ('web', '🕸️', 'w'), ('thumb', '👍', 'th'),
            ('zebra', '🦓', 'z'),
          ],
          (w) => 'What sound does "$w" start with?',
        ),
        ..._pickPicture(
          _cvcWords,
          'Say the sounds, then blend them. Which picture is it?',
          (w) => w.split('').join(' – '),
        ),
      ],
    ),
    QuizLevel(
      id: 'read_c',
      title: 'Group C: Read CVC words',
      goal: 'Read words like s-a-d, sad with Fred Talk',
      items: _pickPicture(
        _cvcWords,
        'Fred Talk it, then read it. Which picture?',
        (w) => w,
      ),
    ),
    QuizLevel(
      id: 'read_ditty',
      title: 'Ditty: Special friends',
      goal: 'Spot sh, ch, th, qu, ng, nk in words',
      items: _quiz(
        const [
          ('ship', '🚢', 'sh'), ('fish', '🐟', 'sh'), ('chick', '🐥', 'ch'),
          ('cheese', '🧀', 'ch'), ('thumb', '👍', 'th'), ('bath', '🛁', 'th'),
          ('queen', '👸', 'qu'), ('ring', '💍', 'ng'), ('king', '🤴', 'ng'),
          ('drink', '🥤', 'nk'), ('wink', '😉', 'nk'),
        ],
        (w) => 'Which special friend is in "$w"?',
        answerPool: const ['sh', 'ch', 'th', 'qu', 'ng', 'nk'],
      ),
    ),
    const ComingSoonLevel(id: 'read_red', title: 'Red', goal: 'Read words with 4-5 sounds: stop, jump, stamp'),
    const ComingSoonLevel(id: 'read_green', title: 'Green', goal: 'Read familiar 3-5 sound words speedily'),
    const ComingSoonLevel(id: 'read_purple', title: 'Purple', goal: 'First Set 2 sounds: ay, ee, igh, ow, oo, oo'),
    const ComingSoonLevel(id: 'read_pink', title: 'Pink', goal: 'All Set 2 sounds, read 3-4 letter words speedily'),
    const ComingSoonLevel(id: 'read_orange', title: 'Orange', goal: 'Real and nonsense words with Set 2 sounds'),
    const ComingSoonLevel(id: 'read_yellow', title: 'Yellow', goal: 'Set 3 sounds: ea, oi, a-e, i-e, o-e, u-e'),
    const ComingSoonLevel(id: 'read_blue', title: 'Blue', goal: 'Read a passage at 70-80 words per minute'),
    const ComingSoonLevel(id: 'read_grey', title: 'Grey', goal: 'Read a passage at 80-90 words per minute'),
  ],
);

// ---------------------------------------------------------------- math

const mathSubject = Subject(
  id: 'math',
  name: 'Math',
  emoji: '🔢',
  color: Color(0xFF2196F3),
  levels: [
    MathLevel(id: 'math_count10', title: 'Counting to 10', goal: 'Count objects up to 10', op: MathOp.count, max: 10),
    MathLevel(id: 'math_add5', title: 'Adding within 5', goal: 'Put two groups together', op: MathOp.add, max: 5),
    MathLevel(id: 'math_add10', title: 'Adding within 10', goal: 'Add two groups up to 10', op: MathOp.add, max: 10),
    MathLevel(id: 'math_add20', title: 'Adding within 20', goal: 'Add two groups up to 20', op: MathOp.add, max: 20),
    MathLevel(id: 'math_sub5', title: 'Take away within 5', goal: 'How many are left?', op: MathOp.subtract, max: 5),
    MathLevel(id: 'math_sub10', title: 'Take away within 10', goal: 'Subtract up to 10', op: MathOp.subtract, max: 10),
    MathLevel(id: 'math_mul', title: 'Equal groups (×)', goal: 'Multiply by counting equal groups', op: MathOp.multiply, max: 4),
    MathLevel(id: 'math_div', title: 'Sharing fairly (÷)', goal: 'Divide by sharing onto plates', op: MathOp.divide, max: 4),
  ],
);

// ---------------------------------------------------------------- science

final science = Subject(
  id: 'science',
  name: 'Science',
  emoji: '🔬',
  color: const Color(0xFF4CAF50),
  levels: [
    QuizLevel(
      id: 'sci_babies',
      title: 'Animal babies',
      goal: 'Match animals to their babies',
      items: _quiz(
        const [
          ('cow', '🐄', 'calf'), ('dog', '🐕', 'puppy'), ('cat', '🐈', 'kitten'),
          ('sheep', '🐑', 'lamb'), ('hen', '🐔', 'chick'), ('horse', '🐎', 'foal'),
        ],
        (a) => 'What is a baby $a called?',
      ),
    ),
    QuizLevel(
      id: 'sci_float',
      title: 'Float or sink?',
      goal: 'Guess what floats and what sinks',
      items: _quiz(
        const [
          ('leaf', '🍃', 'Float'), ('rock', '🪨', 'Sink'), ('duck', '🦆', 'Float'),
          ('coin', '🪙', 'Sink'), ('key', '🔑', 'Sink'), ('apple', '🍎', 'Float'),
          ('boat', '⛵', 'Float'), ('spoon', '🥄', 'Sink'),
        ],
        (t) => 'Will the $t float or sink?',
      ),
    ),
    QuizLevel(
      id: 'sci_senses',
      title: 'My senses',
      goal: 'Know our five senses',
      items: _quiz(
        const [
          ('eyes', '👀', 'see'), ('ears', '👂', 'hear'), ('nose', '👃', 'smell'),
          ('tongue', '👅', 'taste'), ('hands', '✋', 'touch'),
        ],
        (p) => 'What do we do with our $p?',
      ),
    ),
    QuizLevel(
      id: 'sci_weather',
      title: 'Weather',
      goal: 'Name different kinds of weather',
      items: _quiz(
        const [
          ('sunny weather', '☀️', 'sunny'), ('rainy weather', '🌧️', 'rainy'),
          ('snowy weather', '❄️', 'snowy'), ('windy weather', '💨', 'windy'),
          ('cloudy weather', '☁️', 'cloudy'),
        ],
        (_) => 'What is the weather like?',
      ),
    ),
    const ComingSoonLevel(id: 'sci_plants', title: 'How plants grow', goal: 'Seeds, water, sunlight'),
  ],
);

// ---------------------------------------------------------------- geography

final geography = Subject(
  id: 'geography',
  name: 'Geography',
  emoji: '🌍',
  color: const Color(0xFFFF9800),
  levels: [
    QuizLevel(
      id: 'geo_landwater',
      title: 'Land or water?',
      goal: 'Tell land from water',
      items: _quiz(
        const [
          ('mountain', '🏔️', 'Land'), ('ocean', '🌊', 'Water'), ('desert', '🏜️', 'Land'),
          ('volcano', '🌋', 'Land'), ('forest', '🌲', 'Land'), ('island', '🏝️', 'Land'),
        ],
        (p) => 'Is a $p land or water?',
        answerPool: const ['Land', 'Water'],
      ),
    ),
    QuizLevel(
      id: 'geo_animals',
      title: 'Where do animals live?',
      goal: 'Learn the seven continents',
      items: _quiz(
        const [
          ('kangaroo', '🦘', 'Australia'), ('penguin', '🐧', 'Antarctica'),
          ('lion', '🦁', 'Africa'), ('panda', '🐼', 'Asia'),
          ('bison', '🦬', 'North America'), ('llama', '🦙', 'South America'),
          ('hedgehog', '🦔', 'Europe'),
        ],
        (a) => 'Which continent does the $a come from?',
      ),
    ),
    QuizLevel(
      id: 'geo_flags',
      title: 'Flags',
      goal: 'Know some countries by their flags',
      items: _quiz(
        const [
          ('flag of the United States', '🇺🇸', 'United States'),
          ('flag of the United Kingdom', '🇬🇧', 'United Kingdom'),
          ('flag of Jamaica', '🇯🇲', 'Jamaica'),
          ('flag of Canada', '🇨🇦', 'Canada'),
          ('flag of Japan', '🇯🇵', 'Japan'),
          ('flag of France', '🇫🇷', 'France'),
          ('flag of Brazil', '🇧🇷', 'Brazil'),
        ],
        (_) => 'Which country has this flag?',
      ),
    ),
    const ComingSoonLevel(id: 'geo_maps', title: 'Simple maps', goal: 'My room, my street, my town'),
  ],
);
