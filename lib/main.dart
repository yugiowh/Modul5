import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // a. Menggunakan ThemeData.dark() untuk tema gelap.
      theme: ThemeData.dark(),
      home: Scaffold(
        // b. Membuat AppBar dengan judul di tengah.
        appBar: AppBar(
          title: const Text('Sedang memutar'),
          centerTitle: true,
        ),
        // c. Menempatkan Card di tengah layar menggunakan Center.
        body: const Center(
          // d. Mengatur properti Card.
          child: MusicCard(),
        ),
      ),
    );
  }
}

class MusicCard extends StatelessWidget {
  const MusicCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      // ikut terpotong sesuai sudut rounded card.
      clipBehavior: Clip.antiAlias,
      child: Container(
        // Memberi ukuran pada Card agar layout lebih terdefinisi
        width: 400,
        height: 300,
        padding: const EdgeInsets.all(16.0),
        child: Column( // 1. Gunakan Column sebagai layout utama
          // crossAxisAlignment: CrossAxisAlignment.start, // Teks akan rata kiri
          children: [
            // Ikon Album di bagian atas
            const Padding(
              padding: EdgeInsets.only(top: 45.0),
              child: Icon(
                Icons.album,
                size: 150, // Ikon diperbesar sebagai fokus utama
                color: Colors.grey,
              ),
            ),

            // 2. Spacer ini akan mendorong elemen berikutnya ke paling bawah
            const Spacer(),

            // 3. Row untuk menampung teks dan ikon love di bagian bawah
            Row(
              crossAxisAlignment: CrossAxisAlignment.end, // Agar align dengan baseline
              children: [
                // Column untuk teks (agar tetap rata kiri)
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Idea22',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Gibran Alcocer',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                // 4. Spacer di dalam Row mendorong ikon ke kanan
                const Spacer(),
                // Ikon Love
                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.favorite_outline,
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