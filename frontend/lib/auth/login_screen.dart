import 'package:flutter/material.dart';
import '../config/app_colors.dart';
import '../models/user_models.dart';
import '../common/widgets/app_card.dart';
import '../common/widgets/action_button.dart';
import 'auth_background.dart';

class LoginScreen extends StatefulWidget {
  final ValueChanged<UserSession> onLogin;
  final VoidCallback onSignup;

  const LoginScreen({super.key, required this.onLogin, required this.onSignup});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  String? _error;
  bool _submitting = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  DemoUser? _matchUser(String email, String password) {
    for (final user in demoUsers) {
      if (user.email.toLowerCase() == email.toLowerCase() &&
          user.password == password) {
        return user;
      }
    }
    return null;
  }

  Future<void> _submit() async {
    setState(() {
      _error = null;
    });

    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _submitting = true;
    });

    await Future.delayed(const Duration(milliseconds: 450));

    final user = _matchUser(
      _emailController.text.trim(),
      _passwordController.text.trim(),
    );

    if (user == null) {
      setState(() {
        _error = 'Invalid credentials. Use the demo accounts below.';
        _submitting = false;
      });
      return;
    }

    widget.onLogin(
      UserSession(role: user.role, email: user.email, name: user.name),
    );
  }

  void _quickLogin(UserRole role) {
    final user = demoUsers.firstWhere((demo) => demo.role == role);
    widget.onLogin(
      UserSession(role: user.role, email: user.email, name: user.name),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const AuthBackground(),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: AppCard(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Login',
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Role based entry to Student, College, and Company workflows.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.slate,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            TextFormField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              decoration: const InputDecoration(
                                labelText: 'Email',
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Enter your email.';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: true,
                              decoration: const InputDecoration(
                                labelText: 'Password',
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Enter your password.';
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                      if (_error != null) ...[
                        const SizedBox(height: 12),
                        Text(
                          _error!,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: AppColors.danger),
                        ),
                      ],
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _submitting ? null : _submit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.teal,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: _submitting
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Text('Login'),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Text(
                            'New here?',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: AppColors.slate),
                          ),
                          TextButton(
                            onPressed: widget.onSignup,
                            child: const Text('Create an account'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'Demo access',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          ActionButton(
                            label: 'Login as Student',
                            icon: Icons.school_rounded,
                            onPressed: () => _quickLogin(UserRole.student),
                          ),
                          ActionButton(
                            label: 'Login as College',
                            icon: Icons.apartment_rounded,
                            onPressed: () => _quickLogin(UserRole.college),
                          ),
                          ActionButton(
                            label: 'Login as Company',
                            icon: Icons.business_center_rounded,
                            onPressed: () => _quickLogin(UserRole.company),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'Demo credentials',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: AppColors.slate,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: demoUsers
                            .map(
                              (user) => Padding(
                                padding: const EdgeInsets.only(bottom: 6),
                                child: Text(
                                  '${user.email} / ${user.password}',
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(color: AppColors.slate),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
