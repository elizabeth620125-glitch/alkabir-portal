import 'package:flutter/material.dart';
import '../state/portal_state.dart';
import '../theme/app_theme.dart';
import '../widgets/portal_widgets.dart';

class StudentAttendanceScreen extends StatelessWidget {
  final PortalState state;

  const StudentAttendanceScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final user = state.currentUser!;
    final list = state.getAttendanceFor(user.id);
    final overall = state.getOverallAttendanceRate(user.id);
    final attended = state.getTotalAttended(user.id);
    final total = state.getTotalSessions(user.id);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: [
        Text('${user.id} · ${user.department}', style: AppText.mono(12)),
        const SizedBox(height: 6),
        Text('Semester 3 Attendance', style: AppText.display(26)),
        const SizedBox(height: 16),

        Row(
          children: [
            Expanded(
              child: PortalCard(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Overall rate', style: AppText.body(12, color: AppColors.onSurfaceVariant)),
                    const SizedBox(height: 6),
                    Text('${overall.toStringAsFixed(1)}%', style: AppText.body(24, weight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    Text(
                      overall >= 75 ? 'Above 75% minimum' : 'Below 75% minimum',
                      style: AppText.body(
                        12,
                        weight: FontWeight.w600,
                        color: overall >= 75 ? AppColors.secondary : AppColors.error,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: PortalCard(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Sessions attended', style: AppText.body(12, color: AppColors.onSurfaceVariant)),
                    const SizedBox(height: 6),
                    Text('$attended / $total', style: AppText.body(24, weight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    Text(
                      '${list.length} active subjects',
                      style: AppText.body(12, color: AppColors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),

        Text('By subject', style: AppText.body(16, weight: FontWeight.w700)),
        const SizedBox(height: 12),

        ...list.map((sub) {
          final pct = sub.percentage;
          final ok = sub.isEligible;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: PortalCard(
              borderColor: ok ? null : AppColors.error.withOpacity(0.5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        sub.subjectCode,
                        style: AppText.mono(12, color: ok ? AppColors.primary : AppColors.error),
                      ),
                      Text(
                        '${pct.toStringAsFixed(1)}%',
                        style: AppText.body(
                          17,
                          weight: FontWeight.w700,
                          color: ok ? AppColors.onSurface : AppColors.error,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(sub.subjectName, style: AppText.body(15, weight: FontWeight.w700)),
                            const SizedBox(height: 2),
                            Text(
                              '${sub.attended} / ${sub.total} classes attended',
                              style: AppText.body(12.5, color: AppColors.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                      ok ? StatusPill.mint('Eligible') : StatusPill.error('Below 75%'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: (pct / 100).clamp(0.0, 1.0),
                      minHeight: 6,
                      backgroundColor: ok ? AppColors.surfaceLow : AppColors.errorContainer,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        ok ? AppColors.secondary : AppColors.error,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}
