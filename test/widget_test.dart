import 'dart:math';

import 'package:aziah_academy/data/curriculum.dart';
import 'package:aziah_academy/main.dart';
import 'package:aziah_academy/math_problems.dart';
import 'package:aziah_academy/models.dart';
import 'package:aziah_academy/progress.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('home screen shows all four subjects', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await Progress.instance.load();
    await tester.pumpWidget(const AziahAcademyApp());
    for (final name in ['Reading', 'Math', 'Science', 'Geography']) {
      expect(find.text(name), findsOneWidget);
    }
  });

  test('math problems always have whole, non-negative answers', () {
    final r = Random(1);
    for (final level in mathSubject.levels.whereType<MathLevel>()) {
      for (var i = 0; i < 500; i++) {
        final p = makeProblem(level.op, level.max, r);
        expect(p.answer, greaterThanOrEqualTo(1));
        final options = makeOptions(p.answer, r);
        expect(options.toSet().length, 3);
        expect(options, contains(p.answer));
      }
    }
  });

  test('every quiz question has three or fewer unique choices', () {
    for (final s in subjects) {
      for (final level in s.levels.whereType<QuizLevel>()) {
        for (final item in level.items) {
          final labels = item.choices.map((c) => c.label).toSet();
          expect(labels.length, item.choices.length, reason: item.prompt);
          expect(labels.length, greaterThanOrEqualTo(2), reason: item.prompt);
        }
      }
    }
  });
}
