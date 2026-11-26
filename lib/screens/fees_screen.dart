import 'package:flutter/material.dart';

import '../student_data.dart';
import '../widgets/icon_badge.dart';

class FeesScreen extends StatelessWidget {
  const FeesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final unpaid = fees.where((item) => !item.paid).fold<int>(
      0,
      (sum, item) => sum + item.amount,
    );
    final paid = fees.where((item) => item.paid).fold<int>(
      0,
      (sum, item) => sum + item.amount,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Fees')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        children: [
          Row(
            children: [
              Expanded(
                child: _MoneyCard(
                  label: 'Still to pay',
                  value: 'Rs $unpaid',
                  color: const Color(0xFFB45309),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _MoneyCard(
                  label: 'Already paid',
                  value: 'Rs $paid',
                  color: const Color(0xFF15803D),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          for (final item in fees)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  leading: IconBadge(
                    icon: item.paid
                        ? Icons.check_circle_outline
                        : Icons.schedule,
                    color: item.paid
                        ? const Color(0xFF15803D)
                        : const Color(0xFFB45309),
                  ),
                  title: Text(
                    item.title,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text('${item.dueLabel}\nRs ${item.amount}'),
                  isThreeLine: true,
                  trailing: StatusChip(
                    label: item.paid ? 'Paid' : 'Due',
                    color: item.paid
                        ? const Color(0xFF15803D)
                        : const Color(0xFFB45309),
                  ),
                ),
              ),
            ),
          Text(
            'Amounts are sample figures for this demo.',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _MoneyCard extends StatelessWidget {
  const _MoneyCard({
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
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: color,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
            Text(label),
          ],
        ),
      ),
    );
  }
}
