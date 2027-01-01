import 'package:flutter/material.dart';
import '../state/portal_state.dart';
import '../theme/app_theme.dart';
import '../widgets/portal_widgets.dart';

class ChangePasswordScreen extends StatefulWidget {
  final PortalState state;

  const ChangePasswordScreen({super.key, required this.state});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _tempCtrl = TextEditingController();
  final _newCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  bool _ob1 = true;
  bool _ob2 = true;
  bool _ob3 = true;
  String? _error;

  @override
  void dispose() {
    _tempCtrl.dispose();
    _newCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  bool get _hasMinLen => _newCtrl.text.length >= 8;
  bool get _hasUpper => RegExp(r'[A-Z]').hasMatch(_newCtrl.text);
  bool get _hasNumOrSymbol => RegExp(r'[0-9!@#\$%^&*(),.?":{}|<>]').hasMatch(_newCtrl.text);

  void _submit() {
    if (!_hasMinLen || !_hasUpper || !_hasNumOrSymbol) {
      setState(() => _error = 'Please meet all password strength requirements.');
      return;
    }
    if (_newCtrl.text != _confirmCtrl.text) {
      setState(() => _error = 'New password and confirmation do not match.');
      return;
    }
    final err = widget.state.changePassword(_tempCtrl.text, _newCtrl.text);
    if (err != null) {
      setState(() => _error = err);
      return;
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Password updated successfully.')),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final user = widget.state.currentUser!;
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 20, 18),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Image.asset(
                      'assets/images/alkabir_logo.png',
                      height: 28,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Al-Kabir Portal', style: AppText.body(15, weight: FontWeight.w700, color: Colors.white)),
                        Text('Account Security', style: AppText.body(12, color: Colors.white70)),
                      ],
                    ),
                  ),
                  StatusPill.mint('Required'),
                ],
              ),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      PortalCard(
                        padding: const EdgeInsets.all(14),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 22,
                              backgroundColor: AppColors.surfaceLow,
                              child: Text(
                                user.initials,
                                style: AppText.body(14, weight: FontWeight.w700, color: AppColors.primary),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(user.name, style: AppText.body(15, weight: FontWeight.w700)),
                                  Text(
                                    '${user.department} · ${user.role.name == 'student' ? 'Student' : 'Staff'}',
                                    style: AppText.body(12.5, color: AppColors.onSurfaceVariant),
                                  ),
                                ],
                              ),
                            ),
                            Text(user.id, style: AppText.mono(12)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 22),

                      Text('Set your new password', style: AppText.display(26)),
                      const SizedBox(height: 8),
                      Text(
                        'First-time sign-in requires replacing your temporary password before opening your dashboard.',
                        style: AppText.body(13.5, color: AppColors.onSurfaceVariant),
                      ),
                      const SizedBox(height: 18),

                      if (_error != null) ...[
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          margin: const EdgeInsets.only(bottom: 14),
                          decoration: BoxDecoration(
                            color: AppColors.errorContainer,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            _error!,
                            style: AppText.body(13, weight: FontWeight.w600, color: AppColors.onErrorContainer),
                          ),
                        ),
                      ],

                      Text('Temporary password', style: AppText.body(13.5, weight: FontWeight.w600)),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _tempCtrl,
                        obscureText: _ob1,
                        decoration: InputDecoration(
                          hintText: 'Enter temporary password',
                          prefixIcon: const Icon(Icons.lock_outline_rounded),
                          suffixIcon: IconButton(
                            onPressed: () => setState(() => _ob1 = !_ob1),
                            icon: Icon(_ob1 ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),

                      Text('New password', style: AppText.body(13.5, weight: FontWeight.w600)),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _newCtrl,
                        obscureText: _ob2,
                        onChanged: (_) => setState(() {}),
                        decoration: InputDecoration(
                          hintText: 'Create a strong password',
                          prefixIcon: const Icon(Icons.lock_reset_rounded),
                          suffixIcon: IconButton(
                            onPressed: () => setState(() => _ob2 = !_ob2),
                            icon: Icon(_ob2 ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),

                      Text('Confirm new password', style: AppText.body(13.5, weight: FontWeight.w600)),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _confirmCtrl,
                        obscureText: _ob3,
                        decoration: InputDecoration(
                          hintText: 'Re-enter new password',
                          prefixIcon: const Icon(Icons.verified_user_outlined),
                          suffixIcon: IconButton(
                            onPressed: () => setState(() => _ob3 = !_ob3),
                            icon: Icon(_ob3 ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      PortalCard(
                        backgroundColor: AppColors.surfaceLow,
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          children: [
                            _ruleRow('At least 8 characters long', _hasMinLen),
                            const SizedBox(height: 6),
                            _ruleRow('Includes one uppercase letter', _hasUpper),
                            const SizedBox(height: 6),
                            _ruleRow('Includes one number or symbol', _hasNumOrSymbol),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      ElevatedButton.icon(
                        onPressed: _submit,
                        icon: const Icon(Icons.check_rounded, size: 19),
                        label: const Text('Update password & continue'),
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

  Widget _ruleRow(String label, bool ok) {
    return Row(
      children: [
        Icon(
          ok ? Icons.check_circle_outline_rounded : Icons.radio_button_unchecked_rounded,
          size: 17,
          color: ok ? AppColors.secondary : AppColors.outline,
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: AppText.body(
            13,
            color: ok ? AppColors.onSurface : AppColors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
