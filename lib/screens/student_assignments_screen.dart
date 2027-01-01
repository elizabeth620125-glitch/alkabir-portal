import 'package:flutter/material.dart';
import '../models/portal_models.dart';
import '../state/portal_state.dart';
import '../theme/app_theme.dart';
import '../widgets/portal_widgets.dart';
import 'assignment_detail_screen.dart';

class StudentAssignmentsScreen extends StatefulWidget {
  final PortalState state;

  const StudentAssignmentsScreen({super.key, required this.state});

  @override
  State<StudentAssignmentsScreen> createState() => _StudentAssignmentsScreenState();
}

class _StudentAssignmentsScreenState extends State<StudentAssignmentsScreen> {
  String _filter = 'All';

  @override
  Widget build(BuildContext context) {
    final user = widget.state.currentUser!;
    final all = widget.state.assignments;
    final pendingCount = all.where((a) => a.status == AssignmentStatus.pending).length;
    final submittedCount = all.where((a) => a.status == AssignmentStatus.submitted).length;

    final filtered = all.where((a) {
      if (_filter == 'Pending') return a.status == AssignmentStatus.pending;
      if (_filter == 'Submitted') return a.status == AssignmentStatus.submitted;
      return true;
    }).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: [
        Text('${user.id} · ${user.department}', style: AppText.mono(12)),
        const SizedBox(height: 6),
        Text('Assignments', style: AppText.display(26)),
        const SizedBox(height: 12),

        Wrap(
          spacing: 8,
          children: [
            ('All', 'All (${all.length})'),
            ('Pending', 'Pending ($pendingCount)'),
            ('Submitted', 'Submitted ($submittedCount)'),
          ].map((entry) {
            final active = _filter == entry.$1;
            return ChoiceChip(
              label: Text(
                entry.$2,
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
              onSelected: (_) => setState(() => _filter = entry.$1),
            );
          }).toList(),
        ),
        const SizedBox(height: 16),

        ...filtered.map((a) {
          final isPending = a.status == AssignmentStatus.pending;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: PortalCard(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => AssignmentDetailScreen(state: widget.state, assignment: a),
                  ),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          '${a.subjectCode} · ${a.subjectName}',
                          style: AppText.mono(11.5, color: AppColors.primary),
                        ),
                      ),
                      isPending
                          ? StatusPill.error('Pending')
                          : StatusPill.mint('Submitted', icon: Icons.check_circle_outline_rounded),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(a.title, style: AppText.body(15.5, weight: FontWeight.w700)),
                  const SizedBox(height: 3),
                  Text(
                    isPending ? a.dueDateLabel : (a.submittedDateLabel ?? a.dueDateLabel),
                    style: AppText.body(12.5, color: AppColors.onSurfaceVariant),
                  ),
                  const Divider(height: 22, color: AppColors.borderSubtle),
                  if (isPending)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${a.formatLabel} · ${a.maxSizeLabel}',
                          style: AppText.body(12.5, color: AppColors.onSurfaceVariant),
                        ),
                        ElevatedButton.icon(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => AssignmentDetailScreen(state: widget.state, assignment: a),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(0, 38),
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          ),
                          icon: const Icon(Icons.upload_file_rounded, size: 17),
                          label: Text('Upload File', style: AppText.body(13, weight: FontWeight.w600, color: Colors.white)),
                        ),
                      ],
                    )
                  else
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            a.submittedFileName ?? 'submission.pdf',
                            style: AppText.mono(12.5),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          'View',
                          style: AppText.body(13, weight: FontWeight.w700, color: AppColors.primary),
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
}
