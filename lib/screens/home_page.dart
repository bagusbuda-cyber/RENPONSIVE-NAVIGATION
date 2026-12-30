// 2415051064 - Made Bagus Buda Ariawan
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../providers/course_provider.dart';
import '../widgets/course_card.dart';
import '../widgets/error_view.dart';
import 'course_detail_page.dart';
import 'course_form_page.dart';

class HomePage extends StatelessWidget {
  final int feedbackCount;
  final VoidCallback onOpenCourses;
  final VoidCallback onOpenFavorites;

  const HomePage({
    super.key,
    required this.feedbackCount,
    required this.onOpenCourses,
    required this.onOpenFavorites,
  });

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CourseProvider>();
    final activeCourses =
        provider.courses.where((c) => c.status == 'active').toList();
    final previewCourses = activeCourses.isNotEmpty
        ? activeCourses
        : provider.courses.take(3).toList();

    return RefreshIndicator(
      onRefresh: () => context.read<CourseProvider>().loadCourses(),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person)),
              title: const Text(
                studentName,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: const Text('NIM: $studentId • Course Data Manager'),
              trailing: IconButton(
                tooltip: 'Muat ulang data',
                onPressed: provider.isLoading
                    ? null
                    : () => context.read<CourseProvider>().loadCourses(),
                icon: const Icon(Icons.refresh),
              ),
            ),
          ),
          SizedBox(
            width: double.infinity,
            child: FilledButton.tonalIcon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const CourseFormPage(),
                  ),
                );
              },
              icon: const Icon(Icons.add),
              label: const Text('Tambah Course'),
            ),
          ),
          const SizedBox(height: 12),
          if (provider.isLoading)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 48),
              child: Center(
                child: Column(
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 12),
                    Text('Memuat data course...'),
                  ],
                ),
              ),
            )
          else if (provider.error != null)
            ErrorView(
              message: provider.error!,
              onRetry: () => context.read<CourseProvider>().loadCourses(),
            )
          else if (provider.courses.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const Icon(Icons.inbox_outlined, size: 48),
                    const SizedBox(height: 8),
                    const Text(
                      'Data course belum tersedia',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () =>
                          context.read<CourseProvider>().loadCourses(),
                      icon: const Icon(Icons.refresh),
                      label: const Text('Muat Ulang'),
                    ),
                  ],
                ),
              ),
            )
          else ...[
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                Chip(label: Text('Total Course: ${provider.courses.length}')),
                Chip(label: Text('Total SKS: ${provider.totalCredits}')),
                Chip(label: Text('Selesai: ${provider.doneCount}')),
                Chip(label: Text('Aktif: ${provider.activeCount}')),
                Chip(label: Text('Favorites: ${provider.favoriteCount}')),
                Chip(label: Text('Feedback: $feedbackCount')),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: onOpenCourses,
                    icon: const Icon(Icons.school),
                    label: const Text('Jelajahi Courses'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onOpenFavorites,
                    icon: const Icon(Icons.favorite),
                    label: Text('Favorites (${provider.favoriteCount})'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              activeCourses.isNotEmpty
                  ? 'Course Sedang Aktif'
                  : 'Course dari REST API',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            ...previewCourses.map(
              (course) => CourseCard(
                course: course,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CourseDetailPage(course: course),
                    ),
                  );
                },
              ),
            ),
          ],
        ],
      ),
    );
  }
}