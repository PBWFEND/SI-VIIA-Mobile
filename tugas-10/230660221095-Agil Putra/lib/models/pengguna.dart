class Pengguna {
  const Pengguna({required this.id, required this.nama});

  final int id;
  final String nama;

  factory Pengguna.fromJson(Map<String, dynamic> json) {
    return Pengguna(
      id: json['id'] as int? ?? 0,
      nama: json['name'] as String? ?? 'Tanpa Nama',
    );
  }
}