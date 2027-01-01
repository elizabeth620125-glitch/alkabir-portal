import 'package:flutter/material.dart';
import '../state/portal_state.dart';
import '../theme/app_theme.dart';
import '../widgets/portal_widgets.dart';

class LoginScreen extends StatefulWidget {
  final PortalState state;

  const LoginScreen({super.key, required this.state});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _userIdCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _obscure = true;
  bool _keepSignedIn = false;
  String? _errorText;

  @override
  void dispose() {
    _userIdCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  void _handleSignIn() {
    final err = widget.state.login(_userIdCtrl.text, _passwordCtrl.text);
    if (err != null) {
      setState(() => _errorText = err);
    } else {
      setState(() => _errorText = null);
    }
  }

  void _fillDemo(String id, String pass) {
    setState(() {
      _userIdCtrl.text = id;
      _passwordCtrl.text = pass;
      _errorText = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Light-Green / Emerald Brand Header with Official Al-Kabir Logo
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF15803D), Color(0xFF059669)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Student & Staff Access',
                        style: AppText.body(13, weight: FontWeight.w600, color: Colors.white),
                      ),
                      StatusPill.mint('Fall 2026'),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.08),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Image.asset(
                      'assets/images/alkabir_logo.png',
                      height: 54,
                      fit: BoxFit.contain,
                    ),
                  ),
                ],
              ),
            ),

            // White Rounded Body Sheet
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(22, 28, 22, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Welcome to Al-Kabir', style: AppText.display(28)),
                      const SizedBox(height: 8),
                      Text(
                        'Sign in with your college email or roll number to view marks, attendance, and fees.',
                        style: AppText.body(14, color: AppColors.onSurfaceVariant),
                      ),
                      const SizedBox(height: 22),

                      if (_errorText != null) ...[
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppColors.errorContainer,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            _errorText!,
                            style: AppText.body(13, weight: FontWeight.w600, color: AppColors.onErrorContainer),
                          ),
                        ),
                        const SizedBox(height: 14),
                      ],

                      Text('User ID', style: AppText.body(13.5, weight: FontWeight.w600)),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _userIdCtrl,
                        textInputAction: TextInputAction.next,
                        decoration: const InputDecoration(
                          hintText: 'AKP2024CS001',
                          prefixIcon: Icon(Icons.badge_outlined, color: AppColors.onSurfaceVariant),
                        ),
                      ),
                      const SizedBox(height: 16),

                      Text('Password', style: AppText.body(13.5, weight: FontWeight.w600)),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _passwordCtrl,
                        obscureText: _obscure,
                        onSubmitted: (_) => _handleSignIn(),
                        decoration: InputDecoration(
                          hintText: 'Enter your password',
                          prefixIcon: const Icon(Icons.lock_outline_rounded, color: AppColors.onSurfaceVariant),
                          suffixIcon: IconButton(
                            onPressed: () => setState(() => _obscure = !_obscure),
                            icon: Icon(
                              _obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      Row(
                        children: [
                          SizedBox(
                            width: 22,
                            height: 22,
                            child: Checkbox(
                              value: _keepSignedIn,
                              activeColor: AppColors.primary,
                              onChanged: (v) => setState(() => _keepSignedIn = v ?? false),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Keep me signed in',
                            style: AppText.body(13.5, color: AppColors.onSurfaceVariant),
                          ),
                          const Spacer(),
                          TextButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Contact Registrar IT desk (Ext. 204) to reset your password.'),
                                ),
                              );
                            },
                            child: Text(
                              'Forgot password?',
                              style: AppText.body(13.5, weight: FontWeight.w700, color: AppColors.primary),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),

                      ElevatedButton.icon(
                        onPressed: _handleSignIn,
                        icon: const Icon(Icons.login_rounded, size: 19),
                        label: const Text('Sign in to portal'),
                      ),
                      const SizedBox(height: 14),

                      // Quick Demo Accounts Row
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          ActionChip(
                            label: Text('Demo Student (AKP2024CS001)', style: AppText.body(12, weight: FontWeight.w600)),
                            onPressed: () => _fillDemo('AKP2024CS001', 'password123'),
                          ),
                          ActionChip(
                            label: Text('Demo Staff (STAFF001)', style: AppText.body(12, weight: FontWeight.w600)),
                            onPressed: () => _fillDemo('STAFF001', 'staff123'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 36),

                      // Campus IT Helpdesk Card
                      PortalCard(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.support_agent_rounded, size: 20, color: AppColors.primary),
                                const SizedBox(width: 8),
                                Text('Campus IT Helpdesk', style: AppText.body(14.5, weight: FontWeight.w700)),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'First-time login or locked account? Contact the Registrar IT desk for activation.',
                              style: AppText.body(13, color: AppColors.onSurfaceVariant),
                            ),
                            const Divider(height: 22, color: AppColors.borderSubtle),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('helpdesk@alkabir.edu', style: AppText.mono(12.5)),
                                Text('Ext. 204', style: AppText.mono(12.5)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
