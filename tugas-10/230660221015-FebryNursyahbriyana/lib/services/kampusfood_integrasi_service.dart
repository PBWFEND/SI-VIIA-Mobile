import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pelanggan.dart';
import '../models/pesanan.dart';
import '../models/pesanan_lengkap.dart';

class KampusFoodIntegrasiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  static Future<List<Pelanggan>> ambilPelanggan() async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/users')).timeout(const Duration(seconds: 10));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as List<dynamic>;
        return data.map((e) => Pelanggan.fromJson(e)).toList();
      }
      throw Exception('Gagal memuat pelanggan (${response.statusCode})');
    } catch (e) {
      throw Exception('Error Pelanggan: $e');
    }
  }

  static Future<List<Pesanan>> ambilPesanan() async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/posts')).timeout(const Duration(seconds: 10));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as List<dynamic>;
        return data.map((e) => Pesanan.fromJson(e)).toList();
      }
      throw Exception('Gagal memuat pesanan (${response.statusCode})');
    } catch (e) {
      throw Exception('Error Pesanan: $e');
    }
  }

  // Menggabungkan data menggunakan Future.wait
  static Future<List<PesananLengkap>> ambilDataTerintegrasi() async {
    try {
      // Jalankan dua request secara bersamaan
      final hasil = await Future.wait([
        ambilPelanggan(),
        ambilPesanan(),
      ]);

      final daftarPelanggan = hasil[0] as List<Pelanggan>;
      final daftarPesanan = hasil[1] as List<Pesanan>;

      // Gabungkan berdasarkan pelangganId (userId)
      List<PesananLengkap> dataGabungan = [];
      for (var pesanan in daftarPesanan.take(15)) { // batasi 15 data agar tidak kepanjangan
        final pelanggan = daftarPelanggan.firstWhere(
          (p) => p.id == pesanan.pelangganId,
          orElse: () => const Pelanggan(id: 0, nama: 'Tidak Diketahui', email: '-'),
        );
        dataGabungan.add(PesananLengkap(pesanan: pesanan, pelanggan: pelanggan));
      }
      
      return dataGabungan;
    } on TimeoutException {
      throw Exception('Waktu koneksi habis. Periksa jaringan Anda.');
    } catch (e) {
      throw Exception('Gagal integrasi data: $e');
    }
  }
}