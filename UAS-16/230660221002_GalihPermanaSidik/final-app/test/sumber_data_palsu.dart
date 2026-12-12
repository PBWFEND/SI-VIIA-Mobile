// Tugas 14 PAB: sumber data palsu untuk pengujian tanpa internet.
// Nama: Galih Permana Sidik | NIM 230660221002 | SI-VIIA

import 'package:silapor_kampus/models/laporan.dart';
import 'package:silapor_kampus/services/sumber_data.dart';

class SumberDataPalsu implements SumberData {
  SumberDataPalsu({List<Laporan>? data, this.gagal = false})
      : data = data ?? [];

  List<Laporan> data;
  bool gagal;
  final List<LaporanBaru> terkirim = [];

  @override
  Future<List<Laporan>> ambilDaftar() async {
    if (gagal) throw const ApiException('Tidak dapat terhubung ke server.');
    return List.of(data);
  }

  @override
  Future<void> kirim(LaporanBaru laporan) async {
    if (gagal) throw const ApiException('Tidak dapat terhubung ke server.');
    terkirim.add(laporan);
  }
}

Laporan contohLaporan(
  int id, {
  StatusLaporan status = StatusLaporan.menunggu,
  String judul = 'Proyektor di R. 204',
}) {
  return Laporan(
    id: id,
    judul: judul,
    deskripsi: 'Proyektor tidak menyala sama sekali.',
    namaPelapor: 'Dina',
    status: status,
  );
}
