import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../providers/course_provider.dart';
import '../widgets/course_card.dart';
import 'course_detail_page.dart';

// Fungsi GET sementara untuk Tahap 2 (akan dipindahkan ke service di Tahap 4)
Future<List<dynamic>> fetchCourses() async {
  final response = await http.get(Uri.parse(apiUrl));
  if (response.statusCode == 200) {
    return jsonDecode(response.body) as List<dynamic>;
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
          const _HttpGetTestCard(),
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

class _HttpGetTestCard extends StatefulWidget {
  const _HttpGetTestCard();

  @override
  State<_HttpGetTestCard> createState() => _HttpGetTestCardState();
}

class _HttpGetTestCardState extends State<_HttpGetTestCard> {
  bool _loading = false;
  String _statusText = 'Belum diuji';
  bool _isError = false;

  @override
  void initState() {
    super.initState();
    _runGetTest();
  }

  Future<void> _runGetTest() async {
    setState(() {
      _loading = true;
      _isError = false;
    });

    try {
      final items = await fetchCourses();
      debugPrint('[$studentId] HTTP GET berhasil: ${items.length} item dari $apiUrl');
      if (!mounted) return;
      setState(() {
        _statusText = 'HTTP 200 OK • ${items.length} item berhasil diambil';
      });
    } catch (e) {
      debugPrint('[$studentId] HTTP GET error: $e');
      if (!mounted) return;
      setState(() {
        _isError = true;
        _statusText = 'Error: $e';
      });
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: _isError ? Colors.red.shade50 : Colors.blue.shade50,
      child: ListTile(
        leading: _loading
            ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2.5),
              )
            : Icon(_isError ? Icons.error_outline : Icons.cloud_done_outlined),
        title: const Text(
          'Uji HTTP GET (Tahap 2)',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text('$_statusText\n$apiUrl'),
        isThreeLine: true,
        trailing: IconButton(
          tooltip: 'Uji ulang GET',
          onPressed: _loading ? null : _runGetTest,
          icon: const Icon(Icons.sync),
        ),
      ),
    );
  }
}