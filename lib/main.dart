import 'dart:math'; // Kita perlu ini untuk angka acak
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ===============================================
// WIDGET UTAMA (STATELESS)
// ===============================================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Aplikasi Pengocok Dadu'), // Judul diubah
          backgroundColor: Colors.redAccent,
          foregroundColor: Colors.white,
        ),
        body: const TampilanUtama(),
      ),
    );
  }
}

// ===============================================
// WIDGET TAMPILAN STATIS (STATELESS)
// Berisi layout utama
// ===============================================
class TampilanUtama extends StatelessWidget {
  const TampilanUtama({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        // Column untuk menyusun semua konten ke bawah
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'Selamat Datang di Pengocok Dadu!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // Menampilkan gambar dari Internet (syarat terpenuhi)
            const Text('Gambar Hiasan (dari Internet):', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                'https://picsum.photos/seed/flutter-dice/400/200',
              ),
            ),
            const Divider(height: 40),

            // Row untuk menempatkan widget stateful kita di tengah
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Ini adalah widget dinamis kita
                PengocokDadu(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ===============================================
// WIDGET INTERAKTIF (STATEFUL) - INI BAGIAN UTAMANYA
// Mengelola state untuk UI dinamis (gambar dadu)
// ===============================================
class PengocokDadu extends StatefulWidget {
  // Tetap menggunakan super.key
  const PengocokDadu({super.key});

  @override
  State<PengocokDadu> createState() => _PengocokDaduState();
}

class _PengocokDaduState extends State<PengocokDadu> {
  // 1. Variabel 'state' kita sekarang adalah nomor dadu.
  //    Kita beri nilai awal 1.
  int _nomorDadu = 1;
  final Random _generator = Random();

  void _kocokDadu() {
    // setState() akan memberitahu Flutter untuk update tampilan
    setState(() {
      // 2. Hasilkan angka acak dari 1 sampai 6
      //    _generator.nextInt(6) menghasilkan 0-5, jadi kita tambah 1.
      _nomorDadu = _generator.nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 3. Menampilkan gambar ASET LOKAL secara dinamis
        //    Nama file akan berubah tergantung state '_nomorDadu'
        Image.asset(
          'assets/images/dice_$_nomorDadu.png',
          width: 200, // Kita atur lebarnya
          gaplessPlayback: true, // Agar tidak berkedip saat gambar ganti
        ),
        const SizedBox(height: 20),

        // 4. Menampilkan Teks secara dinamis
        Text(
          'Anda mendapat angka: $_nomorDadu',
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 20),

        // 5. Tombol untuk mengubah state
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.redAccent,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
          ),
          onPressed: _kocokDadu, // Panggil fungsi pengocok dadu
          child: const Text('Kocok Dadu!'),
        ),
      ],
    );
  }
}