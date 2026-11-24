import 'package:flutter/material.dart';
import 'dandelion_theme.dart';
import 'demo_auth.dart';
import 'login_screen.dart';

class ProfilePage extends StatelessWidget {
  final String username;

  const ProfilePage({super.key, required this.username});

  void logout(BuildContext context) {
    DemoAuth.logout();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Profile')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: DandelionTheme.paleYellow,
                  borderRadius: BorderRadius.circular(26),
                ),
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 48,
                      backgroundColor: DandelionTheme.yellow,
                      child: Icon(Icons.person_rounded, size: 56,
                        color: DandelionTheme.ink),
                    ),
                    const SizedBox(height: 16),
                    const Text('Ma. Bea Julia L. Burias',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
                    const SizedBox(height: 8),
                    Text('Logged in as: $username',
                      style: const TextStyle(color: DandelionTheme.muted)),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text('Student Information',
                style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
              const SizedBox(height: 14),
              const Card(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    children: [
                      ListTile(
                        leading: Icon(Icons.badge_outlined),
                        title: Text('Student ID'),
                        subtitle: Text('555899'),
                      ),
                      Divider(indent: 16, endIndent: 16),
                      ListTile(
                        leading: Icon(Icons.school_outlined),
                        title: Text('Course and Section'),
                        subtitle: Text('CCE 106 (3450)'),
                      ),
                      Divider(indent: 16, endIndent: 16),
                      ListTile(
                        leading: Icon(Icons.email_outlined),
                        title: Text('Email'),
                        subtitle: Text('m.burias.555899@umindanao.edu.ph'),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () => logout(context),
                icon: const Icon(Icons.logout_rounded),
                label: const Text('Logout'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}