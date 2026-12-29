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

class CourseListPage extends StatelessWidget {
  const CourseListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('P5 - Tahap 8: Course List')),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.fromLTRB(12, 12, 12, 6),
            child: ListTile(
              leading: const Icon(Icons.school),
              title: const Text('$studentId - $studentName'),
              subtitle: const Text('Tekan item course untuk melihat detail'),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: courses.length,
              itemBuilder: (context, index) {
                final course = courses[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    title: Text(course['title'].toString()),
                    subtitle: Text(
                      '${course['code']} • ${course['credits']} SKS • ${course['status']}',
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => CourseDetailPage(course: course),
                        ),
                      );
                    },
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

  const CourseDetailPage({
    super.key,
    required this.course,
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
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Kembali'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}