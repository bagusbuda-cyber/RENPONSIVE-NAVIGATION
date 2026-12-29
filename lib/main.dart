import 'package:flutter/material.dart';

const String studentName = 'Made Bagus Buda Ariawan';
const String studentId = '2415051064';

const List courses = [
  {
    'code': 'MOB01',
    'title': 'Dart Fundamentals',
    'credits': 3,
    'status': 'Done',
  },
  {
    'code': 'MOB02',
    'title': 'Flutter UI Basics',
    'credits': 3,
    'status': 'Done',
  },
  {
    'code': 'MOB03',
    'title': 'Local JSON & Assets',
    'credits': 2,
    'status': 'Done',
  },
  {
    'code': 'MOB04',
    'title': 'Responsive Layout',
    'credits': 3,
    'status': 'Active',
  },
  {
    'code': 'MOB05',
    'title': 'Navigation Stack',
    'credits': 3,
    'status': 'Planned',
  },
  {
    'code': 'MOB06',
    'title': 'User Interaction',
    'credits': 3,
    'status': 'Planned',
  },
];

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CourseListPage(),
    ),
  );
}

class CourseListPage extends StatefulWidget {
  const CourseListPage({super.key});

  @override
  State<CourseListPage> createState() => _CourseListPageState();
}

class _CourseListPageState extends State<CourseListPage> {
  final Set<String> _favorites = <String>{};

  Future<void> _openDetail(Map<String, dynamic> course) async {
    final code = course['code'].toString();
    final isCurrentlyFavorite = _favorites.contains(code);

    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute<bool>(
        builder: (_) => CourseDetailPage(
          course: course,
          isFavorite: isCurrentlyFavorite,
        ),
      ),
    );

    if (!mounted) return;
    if (result == true) {
      setState(() => _favorites.add(code));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${course['title']} ditambahkan ke Favorite'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('P5 - Tahap 9: Returning Data')),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.fromLTRB(12, 12, 12, 6),
            child: ListTile(
              leading: const Icon(Icons.school),
              title: const Text('$studentId - $studentName'),
              subtitle: Text('Favorite tersimpan: ${_favorites.length} course'),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: courses.length,
              itemBuilder: (context, index) {
                final course = courses[index];
                final code = course['code'].toString();
                final isFav = _favorites.contains(code);

                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    title: Text(course['title'].toString()),
                    subtitle: Text(
                      '$code • ${course['credits']} SKS • ${course['status']}',
                    ),
                    trailing: Icon(
                      isFav ? Icons.favorite : Icons.chevron_right,
                      color: isFav ? Colors.red : null,
                    ),
                    onTap: () => _openDetail(course),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class CourseDetailPage extends StatelessWidget {
  final Map<String, dynamic> course;
  final bool isFavorite;

  const CourseDetailPage({
    super.key,
    required this.course,
    required this.isFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(course['title'].toString())),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  '$studentId - $studentName',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 12),
                Text(
                  course['title'].toString(),
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text('Kode: ${course['code']}'),
                Text('SKS: ${course['credits']}'),
                Text('Status: ${course['status']}'),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () => Navigator.pop(context, true),
                  icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
                  label: Text(isFavorite ? 'Sudah Favorite' : 'Pilih / Favorite'),
                ),
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text('Kembali Tanpa Pilih'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}