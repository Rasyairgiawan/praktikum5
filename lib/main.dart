import 'package:flutter/material.dart';

void main() {
  runApp(const MusicCardApp());
}

class MusicCardApp extends StatelessWidget {
  const MusicCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tugas Modul 5',
      debugShowCheckedModeBanner: false, // Menghilangkan banner debug
      // a. Gunakan ThemeData.dark() agar tampilan aplikasi terlihat gelap dan elegan
      theme: ThemeData.dark(),
      home: Scaffold(
        appBar: AppBar(
          // b. Buat judul aplikasi pada AppBar dan posisikan di tengah
          title: const Text('Sedang memutar'),
          centerTitle: true,
          backgroundColor: Colors.transparent, // Mengikuti tampilan di gambar yang menyatu
          elevation: 0,
        ),
        // c. Tempatkan widget Card di bagian tengah layar menggunakan Center
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0), // Jarak margin luar card
            child: Card(
              // d. Atur properti Card: elevation, shape, dll
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              color: const Color(0xFF1E1E24), // Warna card sedikit lebih terang dari background
              child: Padding(
                // d. padding: EdgeInsets.all(12) di dalam Card untuk memberi ruang
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min, // Agar card menyesuaikan tinggi isi
                  children: [
                    // Memberikan jarak dari atas ke ikon album dengan SizedBox
                    const SizedBox(height: 20),
                    
                    // Ikon Cover Album berukuran besar di tengah
                    const Icon(
                      Icons.album, 
                      size: 120, // Ukuran ikon besar seperti di gambar
                      color: Colors.blueGrey, // Warna menyesuaikan di gambar referensi
                    ),
                    
                    // Jarak tetap vertikal antara cover album dengan bagian teks di bawahnya
                    const SizedBox(height: 40), 

                    // Baris untuk Teks dan Tombol Like
                    Row(
                      children: [
                        // Kolom Judul Lagu dan Nama Artis
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Di sini ada judul lagu',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            // SizedBox untuk jarak kecil antara judul dan artis
                            SizedBox(height: 6),
                            Text(
                              'Di sini ada nama artis',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.white54,
                              ),
                            ),
                          ],
                        ),
                        
                        // Spacer untuk mendorong ikon hati ke ujung paling kanan
                        const Spacer(), 

                        // Tombol Aksi (Like) dengan border merah
                        const Icon(
                          Icons.favorite_border,
                          color: Colors.redAccent, 
                          size: 28,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}