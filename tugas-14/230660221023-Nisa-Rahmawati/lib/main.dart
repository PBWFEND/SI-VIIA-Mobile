import 'package:flutter/material.dart';
import 'pages/halaman_daftar_peminjaman.dart';

void main() {
  runApp(const AplikasiPerpustakaanRelease());
}

class AplikasiPerpustakaanRelease extends StatelessWidget {
  const AplikasiPerpustakaanRelease({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sistem Informasi Perpustakaan v1.0.0-rc.1',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const HalamanDaftarPeminjaman(),
    );
  }
}
