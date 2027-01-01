import 'package:flutter/material.dart';
import 'models/portal_models.dart';
import 'screens/login_screen.dart';
import 'screens/staff_home_screen.dart';
import 'screens/student_shell.dart';
import 'state/portal_state.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const AlKabirPortalApp());
}

class AlKabirPortalApp extends StatefulWidget {
  const AlKabirPortalApp({super.key});

  @override
  State<AlKabirPortalApp> createState() => _AlKabirPortalAppState();
}

class _AlKabirPortalAppState extends State<AlKabirPortalApp> {
  final PortalState _state = PortalState();

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _state,
      builder: (context, _) {
        final user = _state.currentUser;
        Widget home;
        if (user == null) {
          home = LoginScreen(state: _state);
        } else if (user.role == UserRole.student) {
          home = StudentShell(state: _state);
        } else {
          home = StaffHomeScreen(state: _state);
        }

        return MaterialApp(
          title: 'Al-Kabir Portal',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          home: home,
        );
      },
    );
  }
}
