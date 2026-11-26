import 'package:flutter/material.dart';

import '../student_data.dart';
import '../widgets/icon_badge.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final today = todayName();
    final days = <String>[];
    for (final session in weeklySchedule) {
      if (!days.contains(session.day)) {
        days.add(session.day);
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Weekly schedule'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        children: [
          Text(
            '${weeklySchedule.length} classes · $today',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          for (final day in days) ...[
            Row(
              children: [
                Text(
                  day,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (day == today) ...[
                  const SizedBox(width: 8),
                  const StatusChip(label: 'Today', color: Color(0xFF0E7490)),
                ],
              ],
            ),
            const SizedBox(height: 8),
            for (final session in classesForDay(day)) ...[
              Card(
                color: day == today ? const Color(0xFFE7F6F8) : Colors.white,
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  leading: IconBadge(
                    icon: Icons.class_outlined,
                    color: theme.colorScheme.primary,
                  ),
                  title: Text(
                    session.subject,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    '${session.code}\n${session.time} · ${session.room}\n${session.instructor}',
                  ),
                  isThreeLine: true,
                ),
              ),
              const SizedBox(height: 10),
            ],
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}
