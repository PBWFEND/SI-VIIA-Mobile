
class DataPengguna {
  final int id;
  final String nama;
  final String email;

  DataPengguna({
    required this.id,
    required this.nama,
    required this.email,
  });

  factory DataPengguna.fromJson(Map<String, dynamic> json) {
    return DataPengguna(
      id: json['id'] ?? 0,
      nama: json['name'] ?? 'Tanpa Nama',
      email: json['email'] ?? 'Tidak ada email',
    );
  }
}
