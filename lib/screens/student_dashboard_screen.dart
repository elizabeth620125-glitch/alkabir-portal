import 'package:flutter/material.dart';
import '../models/portal_models.dart';
import '../state/portal_state.dart';
import '../theme/app_theme.dart';
import '../widgets/portal_widgets.dart';
import 'assignment_detail_screen.dart';

class StudentDashboardScreen extends StatelessWidget {
  final PortalState state;
  final void Function(int tabIndex) onNavigateTab;

  const StudentDashboardScreen({
    super.key,
    required this.state,
    required this.onNavigateTab,
  });

  @override
  Widget build(BuildContext context) {
    final user = state.currentUser!;
    final avgMarks = state.getAggregatePercentage(user.id);
    final attRate = state.getOverallAttendanceRate(user.id);
    final attended = state.getTotalAttended(user.id);
    final sessions = state.getTotalSessions(user.id);
    final dueFees = state.totalBalanceDue;
    final pendingAssignments = state.assignments
        .where((a) => a.status == AssignmentStatus.pending)
        .toList();
    final dueThisWeek = pendingAssignments.take(2).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.secondaryContainer, AppColors.surfaceLow],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(user.id, style: AppText.mono(12, color: AppColors.primary)),
                  StatusPill.mint('Sem 3 · Active'),
                ],
              ),
              const SizedBox(height: 8),
              Text('Good morning, ${user.firstName}', style: AppText.display(26)),
              const SizedBox(height: 4),
              Text(
                '${user.department} · Batch ${user.batch}',
                style: AppText.body(13.5, color: AppColors.onSurfaceVariant),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),

        // 2x2 KPI Grid
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.38,
          children: [
            _kpiCard(
              title: 'Marks',
              icon: Icons.trending_up_rounded,
              iconColor: AppColors.secondary,
              value: '${avgMarks.toStringAsFixed(1)}%',
              sub: 'CGPA 3.74',
              subColor: AppColors.secondary,
              onTap: () => onNavigateTab(1),
            ),
            _kpiCard(
              title: 'Attendance',
              icon: Icons.event_available_rounded,
              iconColor: AppColors.secondary,
              value: '${attRate.round()}%',
              sub: '$attended / $sessions classes',
              subColor: AppColors.onSurfaceVariant,
              onTap: () => onNavigateTab(2),
            ),
            _kpiCard(
              title: 'Fees',
              icon: Icons.receipt_long_rounded,
              iconColor: AppColors.primary,
              value: '${_formatNum(dueFees)} due',
              sub: 'Due Jan 10',
              subColor: AppColors.primary,
              onTap: () => onNavigateTab(3),
            ),
            _kpiCard(
              title: 'Assignments',
              icon: Icons.assignment_outlined,
              iconColor: AppColors.onSurfaceVariant,
              value: '${pendingAssignments.length} due',
              sub: 'This week',
              subColor: AppColors.onSurfaceVariant,
              onTap: () => onNavigateTab(4),
            ),
          ],
        ),
        const SizedBox(height: 24),

        // Due this week
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Due this week', style: AppText.body(16.5, weight: FontWeight.w700)),
            TextButton(
              onPressed: () => onNavigateTab(4),
              child: Text(
                'View all',
                style: AppText.body(13, weight: FontWeight.w700, color: AppColors.primary),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ...dueThisWeek.map((a) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: PortalCard(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => AssignmentDetailScreen(state: state, assignment: a),
                    ),
                  );
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(a.subjectCode, style: AppText.mono(12)),
                        Text(
                          a.shortDueLabel,
                          style: AppText.body(12, weight: FontWeight.w700, color: AppColors.primary),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(a.title, style: AppText.body(15, weight: FontWeight.w700)),
                              const SizedBox(height: 3),
                              Text(
                                '${a.teacherName} · ${a.formatLabel}',
                                style: AppText.body(12.5, color: AppColors.onSurfaceVariant),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right_rounded, color: AppColors.outline),
                      ],
                    ),
                  ],
                ),
              ),
            )),
        const SizedBox(height: 16),

        // Today's classes
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Today's classes", style: AppText.body(16.5, weight: FontWeight.w700)),
            Text('Tue, Dec 22', style: AppText.body(12.5, color: AppColors.onSurfaceVariant)),
          ],
        ),
        const SizedBox(height: 10),
        PortalCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: Column(
            children: [
              for (int i = 0; i < state.subjects.take(3).length; i++) ...[
                if (i > 0) const Divider(height: 1, color: AppColors.borderSubtle),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              state.subjects[i].name,
                              style: AppText.body(14.5, weight: FontWeight.w700),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${state.subjects[i].todayTime} · ${state.subjects[i].room} · ${state.subjects[i].teacherName}',
                              style: AppText.body(12.5, color: AppColors.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                      if (state.subjects[i].isUpcoming) StatusPill.neutral('Upcoming'),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _kpiCard({
    required String title,
    required IconData icon,
    required Color iconColor,
    required String value,
    required String sub,
    required Color subColor,
    required VoidCallback onTap,
  }) {
    return PortalCard(
      onTap: onTap,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: AppText.body(12.5, color: AppColors.onSurfaceVariant)),
              Icon(icon, size: 18, color: iconColor),
            ],
          ),
          Text(value, style: AppText.body(22, weight: FontWeight.w700)),
          Text(sub, style: AppText.body(12, weight: FontWeight.w600, color: subColor)),
        ],
      ),
    );
  }

  String _formatNum(int n) {
    final s = n.toString();
    if (s.length <= 3) return s;
    return '${s.substring(0, s.length - 3)},${s.substring(s.length - 3)}';
  }
}
