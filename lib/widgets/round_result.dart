import 'package:flutter/material.dart';

import '../models.dart';
import '../screens/level_router.dart';
import 'slot_image.dart';
import 'star_row.dart';

/// Shown at the end of a round. Two or more stars unlocks "Next level".
class RoundResult extends StatelessWidget {
  final Subject subject;
  final int index;
  final int stars;
  final VoidCallback onReplay;

  const RoundResult({
    super.key,
    required this.subject,
    required this.index,
    required this.stars,
    required this.onReplay,
  });

  @override
  Widget build(BuildContext context) {
    final hasNext = index + 1 < subject.levels.length &&
        subject.levels[index + 1] is! ComingSoonLevel;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SlotImage(slot: 'reward', emoji: '🏆', size: 140),
            const SizedBox(height: 12),
            Text(
              stars >= 2 ? 'Amazing, Aziah!' : 'Good try, Aziah!',
              style: Theme.of(context)
                  .textTheme
                  .headlineLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            StarRow(stars: stars, size: 56),
            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.center,
              children: [
                FilledButton.icon(
                  onPressed: onReplay,
                  icon: const Icon(Icons.replay),
                  label: const Text('Play again'),
                ),
                if (hasNext && stars >= 2)
                  FilledButton.icon(
                    onPressed: () =>
                        openLevel(context, subject, index + 1, replace: true),
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('Next level'),
                  ),
                OutlinedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Back'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
