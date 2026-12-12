import 'dart:math';

import 'models.dart';

class MathProblem {
  final MathOp op;
  final int a;
  final int b;
  final int answer;
  const MathProblem(this.op, this.a, this.b, this.answer);

  String get equation => switch (op) {
        MathOp.count => '',
        MathOp.add => '$a + $b',
        MathOp.subtract => '$a − $b',
        MathOp.multiply => '$a × $b',
        MathOp.divide => '$a ÷ $b',
      };
}

/// Makes a problem that always has a whole, non-negative answer.
/// For add/subtract [max] is the biggest number used; for
/// multiply/divide it is the most groups and the most per group.
MathProblem makeProblem(MathOp op, int max, Random r) {
  switch (op) {
    case MathOp.count:
      final n = 1 + r.nextInt(max);
      return MathProblem(op, n, 0, n);
    case MathOp.add:
      final total = 2 + r.nextInt(max - 1); // 2..max
      final a = 1 + r.nextInt(total - 1); // 1..total-1
      return MathProblem(op, a, total - a, total);
    case MathOp.subtract:
      final a = 2 + r.nextInt(max - 1); // 2..max
      final b = 1 + r.nextInt(a - 1); // 1..a-1
      return MathProblem(op, a, b, a - b);
    case MathOp.multiply:
      final groups = 2 + r.nextInt(max - 1); // 2..max
      final each = 1 + r.nextInt(max); // 1..max
      return MathProblem(op, groups, each, groups * each);
    case MathOp.divide:
      final plates = 2 + r.nextInt(max - 1);
      final each = 1 + r.nextInt(max);
      return MathProblem(op, plates * each, plates, each);
  }
}

/// Three different answer buttons, one of them correct.
List<int> makeOptions(int answer, Random r) {
  final options = <int>{answer};
  var guard = 0;
  while (options.length < 3 && guard++ < 50) {
    final c = answer + r.nextInt(7) - 3;
    if (c >= 0) options.add(c);
  }
  var extra = answer + 4;
  while (options.length < 3) {
    options.add(extra++);
  }
  return options.toList()..shuffle(r);
}
