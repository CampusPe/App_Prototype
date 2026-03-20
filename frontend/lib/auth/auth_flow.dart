import 'package:flutter/material.dart';
import '../models/user_models.dart';
import 'login_screen.dart';
import 'signup_screen.dart';

class AuthFlow extends StatefulWidget {
  final ValueChanged<UserSession> onLogin;

  const AuthFlow({super.key, required this.onLogin});

  @override
  State<AuthFlow> createState() => _AuthFlowState();
}

class _AuthFlowState extends State<AuthFlow> {
  bool _showSignup = false;

  @override
  Widget build(BuildContext context) {
    if (_showSignup) {
      return SignupScreen(
        onBackToLogin: () {
          setState(() {
            _showSignup = false;
          });
        },
      );
    }

    return LoginScreen(
      onLogin: widget.onLogin,
      onSignup: () {
        setState(() {
          _showSignup = true;
        });
      },
    );
  }
}
