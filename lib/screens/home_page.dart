import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../models/course.dart';
import '../providers/course_provider.dart';
import '../widgets/course_card.dart';
import 'course_detail_page.dart';

// Fungsi GET sementara Tahap 2-3 (akan dipindahkan ke CourseApiService di Tahap 4)
Future<List<Course>> fetchCourses() async {
  final response = await http.get(Uri.parse(apiUrl));
  if (response.statusCode == 200) {
    final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
    return data
        .map((e) => Course.fromJson(e as Map<String, dynamic>))
        .toList();
  }
  throw Exception('HTTP ${response.statusCode}');
}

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

    return RefreshIndicator(
      onRefresh: () => context.read<CourseProvider>().loadCourses(),
      child: ListView(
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
                onPressed: () => context.read<CourseProvider>().loadCourses(),
                icon: const Icon(Icons.refresh),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const _HttpModelPreviewCard(),
          const SizedBox(height: 12),
          if (provider.isLoading)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (provider.error != null)
            Card(
              color: Colors.red.shade50,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Gagal memuat data: ${provider.error}'),
                    const SizedBox(height: 8),
                    FilledButton(
                      onPressed: () =>
                          context.read<CourseProvider>().loadCourses(),
                      child: const Text('Coba Lagi'),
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
              'Course Sedang Aktif',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            if (activeCourses.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Tidak ada course aktif saat ini.'),
                ),
              )
            else
              ...activeCourses.map(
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

class _HttpModelPreviewCard extends StatefulWidget {
  const _HttpModelPreviewCard();

  @override
  State<_HttpModelPreviewCard> createState() => _HttpModelPreviewCardState();
}

class _HttpModelPreviewCardState extends State<_HttpModelPreviewCard> {
  bool _loading = false;
  String? _error;
  List<Course> _apiCourses = <Course>[];

  @override
  void initState() {
    super.initState();
    _loadApiPreview();
  }

  Future<void> _loadApiPreview() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final items = await fetchCourses();
      debugPrint('[$studentId] Model Course parsed: ${items.length} item');
      if (!mounted) return;
      setState(() {
        _apiCourses = items.take(3).toList();
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = e.toString());
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: _error != null ? Colors.red.shade50 : Colors.blue.shade50,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Preview Model Course dari API (Tahap 3)',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                IconButton(
                  tooltip: 'Muat ulang',
                  onPressed: _loading ? null : _loadApiPreview,
                  icon: const Icon(Icons.sync),
                ),
              ],
            ),
            if (_loading)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (_error != null)
              Text('Error: $_error')
            else
              ..._apiCourses.map(
                (course) => ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    radius: 16,
                    child: Text(
                      course.id?.toString() ?? '-',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  title: Text(
                    course.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    '${course.code} • ${course.credits} SKS • status: ${course.status}',
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}