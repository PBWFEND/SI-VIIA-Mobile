enum StatusPesanan {
  menunggu('Menunggu'),
  diproses('Diproses'),
  selesai('Selesai');

  const StatusPesanan(this.label);
  final String label;
}

class Pesanan {
  const Pesanan({
    required this.id,
    required this.namaMitra,
    required this.itemPesanan,
    required this.status,
  });

  final int id;
  final String namaMitra;
  final String itemPesanan;
  final StatusPesanan status;

  factory Pesanan.fromJson(Map<String, dynamic> json) {
    return Pesanan(
      id: (json['id'] as num?)?.toInt() ?? 0,
      namaMitra: (json['title'] ?? 'Mitra').toString(),
      itemPesanan: (json['body'] ?? '-').toString(),
      status: StatusPesanan.menunggu, // Default simulasi
    );
  }
}