import 'dart:math';

import 'package:flutter/material.dart';

import '../math_problems.dart';
import '../models.dart';
import '../progress.dart';
import '../widgets/round_result.dart';
import '../widgets/slot_image.dart';

/// Things that get counted. Add apple.png, cookie.png etc. to
/// assets/images to use your own pictures.
const _things = [
  ('apple', 'apples', '🍎'),
  ('cookie', 'cookies', '🍪'),
  ('star', 'stars', '⭐'),
  ('strawberry', 'strawberries', '🍓'),
  ('ball', 'balls', '⚽'),
  ('duck', 'ducks', '🦆'),
];

class MathScreen extends StatefulWidget {
  final Subject subject;
  final int index;
  final MathLevel level;

  const MathScreen({
    super.key,
    required this.subject,
    required this.index,
    required this.level,
  });

  @override
  State<MathScreen> createState() => _MathScreenState();
}

class _MathScreenState extends State<MathScreen> {
  static const roundSize = 5;
  final _rng = Random();

  late MathProblem _p;
  late List<int> _options;
  late (String, String, String) _thing;
  int _q = 0;
  int _firstTry = 0;
  bool _missed = false;
  bool _solved = false;
  int? _wrong;
  bool _done = false;
  int _stars = 0;

  @override
  void initState() {
    super.initState();
    _start();
  }

  void _start() {
    _q = 0;
    _firstTry = 0;
    _done = false;
    _next();
  }

  void _next() {
    _p = makeProblem(widget.level.op, widget.level.max, _rng);
    _options = makeOptions(_p.answer, _rng);
    _thing = _things[_rng.nextInt(_things.length)];
    _missed = false;
    _solved = false;
    _wrong = null;
  }

  Future<void> _tap(int value) async {
    if (_solved) return;
    if (value != _p.answer) {
      setState(() {
        _missed = true;
        _wrong = value;
      });
      return;
    }
    setState(() {
      _solved = true;
      if (!_missed) _firstTry++;
    });
    await Future<void>.delayed(const Duration(milliseconds: 1600));
    if (!mounted) return;
    setState(() {
      if (_q + 1 >= roundSize) {
        _stars = starsFor(_firstTry, roundSize);
        _done = true;
        Progress.instance.recordStars(widget.level.id, _stars);
      } else {
        _q++;
        _next();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.level.title),
        backgroundColor: widget.subject.color,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: _done
            ? RoundResult(
                subject: widget.subject,
                index: widget.index,
                stars: _stars,
                onReplay: () => setState(_start),
              )
            : _question(context),
      ),
    );
  }

  String get _prompt {
    final plural = _thing.$2;
    return switch (_p.op) {
      MathOp.count => 'How many $plural can you count?',
      MathOp.add => 'Put them together. How many $plural altogether?',
      MathOp.subtract => '${_p.b} ${_p.b == 1 ? _thing.$1 : plural} go away. How many are left?',
      MathOp.multiply => '${_p.a} groups of ${_p.b}. How many $plural altogether?',
      MathOp.divide => 'Share ${_p.a} $plural fairly onto ${_p.b} plates. How many on each plate?',
    };
  }

  Widget _question(BuildContext context) {
    final eq = _p.equation;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Column(
            children: [
              LinearProgressIndicator(
                value: _q / roundSize,
                minHeight: 10,
                borderRadius: BorderRadius.circular(5),
              ),
              const SizedBox(height: 20),
              Text(
                _prompt,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 20),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                child: KeyedSubtree(
                  key: ValueKey('$_q-$_solved'),
                  child: _visual(),
                ),
              ),
              const SizedBox(height: 20),
              if (eq.isNotEmpty)
                Text(
                  '$eq = ${_solved ? _p.answer : '?'}',
                  style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
                ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 16,
                runSpacing: 16,
                alignment: WrapAlignment.center,
                children: [for (final o in _options) _numberButton(o)],
              ),
              const SizedBox(height: 16),
              Text(
                _solved ? '⭐ Well done!' : (_wrong != null ? 'Try again! Count them.' : ''),
                style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }

  double get _size {
    final biggest = max(_p.a, _p.answer);
    if (biggest > 12) return 34;
    if (biggest > 6) return 42;
    return 54;
  }

  /// A cluster of [n] objects; the last [faded] of them are crossed out.
  Widget _group(int n, {int faded = 0}) {
    final s = _size;
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: 5 * (s + 6)),
      child: Wrap(
        spacing: 6,
        runSpacing: 6,
        alignment: WrapAlignment.center,
        children: [
          for (var i = 0; i < n; i++)
            i >= n - faded
                ? Stack(
                    alignment: Alignment.center,
                    children: [
                      Opacity(
                        opacity: 0.25,
                        child: SlotImage(slot: _thing.$1, emoji: _thing.$3, size: s),
                      ),
                      Icon(Icons.close, color: Colors.red, size: s),
                    ],
                  )
                : SlotImage(slot: _thing.$1, emoji: _thing.$3, size: s),
        ],
      ),
    );
  }

  Widget _box(Widget child, {Color? color}) => Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: color ?? Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: widget.subject.color, width: 3),
        ),
        child: child,
      );

  Widget _plate(Widget child) => Container(
        padding: const EdgeInsets.all(14),
        constraints: const BoxConstraints(minWidth: 90, minHeight: 90),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey.shade400, width: 3),
        ),
        child: Center(child: child),
      );

  Widget _row(List<Widget> children) => Wrap(
        spacing: 12,
        runSpacing: 12,
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: children,
      );

  Widget _sign(String s) =>
      Text(s, style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold));

  Widget _visual() {
    final p = _p;
    switch (p.op) {
      case MathOp.count:
        return _box(_group(p.a));
      case MathOp.add:
        return _solved
            ? _box(_group(p.answer), color: Colors.green.shade50)
            : _row([_box(_group(p.a)), _sign('+'), _box(_group(p.b))]);
      case MathOp.subtract:
        return _solved
            ? _box(_group(p.answer), color: Colors.green.shade50)
            : _box(_group(p.a, faded: p.b));
      case MathOp.multiply:
        return _row([for (var i = 0; i < p.a; i++) _box(_group(p.b))]);
      case MathOp.divide:
        if (_solved) {
          return _row([for (var i = 0; i < p.b; i++) _plate(_group(p.answer))]);
        }
        return Column(
          children: [
            _box(_group(p.a)),
            const SizedBox(height: 16),
            _row([
              for (var i = 0; i < p.b; i++)
                _plate(const SlotImage(slot: 'plate', emoji: '🍽️', size: 40)),
            ]),
          ],
        );
    }
  }

  Widget _numberButton(int value) {
    final isCorrect = _solved && value == _p.answer;
    final isWrong = !_solved && value == _wrong;
    return Material(
      color: isCorrect
          ? Colors.green.shade300
          : isWrong
              ? Colors.red.shade100
              : Colors.white,
      elevation: 3,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => _tap(value),
        child: SizedBox(
          width: 100,
          height: 100,
          child: Center(
            child: Text(
              '$value',
              style: const TextStyle(fontSize: 44, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
}
