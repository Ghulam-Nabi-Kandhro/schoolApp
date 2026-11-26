import 'package:flutter/material.dart';

import '../student_data.dart';
import '../widgets/icon_badge.dart';

class ResultsScreen extends StatefulWidget {
  const ResultsScreen({super.key});

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  String _filter = 'All';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final visible = pastResults.where((result) {
      if (_filter == 'Pass') return result.passed;
      if (_filter == 'Fail') return !result.passed;
      return true;
    }).toList();
    final passed = pastResults.where((result) => result.passed).length;
    final semesters = <String>[];
    for (final result in visible) {
      if (!semesters.contains(result.semester)) {
        semesters.add(result.semester);
      }
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Past results')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        children: [
          Row(
            children: [
              Expanded(
                child: _CountCard(
                  label: 'Passed',
                  value: '$passed',
                  color: const Color(0xFF15803D),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _CountCard(
                  label: 'Failed',
                  value: '${pastResults.length - passed}',
                  color: const Color(0xFFB91C1C),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            children: [
              for (final label in ['All', 'Pass', 'Fail'])
                ChoiceChip(
                  label: Text(label),
                  selected: _filter == label,
                  onSelected: (_) => setState(() => _filter = label),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'A subject passes at 50 marks or above.',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          if (visible.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text('Nothing matches this filter.'),
              ),
            ),
          for (final semester in semesters) ...[
            Text(
              semester,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            for (final result in visible.where(
              (item) => item.semester == semester,
            )) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  result.name,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${result.code} · ${result.creditHours} credits',
                                ),
                              ],
                            ),
                          ),
                          StatusChip(
                            label: result.passed ? 'Pass' : 'Fail',
                            color: result.passed
                                ? const Color(0xFF15803D)
                                : const Color(0xFFB91C1C),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Text(
                            '${result.marks} / 100',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const Spacer(),
                          Text('Grade ${result.grade}'),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: result.marks / 100,
                          minHeight: 8,
                          color: result.passed
                              ? const Color(0xFF15803D)
                              : const Color(0xFFB91C1C),
                          backgroundColor: const Color(0xFFE6EBEB),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
            const SizedBox(height: 6),
          ],
        ],
      ),
    );
  }
}

class _CountCard extends StatelessWidget {
  const _CountCard({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        child: Column(
          children: [
            Text(
              value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: color,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 2),
            Text(label),
          ],
        ),
      ),
    );
  }
}
