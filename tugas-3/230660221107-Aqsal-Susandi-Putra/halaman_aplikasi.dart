// halaman_aplikasi.dart
// Tugas 3 — Halaman Aplikasi Sederhana
// Aplikasi : Absensi Pekerja DAMRI
// Domain   : Absensi pekerja di lingkungan Perum DAMRI (sama dengan Tugas 1 dan 2)
// Nama     : Aqsal Susandi Putra
// NIM      : 230660221107
//
// Bantuan: Claude — menyusun kerangka kode dan komentar; kode telah dijalankan
//          dan dipahami oleh penulis.
//
// Cara menjalankan:
//   - DartPad (template App) : salin seluruh isi file ini lalu tekan Run, atau
//   - Flutter SDK            : salin ke lib/main.dart, lalu `flutter run -d chrome`

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Data statis riwayat kehadiran (contoh fiktif, bukan data asli).
// Setiap entri memakai kunci yang sama: tanggal, lokasi, masuk, pulang, status.
final List<Map<String, String>> daftarKehadiran = [
  {
    'tanggal': 'Selasa, 17 November 2026',
    'lokasi': 'Pool Pupar',
    'masuk': '07:58',
    'pulang': '--:--',
    'status': 'Hadir',
  },
  {
    'tanggal': 'Senin, 16 November 2026',
    'lokasi': 'Pool Pupar',
    'masuk': '07:58',
    'pulang': '16:02',
    'status': 'Hadir',
  },
  {
    'tanggal': 'Jumat, 13 November 2026',
    'lokasi': 'Pool Pupar',
    'masuk': '07:50',
    'pulang': '16:10',
    'status': 'Hadir',
  },
  {
    'tanggal': 'Kamis, 12 November 2026',
    'lokasi': '-',
    'masuk': '--:--',
    'pulang': '--:--',
    'status': 'Izin',
  },
  {
    'tanggal': 'Rabu, 11 November 2026',
    'lokasi': 'Pool Kemayoran',
    'masuk': '08:12',
    'pulang': '16:00',
    'status': 'Terlambat',
  },
  {
    'tanggal': 'Selasa, 10 November 2026',
    'lokasi': 'Pool Kemayoran',
    'masuk': '07:55',
    'pulang': '16:05',
    'status': 'Hadir',
  },
];

// Menentukan warna berdasarkan status kehadiran.
Color warnaStatus(String status) {
  if (status == 'Hadir') {
    return Colors.green.shade700;
  } else if (status == 'Terlambat') {
    return Colors.orange.shade800;
  } else if (status == 'Izin') {
    return Colors.blue.shade700;
  } else {
    return Colors.red.shade700;
  }
}

// Menentukan ikon berdasarkan status kehadiran.
IconData ikonStatus(String status) {
  if (status == 'Hadir') {
    return Icons.check_circle;
  } else if (status == 'Terlambat') {
    return Icons.access_time;
  } else if (status == 'Izin') {
    return Icons.event_note;
  } else {
    return Icons.local_hospital;
  }
}

// Widget akar aplikasi: membungkus halaman dengan MaterialApp.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Absensi Pekerja DAMRI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const HalamanAbsensi(),
    );
  }
}

// Halaman utama: Scaffold dengan AppBar, body, dan floatingActionButton.
class HalamanAbsensi extends StatelessWidget {
  const HalamanAbsensi({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Absensi Pekerja DAMRI'),
        centerTitle: true,
      ),
      // Column menyusun isi halaman secara vertikal.
      body: Column(
        children: [
          const RingkasanHariIni(),
          // Row: judul di kiri, jumlah hari di kanan.
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Riwayat Kehadiran',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text('${daftarKehadiran.length} hari terakhir'),
              ],
            ),
          ),
          // Expanded agar ListView mengisi sisa tinggi layar (mencegah overflow).
          Expanded(
            child: ListView.builder(
              // Ruang bawah agar item terakhir tidak tertutup tombol mengambang.
              padding: const EdgeInsets.only(bottom: 88),
              itemCount: daftarKehadiran.length,
              itemBuilder: (context, index) {
                return KartuKehadiran(data: daftarKehadiran[index]);
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Fitur absen dibuat pada pertemuan berikutnya'),
            ),
          );
        },
        icon: const Icon(Icons.fingerprint),
        label: const Text('Absen'),
      ),
    );
  }
}

// Kartu ringkasan hari ini. Stack menumpuk tiga lapis:
// latar kartu, ikon bus, lalu teks di depan.
class RingkasanHariIni extends StatelessWidget {
  const RingkasanHariIni({super.key});

  @override
  Widget build(BuildContext context) {
    final warna = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Stack(
        children: [
          // Lapis belakang: latar kartu.
          Container(
            width: double.infinity,
            height: 130,
            decoration: BoxDecoration(
              color: warna.primaryContainer,
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          // Lapis tengah: ikon bus sebagai hiasan di kanan bawah.
          Positioned(
            right: 16,
            bottom: 8,
            child: Icon(Icons.directions_bus, size: 72, color: warna.primary),
          ),
          // Lapis depan: teks. Batas kanan (right) menjaga teks tidak menimpa ikon.
          Positioned(
            left: 16,
            right: 100,
            top: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Selamat bekerja',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: warna.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Selasa, 17 November 2026',
                  style: TextStyle(color: warna.onPrimaryContainer),
                ),
                const SizedBox(height: 8),
                Text(
                  'Hari ini: sudah absen masuk pukul 07:58',
                  style: TextStyle(color: warna.onPrimaryContainer),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Satu baris riwayat kehadiran: ikon status, keterangan, dan label status.
class KartuKehadiran extends StatelessWidget {
  const KartuKehadiran({super.key, required this.data});

  final Map<String, String> data;

  @override
  Widget build(BuildContext context) {
    final tanggal = data['tanggal'] ?? '-';
    final lokasi = data['lokasi'] ?? '-';
    final masuk = data['masuk'] ?? '--:--';
    final pulang = data['pulang'] ?? '--:--';
    final status = data['status'] ?? '-';
    final warna = warnaStatus(status);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Icon(ikonStatus(status), color: warna, size: 32),
            const SizedBox(width: 12),
            // Expanded: keterangan mengisi ruang, label status tetap di kanan.
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tanggal,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 2),
                  Text(lokasi),
                  const SizedBox(height: 2),
                  Text('Masuk $masuk  •  Pulang $pulang'),
                ],
              ),
            ),
            Text(
              status,
              style: TextStyle(color: warna, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
