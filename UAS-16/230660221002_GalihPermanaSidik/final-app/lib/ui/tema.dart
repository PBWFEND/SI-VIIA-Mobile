// Tugas 14 PAB: tema dan jarak bersama.
// Nama: Galih Permana Sidik | NIM 230660221002 | SI-VIIA
//
// Satu tema untuk semua halaman. Warna selalu diambil dari ColorScheme,
// bukan ditulis per widget, dan tombol punya tinggi minimal 48 px agar
// nyaman disentuh. Jarak memakai kelipatan 8.
//
// Bantuan: Claude, menyusun tema dan memilih properti yang aman antar versi.

import 'package:flutter/material.dart';

class Jarak {
  Jarak._();
  static const double s = 8;
  static const double m = 16;
  static const double l = 24;
}

ThemeData buatTema() {
  final skema = ColorScheme.fromSeed(seedColor: Colors.teal);
  return ThemeData(
    colorScheme: skema,
    useMaterial3: true,
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(minimumSize: const Size(64, 48)),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(minimumSize: const Size(64, 48)),
    ),
  );
}
