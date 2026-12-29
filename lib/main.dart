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
      home: Stage12InteractionPage(),
    ),
  );
}

class Stage12InteractionPage extends StatefulWidget {
  const Stage12InteractionPage({super.key});

  @override
  State<Stage12InteractionPage> createState() => _Stage12InteractionPageState();
}

class _Stage12InteractionPageState extends State<Stage12InteractionPage> {
  final Set<String> _favorites = <String>{};
  String _selectedInfo = 'Ketuk kartu atau tekan lama untuk melihat info course.';

  void _toggleFavorite(String code, String title) {
    setState(() {
      if (_favorites.contains(code)) {
        _favorites.remove(code);
        _selectedInfo = '$title dihapus dari favorite.';
      } else {
        _favorites.add(code);
        _selectedInfo = '$title ditandai sebagai favorite.';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('P5 - Tahap 12: Interaction')),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.fromLTRB(12, 12, 12, 6),
            child: ListTile(
              leading: const Icon(Icons.touch_app),
              title: const Text('$studentId - $studentName'),
              subtitle: Text(_selectedInfo),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: courses.length,
              itemBuilder: (context, index) {
                final course = courses[index];
                final code = course['code'].toString();
                final title = course['title'].toString();
                final isFavorite = _favorites.contains(code);

                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  clipBehavior: Clip.antiAlias,
                  child: GestureDetector(
                    onLongPress: () {
                      setState(() {
                        _selectedInfo =
                            'Long press: $code • $title (${course['credits']} SKS, ${course['status']})';
                      });
                    },
                    child: InkWell(
                      onTap: () => _toggleFavorite(code, title),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    title,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '$code • ${course['credits']} SKS • ${course['status']}',
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () => _toggleFavorite(code, title),
                              icon: Icon(
                                isFavorite
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: isFavorite ? Colors.red : null,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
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