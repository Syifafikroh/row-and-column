import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Row and Column',
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Row and Column'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // ===== ROW PERTAMA =====
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                KotakBiruJempol(
                  warna: Colors.blue,
                  teks: 'Like',
                ),
                SizedBox(width: 16),
                KotakBiruJempol(
                  warna: Colors.green,
                  teks: 'Love',
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ===== ROW KEDUA =====
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                KotakBiruJempol(
                  warna: Colors.orange,
                  teks: 'Favorite',
                ),
                SizedBox(width: 16),
                KotakBiruJempol(
                  warna: Colors.purple,
                  teks: 'Heart',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ===== WIDGET KUSTOM =====
class KotakBiruJempol extends StatelessWidget {
  final Color warna;
  final String teks;

  const KotakBiruJempol({
    super.key,
    required this.warna,
    required this.teks,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: warna,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(
            Icons.favorite,
            color: Colors.red,
            size: 40,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          teks,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
