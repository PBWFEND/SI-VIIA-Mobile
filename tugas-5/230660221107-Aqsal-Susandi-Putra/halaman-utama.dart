// halaman-utama.dart
// Tugas 5 — Prototype UI/UX: Layar utama "Beranda absensi"
// Aplikasi : Absensi Pekerja DAMRI
// Nama     : Aqsal Susandi Putra
// NIM      : 230660221107
//
// Layar ini menerjemahkan Layar 1 pada wireframe.png. Nomor (1)-(7) pada
// komentar merujuk anotasi wireframe, dan ID F-xx merujuk dokumen kebutuhan
// Tugas 4. Tanpa Navigator: navigasi antarlayar menjadi materi Pertemuan 6.
//
// Bantuan: Claude — menyusun kerangka kode dan komentar; kode telah dijalankan
//          dan dipahami oleh penulis.
//
// Cara menjalankan:
//   - DartPad (template App) : salin seluruh isi file ini lalu tekan Run, atau
//   - Flutter SDK            : salin ke lib/main.dart, lalu `flutter run -d chrome`
//
// Menguji keadaan kosong: pada MyApp, ganti
//   home: const HalamanUtama(),
// menjadi
//   home: const HalamanUtama(daftar: []),

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Data statis contoh (fiktif). Kunci konsisten pada setiap entri:
// tanggal, lokasi, masuk, pulang, status, sinkron.
const List<Map<String, String>> dataContoh = [
  {
    'tanggal': 'Selasa, 17 Nov 2026',
    'lokasi': 'Pool Pupar',
    'masuk': '07:58',
    'pulang': '--:--',
    'status': 'Hadir',
    'sinkron': 'Menunggu kirim',
  },
  {
    'tanggal': 'Senin, 16 Nov 2026',
    'lokasi': 'Pool Pupar',
    'masuk': '07:58',
    'pulang': '16:02',
    'status': 'Hadir',
    'sinkron': 'Terkirim',
  },
  {
    'tanggal': 'Jumat, 13 Nov 2026',
    'lokasi': 'Pool Pupar',
    'masuk': '07:50',
    'pulang': '16:10',
    'status': 'Hadir',
    'sinkron': 'Terkirim',
  },
  {
    'tanggal': 'Kamis, 12 Nov 2026',
    'lokasi': '-',
    'masuk': '--:--',
    'pulang': '--:--',
    'status': 'Izin',
    'sinkron': 'Terkirim',
  },
  {
    'tanggal': 'Rabu, 11 Nov 2026',
    'lokasi': 'Pool Kemayoran',
    'masuk': '08:12',
    'pulang': '16:00',
    'status': 'Terlambat',
    'sinkron': 'Terkirim',
  },
];

// Tema terpusat: seluruh warna berasal dari satu warna benih.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Absensi Pekerja DAMRI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const HalamanUtama(),
    );
  }
}

// Layar utama: Scaffold + AppBar + ringkasan + daftar + aksi utama.
class HalamanUtama extends StatelessWidget {
  const HalamanUtama({super.key, this.daftar = dataContoh});

  final List<Map<String, String>> daftar;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;

    return Scaffold(
      // (1) AppBar: judul layar + ikon akun pekerja (F-01)
      appBar: AppBar(
        title: const Text('Absensi Pekerja DAMRI'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.account_circle),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // (2) Kartu ringkasan hari ini (F-02, F-03)
          const RingkasanHariIni(),
          // (3) Judul daftar + jumlah hari (F-06)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Riwayat terbaru', style: teks.titleMedium),
                Text('${daftar.length} hari', style: teks.bodySmall),
              ],
            ),
          ),
          // Daftar riwayat, atau keadaan kosong bila daftar belum berisi.
          Expanded(
            child: daftar.isEmpty
                ? const KeadaanKosong()
                : ListView.builder(
                    // Ruang bawah agar item terakhir tidak tertutup tombol aksi.
                    padding: const EdgeInsets.only(bottom: 88),
                    itemCount: daftar.length,
                    itemBuilder: (context, index) {
                      return ItemKehadiran(data: daftar[index]);
                    },
                  ),
          ),
        ],
      ),
      // (7) Aksi utama: satu tombol besar, mudah dijangkau ibu jari (F-02, F-03)
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Feedback: setiap aksi mendapat respons yang terlihat.
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Absen masuk dicatat (contoh tampilan)'),
            ),
          );
        },
        icon: const Icon(Icons.fingerprint),
        label: const Text('Absen Masuk'),
      ),
    );
  }
}

