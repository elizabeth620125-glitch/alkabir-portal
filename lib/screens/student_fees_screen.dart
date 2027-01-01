import 'package:flutter/material.dart';
import '../models/portal_models.dart';
import '../state/portal_state.dart';
import '../theme/app_theme.dart';
import '../widgets/portal_widgets.dart';

class StudentFeesScreen extends StatelessWidget {
  final PortalState state;

  const StudentFeesScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final user = state.currentUser!;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: [
        Text('${user.id} · ${user.department}', style: AppText.mono(12)),
        const SizedBox(height: 6),
        Text('Semester 3 Fees', style: AppText.display(26)),
        const SizedBox(height: 16),

        Row(
          children: [
            Expanded(
              child: PortalCard(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Total paid', style: AppText.body(12, color: AppColors.onSurfaceVariant)),
                    const SizedBox(height: 6),
                    Text(
                      _fmt(state.totalPaidFees),
                      style: AppText.body(24, weight: FontWeight.w700, color: AppColors.secondary),
                    ),
                    const SizedBox(height: 4),
                    Text('Verified by Accounts', style: AppText.body(12, color: AppColors.onSurfaceVariant)),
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
                    Text('Balance due', style: AppText.body(12, color: AppColors.onSurfaceVariant)),
                    const SizedBox(height: 6),
                    Text(
                      _fmt(state.totalBalanceDue),
                      style: AppText.body(24, weight: FontWeight.w700, color: AppColors.primary),
                    ),
                    const SizedBox(height: 4),
                    Text('Due Jan 10, 2027', style: AppText.body(12, weight: FontWeight.w600, color: AppColors.primary)),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),

        Text('Fee ledger', style: AppText.body(16, weight: FontWeight.w700)),
        const SizedBox(height: 12),

        ...state.fees.map((f) {
          Widget pill;
          if (f.status == FeeStatus.cleared) {
            pill = StatusPill.mint('Cleared', icon: Icons.check_circle_outline_rounded);
          } else if (f.status == FeeStatus.partial) {
            pill = StatusPill.neutral('Partial');
          } else {
            pill = StatusPill.error('Pending');
          }

          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: PortalCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(f.title, style: AppText.body(15.5, weight: FontWeight.w700)),
                      pill,
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(f.dateLabel, style: AppText.body(12.5, color: AppColors.onSurfaceVariant)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Amount due', style: AppText.body(11.5, color: AppColors.onSurfaceVariant)),
                            Text(_fmt(f.amountDue), style: AppText.mono(13.5, color: AppColors.onSurface)),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Amount paid', style: AppText.body(11.5, color: AppColors.onSurfaceVariant)),
                            Text(
                              _fmt(f.amountPaid),
                              style: AppText.mono(
                                13.5,
                                color: f.status == FeeStatus.cleared ? AppColors.secondary : AppColors.onSurface,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 20, color: AppColors.borderSubtle),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(f.receiptNo, style: AppText.mono(12)),
                      if (f.status == FeeStatus.cleared)
                        InkWell(
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Downloaded ${f.receiptNo} for ${f.title}.')),
                            );
                          },
                          child: Row(
                            children: [
                              const Icon(Icons.receipt_long_rounded, size: 16, color: AppColors.primary),
                              const SizedBox(width: 4),
                              Text('Receipt', style: AppText.body(12.5, weight: FontWeight.w700, color: AppColors.primary)),
                            ],
                          ),
                        )
                      else
                        Text(
                          '${_fmt(f.remaining)} remaining',
                          style: AppText.body(
                            12.5,
                            weight: FontWeight.w700,
                            color: f.status == FeeStatus.pending ? AppColors.error : AppColors.primary,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  String _fmt(int n) {
    final s = n.toString();
    if (s.length <= 3) return s;
    return '${s.substring(0, s.length - 3)},${s.substring(s.length - 3)}';
  }
}
