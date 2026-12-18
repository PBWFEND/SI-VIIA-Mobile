import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/data_pengguna.dart';
import '../models/data_pengajuan.dart';
import '../models/data_pengajuan_ringkas.dart';

class IntegrasiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  // Mengambil data pengguna
  Future<List<DataPengguna>> getPengguna() async {
    final response = await http
        .get(Uri.parse('$baseUrl/users'))
        .timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw Exception(
        'Gagal mengambil data pengguna. '
        'Kode: ${response.statusCode}',
      );
    }

    final List<dynamic> data = jsonDecode(response.body);

    return data
        .map((json) => DataPengguna.fromJson(json))
        .toList();
  }

  // Mengambil data pengajuan simulasi
  Future<List<DataPengajuan>> getPengajuan() async {
    final response = await http
        .get(Uri.parse('$baseUrl/posts'))
        .timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw Exception(
        'Gagal mengambil data pengajuan. '
        'Kode: ${response.statusCode}',
      );
    }

    final List<dynamic> data = jsonDecode(response.body);

    return data
        .map((json) => DataPengajuan.fromJson(json))
        .toList();
  }

  // Mengintegrasikan data pengguna dan pengajuan
  Future<List<DataPengajuanRingkas>> getDataTerintegrasi() async {
    try {
      // Mengambil kedua endpoint secara bersamaan
      final hasil = await Future.wait<dynamic>([
        getPengguna(),
        getPengajuan(),
      ]);

      // Mengonversi hasil ke tipe data sesuai model
      final List<DataPengguna> pengguna =
          hasil[0] as List<DataPengguna>;

      final List<DataPengajuan> pengajuan =
          hasil[1] as List<DataPengajuan>;

      // Membuat Map pengguna berdasarkan ID
      final Map<int, DataPengguna> penggunaMap = {
        for (var p in pengguna) p.id: p,
      };

      // Menggabungkan data berdasarkan ID
      final List<DataPengajuanRingkas> dataGabungan = [];

      for (var p in pengajuan) {
        final pemohon = penggunaMap[p.userId];

        if (pemohon != null) {
          dataGabungan.add(
            DataPengajuanRingkas.fromData(
              pemohon,
              p,
            ),
          );
        }
      }

      return dataGabungan;
    } catch (e) {
      throw Exception('Integrasi data gagal: $e');
    }
  }
}