// (2) Ringkasan hari ini: judul tebal di atas, keterangan lebih kecil dan redup.
class RingkasanHariIni extends StatelessWidget {
  const RingkasanHariIni({super.key});

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Card(
      color: skema.primaryContainer,
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Selamat bekerja',
              style: teks.titleLarge?.copyWith(color: skema.onPrimaryContainer),
            ),
            const SizedBox(height: 4),
            Text(
              'Selasa, 17 November 2026',
              style: teks.bodyMedium?.copyWith(color: skema.onPrimaryContainer),
            ),
            const SizedBox(height: 8),
            Text(
              'Catat absen masuk dan pulang',
              style: teks.bodySmall?.copyWith(color: skema.onPrimaryContainer),
            ),
          ],
        ),
      ),
    );
  }
}

// Satu item riwayat: Card + ListTile.
//   (4) ikon kirim (F-05), (5) tanggal-lokasi-jam (F-04, F-06),
//   (6) label status berwarna (F-06).
class ItemKehadiran extends StatelessWidget {
  const ItemKehadiran({super.key, required this.data});

  final Map<String, String> data;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    final tanggal = data['tanggal'] ?? '-';
    final lokasi = data['lokasi'] ?? '-';
    final masuk = data['masuk'] ?? '--:--';
    final pulang = data['pulang'] ?? '--:--';
    final status = data['status'] ?? '-';
    final sinkron = data['sinkron'] ?? '-';
    final terkirim = sinkron == 'Terkirim';

    // Warna status diambil dari tema dengan ternary, bukan ditulis langsung.
    final Color warnaStatus = status == 'Hadir'
        ? skema.primary
        : status == 'Terlambat'
            ? skema.error
            : skema.secondary;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        isThreeLine: true,
        // (4) Ikon kirim: terkirim atau menunggu kirim
        leading: Icon(
          terkirim ? Icons.cloud_done : Icons.cloud_off,
          color: terkirim ? skema.primary : skema.tertiary,
        ),
        // (5) Tanggal menonjol; lokasi, jam, dan status kirim sebagai keterangan redup
        title: Text(tanggal, style: teks.titleMedium),
        subtitle: Text(
          '$lokasi  •  Masuk $masuk  •  Pulang $pulang\n$sinkron',
          style: teks.bodySmall?.copyWith(color: skema.onSurfaceVariant),
        ),
        // (6) Label status berwarna
        trailing: Chip(
          label: Text(status),
          labelStyle: TextStyle(
            color: warnaStatus,
            fontWeight: FontWeight.bold,
          ),
          side: BorderSide(color: warnaStatus),
        ),
      ),
    );
  }
}

// Keadaan kosong: layar tidak pernah kosong tanpa penjelasan.
class KeadaanKosong extends StatelessWidget {
  const KeadaanKosong({super.key});

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.event_busy, size: 64, color: skema.outline),
            const SizedBox(height: 12),
            Text('Belum ada riwayat kehadiran', style: teks.titleMedium),
            const SizedBox(height: 4),
            Text(
              'Tekan tombol "Absen Masuk" untuk mencatat kehadiran pertama.',
              textAlign: TextAlign.center,
              style: teks.bodyMedium?.copyWith(color: skema.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}