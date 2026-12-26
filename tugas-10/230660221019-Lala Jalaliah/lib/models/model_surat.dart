
class DataSurat {
  final int id;
  final int userId;
  final String judul;
  final String isi;
  final String status;

  const DataSurat({
    required this.id,
    required this.userId,
    required this.judul,
    required this.isi,
    required this.status,
  });

  // Mengubah data JSON menjadi objek Dart
  factory DataSurat.fromJson(Map<String, dynamic> json) {
    return DataSurat(
      id: json['id'] as int? ?? 0,
      userId: json['userId'] as int? ?? 0,
      judul: json['title'] as String? ?? 'Tanpa Judul',
      isi: json['body'] as String? ?? 'Tidak ada isi surat',
      status: json['status'] as String? ?? 'Belum diperiksa',
    );
  }
}
