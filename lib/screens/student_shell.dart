import 'package:flutter/material.dart';
import '../state/portal_state.dart';
import '../theme/app_theme.dart';
import '../widgets/portal_widgets.dart';
import 'notices_screen.dart';
import 'student_assignments_screen.dart';
import 'student_attendance_screen.dart';
import 'student_dashboard_screen.dart';
import 'student_fees_screen.dart';
import 'student_marks_screen.dart';
import 'student_profile_screen.dart';

class StudentShell extends StatefulWidget {
  final PortalState state;

  const StudentShell({super.key, required this.state});

  @override
  State<StudentShell> createState() => _StudentShellState();
}

class _StudentShellState extends State<StudentShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final user = widget.state.currentUser!;
    final screens = [
      StudentDashboardScreen(
        state: widget.state,
        onNavigateTab: (i) => setState(() => _index = i),
      ),
      StudentMarksScreen(state: widget.state),
      StudentAttendanceScreen(state: widget.state),
      StudentFeesScreen(state: widget.state),
      StudentAssignmentsScreen(state: widget.state),
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            PortalTopBar(
              initials: user.initials,
              noticeCount: widget.state.notices.length,
              onBellTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => NoticesScreen(state: widget.state),
                  ),
                );
              },
              onAvatarTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => StudentProfileScreen(state: widget.state),
                  ),
                );
              },
            ),
            Expanded(child: screens[_index]),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        backgroundColor: AppColors.surfaceLowest,
        indicatorColor: AppColors.secondaryContainer,
        elevation: 0,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded, color: AppColors.primary),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.star_outline_rounded),
            selectedIcon: Icon(Icons.star_rounded, color: AppColors.primary),
            label: 'Marks',
          ),
          NavigationDestination(
            icon: Icon(Icons.fact_check_outlined),
            selectedIcon: Icon(Icons.fact_check_rounded, color: AppColors.primary),
            label: 'Attend',
          ),
          NavigationDestination(
            icon: Icon(Icons.payments_outlined),
            selectedIcon: Icon(Icons.payments_rounded, color: AppColors.primary),
            label: 'Fees',
          ),
          NavigationDestination(
            icon: Icon(Icons.assignment_outlined),
            selectedIcon: Icon(Icons.assignment_rounded, color: AppColors.primary),
            label: 'Tasks',
          ),
        ],
      ),
    );
  }
}
