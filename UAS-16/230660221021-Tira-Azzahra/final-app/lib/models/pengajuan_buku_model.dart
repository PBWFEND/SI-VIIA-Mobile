enum StatusPengajuan {
  menunggu('Menunggu Verifikasi'),
  disetujui('Disetujui'),
  ditolak('Ditolak');

  const StatusPengajuan(this.label);
  final String label;
}

class PengajuanBuku {
  const PengajuanBuku({
    required this.id,
    required this.namaMahasiswa,
    required this.nim,
    required this.email,
    required this.judulBuku,
    required this.kodeBuku,
    required this.durasiHari,
    required this.tanggalPengajuan,
    required this.ukuranLampiranMb,
    required this.status,
  });

  final String id;
  final String namaMahasiswa;
  final String nim;
  final String email;
  final String judulBuku;
  final String kodeBuku;
  final int durasiHari;
  final String tanggalPengajuan;
  final double ukuranLampiranMb;
  final StatusPengajuan status;

  PengajuanBuku copyWith({
    StatusPengajuan? status,
  }) {
    return PengajuanBuku(
      id: id,
      namaMahasiswa: namaMahasiswa,
      nim: nim,
      email: email,
      judulBuku: judulBuku,
      kodeBuku: kodeBuku,
      durasiHari: durasiHari,
      tanggalPengajuan: tanggalPengajuan,
      ukuranLampiranMb: ukuranLampiranMb,
      status: status ?? this.status,
    );
  }
}