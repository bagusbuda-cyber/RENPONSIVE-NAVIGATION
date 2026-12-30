import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../models/course.dart';
import '../providers/course_provider.dart';
import 'course_form_page.dart';

class CourseDetailPage extends StatelessWidget {
  final Course course;
  

  const CourseDetailPage({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    final isFav = context.watch<CourseProvider>().isFavorite(course.code);
    final provider = context.watch<CourseProvider>();
    final currentCourse = provider.courses.firstWhere(
      (c) => c.id != null && c.id == course.id,
      orElse: () => course,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(course.code),
        actions: [
          IconButton(
            tooltip: 'Edit Course',
            icon: const Icon(Icons.edit_outlined),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CourseFormPage(course: course),
                ),
              );
            },
          ),
          // ... tombol favorite yang sudah ada tetap dipertahankan
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '$studentId • $studentName',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            Text(
              course.title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text('Kode: ${course.code}'),
            Text('SKS: ${course.credits}'),
            Text('Status: ${course.status}'),
            const SizedBox(height: 16),
            Chip(
              avatar: Icon(
                isFav ? Icons.favorite : Icons.favorite_border,
                color: isFav ? Colors.red : null,
                size: 18,
              ),
              label: Text(
                isFav ? 'Status: Favorite' : 'Status: Belum Favorite',
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () {
                context.read<CourseProvider>().toggleFavorite(course.code);
              },
              icon: Icon(isFav ? Icons.favorite_border : Icons.favorite),
              label: Text(
                isFav ? 'Hapus dari Favorites' : 'Tambah ke Favorites',
              ),
            ),
          ],
        ),
      ),
    );
  }
}