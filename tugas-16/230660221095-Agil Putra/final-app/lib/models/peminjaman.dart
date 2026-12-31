enum StatusPeminjaman {
  menunggu('Menunggu'),
  disetujui('Disetujui'),
  ditolak('Ditolak');

  const StatusPeminjaman(this.label);
  final String label;
}

class Peminjaman {
  const Peminjaman({
    required this.id,
    required this.namaRuang,
    required this.keterangan,
    required this.status,
  });

  final int id;
  final String namaRuang;
  final String keterangan;
  final StatusPeminjaman status;

  factory Peminjaman.fromJson(Map<String, dynamic> json) {
    return Peminjaman(
      id: (json['id'] as num?)?.toInt() ?? 0,
      namaRuang: (json['title'] ?? 'Ruang Tanpa Nama').toString(),
      keterangan: (json['body'] ?? '-').toString(),
      status: StatusPeminjaman.menunggu,
    );
  }
}