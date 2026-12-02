import 'package:flutter/material.dart';
import 'dandelion_theme.dart';
import 'student_crud_page.dart';
import 'image_upload_page.dart';

class DashboardPage extends StatelessWidget {
  final String username;
  final ValueChanged<int>? onNavigate;
  const DashboardPage({super.key, required this.username, this.onNavigate});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Dashboard')),
    body: ListView(padding: const EdgeInsets.all(20), children: [
      Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(color: DandelionTheme.paleYellow, borderRadius: BorderRadius.circular(26)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Icon(Icons.wb_sunny_rounded, size: 44),
          const SizedBox(height: 12),
          const Text('Welcome back!', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          Text(username, style: const TextStyle(fontSize: 16, color: DandelionTheme.ink)),
          const SizedBox(height: 8),
          const Text('A bright day to learn something new.'),
        ]),
      ),
      const SizedBox(height: 24),
      const Text('Explore your space', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
      const SizedBox(height: 16),
      _tile(Icons.calculate_outlined, 'Calculator', 'Basic arithmetic operations', () => onNavigate?.call(1)),
      _tile(Icons.photo_library_outlined, 'Moments', 'Your photography-focused social feed', () => onNavigate?.call(2)),
      _tile(Icons.person_outline, 'Student Profile', 'Your account and student information', () => onNavigate?.call(3)),
      _tile(Icons.school_outlined, 'Manage Student Records', 'Create, view, update and delete records', () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const StudentCrudPage()))),
      _tile(Icons.cloud_upload_outlined, 'Upload Image', 'Upload photographs to your account', () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ImageUploadPage()))),
    ]),
  );

  Widget _tile(IconData icon, String title, String subtitle, VoidCallback onTap) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Card(child: ListTile(
      contentPadding: const EdgeInsets.all(16),
      leading: Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: DandelionTheme.paleYellow, borderRadius: BorderRadius.circular(14)), child: Icon(icon, color: DandelionTheme.ink)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: onTap,
    )),
  );
}