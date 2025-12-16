import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'signup_screen.dart';

class AuthShellScreen extends StatefulWidget {
  static const routeName = '/auth';
  const AuthShellScreen({super.key});

  @override
  State<AuthShellScreen> createState() => _AuthShellScreenState();
}

class _AuthShellScreenState extends State<AuthShellScreen> {
  bool _showLogin = true;

  @override
  Widget build(BuildContext context) {
    return _showLogin
        ? LoginScreen(onSwitchToSignup: () => setState(() => _showLogin = false))
        : SignupScreen(onSwitchToLogin: () => setState(() => _showLogin = true));
  }
}
