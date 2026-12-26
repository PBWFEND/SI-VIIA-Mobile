import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/data_pengguna.dart';
import '../models/data_surat.dart';
import '../models/data_surat_terintegrasi.dart';

class IntegrasiApiService {
  static const String baseUrl =
      'https://jsonplaceholder.typicode.com';

  Future<List<DataPengguna>> ambilPengguna() async {
    final response = await http
        .get(Uri.parse('$baseUrl/users'))
        .timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      final List<dynamic> data =
          jsonDecode(response.body) as List<dynamic>;

      return data
          .map(
            (item) => DataPengguna.fromJson(
              item as Map<String, dynamic>,
            ),
          )
          .toList();
    }

    throw Exception(
      'Gagal mengambil data pengguna. HTTP ${response.statusCode}',
    );
  }

  Future<List<DataSurat>> ambilSurat() async {
    final response = await http
        .get(Uri.parse('$baseUrl/posts'))
        .timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      final List<dynamic> data =
          jsonDecode(response.body) as List<dynamic>;

      return data
          .map(
            (item) => DataSurat.fromJson(
              item as Map<String, dynamic>,
            ),
          )
          .toList();
    }

    throw Exception(
      'Gagal mengambil data surat. HTTP ${response.statusCode}',
    );
  }

  Future<List<DataSuratTerintegrasi>>
      ambilDataTerintegrasi() async {
    try {
      final hasil = await Future.wait([
        ambilPengguna(),
        ambilSurat(),
      ]);

      final daftarPengguna =
          hasil[0] as List<DataPengguna>;

      final daftarSurat =
          hasil[1] as List<DataSurat>;

      final List<DataSuratTerintegrasi> hasilIntegrasi = [];

      for (final surat in daftarSurat) {
        final pengguna = daftarPengguna.firstWhere(
          (user) => user.id == surat.userId,
          orElse: () => const DataPengguna(
            id: 0,
            nama: 'Pengguna tidak ditemukan',
          ),
        );

        hasilIntegrasi.add(
          DataSuratTerintegrasi(
            id: surat.id,
            judul: surat.judul,
            isi: surat.isi,
            status: surat.status,
            namaPengguna: pengguna.nama,
          ),
        );
      }

      return hasilIntegrasi;
    } catch (e) {
      throw Exception(
        'Gagal mengintegrasikan data: $e',
      );
    }
  }
}
