import 'package:flutter/material.dart';

const String studentName = 'Made Bagus Buda Ariawan';
const String studentId = '2415051064';

const List<String> skills = [
  'Flutter',
  'Dart',
  'Responsive UI',
  'Navigation',
  'State',
  'REST API',
  'Git',
];

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Stage4FlexiblePage(),
    ),
  );
}

class Stage4FlexiblePage extends StatelessWidget {
  const Stage4FlexiblePage({super.key});

  Widget _buildPanel(String label, Color color) {
    return Container(
      height: 90,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('P5 - Tahap 4: Expanded & Wrap')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '$studentId - $studentName',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: _buildPanel('Panel A (flex 2)', Colors.blue.shade100),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 1,
                  child: _buildPanel('Panel B (flex 1)', Colors.teal.shade100),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Skills (Wrap):',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: skills.map((skill) => Chip(label: Text(skill))).toList(),
            ),
          ],
        ),
      ),
    );
  }
}