import 'package:flutter/material.dart';

import 'halaman-api.dart';
import 'halaman_integrasi.dart';
import 'pages/halaman_pindai_buku.dart';

void main() {
  runApp(const SiRakusApp());
}

class SiRakusApp extends StatelessWidget {
  const SiRakusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SI RAKUS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const BerandaSiRakus(),
    );
  }
}

class BerandaSiRakus extends StatelessWidget {
  const BerandaSiRakus({super.key});

  /// Membuka scanner. Jika scan berhasil, katalog dibuka dengan
  /// kode barcode langsung terisi pada kolom pencarian.
  Future<void> _bukaPemindai(BuildContext context) async {
    final kode = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => const HalamanPindaiBuku(),
      ),
    );

    if (!context.mounted || kode == null || kode.trim().isEmpty) return;

    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => HalamanApi(kodeAwal: kode.trim()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SI RAKUS'),
        centerTitle: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Sistem Rak Kampus',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 6),
          Text(
            'Pilih modul yang ingin dibuka. Setiap modul menunjukkan '
            'hasil pengembangan SI RAKUS dari Tugas 9 sampai Tugas 11.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 20),
          _MenuModulCard(
            icon: Icons.menu_book_outlined,
            title: 'Katalog Buku — Tugas 9',
            description:
                'Mengambil katalog dari REST API, mencari buku, dan mengirim data contoh menggunakan POST.',
            buttonLabel: 'Buka Katalog',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const HalamanApi(),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          _MenuModulCard(
            icon: Icons.hub_outlined,
            title: 'Integrasi Data — Tugas 10',
            description:
                'Menggabungkan data pengguna dan aktivitas simulasi berdasarkan userId.',
            buttonLabel: 'Buka Integrasi',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const HalamanIntegrasi(),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          _MenuModulCard(
            icon: Icons.qr_code_scanner,
            title: 'Pindai Barcode — Tugas 11',
            description:
                'Memindai barcode/QR, lalu mengirim hasilnya ke pencarian katalog Tugas 9.',
            buttonLabel: 'Buka Pemindai',
            onPressed: () => _bukaPemindai(context),
          ),
          const SizedBox(height: 16),
          Card(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: const Padding(
              padding: EdgeInsets.all(14),
              child: Text(
                'Catatan: katalog dan integrasi menggunakan API simulasi, '
                'bukan Libsys. Agar barcode ditemukan, data buku pada API '
                'harus memiliki kodeBarcode yang sama dengan hasil pemindaian.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuModulCard extends StatelessWidget {
  const _MenuModulCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.buttonLabel,
    required this.onPressed,
  });

  final IconData icon;
  final String title;
  final String description;
  final String buttonLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 28),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(description),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton.tonal(
                onPressed: onPressed,
                child: Text(buttonLabel),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
