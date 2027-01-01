import 'package:flutter/material.dart';
import '../state/portal_state.dart';
import '../theme/app_theme.dart';
import '../widgets/portal_widgets.dart';
import 'change_password_screen.dart';

class StudentProfileScreen extends StatelessWidget {
  final PortalState state;

  const StudentProfileScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final user = state.currentUser!;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SubPageHeader(
              title: 'Student profile',
              trailing: StatusPill.mint(user.isActive ? 'Active' : 'Inactive'),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: AppColors.primary,
                        child: Text(
                          user.initials,
                          style: AppText.body(18, weight: FontWeight.w700, color: Colors.white),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(user.name, style: AppText.display(22)),
                            const SizedBox(height: 2),
                            Text('${user.rollNumber} · Student', style: AppText.mono(12.5)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  Text('Academic record', style: AppText.body(16, weight: FontWeight.w700)),
                  const SizedBox(height: 10),
                  PortalCard(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    child: Column(
                      children: [
                        _infoRow('Department', user.department),
                        const Divider(height: 1, color: AppColors.borderSubtle),
                        _infoRow('Roll number', user.rollNumber, mono: true),
                        const Divider(height: 1, color: AppColors.borderSubtle),
                        _infoRow('Batch', user.batch),
                        const Divider(height: 1, color: AppColors.borderSubtle),
                        _infoRow('Current semester', user.semester),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),

                  Text('Contact & guardian', style: AppText.body(16, weight: FontWeight.w700)),
                  const SizedBox(height: 10),
                  PortalCard(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    child: Column(
                      children: [
                        _infoRow('Phone', user.phone, mono: true),
                        const Divider(height: 1, color: AppColors.borderSubtle),
                        _infoRow('Guardian name', user.guardianName),
                        const Divider(height: 1, color: AppColors.borderSubtle),
                        _infoRow('College email', user.email, mono: true),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),

                  OutlinedButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => ChangePasswordScreen(state: state),
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 48),
                      backgroundColor: AppColors.surfaceLowest,
                      side: const BorderSide(color: AppColors.outlineVariant),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    icon: const Icon(Icons.lock_reset_rounded, size: 19, color: AppColors.onSurface),
                    label: Text('Change password', style: AppText.body(14, weight: FontWeight.w600)),
                  ),
                  const SizedBox(height: 10),

                  OutlinedButton.icon(
                    onPressed: () {
                      Navigator.of(context).popUntil((r) => r.isFirst);
                      state.logout();
                    },
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 48),
                      backgroundColor: AppColors.surfaceLow,
                      side: const BorderSide(color: AppColors.outlineVariant),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    icon: const Icon(Icons.logout_rounded, size: 19, color: AppColors.error),
                    label: Text(
                      'Sign out',
                      style: AppText.body(14, weight: FontWeight.w700, color: AppColors.error),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value, {bool mono = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 13),
      child: Row(
        children: [
          Text(label, style: AppText.body(13.5, color: AppColors.onSurfaceVariant)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: mono
                  ? AppText.mono(13, color: AppColors.onSurface)
                  : AppText.body(14, weight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
