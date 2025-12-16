import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import 'auth_shell_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: cs.primaryContainer,
                    child: Icon(Icons.person_rounded, color: cs.onPrimaryContainer),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Jisu Customer', style: TextStyle(fontWeight: FontWeight.w900)),
                        SizedBox(height: 4),
                        Text('Premium Member (Mock)', style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.settings_outlined),
                  title: const Text('Settings'),
                  subtitle: Text('Theme, notifications (mock)', style: TextStyle(color: cs.outline)),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.support_agent_outlined),
                  title: const Text('Support'),
                  subtitle: Text(AppConstants.supportEmail, style: TextStyle(color: cs.outline)),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: const Text('About'),
                  subtitle: Text('Jisu Clean v1.0 (local JSON demo)', style: TextStyle(color: cs.outline)),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
ListTile(
  leading: const Icon(Icons.logout_rounded),
  title: const Text('Logout'),
  onTap: () async {
    await context.read<AuthProvider>().logout();
    if (!context.mounted) return;
    Navigator.pushNamedAndRemoveUntil(
      context,
      AuthShellScreen.routeName,
      (_) => false,
    );
  },
),

        ],
      ),
    );
  }
}
