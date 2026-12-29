import 'package:flutter/material.dart';

const String studentName = 'Made Bagus Buda Ariawan';
const String studentId = '2415051064';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Stage1Page(),
  ));
}

class Stage1Page extends StatelessWidget {
  const Stage1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('P5 - Tahap 1: Responsive Problem')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Uji dulu width: 500 di emulator sempit/portrait, lalu ubah ke double.infinity
            Container(
              width: 500,
              padding: const EdgeInsets.all(16),
              color: Colors.blue.shade50,
              child: const Text(
                '$studentId - $studentName',
                maxLines: 1,
                softWrap: false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}