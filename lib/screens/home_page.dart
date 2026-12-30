import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../widgets/local_state_demo.dart';
import '../widgets/value_notifier_demo.dart';
import '../widgets/provider_usage_demo.dart';
import '../models/course.dart';
import '../widgets/async_course_list.dart';

class HomePage extends StatelessWidget {
  final int totalCourses;
  final int favoriteCount;
  final int feedbackCount;
  final VoidCallback onOpenCourses;

  const HomePage({
    super.key,
    required this.totalCourses,
    required this.favoriteCount,
    required this.feedbackCount,
    required this.onOpenCourses,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final tier = width < 600
        ? 'Compact'
        : width < 840
            ? 'Medium'
            : 'Expanded';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.badge, size: 32),
              title: const Text('$studentId - $studentName'),
              subtitle: Text(
                'Mode layout aktif: $tier (${width.toStringAsFixed(0)} px)',
              ),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              Chip(label: Text('Courses: $totalCourses')),
              Chip(label: Text('Favorites: $favoriteCount')),
              Chip(label: Text('Feedback: $feedbackCount')),
            ],
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: onOpenCourses,
            icon: const Icon(Icons.arrow_forward),
            label: const Text('Jelajahi Daftar Course'),
          ),
        ],
      ),
    );
  }
}