import 'package:flutter/material.dart';

const String studentName = 'Made Bagus Buda Ariawan';
const String studentId = '2415051064';

const List courses = [
  {'code': 'MOB01', 'title': 'Dart Fundamentals', 'status': 'Done'},
  {'code': 'MOB02', 'title': 'Flutter UI Basics', 'status': 'Done'},
  {'code': 'MOB03', 'title': 'Local JSON & Assets', 'status': 'Done'},
  {'code': 'MOB04', 'title': 'Responsive Layout', 'status': 'Active'},
  {'code': 'MOB05', 'title': 'Navigation Stack', 'status': 'Planned'},
  {'code': 'MOB06', 'title': 'User Interaction', 'status': 'Planned'},
];

int columnsFor(double width) {
  if (width < 600) return 1;
  if (width < 840) return 2;
  return 3;
}

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Stage5GridPage(),
    ),
  );
}

class Stage5GridPage extends StatelessWidget {
  const Stage5GridPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('P5 - Tahap 5: Responsive GridView')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final columns = columnsFor(constraints.maxWidth);

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                margin: const EdgeInsets.fromLTRB(12, 12, 12, 6),
                child: ListTile(
                  leading: const Icon(Icons.school),
                  title: const Text('$studentId - $studentName'),
                  subtitle: Text(
                    'Grid $columns kolom • maxWidth: ${constraints.maxWidth.toStringAsFixed(0)} px',
                  ),
                ),
              ),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: columns == 1 ? 3.2 : 1.7,
                  ),
                  itemCount: courses.length,
                  itemBuilder: (context, index) {
                    final course = courses[index];
                    return CourseCard(course: course);
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class CourseCard extends StatelessWidget {
  final Map<String, dynamic> course;
  const CourseCard({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              course['title'].toString(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(course['code'].toString()),
                Text(
                  course['status'].toString(),
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}