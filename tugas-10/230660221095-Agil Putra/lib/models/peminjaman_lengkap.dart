import 'pengguna.dart';
import 'ruang.dart';
import 'peminjaman.dart';

class PeminjamanLengkap {
  const PeminjamanLengkap({
    required this.peminjaman,
    required this.pengguna,
    required this.ruang,
  });

  final Peminjaman peminjaman;
  final Pengguna pengguna;
  final Ruang ruang;
}