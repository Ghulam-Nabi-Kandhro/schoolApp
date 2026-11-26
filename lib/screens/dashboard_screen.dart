import 'package:flutter/material.dart';

import '../student_data.dart';
import '../widgets/icon_badge.dart';
import 'assignments_screen.dart';
import 'attendance_screen.dart';
import 'fees_screen.dart';
import 'notices_screen.dart';
import 'profile_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, required this.onOpenTab});

  final ValueChanged<int> onOpenTab;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final today = todayName();
    final todayClasses = classesForDay(today);
    final dueCount = assignments.where((item) => item.status == 'Due').length;
    final unpaid = fees.where((item) => !item.paid).fold<int>(
      0,
      (sum, item) => sum + item.amount,
    );
    final dateLabel = _dateLabel(DateTime.now());

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 110),
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hello,',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      Text(
                        student.name,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFFE1E7EA)),
                  ),
                  child: IconButton(
                    tooltip: 'Profile',
                    onPressed: () => _open(context, const ProfileScreen()),
                    icon: const Icon(Icons.notifications_none_rounded),
                    color: const Color(0xFF315C79),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => _open(context, const ProfileScreen()),
                  child: const CircleAvatar(
                    radius: 21,
                    backgroundColor: Color(0xFFDDE9EF),
                    child: Text(
                      'SA',
                      style: TextStyle(
                        color: Color(0xFF315C79),
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Container(
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF315C79), Color(0xFF18313F)],
                ),
                borderRadius: BorderRadius.circular(26),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF18313F).withValues(alpha: 0.16),
                    blurRadius: 22,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Positioned(
                    right: -28,
                    top: -38,
                    child: Container(
                      width: 130,
                      height: 130,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.06),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              student.program,
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              dateLabel,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Text(
                        '${student.studentId} · ${student.semester}',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withValues(alpha: 0.78),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          _HeroStat(
                            label: 'GPA',
                            value: student.gpa.toStringAsFixed(2),
                          ),
                          _HeroStat(
                            label: 'Attendance',
                            value: '${student.attendance}%',
                          ),
                          _HeroStat(
                            label: 'Credits',
                            value: '${student.creditsCompleted}',
                          ),
                        ],
                      ),
                    ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: Text(
                    todayClasses.isEmpty ? 'Today' : 'Today · $today',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => onOpenTab(1),
                  child: const Text('View schedule'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            if (todayClasses.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(Icons.free_breakfast_outlined),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text('No classes today. Enjoy the break.'),
                      ),
                    ],
                  ),
                ),
              )
            else
              for (final session in todayClasses) ...[
                Card(
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    leading: IconBadge(
                      icon: Icons.schedule_rounded,
                      color: const Color(0xFF315C79),
                    ),
                    title: Text(
                      session.subject,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    subtitle: Text('${session.time}  ·  ${session.room}'),
                    isThreeLine: true,
                    onTap: () => onOpenTab(1),
                    trailing: const Icon(Icons.chevron_right_rounded),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            const SizedBox(height: 14),
            Text(
              'Shortcuts',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.45,
              children: [
                _Shortcut(
                  icon: Icons.calendar_month,
                  label: 'Schedule',
                  hint: '${weeklySchedule.length} classes',
                  color: const Color(0xFF0E7490),
                  onTap: () => onOpenTab(1),
                ),
                _Shortcut(
                  icon: Icons.grading,
                  label: 'Results',
                  hint: '${pastResults.length} subjects',
                  color: const Color(0xFF1D4E89),
                  onTap: () => onOpenTab(2),
                ),
                _Shortcut(
                  icon: Icons.fact_check,
                  label: 'Attendance',
                  hint: '${student.attendance}% overall',
                  color: const Color(0xFF0F766E),
                  onTap: () => _open(context, const AttendanceScreen()),
                ),
                _Shortcut(
                  icon: Icons.assignment_outlined,
                  label: 'Assignments',
                  hint: '$dueCount still due',
                  color: const Color(0xFFB45309),
                  onTap: () => _open(context, const AssignmentsScreen()),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _AlertTile(
              icon: Icons.campaign_outlined,
              title: notices.first.title,
              subtitle: notices.first.date,
              onTap: () => _open(context, const NoticesScreen()),
            ),
            const SizedBox(height: 10),
            _AlertTile(
              icon: Icons.account_balance_wallet_outlined,
              title: unpaid == 0
                  ? 'All fees are paid'
                  : 'Rs $unpaid still to pay',
              subtitle: 'Open fee details',
              onTap: () => _open(context, const FeesScreen()),
            ),
          ],
        ),
      ),
    );
  }

  void _open(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute<void>(builder: (_) => screen));
  }
}

String _dateLabel(DateTime date) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  return '${date.day} ${months[date.month - 1]}';
}

class _HeroStat extends StatelessWidget {
  const _HeroStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.white.withValues(alpha: 0.72),
            ),
          ),
        ],
      ),
    );
  }
}

class _Shortcut extends StatelessWidget {
  const _Shortcut({
    required this.icon,
    required this.label,
    required this.hint,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String hint;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(13),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.11),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 21),
              ),
              const Spacer(),
              Text(
                label,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                hint,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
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

class _AlertTile extends StatelessWidget {
  const _AlertTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 6,
        ),
        leading: IconBadge(
          icon: icon,
          color: const Color(0xFF315C79),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: onTap,
      ),
    );
  }
}
