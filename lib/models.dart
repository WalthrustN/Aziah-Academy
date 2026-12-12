import 'package:flutter/material.dart';

/// One answer button. [slot] is an image file name in assets/images
/// (without .png); [emoji] is shown when that file doesn't exist yet.
class Choice {
  final String label;
  final String? emoji;
  final String? slot;
  const Choice(this.label, {this.emoji, this.slot});
}

class QuizItem {
  final String prompt;
  final String? bigText;
  final String? emoji;
  final String? slot;

  /// choices[0] is always the correct answer; they are shuffled on screen.
  final List<Choice> choices;
  final bool hideChoiceLabels;

  const QuizItem({
    required this.prompt,
    required this.choices,
    this.bigText,
    this.emoji,
    this.slot,
    this.hideChoiceLabels = false,
  });
}

enum MathOp { count, add, subtract, multiply, divide }

sealed class Level {
  final String id;
  final String title;
  final String goal;
  const Level({required this.id, required this.title, required this.goal});
}

class QuizLevel extends Level {
  final List<QuizItem> items;
  const QuizLevel({
    required super.id,
    required super.title,
    required super.goal,
    required this.items,
  });
}

class MathLevel extends Level {
  final MathOp op;
  final int max;
  const MathLevel({
    required super.id,
    required super.title,
    required super.goal,
    required this.op,
    required this.max,
  });
}

class ComingSoonLevel extends Level {
  const ComingSoonLevel({
    required super.id,
    required super.title,
    required super.goal,
  });
}

class Subject {
  final String id;
  final String name;
  final String emoji;
  final Color color;
  final List<Level> levels;
  const Subject({
    required this.id,
    required this.name,
    required this.emoji,
    required this.color,
    required this.levels,
  });
}
