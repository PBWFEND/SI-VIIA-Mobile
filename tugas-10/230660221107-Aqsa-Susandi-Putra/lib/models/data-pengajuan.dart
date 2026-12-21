// lib/models/data_pengajuan.dart
// Tugas 10 — Integrasi Data dan Proses Bisnis
// Aplikasi : Absensi Pekerja DAMRI
// Nama     : Aqsal Susandi Putra
// NIM      : 230660221107
//
// Bantuan: Claude — menyusun kerangka kode dan komentar; pemetaan identifier,
//          perbaikan service, dan pengujian dilakukan serta diverifikasi oleh penulis.

// Status proses pengajuan izin. Aturan status berada di satu tempat (file ini),
// bukan tersebar di widget.
enum StatusPengajuan { menunggu, disetujui, ditolak }

extension StatusPengajuanLabel on StatusPengajuan {
  String get label {
    switch (this) {
      case StatusPengajuan.menunggu:
        return 'Menunggu';
      case StatusPengajuan.disetujui:
        return 'Disetujui';
      case StatusPengajuan.ditolak:
        return 'Ditolak';
    }
  }
}

// Mengubah teks status dari server menjadi enum; nilai tak dikenal = menunggu.
StatusPengajuan statusDariTeks(String nilai) {
  switch (nilai.toLowerCase()) {
    case 'disetujui':
      return StatusPengajuan.disetujui;
    case 'ditolak':
      return StatusPengajuan.ditolak;
    default:
      return StatusPengajuan.menunggu;
  }
}

// Data pengajuan izin dari endpoint GET /todos (API simulasi).
class DataPengajuan {
  const DataPengajuan({
    required this.id,
    required this.userId,
    required this.perihal,
    required this.status,
  });

  final int id;
  final int userId; // identifier penghubung ke DataPengguna.id
  final String perihal;
  final StatusPengajuan status;

  factory DataPengajuan.fromJson(Map<String, dynamic> json) {
    return DataPengajuan(
      id: json['id'] as int? ?? 0,
      userId: json['userId'] as int? ?? 0,
      perihal: json['title'] as String? ?? 'Tanpa perihal',
      status: _tentukanStatus(json),
    );
  }

  // Aturan status:
  //  1. bila server mengirim key "status" (kontrak backend nyata), pakai nilainya;
  //  2. bila tidak, API simulasi hanya punya "completed":
  //     true = disetujui, selain itu = menunggu.
  static StatusPengajuan _tentukanStatus(Map<String, dynamic> json) {
    final teks = json['status'];
    if (teks is String) {
      return statusDariTeks(teks);
    }
    return json['completed'] == true
        ? StatusPengajuan.disetujui
        : StatusPengajuan.menunggu;
  }

  @override
  String toString() => 'DataPengajuan #$id (userId $userId) ${status.label}';
}
