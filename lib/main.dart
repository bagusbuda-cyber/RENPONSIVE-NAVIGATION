import 'package:flutter/material.dart';

const String studentName = 'Made Bagus Buda Ariawan';
const String studentId = '2415051064';

const List courses = [
  {'code': 'MOB01', 'title': 'Dart Fundamentals', 'credits': 3, 'status': 'Done'},
  {'code': 'MOB02', 'title': 'Flutter UI Basics', 'credits': 3, 'status': 'Done'},
  {'code': 'MOB03', 'title': 'Local JSON & Assets', 'credits': 2, 'status': 'Done'},
  {'code': 'MOB04', 'title': 'Responsive Layout', 'credits': 3, 'status': 'Active'},
  {'code': 'MOB05', 'title': 'Navigation Stack', 'credits': 3, 'status': 'Planned'},
  {'code': 'MOB06', 'title': 'User Interaction', 'credits': 3, 'status': 'Planned'},
];

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Stage10NavPage(),
    ),
  );
}

class Stage10NavPage extends StatefulWidget {
  const Stage10NavPage({super.key});

  @override
  State<Stage10NavPage> createState() => _Stage10NavPageState();
}

class _Stage10NavPageState extends State<Stage10NavPage> {
  int _selectedIndex = 0;

  static const List<String> _titles = [
    'Home',
    'Courses',
    'Profile',
  ];

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      const _HomeTab(),
      const _CoursesTab(),
      const _ProfileTab(),
    ];

    return Scaffold(
      appBar: AppBar(title: Text('P5 - Tahap 10: ${_titles[_selectedIndex]}')),
      body: pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.school), label: 'Courses'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class _HomeTab extends StatelessWidget {
  const _HomeTab();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '$studentId - $studentName',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              const Text('Selamat datang di Course Explorer (Pertemuan 5).'),
              const SizedBox(height: 4),
              Text('Total course tersedia: ${courses.length}'),
            ],
          ),
        ),
      ),
    );
  }
}

class _CoursesTab extends StatelessWidget {
  const _CoursesTab();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: courses.length,
      itemBuilder: (context, index) {
        final course = courses[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            title: Text(course['title'].toString()),
            subtitle: Text('${course['code']} • ${course['credits']} SKS'),
            trailing: Text(course['status'].toString()),
          ),
        );
      },
    );
  }
}

class _ProfileTab extends StatelessWidget {
  const _ProfileTab();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Card(
        child: ListTile(
          leading: const Icon(Icons.badge, size: 32),
          title: const Text(studentName),
          subtitle: const Text('NIM: $studentId • Prodi Ilmu Komputer / Informatika'),
        ),
      ),
    );
  }
}