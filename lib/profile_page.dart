import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dandelion_theme.dart';

class ProfilePage extends StatefulWidget {
  final User user;
  const ProfilePage({super.key, required this.user});
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}
class _ProfilePageState extends State<ProfilePage> {
  bool signingOut = false;
  Future<void> logout() async {
    if (signingOut) return;
    setState(() => signingOut = true);
    try { await FirebaseAuth.instance.signOut(); }
    catch (_) { if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Unable to sign out. Please retry.'))); }
    finally { if (mounted) setState(() => signingOut = false); }
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Student Profile')),
    body: ListView(padding: const EdgeInsets.all(20), children: [
      Container(padding: const EdgeInsets.all(28), decoration: BoxDecoration(color: DandelionTheme.paleYellow, borderRadius: BorderRadius.circular(26)), child: Column(children: [
        const CircleAvatar(radius: 48, backgroundColor: DandelionTheme.yellow, child: Icon(Icons.person_rounded, size: 54, color: DandelionTheme.ink)),
        const SizedBox(height: 16),
        const Text('Ma. Bea Julia L. Burias', textAlign: TextAlign.center, style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
        const SizedBox(height: 8),
        Text(widget.user.email ?? '', textAlign: TextAlign.center),
      ])),
      const SizedBox(height: 24),
      const Text('Student Information', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
      const SizedBox(height: 12),
      const Card(child: Column(children: [
        ListTile(leading: Icon(Icons.badge_outlined), title: Text('Student ID'), subtitle: Text('555899')),
        Divider(indent: 16, endIndent: 16),
        ListTile(leading: Icon(Icons.school_outlined), title: Text('Course and Section'), subtitle: Text('CCE 106 (3450)')),
      ])),
      const SizedBox(height: 20),
      const Text('Signed-in Account', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
      const SizedBox(height: 12),
      Card(child: Column(children: [
        ListTile(leading: const Icon(Icons.email_outlined), title: const Text('Email'), subtitle: SelectableText(widget.user.email ?? '')),
        const Divider(indent: 16, endIndent: 16),
        ListTile(leading: const Icon(Icons.key_outlined), title: const Text('Firebase UID'), subtitle: SelectableText(widget.user.uid)),
      ])),
      const SizedBox(height: 24),
      ElevatedButton.icon(onPressed: signingOut ? null : logout, icon: const Icon(Icons.logout), label: Text(signingOut ? 'Signing out...' : 'Logout')),
    ]),
  );
}