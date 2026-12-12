// Tugas 14 PAB: nama route aplikasi.
// Nama: Galih Permana Sidik | NIM 230660221002 | SI-VIIA

class Rute {
  Rute._();
  static const String daftar = '/';
  static const String form = '/form';

  /// Argumen: id laporan (int). Detail dibaca dari repository berdasarkan id,
  /// sehingga perubahan status langsung terlihat di halaman ini.
  static const String detail = '/detail';
}
