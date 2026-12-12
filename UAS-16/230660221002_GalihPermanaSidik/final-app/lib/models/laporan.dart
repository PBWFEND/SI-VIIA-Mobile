// Tugas 14 PAB: satu model laporan untuk seluruh aplikasi.
// Nama: Galih Permana Sidik | NIM 230660221002 | SI-VIIA
//
// Sebelumnya daftar memakai model dari API (Tugas 9 dan 10) sementara form
// memakai data lepas (Tugas 11 sampai 13). Sekarang daftar, detail, dan form
// membaca dan menulis dua kelas ini saja:
// - Laporan: laporan yang tampil di daftar dan detail.
// - LaporanBaru: isian form yang siap dikirim ke sumber data.
//
// Bantuan: Claude, merancang pemisahan Laporan dan LaporanBaru serta aturan
// status simulasi. Hasil diverifikasi oleh penulis.

import 'dart:typed_data';

enum StatusLaporan {
  menunggu('Menunggu'),
  diproses('Diproses'),
  selesai('Selesai');

  const StatusLaporan(this.label);
  final String label;
}

class Laporan {
  const Laporan({
    required this.id,
    required this.judul,
    required this.deskripsi,
    required this.namaPelapor,
    required this.status,
    this.tanggalKejadian,
    this.emailKontak,
    this.foto,
  });

  final int id;
  final String judul;
  final String deskripsi;
  final String namaPelapor;
  final StatusLaporan status;
  final DateTime? tanggalKejadian;
  final String? emailKontak;
  final Uint8List? foto;

  /// JSONPlaceholder tidak punya kolom status. Agar daftar tidak seragam,
  /// status disimulasikan dari id: kelipatan 5 selesai, kelipatan 2 diproses,
  /// sisanya menunggu. Ini aturan simulasi, bukan data server.
  static StatusLaporan statusSimulasi(int id) {
    if (id % 5 == 0) return StatusLaporan.selesai;
    if (id % 2 == 0) return StatusLaporan.diproses;
    return StatusLaporan.menunggu;
  }

  factory Laporan.dariApi(
    Map<String, dynamic> json, {
    required String namaPelapor,
  }) {
    final id = json['id'] as int;
    return Laporan(
      id: id,
      judul: json['title'] as String,
      deskripsi: json['body'] as String,
      namaPelapor: namaPelapor,
      status: statusSimulasi(id),
    );
  }

  Laporan salinDengan({StatusLaporan? status}) {
    return Laporan(
      id: id,
      judul: judul,
      deskripsi: deskripsi,
      namaPelapor: namaPelapor,
      status: status ?? this.status,
      tanggalKejadian: tanggalKejadian,
      emailKontak: emailKontak,
      foto: foto,
    );
  }
}

class LaporanBaru {
  const LaporanBaru({
    required this.kategori,
    required this.lokasi,
    required this.deskripsi,
    required this.tanggalKejadian,
    this.email,
    this.fotoBytes,
  });

  final String kategori;
  final String lokasi;
  final String deskripsi;
  final DateTime tanggalKejadian;
  final String? email;
  final Uint8List? fotoBytes;

  String get judul => '$kategori di $lokasi';

  /// Email dan foto sengaja tidak ikut dikirim: JSONPlaceholder hanya
  /// menerima title, body, dan userId, dan data pribadi tidak perlu keluar
  /// dari perangkat untuk sebuah simulasi.
  Map<String, dynamic> toJson() => {
        'title': judul,
        'body': deskripsi,
        'userId': 1,
      };
}
