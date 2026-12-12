// SiLapor Kampus PAB: versi final 1.0.0 (UAS Pertemuan 16). Kode sama dengan 1.0.0-rc.1, hanya nomor versi yang berubah.
// Nama: Galih Permana Sidik | NIM 230660221002 | SI-VIIA
//
// Titik masuk aplikasi SiLapor Kampus. Satu repository dibuat di sini dan
// dibagikan ke daftar, detail, dan form lewat onGenerateRoute.
//
// Bantuan: Claude, menyusun penyatuan route dan repository. Pengujian dan
// build dijalankan serta diverifikasi oleh penulis.

import 'package:flutter/material.dart';

import 'data/laporan_repository.dart';
import 'models/laporan.dart';
import 'rute.dart';
import 'services/sumber_data.dart';
import 'ui/halaman_daftar.dart';
import 'ui/halaman_detail.dart';
import 'ui/halaman_form.dart';
import 'ui/tema.dart';

void main() => runApp(SiLaporApp(repo: LaporanRepository(SumberDataApi())));

class SiLaporApp extends StatelessWidget {
  const SiLaporApp({super.key, required this.repo});

  final LaporanRepository repo;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SiLapor Kampus',
      debugShowCheckedModeBanner: false,
      theme: buatTema(),
      initialRoute: Rute.daftar,
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case Rute.daftar:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (_) => HalamanDaftar(repo: repo),
            );
          case Rute.form:
            // Tipe harus sama dengan pushNamed<Laporan> di halaman daftar.
            return MaterialPageRoute<Laporan>(
              settings: settings,
              builder: (_) => HalamanForm(repo: repo),
            );
          case Rute.detail:
            final id = settings.arguments;
            if (id is int) {
              return MaterialPageRoute<void>(
                settings: settings,
                builder: (_) => HalamanDetail(repo: repo, id: id),
              );
            }
        }
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const Scaffold(
            body: Center(child: Text('Halaman tidak ditemukan.')),
          ),
        );
      },
    );
  }
}
