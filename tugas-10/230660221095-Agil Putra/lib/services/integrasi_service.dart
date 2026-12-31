import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pengguna.dart';
import '../models/ruang.dart';
import '../models/peminjaman.dart';
import '../models/peminjaman_lengkap.dart';

class IntegrasiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  static Future<List<Pengguna>> ambilPengguna() async {
    try {
      final res = await http.get(Uri.parse('$_baseUrl/users')).timeout(const Duration(seconds: 10));
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body) as List<dynamic>;
        return data.map((e) => Pengguna.fromJson(e)).toList();
      }
      throw Exception('Gagal memuat pengguna (${res.statusCode})');
    } catch (e) {
      throw Exception('Error pengguna: $e');
    }
  }

  static Future<List<Ruang>> ambilRuang() async {
    try {
      final res = await http.get(Uri.parse('$_baseUrl/albums')).timeout(const Duration(seconds: 10));
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body) as List<dynamic>;
        return data.map((e) => Ruang.fromJson(e)).toList();
      }
      throw Exception('Gagal memuat ruang (${res.statusCode})');
    } catch (e) {
      throw Exception('Error ruang: $e');
    }
  }

  static Future<List<Peminjaman>> ambilPeminjaman() async {
    try {
      final res = await http.get(Uri.parse('$_baseUrl/posts')).timeout(const Duration(seconds: 10));
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body) as List<dynamic>;
        return data.map((e) => Peminjaman.fromJson(e)).toList();
      }
      throw Exception('Gagal memuat peminjaman (${res.statusCode})');
    } catch (e) {
      throw Exception('Error peminjaman: $e');
    }
  }

  // Menggunakan Future.wait untuk mengambil 3 data sekaligus
  static Future<List<PeminjamanLengkap>> ambilDataTerintegrasi() async {
    try {
      final hasil = await Future.wait([
        ambilPengguna(),
        ambilPeminjaman(),
        ambilRuang(),
      ]);

      final listPengguna = hasil[0] as List<Pengguna>;
      final listPeminjaman = hasil[1] as List<Peminjaman>;
      final listRuang = hasil[2] as List<Ruang>;

      List<PeminjamanLengkap> dataGabungan = [];
      for (var p in listPeminjaman.take(15)) {
        final u = listPengguna.firstWhere((e) => e.id == p.userId, orElse: () => const Pengguna(id: 0, nama: 'Tidak Diketahui'));
        final r = listRuang.firstWhere((e) => e.id == p.roomId, orElse: () => const Ruang(id: 0, nama: 'Ruang Tidak Diketahui'));
        dataGabungan.add(PeminjamanLengkap(peminjaman: p, pengguna: u, ruang: r));
      }
      return dataGabungan;
    } on TimeoutException {
      throw Exception('Koneksi terputus: waktu tunggu habis.');
    } catch (e) {
      throw Exception('Gagal integrasi data: $e');
    }
  }
}