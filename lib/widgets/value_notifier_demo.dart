import 'package:flutter/material.dart';
import '../core/constants.dart';

class ValueNotifierDemo extends StatefulWidget {
  const ValueNotifierDemo({super.key});

  @override
  State<ValueNotifierDemo> createState() => _ValueNotifierDemoState();
}

class _ValueNotifierDemoState extends State<ValueNotifierDemo> {
  final ValueNotifier<int> _favCounter = ValueNotifier<int>(0);

  @override
  void dispose() {
    _favCounter.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('$studentId - $studentName', style: TextStyle(fontSize: 12)),
            const SizedBox(height: 6),
            const Text(
              'Demo ValueNotifier',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ValueListenableBuilder<int>(
              valueListenable: _favCounter,
              builder: (context, value, child) {
                return Text('Jumlah favorite (ValueNotifier): $value');
              },
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                FilledButton.tonal(
                  onPressed: () => _favCounter.value++,
                  child: const Text('+1 Favorite'),
                ),
                const SizedBox(width: 8),
                OutlinedButton(
                  onPressed: () => _favCounter.value = 0,
                  child: const Text('Reset'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}