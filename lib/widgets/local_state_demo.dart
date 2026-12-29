import 'package:flutter/material.dart';
import '../core/constants.dart';

class LocalStateDemo extends StatefulWidget {
  const LocalStateDemo({super.key});

  @override
  State<LocalStateDemo> createState() => _LocalStateDemoState();
}

class _LocalStateDemoState extends State<LocalStateDemo> {
  bool _showDetail = false;
  bool _isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('$studentId - $studentName', style: TextStyle(fontSize: 12)),
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Demo Local State (setState)',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      _isFavorite = !_isFavorite;
                    });
                  },
                  icon: Icon(
                    _isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: _isFavorite ? Colors.red : null,
                  ),
                ),
              ],
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  _showDetail = !_showDetail;
                });
              },
              child: Text(_showDetail ? 'Sembunyikan Detail' : 'Tampilkan Detail'),
            ),
            if (_showDetail)
              const Text('State ini lokal dan hanya me-rebuild kartu ini saja.'),
          ],
        ),
      ),
    );
  }
}