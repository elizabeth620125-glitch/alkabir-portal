import 'package:flutter/material.dart';
import '../state/portal_state.dart';
import '../theme/app_theme.dart';
import '../widgets/portal_widgets.dart';

class NoticesScreen extends StatefulWidget {
  final PortalState state;

  const NoticesScreen({super.key, required this.state});

  @override
  State<NoticesScreen> createState() => _NoticesScreenState();
}

class _NoticesScreenState extends State<NoticesScreen> {
  String _filter = 'Everything';

  @override
  Widget build(BuildContext context) {
    final user = widget.state.currentUser!;
    final all = widget.state.notices;
    final filtered = all.where((n) {
      if (_filter == 'All campus') return n.scope == 'All';
      if (_filter == 'Semester 3') return n.scope == 'Semester 3';
      return true;
    }).toList();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SubPageHeader(
              title: 'Notices',
              trailing: StatusPill.mint('${all.length} notices'),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Text('${user.id} · ${user.department}', style: AppText.mono(12)),
                  const SizedBox(height: 6),
                  Text('Announcements', style: AppText.display(26)),
                  const SizedBox(height: 14),

                  Wrap(
                    spacing: 8,
                    children: ['Everything', 'All campus', 'Semester 3'].map((tab) {
                      final active = _filter == tab;
                      return ChoiceChip(
                        label: Text(
                          tab,
                          style: AppText.body(
                            12.5,
                            weight: FontWeight.w600,
                            color: active ? Colors.white : AppColors.onSurface,
                          ),
                        ),
                        selected: active,
                        selectedColor: AppColors.primary,
                        backgroundColor: AppColors.surfaceLowest,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                          side: BorderSide(color: active ? AppColors.primary : AppColors.outlineVariant),
                        ),
                        showCheckmark: false,
                        onSelected: (_) => setState(() => _filter = tab),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),

                  ...filtered.map((n) {
                    final isSem = n.scope == 'Semester 3';
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: PortalCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                isSem ? StatusPill.mint(n.scope) : StatusPill.neutral(n.scope),
                                Text(n.dateLabel, style: AppText.mono(11.5)),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(n.title, style: AppText.body(15.5, weight: FontWeight.w700)),
                            const SizedBox(height: 6),
                            Text(
                              n.body,
                              style: AppText.body(13.5, color: AppColors.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
