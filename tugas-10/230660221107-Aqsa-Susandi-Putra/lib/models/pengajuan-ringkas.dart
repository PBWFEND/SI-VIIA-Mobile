// lib/models/pengajuan_ringkas.dart
// Tugas 10 — Integrasi Data dan Proses Bisnis
// Aplikasi : Absensi Pekerja DAMRI
// Nama     : Aqsal Susandi Putra
// NIM      : 230660221107
//
// Bantuan: Claude — menyusun kerangka kode dan komentar; pemetaan identifier,
//          perbaikan service, dan pengujian dilakukan serta diverifikasi oleh penulis.

import '../../data_pengajuan.dart';

// Model tampilan: hasil gabungan DataPengajuan dan DataPengguna.
// Widget hanya menerima bentuk ini, bukan JSON mentah.
class PengajuanRingkas {
  const PengajuanRingkas({
    required this.id,
    required this.namaPemohon,
    required this.perihal,
    required this.status,
  });

  final int id;
  final String namaPemohon;
  final String perihal;
  final StatusPengajuan status;

  @override
  String toString() => 'PengajuanRingkas #$id $namaPemohon (${status.label})';
}
