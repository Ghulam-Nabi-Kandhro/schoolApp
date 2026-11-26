import 'package:flutter/material.dart';

import 'assignments_screen.dart';
import 'attendance_screen.dart';
import 'fees_screen.dart';
import 'notices_screen.dart';
import 'profile_screen.dart';
import '../widgets/icon_badge.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('More')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        children: [
          Text(
            'Everything else for this semester.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          _MoreTile(
            icon: Icons.fact_check_outlined,
            color: const Color(0xFF0F766E),
            title: 'Attendance',
            subtitle: 'Present and absent by subject',
            screen: const AttendanceScreen(),
          ),
          _MoreTile(
            icon: Icons.assignment_outlined,
            color: const Color(0xFFB45309),
            title: 'Assignments',
            subtitle: 'What is due, submitted, or graded',
            screen: const AssignmentsScreen(),
          ),
          _MoreTile(
            icon: Icons.campaign_outlined,
            color: const Color(0xFF1D4E89),
            title: 'Notices',
            subtitle: 'Exam, campus, and fee updates',
            screen: const NoticesScreen(),
          ),
          _MoreTile(
            icon: Icons.account_balance_wallet_outlined,
            color: const Color(0xFF0E7490),
            title: 'Fees',
            subtitle: 'Paid items and what is still open',
            screen: const FeesScreen(),
          ),
          _MoreTile(
            icon: Icons.person_outline,
            color: const Color(0xFF334155),
            title: 'Profile',
            subtitle: 'Contact details and advisor',
            screen: const ProfileScreen(),
          ),
        ],
      ),
    );
  }
}

class _MoreTile extends StatelessWidget {
  const _MoreTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.screen,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final Widget screen;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          leading: IconBadge(icon: icon, color: color),
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          subtitle: Text(subtitle),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute<void>(builder: (_) => screen),
            );
          },
        ),
      ),
    );
  }
}
