import 'package:flutter/material.dart';
import '../state/portal_state.dart';
import '../theme/app_theme.dart';
import '../widgets/portal_widgets.dart';
import 'assignment_submissions_staff_screen.dart';
import 'enter_marks_staff_screen.dart';
import 'mark_attendance_staff_screen.dart';
import 'notices_screen.dart';
import 'post_assignment_staff_screen.dart';

class StaffHomeScreen extends StatelessWidget {
  final PortalState state;

  const StaffHomeScreen({super.key, required this.state});

  void _openPostNoticeDialog(BuildContext context) {
    final titleCtrl = TextEditingController();
    final bodyCtrl = TextEditingController();
    String scope = 'Semester 3';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          title: Text('Announce Notice', style: AppText.body(17, weight: FontWeight.w700)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DropdownButtonFormField<String>(
                  value: scope,
                  items: ['Semester 3', 'All']
                      .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setModalState(() => scope = v);
                  },
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(hintText: 'Notice title'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: bodyCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(hintText: 'Announcement details...'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                if (titleCtrl.text.trim().isEmpty || bodyCtrl.text.trim().isEmpty) return;
                state.postNotice(
                  scope: scope,
                  title: titleCtrl.text.trim(),
                  body: bodyCtrl.text.trim(),
                );
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Notice published to students!')),
                );
              },
              style: ElevatedButton.styleFrom(minimumSize: const Size(110, 42)),
              child: const Text('Publish'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = state.currentUser!;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            PortalTopBar(
              initials: user.initials,
              noticeCount: state.notices.length,
              onBellTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => NoticesScreen(state: state)),
                );
              },
              onAvatarTap: () {},
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(user.id, style: AppText.mono(12)),
                      StatusPill.mint('Staff · Active'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text('Welcome, ${user.name}', style: AppText.display(26)),
                  const SizedBox(height: 4),
                  Text('${user.department} · Fall Term 2026', style: AppText.body(13.5, color: AppColors.onSurfaceVariant)),
                  const SizedBox(height: 22),

                  Text('Faculty actions', style: AppText.body(16, weight: FontWeight.w700)),
                  const SizedBox(height: 12),

                  _actionTile(
                    context,
                    icon: Icons.fact_check_outlined,
                    title: 'Mark attendance',
                    subtitle: 'CS-301 Data Structures · Daily roll call',
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => MarkAttendanceStaffScreen(state: state)),
                    ),
                  ),
                  const SizedBox(height: 10),
                  _actionTile(
                    context,
                    icon: Icons.grading_rounded,
                    title: 'Enter marks',
                    subtitle: 'Sessional 1, Sessional 2 & Final scores',
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => EnterMarksStaffScreen(state: state)),
                    ),
                  ),
                  const SizedBox(height: 10),
                  _actionTile(
                    context,
                    icon: Icons.post_add_rounded,
                    title: 'Post assignment',
                    subtitle: 'Create new assignment & attach starter kit',
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => PostAssignmentStaffScreen(state: state)),
                    ),
                  ),
                  const SizedBox(height: 10),
                  _actionTile(
                    context,
                    icon: Icons.folder_shared_outlined,
                    title: 'View submissions',
                    subtitle: 'Download student PDFs & track pending work',
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => AssignmentSubmissionsStaffScreen(state: state)),
                    ),
                  ),
                  const SizedBox(height: 10),
                  _actionTile(
                    context,
                    icon: Icons.campaign_outlined,
                    title: 'Announce notice',
                    subtitle: 'Publish important updates to Campus Notice Board',
                    onTap: () => _openPostNoticeDialog(context),
                  ),
                  const SizedBox(height: 24),

                  OutlinedButton.icon(
                    onPressed: state.logout,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 48),
                      backgroundColor: AppColors.surfaceLow,
                      side: const BorderSide(color: AppColors.outlineVariant),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    icon: const Icon(Icons.logout_rounded, color: AppColors.error),
                    label: Text('Sign out', style: AppText.body(14, weight: FontWeight.w700, color: AppColors.error)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return PortalCard(
      onTap: onTap,
      padding: const EdgeInsets.all(15),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.surfaceLow,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.primary),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppText.body(15, weight: FontWeight.w700)),
                Text(subtitle, style: AppText.body(12.5, color: AppColors.onSurfaceVariant)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: AppColors.outline),
        ],
      ),
    );
  }
}
