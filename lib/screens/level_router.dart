import 'package:flutter/material.dart';

import '../models.dart';
import 'math_screen.dart';
import 'quiz_screen.dart';

void openLevel(BuildContext context, Subject subject, int index,
    {bool replace = false}) {
  final level = subject.levels[index];
  final Widget? screen = switch (level) {
    QuizLevel l => QuizScreen(subject: subject, index: index, level: l),
    MathLevel l => MathScreen(subject: subject, index: index, level: l),
    ComingSoonLevel _ => null,
  };
  if (screen == null) {
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Coming soon!')));
    return;
  }
  final route = MaterialPageRoute<void>(builder: (_) => screen);
  if (replace) {
    Navigator.of(context).pushReplacement(route);
  } else {
    Navigator.of(context).push(route);
  }
}
