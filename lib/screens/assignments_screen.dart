import 'package:flutter/material.dart';

import '../student_data.dart';
import '../widgets/icon_badge.dart';

class AssignmentsScreen extends StatelessWidget {
  const AssignmentsScreen({super.key});

  Color _color(String status) {
    switch (status) {
      case 'Due':
        return const Color(0xFFB45309);
      case 'Graded':
        return const Color(0xFF15803D);
      default:
        return const Color(0xFF1D4E89);
    }
  }

  @override
  Widget build(BuildContext context) {
    final due = assignments.where((item) => item.status == 'Due').toList();
    final done = assignments.where((item) => item.status != 'Due').toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Assignments')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        children: [
          Text(
            '${due.length} need your attention',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          const _GroupLabel('Still due'),
          for (final item in due) _AssignmentCard(item: item, color: _color(item.status)),
          const SizedBox(height: 8),
          const _GroupLabel('Already handed in'),
          for (final item in done) _AssignmentCard(item: item, color: _color(item.status)),
        ],
      ),
    );
  }
}

class _GroupLabel extends StatelessWidget {
  const _GroupLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        label,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _AssignmentCard extends StatelessWidget {
  const _AssignmentCard({required this.item, required this.color});

  final AssignmentItem item;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      item.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  StatusChip(label: item.status, color: color),
                ],
              ),
              const SizedBox(height: 6),
              Text(item.subject),
              const SizedBox(height: 4),
              Text(item.dueLabel),
              const SizedBox(height: 8),
              Text(
                item.detail,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
