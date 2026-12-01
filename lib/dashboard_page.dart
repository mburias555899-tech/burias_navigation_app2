import 'package:flutter/material.dart';
import 'dandelion_theme.dart';
import 'student_crud_page.dart';
import 'image_upload_page.dart';

class DashboardPage extends StatelessWidget {
  final String username;
  final ValueChanged<int>? onNavigate;

  const DashboardPage({super.key, required this.username, this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(26),
            decoration: BoxDecoration(
              color: DandelionTheme.paleYellow,
              borderRadius: BorderRadius.circular(26),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.wb_sunny_rounded, size: 44,
                    color: DandelionTheme.ink),
                const SizedBox(height: 16),
                Text('Hello, $username!',
                  style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
                const SizedBox(height: 8),
                const Text('A bright day to learn something new.',
                  style: TextStyle(fontSize: 16, color: DandelionTheme.muted)),
              ],
            ),
          ),
          const SizedBox(height: 30),
          const Text('Explore your space',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          const Text('Everything you need, all in one place.',
            style: TextStyle(color: DandelionTheme.muted)),
          const SizedBox(height: 18),
          _FeatureCard(
            icon: Icons.calculate_rounded,
            title: 'Calculator',
            subtitle: 'Perform basic arithmetic operations.',
            onTap: () => onNavigate?.call(1),
          ),
          const SizedBox(height: 12),
          _FeatureCard(
            icon: Icons.groups_rounded,
            title: 'Social Media',
            subtitle: 'Create posts, like posts, and add comments.',
            onTap: () => onNavigate?.call(2),
          ),
          const SizedBox(height: 12),
          _FeatureCard(
            icon: Icons.school_rounded,
            title: 'Manage Student Records',
            subtitle: 'Add, view, edit, and delete student records.',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const StudentCrudPage()),
            ),
          ),
          const SizedBox(height: 12),
          _FeatureCard(
            icon: Icons.person_rounded,
            title: 'Student Profile',
            subtitle: 'View your information and log out.',
            onTap: () => onNavigate?.call(3),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const ImageUploadPage(),
                ),
              );
            },
            icon: const Icon(Icons.cloud_upload),
            label: const Text('Upload Image'),
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: DandelionTheme.paleYellow,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: DandelionTheme.ink, size: 28),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                      style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 3),
                    Text(subtitle,
                      style: const TextStyle(color: DandelionTheme.muted)),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios_rounded, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}