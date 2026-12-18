
class DataPengguna {
  final int id;
  final String nama;
  final String username;
  final String email;

  DataPengguna({
    required this.id,
    required this.nama,
    required this.username,
    required this.email,
  });

  factory DataPengguna.fromJson(Map<String, dynamic> json) {
    return DataPengguna(
      id: json['id'] ?? 0,
      nama: json['name'] ?? 'Nama tidak tersedia',
      username: json['username'] ?? 'Username tidak tersedia',
      email: json['email'] ?? 'Email tidak tersedia',
    );
  }
}
