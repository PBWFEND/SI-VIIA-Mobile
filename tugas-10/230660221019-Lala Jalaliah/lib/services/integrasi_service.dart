
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/model_pengguna.dart';
import '../models/model_surat.dart';
import '../models/model_surat_terintegrasi.dart';

class IntegrasiApiService {
  final String baseUrl = 'https://jsonplaceholder.typicode.com';

  // Mengambil data pengguna
  Future<List<DataPengguna>> ambilPengguna() async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/users'))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw Exception('Gagal mengambil data pengguna');
      }

      final List<dynamic> data = jsonDecode(response.body);

      return data
          .map((item) => DataPengguna.fromJson(item))
          .toList();
    } catch (e) {
      throw Exception('Kesalahan data pengguna: $e');
    }
  }

  // Mengambil data surat
  Future<List<DataSurat>> ambilSurat() async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/posts'))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw Exception('Gagal mengambil data surat');
      }

      final List<dynamic> data = jsonDecode(response.body);

      return data
          .map((item) => DataSurat.fromJson(item))
          .toList();
    } catch (e) {
      throw Exception('Kesalahan data surat: $e');
    }
  }

  // Menggabungkan data pengguna dan surat
  Future<List<DataSuratTerintegrasi>> ambilDataTerintegrasi() async {
    try {
      final hasil = await Future.wait([
        ambilPengguna(),
        ambilSurat(),
      ]);

      final pengguna = hasil[0] as List<DataPengguna>;
      final surat = hasil[1] as List<DataSurat>;

      final List<DataSuratTerintegrasi> dataGabungan = [];

      for (final itemSurat in surat) {
        final user = pengguna.firstWhere(
          (itemPengguna) => itemPengguna.id == itemSurat.userId,
          orElse: () => const DataPengguna(
            id: 0,
            nama: 'Pengguna tidak ditemukan',
          ),
        );

        dataGabungan.add(
          DataSuratTerintegrasi(
            id: itemSurat.id,
            judul: itemSurat.judul,
            isi: itemSurat.isi,
            status: itemSurat.status,
            namaPengguna: user.nama,
          ),
        );
      }

      return dataGabungan;
    } catch (e) {
      throw Exception('Gagal mengintegrasikan data: $e');
    }
  }
}
