import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../models/course.dart';
import '../providers/course_provider.dart';
import '../widgets/course_card.dart';
import 'course_detail_page.dart';
import '../widgets/error_view.dart';


class CoursesPage extends StatefulWidget {
  const CoursesPage({super.key});

  @override
  State<CoursesPage> createState() => _CoursesPageState();
}

class _CoursesPageState extends State<CoursesPage> {
  String _query = '';

  void _openDetail(Course course) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CourseDetailPage(course: course),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CourseProvider>();
    if (provider.isLoading) {
    return const Center(child: CircularProgressIndicator());
    }
    if (provider.error != null) {
      return ErrorView(
        message: provider.error!,
        onRetry: provider.loadCourses,
      );
    }
    if (provider.courses.isEmpty) {
      return const Center(child: Text('Data course belum tersedia'));
    }

    if (provider.isLoading && provider.courses.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Gagal memuat data: ${provider.error}'),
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

    final filteredCourses = provider.filterCourses(_query);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
          child: Row(
            children: [
              const Expanded(
                child: Text(
                  '$studentId • $studentName',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              Text('Tampil: ${filteredCourses.length}/${provider.courses.length}'),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: TextField(
            decoration: const InputDecoration(
              hintText: 'Cari kode atau nama course...',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
            onChanged: (value) {
              setState(() {
                _query = value;
              });
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Wrap(
            spacing: 8,
            children: [
              ChoiceChip(
                label: const Text('Semua'),
                selected: provider.selectedStatus == 'all',
                onSelected: (_) =>
                    context.read<CourseProvider>().setStatusFilter('all'),
              ),
              ChoiceChip(
                label: const Text('Active'),
                selected: provider.selectedStatus == 'active',
                onSelected: (_) =>
                    context.read<CourseProvider>().setStatusFilter('active'),
              ),
              ChoiceChip(
                label: const Text('Done'),
                selected: provider.selectedStatus == 'done',
                onSelected: (_) =>
                    context.read<CourseProvider>().setStatusFilter('done'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () => context.read<CourseProvider>().loadCourses(),
            child: filteredCourses.isEmpty
                ? ListView(
                    children: const [
                      SizedBox(height: 80),
                      Center(child: Text('Course tidak ditemukan.')),
                    ],
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: filteredCourses.length,
                    itemBuilder: (context, index) {
                      final course = filteredCourses[index];
                      return CourseCard(
                        course: course,
                        onTap: () => _openDetail(course),
                      );
                    },
                  ),
          ),
        ),
      ],
    );
  }
}