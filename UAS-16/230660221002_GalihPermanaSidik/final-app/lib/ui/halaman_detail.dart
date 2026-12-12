// Tugas 14 PAB: halaman detail laporan.
// Nama: Galih Permana Sidik | NIM 230660221002 | SI-VIIA
//
// Dibuka lewat id laporan dan dibaca dari repository. Karena itu, ketika status
// diubah di sini, daftar di belakangnya ikut berubah tanpa perlu mengirim
// hasil balik lewat Navigator.pop. Ubah status di sini adalah simulasi peran
// petugas (Pak Asep), bukan fitur login.
//
// Bantuan: Claude, menyusun pembacaan lewat id dan batas lebar konten.

import 'package:flutter/material.dart';

import '../data/laporan_repository.dart';
import '../models/laporan.dart';
import 'tampilan_status.dart';
import 'tema.dart';

class HalamanDetail extends StatelessWidget {
  const HalamanDetail({super.key, required this.repo, required this.id});

  final LaporanRepository repo;
  final int id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Laporan')),
      body: ListenableBuilder(
        listenable: repo,
        builder: (context, _) {
          final laporan = repo.cari(id);
          if (laporan == null) {
            return const Center(child: Text('Laporan tidak ditemukan.'));
          }
          return Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(Jarak.m),
                child: _isi(context, laporan),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _isi(BuildContext context, Laporan l) {
    final teks = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l.judul, style: teks.titleLarge),
        const SizedBox(height: Jarak.s),
        ChipStatus(l.status),
        const SizedBox(height: Jarak.m),
        Text('Pelapor: ${l.namaPelapor}'),
        if (l.tanggalKejadian != null)
          Text('Tanggal kejadian: ${formatTanggal(l.tanggalKejadian!)}'),
        if (l.emailKontak != null && l.emailKontak!.isNotEmpty)
          Text('Email kontak: ${l.emailKontak}'),
        const SizedBox(height: Jarak.m),
        Text(l.deskripsi),
        if (l.foto != null) ...[
          const SizedBox(height: Jarak.m),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.memory(
              l.foto!,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        ],
        const SizedBox(height: Jarak.l),
        Text('Ubah status (simulasi petugas)', style: teks.titleSmall),
        const SizedBox(height: Jarak.s),
        Wrap(
          spacing: Jarak.s,
          runSpacing: Jarak.s,
          children: [
            for (final s in StatusLaporan.values)
              ChoiceChip(
                avatar: Icon(s.ikon, size: 18),
                label: Text(s.label),
                selected: l.status == s,
                onSelected: (_) => repo.ubahStatus(l.id, s),
              ),
          ],
        ),
      ],
    );
  }
}
