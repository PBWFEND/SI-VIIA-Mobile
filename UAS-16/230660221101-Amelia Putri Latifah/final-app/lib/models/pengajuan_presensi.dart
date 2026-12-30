enum StatusPengajuan {
  menunggu('Menunggu'),
  disetujui('Disetujui'),
  ditolak('Ditolak');

  const StatusPengajuan(this.label);
  final String label;
}

enum StatusKehadiran {
  segera('Segera'),
  selesai('Selesai');

  const StatusKehadiran(this.label);
  final String label;
}

enum KeadaanData {
  memuat,
  berhasil,
  kosong,
  gagal,
}

class LampiranBukti {
  const LampiranBukti({
    required this.namaFile,
    required this.sumberLabel,
    required this.ukuranBytes,
  });

  final String namaFile;
  final String sumberLabel;
  final int ukuranBytes;
}

class PengajuanPresensi {
  const PengajuanPresensi({
    required this.id,
    required this.judul,
    required this.pemohon,
    required this.email,
    required this.ruang,
    required this.tanggal,
    required this.waktuLabel,
    required this.status,
    required this.statusKehadiran,
    this.lampiran,
  });

  final String id;
  final String judul;
  final String pemohon;
  final String email;
  final String ruang;
  final String tanggal;
  final String waktuLabel;
  final StatusPengajuan status;
  final StatusKehadiran statusKehadiran;
  final LampiranBukti? lampiran;

  PengajuanPresensi salinDengan({
    String? id,
    String? judul,
    String? pemohon,
    String? email,
    String? ruang,
    String? tanggal,
    String? waktuLabel,
    StatusPengajuan? status,
    StatusKehadiran? statusKehadiran,
    LampiranBukti? lampiran,
    bool hapusLampiran = false,
  }) {
    return PengajuanPresensi(
      id: id ?? this.id,
      judul: judul ?? this.judul,
      pemohon: pemohon ?? this.pemohon,
      email: email ?? this.email,
      ruang: ruang ?? this.ruang,
      tanggal: tanggal ?? this.tanggal,
      waktuLabel: waktuLabel ?? this.waktuLabel,
      status: status ?? this.status,
      statusKehadiran: statusKehadiran ?? this.statusKehadiran,
      lampiran: hapusLampiran ? null : (lampiran ?? this.lampiran),
    );
  }
}