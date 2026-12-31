class Pesanan {
  const Pesanan({
    required this.id,
    required this.pelangganId,
    required this.namaMenu,
    required this.detail,
  });

  final int id;
  final int pelangganId;
  final String namaMenu;
  final String detail;

  factory Pesanan.fromJson(Map<String, dynamic> json) {
    return Pesanan(
      id: json['id'] as int? ?? 0,
      pelangganId: json['userId'] as int? ?? 0,
      namaMenu: json['title'] as String? ?? 'Menu Tidak Diketahui',
      detail: json['body'] as String? ?? '-',
    );
  }
}