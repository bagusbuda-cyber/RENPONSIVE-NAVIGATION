import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../providers/course_provider.dart';

class AsyncCourseList extends StatelessWidget {
  const AsyncCourseList({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CourseProvider>();

    if (provider.isLoading) {
      return const Padding(
        padding: EdgeInsets.all(24),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (provider.error != null) {
      return Card(
        color: Colors.red.shade50,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Gagal memuat data course',
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
              ),
              const SizedBox(height: 6),
              Text(provider.error!),
              const SizedBox(height: 8),
              FilledButton(
                onPressed: () => context.read<CourseProvider>().loadCourses(),
                child: const Text('Coba Lagi'),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Daftar Course JSON (${provider.courses.length})',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            IconButton(
              tooltip: 'Muat ulang',
              onPressed: () => context.read<CourseProvider>().loadCourses(),
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        const Text('$studentId - $studentName', style: TextStyle(fontSize: 12)),
        const SizedBox(height: 8),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: provider.courses.length,
          itemBuilder: (context, index) {
            final course = provider.courses[index];
            final isFav = provider.isFavorite(course.code);
            return Card(
              child: ListTile(
                title: Text(course.title),
                subtitle: Text(
                  '${course.code} • ${course.credits} SKS • ${course.status}',
                ),
                trailing: IconButton(
                  onPressed: () =>
                      context.read<CourseProvider>().toggleFavorite(course.code),
                  icon: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    color: isFav ? Colors.red : null,
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}