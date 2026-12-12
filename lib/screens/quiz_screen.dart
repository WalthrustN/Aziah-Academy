import 'dart:math';

import 'package:flutter/material.dart';

import '../models.dart';
import '../progress.dart';
import '../widgets/round_result.dart';
import '../widgets/slot_image.dart';

/// Multiple-choice game used by Reading, Science and Geography.
class QuizScreen extends StatefulWidget {
  final Subject subject;
  final int index;
  final QuizLevel level;

  const QuizScreen({
    super.key,
    required this.subject,
    required this.index,
    required this.level,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const roundSize = 5;
  final _rng = Random();

  late List<QuizItem> _round;
  late List<Choice> _choices;
  int _q = 0;
  int _firstTry = 0;
  bool _missed = false;
  bool _solved = false;
  String? _wrong;
  bool _done = false;
  int _stars = 0;

  @override
  void initState() {
    super.initState();
    _start();
  }

  void _start() {
    final items = [...widget.level.items]..shuffle(_rng);
    _round = items.take(roundSize).toList();
    _q = 0;
    _firstTry = 0;
    _done = false;
    _prepare();
  }

  void _prepare() {
    _choices = [..._round[_q].choices]..shuffle(_rng);
    _missed = false;
    _solved = false;
    _wrong = null;
  }

  Future<void> _tap(Choice c) async {
    if (_solved) return;
    final correct = _round[_q].choices.first.label;
    if (c.label != correct) {
      setState(() {
        _missed = true;
        _wrong = c.label;
      });
      return;
    }
    setState(() {
      _solved = true;
      if (!_missed) _firstTry++;
    });
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() {
      if (_q + 1 >= _round.length) {
        _stars = starsFor(_firstTry, _round.length);
        _done = true;
        Progress.instance.recordStars(widget.level.id, _stars);
      } else {
        _q++;
        _prepare();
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

  Widget _question(BuildContext context) {
    final item = _round[_q];
    final width = MediaQuery.sizeOf(context).width;
    final cardSize = min(160.0, (width - 72) / 3);
    final big = item.bigText;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Column(
            children: [
              LinearProgressIndicator(
                value: _q / _round.length,
                minHeight: 10,
                borderRadius: BorderRadius.circular(5),
              ),
              const SizedBox(height: 24),
              Text(
                item.prompt,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              if (item.emoji != null || item.slot != null)
                SlotImage(slot: item.slot, emoji: item.emoji, size: 150),
              if (big != null)
                Text(
                  big,
                  style: const TextStyle(fontSize: 56, fontWeight: FontWeight.bold),
                ),
              const SizedBox(height: 24),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  for (final c in _choices) _choiceCard(c, item, cardSize),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                _solved ? '⭐ Well done!' : (_wrong != null ? 'Try again!' : ''),
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _choiceCard(Choice c, QuizItem item, double size) {
    final isCorrect = _solved && c.label == item.choices.first.label;
    final isWrong = !_solved && _wrong == c.label;
    final hasPic = c.emoji != null || c.slot != null;
    final showLabel = !(item.hideChoiceLabels && hasPic);
    return Material(
      color: isCorrect
          ? Colors.green.shade200
          : isWrong
              ? Colors.red.shade100
              : Colors.white,
      elevation: 3,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => _tap(c),
        child: SizedBox(
          width: size,
          height: size,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (hasPic)
                  Expanded(child: SlotImage(slot: c.slot, emoji: c.emoji, size: size * 0.6)),
                if (showLabel)
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        c.label,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: hasPic ? 22 : 40,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
