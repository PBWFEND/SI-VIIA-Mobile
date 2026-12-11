import 'berkas_pengajuan_model.dart';

enum StatusTransaksiPustaka {
  dipinjam,
  menungguVerifikasiBerkas,
  bebasPustakaTerverifikasi,
}

class DetailPeminjamanModel {
  final int id;
  final int userId;
  final String namaPeminjam;
  final String nimPeminjam;
  final String emailPeminjam;
  final String judulBuku;
  final int lamaPinjamHari;
  StatusTransaksiPustaka status;
  BerkasPengajuanModel? berkasLampiran;

  DetailPeminjamanModel({
    required this.id,
    required this.userId,
    required this.namaPeminjam,
    required this.nimPeminjam,
    required this.emailPeminjam,
    required this.judulBuku,
    this.lamaPinjamHari = 7,
    required this.status,
    this.berkasLampiran,
  });

  String get labelStatus {
    switch (status) {
      case StatusTransaksiPustaka.dipinjam:
        return 'Sedang Dipinjam';
      case StatusTransaksiPustaka.menungguVerifikasiBerkas:
        return 'Menunggu Verifikasi Berkas';
      case StatusTransaksiPustaka.bebasPustakaTerverifikasi:
        return 'Bebas Pustaka / Kembali';
    }
  }
}
