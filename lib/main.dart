import 'package:flutter/material.dart';

const String studentName = 'Made Bagus Buda Ariawan';
const String studentId = '2415051064';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Stage2MediaQueryPage(),
  ));
}

class Stage2MediaQueryPage extends StatelessWidget {
  const Stage2MediaQueryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final width = media.size.width;
    final height = media.size.height;
    final orientation = media.orientation;
    final layoutLabel = width < 600 ? 'Compact' : 'Wide';

    return Scaffold(
      appBar: AppBar(title: const Text('P5 - Tahap 2: MediaQuery')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$studentId - $studentName',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 12),
                Text('Width: ${width.toStringAsFixed(0)}'),
                Text('Height: ${height.toStringAsFixed(0)}'),
                Text('Orientation: $orientation'),
                const SizedBox(height: 8),
                Text('Kategori: $layoutLabel'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}