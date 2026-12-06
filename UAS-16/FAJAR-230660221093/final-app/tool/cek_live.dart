// Skrip pemeriksaan langsung ke API simulasi (bukan bagian aplikasi).
// Jalankan: dart run tool/cek_live.dart
//
// ignore_for_file: avoid_print

import 'package:pab_p1_230660221093/models/pesanan_ringkas.dart';
import 'package:pab_p1_230660221093/services/integrasi_service.dart';

Future<void> main() async {
  final hasil = await IntegrasiService.ambilDataTerintegrasi();

  int hitung(StatusPesanan status) =>
      hasil.where((p) => p.status == status).length;

  print('jumlah=${hasil.length}');
  print('menunggu=${hitung(StatusPesanan.menunggu)}');
  print('dijadwalkan=${hitung(StatusPesanan.dijadwalkan)}');
  print('selesai=${hitung(StatusPesanan.selesai)}');
  print(
    'id13-20 menunggu='
    '${hasil.where((p) => p.id >= 13 && p.status == StatusPesanan.menunggu).length}',
  );
  print('--- contoh tiga data ---');
  for (final pesanan in hasil.take(3)) {
    print(
      '${pesanan.id} | ${pesanan.namaPelanggan} | ${pesanan.kota} | '
      '${pesanan.status.name}',
    );
  }
}
