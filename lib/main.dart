import 'package:flutter/material.dart';

const String studentName = 'Made Bagus Buda Ariawan';
const String studentId = '2415051064';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Stage6ScrollPage(),
    ),
  );
}

class Stage6ScrollPage extends StatefulWidget {
  const Stage6ScrollPage({super.key});

  @override
  State<Stage6ScrollPage> createState() => _Stage6ScrollPageState();
}

class _Stage6ScrollPageState extends State<Stage6ScrollPage> {
  final TextEditingController _noteController = TextEditingController();
  final TextEditingController _topicController = TextEditingController();

  @override
  void dispose() {
    _noteController.dispose();
    _topicController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(title: const Text('P5 - Tahap 6: Scroll & Keyboard')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: ListTile(
                  leading: const Icon(Icons.person),
                  title: const Text('$studentId - $studentName'),
                  subtitle: const Text('Profil & Form Uji Keyboard'),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _topicController,
                decoration: const InputDecoration(
                  labelText: 'Topik Fokus',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _noteController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Catatan Praktikum',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              for (int i = 1; i <= 6; i++)
                Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: Text('#$i'),
                    title: Text('Ringkasan Modul $i'),
                    subtitle: const Text(
                      'Konten tambahan untuk memastikan tinggi halaman melebihi layar.',
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}