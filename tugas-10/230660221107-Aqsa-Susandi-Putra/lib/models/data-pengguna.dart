// lib/models/data_pengguna.dart
// Tugas 10 — Integrasi Data dan Proses Bisnis
// Aplikasi : Absensi Pekerja DAMRI
// Nama     : Aqsal Susandi Putra
// NIM      : 230660221107
//
// Bantuan: Claude — menyusun kerangka kode dan komentar; pemetaan identifier,
//          perbaikan service, dan pengujian dilakukan serta diverifikasi oleh penulis.

// Data pekerja dari endpoint GET /users.
class DataPengguna {
  const DataPengguna({required this.id, required this.nama});

  final int id; // identifier penghubung: dicocokkan dengan DataPengajuan.userId
  final String nama;

  // Mengubah Map hasil jsonDecode menjadi objek. Operator ?? memberi nilai
  // bawaan bila key tidak ada atau null.
  factory DataPengguna.fromJson(Map<String, dynamic> json) {
    return DataPengguna(
      id: json['id'] as int? ?? 0,
      nama: json['name'] as String? ?? 'Tanpa nama',
    );
  }

  @override
  String toString() => 'DataPengguna #$id $nama';
}
