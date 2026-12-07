import 'package:material_ui/material_ui.dart';
import '../app_info.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 16),
          Center(
            child: ClipOval(
              child: Image.asset(
                AppInfo.photoPath,
                width: 120,
                height: 120,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const SizedBox(
                    width: 120,
                    height: 120,
                    child: Icon(Icons.person, size: 80),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            AppInfo.appName,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          const Text(
            AppInfo.studentName,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20),
          ),
          const SizedBox(height: 8),
          const Text(
            'Student ID: ${AppInfo.studentId}',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          const Text(
            'Mobile App Design - Final Project',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          const Text(
            'Explore recipes, search for meals, and save your favorites.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          const Text(
            'Recipe data from TheMealDB.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
