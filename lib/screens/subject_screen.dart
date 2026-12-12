import 'package:flutter/material.dart';

import '../models.dart';
import '../progress.dart';
import '../widgets/star_row.dart';
import 'level_router.dart';

class SubjectScreen extends StatelessWidget {
  final Subject subject;
  const SubjectScreen({super.key, required this.subject});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(subject.name),
        backgroundColor: subject.color,
        foregroundColor: Colors.white,
      ),
      body: AnimatedBuilder(
        animation: Progress.instance,
        builder: (context, _) => ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: subject.levels.length,
          itemBuilder: (context, i) {
            final level = subject.levels[i];
            final soon = level is ComingSoonLevel;
            return Opacity(
              opacity: soon ? 0.5 : 1,
              child: Card(
                child: ListTile(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  leading: CircleAvatar(
                    backgroundColor: subject.color,
                    foregroundColor: Colors.white,
                    child: Text('${i + 1}'),
                  ),
                  title: Text(
                    level.title,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(level.goal),
                  trailing: soon
                      ? const Text('Soon')
                      : StarRow(stars: Progress.instance.stars(level.id)),
                  onTap: () => openLevel(context, subject, i),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
