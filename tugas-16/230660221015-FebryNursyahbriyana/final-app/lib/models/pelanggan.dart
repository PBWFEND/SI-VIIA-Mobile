class Pelanggan {
  const Pelanggan({required this.id, required this.nama, required this.email});

  final int id;
  final String nama;
  final String email;

  factory Pelanggan.fromJson(Map<String, dynamic> json) {
    return Pelanggan(
      id: json['id'] as int? ?? 0,
      nama: json['name'] as String? ?? 'Pelanggan Tanpa Nama',
      email: json['email'] as String? ?? '-',
    );
  }
}