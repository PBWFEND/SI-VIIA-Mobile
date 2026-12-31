class Ruang {
  const Ruang({required this.id, required this.nama});

  final int id;
  final String nama;

  factory Ruang.fromJson(Map<String, dynamic> json) {
    return Ruang(
      id: json['id'] as int? ?? 0,
      nama: json['title'] as String? ?? 'Ruang Tanpa Nama', // Menggunakan title dari endpoint albums
    );
  }
}