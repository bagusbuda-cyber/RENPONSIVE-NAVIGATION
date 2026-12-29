import 'package:flutter/material.dart';

const String studentName = 'Made Bagus Buda Ariawan';
const String studentId = '2415051064';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Stage3LayoutBuilderPage(),
    ),
  );
}

class Stage3LayoutBuilderPage extends StatelessWidget {
  const Stage3LayoutBuilderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('P5 - Tahap 3: LayoutBuilder')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          if (width < 600) {
            return CompactLayout(maxWidth: width);
          } else if (width < 840) {
            return MediumLayout(maxWidth: width);
          }
          return ExpandedLayout(maxWidth: width);
        },
      ),
    );
  }
}

class CompactLayout extends StatelessWidget {
  final double maxWidth;
  const CompactLayout({super.key, required this.maxWidth});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: Colors.blue.shade50,
          child: ListTile(
            leading: const Icon(Icons.phone_android),
            title: const Text('$studentId - $studentName'),
            subtitle: Text('Compact (< 600) • maxWidth: ${maxWidth.toStringAsFixed(0)}'),
          ),
        ),
      ],
    );
  }
}

class MediumLayout extends StatelessWidget {
  final double maxWidth;
  const MediumLayout({super.key, required this.maxWidth});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: Card(
              color: Colors.teal.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.tablet_android, size: 32),
                    const SizedBox(height: 8),
                    const Text('$studentId - $studentName', style: TextStyle(fontWeight: FontWeight.bold)),
                    Text('Medium (600–839) • ${maxWidth.toStringAsFixed(0)} px'),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Card(
              child: Center(child: Text('Panel Pendamping Medium')),
            ),
          ),
        ],
      ),
    );
  }
}

class ExpandedLayout extends StatelessWidget {
  final double maxWidth;
  const ExpandedLayout({super.key, required this.maxWidth});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        NavigationRail(
          selectedIndex: 0,
          onDestinationSelected: (_) {},
          destinations: const [
            NavigationRailDestination(icon: Icon(Icons.home), label: Text('Home')),
            NavigationRailDestination(icon: Icon(Icons.school), label: Text('Courses')),
          ],
        ),
        const VerticalDivider(width: 1),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Card(
              color: Colors.indigo.shade50,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('$studentId - $studentName', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text('Expanded (>= 840) • maxWidth: ${maxWidth.toStringAsFixed(0)} px'),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}