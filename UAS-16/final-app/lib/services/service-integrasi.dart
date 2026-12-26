import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/data-pengguna.dart';
import '../models/data-pengajuan.dart';
import '../models/data-pengajuan-ringkas.dart';

class ServiceIntegrasi {
  static const String baseUrl =
      'https://jsonplaceholder.typicode.com';

  Future<List<DataPengguna>> ambilPengguna() async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/users'))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode != 200) {
        throw Exception('Gagal mengambil data pengguna.');
      }

      final dynamic dataJson = jsonDecode(response.body);

      if (dataJson is! List) {
        throw const FormatException();
      }

      return dataJson.map((json) {
        if (json is! Map<String, dynamic>) {
          throw const FormatException();
        }
        return DataPengguna.fromJson(json);
      }).toList();
    } on TimeoutException {
      throw Exception('Koneksi pengguna melewati batas waktu.');
    } on http.ClientException {
      throw Exception('Tidak dapat terhubung ke server pengguna.');
    } on FormatException {
      throw Exception('Format data pengguna tidak valid.');
    } catch (_) {
      throw Exception('Gagal memuat data pengguna. Silakan coba kembali.');
    }
  }

  Future<List<DataPengajuan>> ambilPengajuan() async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/posts'))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode != 200) {
        throw Exception('Gagal mengambil data pengajuan.');
      }

      final dynamic dataJson = jsonDecode(response.body);

      if (dataJson is! List) {
        throw const FormatException();
      }

      return dataJson.map((json) {
        if (json is! Map<String, dynamic>) {
          throw const FormatException();
        }
        return DataPengajuan.fromJson(json);
      }).toList();
    } on TimeoutException {
      throw Exception('Koneksi pengajuan melewati batas waktu.');
    } on http.ClientException {
      throw Exception('Tidak dapat terhubung ke server pengajuan.');
    } on FormatException {
      throw Exception('Format data pengajuan tidak valid.');
    } catch (_) {
      throw Exception('Gagal memuat data pengajuan. Silakan coba kembali.');
    }
  }

  Future<List<DataPengajuanRingkas>> ambilDataTerintegrasi() async {
    try {
      final hasil = await Future.wait<Object>([
        ambilPengguna(),
        ambilPengajuan(),
      ]);

      final List<DataPengguna> daftarPengguna =
          hasil[0] as List<DataPengguna>;

      final List<DataPengajuan> daftarPengajuan =
          hasil[1] as List<DataPengajuan>;

      final Map<int, DataPengguna> petaPengguna = {
        for (var pengguna in daftarPengguna)
          pengguna.id: pengguna,
      };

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
    } catch (_) {
      throw Exception(
        'Gagal mengintegrasikan data. Silakan coba kembali.',
      );
    }
  }
}
