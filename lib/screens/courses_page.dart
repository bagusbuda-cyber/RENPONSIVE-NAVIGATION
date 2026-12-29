import 'package:flutter/material.dart';
import '../models/course_item.dart';
import '../widgets/course_card.dart';
import 'course_detail_page.dart';

class CoursesPage extends StatefulWidget {
  final List<CourseItem> courses;
  final Set<String> favorites;
  final ValueChanged<String> onToggleFavorite;

  const CoursesPage({
    super.key,
    required this.courses,
    required this.favorites,
    required this.onToggleFavorite,
  });

  @override
  State<CoursesPage> createState() => _CoursesPageState();
}

class _CoursesPageState extends State<CoursesPage> {
  String _query = '';

  Future<void> _openDetail(CourseItem course) async {
    final isFav = widget.favorites.contains(course.code);
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute<bool>(
        builder: (_) => CourseDetailPage(course: course, isFavorite: isFav),
      ),
    );

    if (!mounted || result == null) return;
    if (result != isFav) {
      widget.onToggleFavorite(course.code);
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          result
              ? '${course.title} ditandai sebagai Favorite'
              : '${course.title} dihapus dari Favorite',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = widget.courses.where((c) {
      final q = _query.trim().toLowerCase();
      if (q.isEmpty) return true;
      return c.title.toLowerCase().contains(q) ||
          c.code.toLowerCase().contains(q);
    }).toList();

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final isList = width < 600;
        final columns = width < 840 ? 2 : 3;

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 6),
              child: TextField(
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Search courses...',
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) => setState(() => _query = value),
              ),
            ),
            Expanded(
              child: isList
                  ? ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        final item = filtered[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: CourseCard(
                            course: item,
                            isFavorite: widget.favorites.contains(item.code),
                            onTap: () => _openDetail(item),
                            onToggleFavorite: () =>
                                widget.onToggleFavorite(item.code),
                          ),
                        );
                      },
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.all(12),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 1.65,
                      ),
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        final item = filtered[index];
                        return CourseCard(
                          course: item,
                          isFavorite: widget.favorites.contains(item.code),
                          onTap: () => _openDetail(item),
                          onToggleFavorite: () =>
                              widget.onToggleFavorite(item.code),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}