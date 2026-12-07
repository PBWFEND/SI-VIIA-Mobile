
import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/surat_api.dart';
import '../models/surat_masuk_baru.dart';

class SuratApiService {
  static const String baseUrl =
      'https://jsonplaceholder.typicode.com';

  // GET: Mengambil daftar surat
  static Future<List<SuratApi>> ambilDaftarSurat() async {
    final url = Uri.parse('$baseUrl/posts');

    try {
      final response = await http
          .get(url)
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> data =
            jsonDecode(response.body) as List<dynamic>;

        return data
            .take(10)
            .map(
              (item) => SuratApi.fromJson(
                item as Map<String, dynamic>,
              ),
            )
            .toList();
      } else {
        throw Exception(
          'Gagal mengambil data. HTTP ${response.statusCode}',
        );
      }
    } on TimeoutException {
      throw Exception('Koneksi timeout. Silakan coba lagi.');
    } on FormatException {
      throw Exception('Format data dari server tidak sesuai.');
    } catch (e) {
      throw Exception('Terjadi kesalahan: $e');
    }
  }

  // POST: Mengirim surat baru
  static Future<SuratApi> tambahSurat(
    SuratMasukBaru surat,
  ) async {
    final url = Uri.parse('$baseUrl/posts');

    try {
      final response = await http
          .post(
            url,
            headers: {
              'Content-Type': 'application/json; charset=UTF-8',
            },
            body: jsonEncode(surat.toJson()),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 201) {
        final Map<String, dynamic> data =
            jsonDecode(response.body) as Map<String, dynamic>;

        return SuratApi.fromJson(data);
      } else {
        throw Exception(
          'Gagal mengirim surat. HTTP ${response.statusCode}',
        );
      }
    } on TimeoutException {
      throw Exception('Pengiriman timeout. Silakan coba lagi.');
    } on FormatException {
      throw Exception('Format response server tidak sesuai.');
    } catch (e) {
      throw Exception('Terjadi kesalahan: $e');
    }
  }
}
