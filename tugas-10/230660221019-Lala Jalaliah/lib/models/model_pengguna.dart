
class DataPengguna {
  final int id;
  final String nama;

  const DataPengguna({
    required this.id,
    required this.nama,
  });

  // Mengubah data JSON menjadi objek Dart
  factory DataPengguna.fromJson(Map<String, dynamic> json) {
    return DataPengguna(
      id: json['id'] as int? ?? 0,
      nama: json['name'] as String? ?? 'Tanpa Nama',
    );
  }
}
