
import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/data-pengguna.dart';
import '../models/data-pengajuan.dart';
import '../models/data-pengajuan-ringkas.dart';

class ServiceIntegrasi {
  static const String baseUrl =
      'https://jsonplaceholder.typicode.com';

  // Mengambil data pengguna dari endpoint /users
  Future<List<DataPengguna>> ambilPengguna() async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/users'))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final List dataJson = jsonDecode(response.body);

        return dataJson
            .map((json) => DataPengguna.fromJson(json))
            .toList();
      } else {
        throw Exception(
          'Gagal mengambil data pengguna. '
          'Kode: ${response.statusCode}',
        );
      }
    } on TimeoutException {
      throw Exception('Request pengguna melewati batas waktu.');
    } on http.ClientException {
      throw Exception('Tidak dapat terhubung ke server pengguna.');
    } catch (e) {
      throw Exception('Terjadi kesalahan data pengguna: $e');
    }
  }

  // Mengambil data pengajuan dari endpoint /posts
  Future<List<DataPengajuan>> ambilPengajuan() async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/posts'))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final List dataJson = jsonDecode(response.body);

        return dataJson
            .map((json) => DataPengajuan.fromJson(json))
            .toList();
      } else {
        throw Exception(
          'Gagal mengambil data pengajuan. '
          'Kode: ${response.statusCode}',
        );
      }
    } on TimeoutException {
      throw Exception('Request pengajuan melewati batas waktu.');
    } on http.ClientException {
      throw Exception('Tidak dapat terhubung ke server pengajuan.');
    } catch (e) {
      throw Exception('Terjadi kesalahan data pengajuan: $e');
    }
  }

  // Menggabungkan data dari kedua endpoint
  Future<List<DataPengajuanRingkas>> ambilDataTerintegrasi() async {
    try {
      // Kedua request tidak saling bergantung,
      // sehingga dapat dijalankan secara bersamaan.
      final hasil = await Future.wait<Object>([
        ambilPengguna(),
        ambilPengajuan(),
      ]);

      final List<DataPengguna> daftarPengguna =
          hasil[0] as List<DataPengguna>;

      final List<DataPengajuan> daftarPengajuan =
          hasil[1] as List<DataPengajuan>;

      // Membuat pencarian pengguna berdasarkan ID.
      final Map<int, DataPengguna> petaPengguna = {
        for (var pengguna in daftarPengguna)
          pengguna.id: pengguna,
      };

      // Menggabungkan pengajuan dengan data pengguna.
      final List<DataPengajuanRingkas> hasilIntegrasi = [];

      for (var pengajuan in daftarPengajuan) {
        final pengguna = petaPengguna[pengajuan.userId];

        hasilIntegrasi.add(
          DataPengajuanRingkas(
            id: pengajuan.id,
            userId: pengajuan.userId,
            namaPengguna:
                pengguna?.nama ?? 'Pengguna tidak ditemukan',
            email: pengguna?.email ?? '-',
            judul: pengajuan.judul,
            deskripsi: pengajuan.deskripsi,
            status: pengajuan.status,
          ),
        );
      }

      return hasilIntegrasi;
    } catch (e) {
      throw Exception('Gagal mengintegrasikan data: $e');
    }
  }
}
