// 2415051064 - Made Bagus Buda Ariawan
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../models/course.dart';
import '../providers/course_provider.dart';
import 'course_form_page.dart';

class CourseDetailPage extends StatelessWidget {
  final Course course;

  const CourseDetailPage({
    super.key,
    required this.course,
  });

  Future<void> _confirmAndDelete(
    BuildContext context,
    Course currentCourse,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Course'),
        content: Text(
          'Yakin ingin menghapus "${currentCourse.code} - ${currentCourse.title}"?\n'
          'Jika ada di Favorites, data favorit juga akan dihapus.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red.shade700,
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;

    final courseId = currentCourse.id;
    if (courseId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('ID course tidak tersedia untuk dihapus'),
        ),
      );
      return;
    }

    try {
      await context.read<CourseProvider>().deleteCourse(courseId);
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Course ${currentCourse.code} - ${currentCourse.title} berhasil dihapus',
          ),
        ),
      );
      Navigator.pop(context);
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red.shade700,
          content: Text('Gagal menghapus course: $e'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CourseProvider>();
    final currentCourse = provider.courses.firstWhere(
      (c) => c.id != null && c.id == course.id,
      orElse: () => course,
    );
    final isFav = provider.isFavorite(currentCourse.code);

    return Scaffold(
      appBar: AppBar(
        title: Text(currentCourse.code),
        actions: [
          IconButton(
            tooltip: 'Edit Course',
            icon: const Icon(Icons.edit_outlined),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CourseFormPage(course: currentCourse),
                ),
              );
            },
          ),
          IconButton(
            tooltip: 'Hapus Course',
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _confirmAndDelete(context, currentCourse),
          ),
          IconButton(
            tooltip: isFav ? 'Hapus dari Favorites' : 'Tambah ke Favorites',
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav ? Colors.red : null,
            ),
            onPressed: () =>
                context.read<CourseProvider>().toggleFavorite(currentCourse.code),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    currentCourse.title,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text('Kode: ${currentCourse.code}'),
                  Text('SKS: ${currentCourse.credits}'),
                  Text('Status: ${currentCourse.status}'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            '$studentName • $studentId',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}