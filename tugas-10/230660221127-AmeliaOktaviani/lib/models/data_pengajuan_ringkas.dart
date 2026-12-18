import 'data_pengguna.dart';
import 'data_pengajuan.dart';

class DataPengajuanRingkas {
  final int idPengajuan;
  final String namaPemohon;
  final String judul;
  final String deskripsi;

  DataPengajuanRingkas({
    required this.idPengajuan,
    required this.namaPemohon,
    required this.judul,
    required this.deskripsi,
  });

  factory DataPengajuanRingkas.fromData(
    DataPengguna pengguna,
    DataPengajuan pengajuan,
  ) {
    return DataPengajuanRingkas(
      idPengajuan: pengajuan.id,
      namaPemohon: pengguna.nama,
      judul: pengajuan.judul,
      deskripsi: pengajuan.deskripsi,
    );
  }
}