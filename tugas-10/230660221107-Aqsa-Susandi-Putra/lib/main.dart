// lib/main.dart
// Tugas 10 — Integrasi Data dan Proses Bisnis
// Aplikasi : Absensi Pekerja DAMRI
// Nama     : Aqsal Susandi Putra
// NIM      : 230660221107
//
// Titik masuk aplikasi. Struktur:
//   lib/models/    -> DataPengguna, DataPengajuan (+ StatusPengajuan), PengajuanRingkas
//   lib/services/  -> IntegrasiService (HTTP, parsing, penggabungan, aturan proses)
//   lib/pages/     -> HalamanIntegrasi (tampilan)
//
// Bantuan: Claude — menyusun kerangka kode dan komentar; pemetaan identifier,
//          perbaikan service, dan pengujian dilakukan serta diverifikasi oleh penulis.

import 'package:flutter/material.dart';

import '../pages/halaman_integrasi.dart';

void main() {
  runApp(const MyApp());
}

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
      home: const HalamanIntegrasi(),
    );
  }
}
