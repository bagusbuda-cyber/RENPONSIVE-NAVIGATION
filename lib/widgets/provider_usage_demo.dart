import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../providers/course_provider.dart';

class ProviderUsageDemo extends StatelessWidget {
  const ProviderUsageDemo({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. watch(): mendengarkan perubahan dan memicu rebuild saat favoriteCount berubah
    final favoriteCount = context.watch<CourseProvider>().favoriteCount;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('$studentId - $studentName', style: TextStyle(fontSize: 12)),
            const SizedBox(height: 6),
            const Text(
              'Demo watch(), read(), dan Consumer',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Total Favorite (watch): $favoriteCount'),
            const SizedBox(height: 8),
            Row(
              children: [
                // 3. Consumer: hanya membungkus bagian kecil UI yang perlu ikut berubah
                Expanded(
                  child: Consumer<CourseProvider>(
                    builder: (context, provider, child) {
                      final isFav = provider.isFavorite('MOB05');
                      return Text(
                        isFav
                            ? 'Status MOB05 (Consumer): Favorite'
                            : 'Status MOB05 (Consumer): Belum Favorite',
                      );
                    },
                  ),
                ),
                // 2. read(): memanggil aksi tanpa mendaftarkan listener
                IconButton(
                  onPressed: () {
                    context.read<CourseProvider>().toggleFavorite('MOB05');
                  },
                  icon: Icon(
                    context.watch<CourseProvider>().isFavorite('MOB05')
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}