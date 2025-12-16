import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_constants.dart';
import '../../providers/auth_provider.dart';
import 'app_shell.dart';
import 'auth_shell_screen.dart';
import 'intro_screen.dart';

class StartupRouterScreen extends StatefulWidget {
  static const routeName = '/';
  const StartupRouterScreen({super.key});

  @override
  State<StartupRouterScreen> createState() => _StartupRouterScreenState();
}

class _StartupRouterScreenState extends State<StartupRouterScreen> {
  @override
  void initState() {
    super.initState();
    _go();
  }

  Future<void> _go() async {
    // 1) Load auth state
    await context.read<AuthProvider>().load();
    final loggedIn = context.read<AuthProvider>().loggedIn;

    // 2) If not logged in -> auth
    if (!loggedIn) {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, AuthShellScreen.routeName);
      return;
    }

    // 3) If logged in -> check onboarding
    final prefs = await SharedPreferences.getInstance();
    final seen = prefs.getBool(AppConstants.onboardingSeenKey) ?? false;

    if (!mounted) return;
    Navigator.pushReplacementNamed(context, seen ? AppShell.routeName : IntroScreen.routeName);
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
