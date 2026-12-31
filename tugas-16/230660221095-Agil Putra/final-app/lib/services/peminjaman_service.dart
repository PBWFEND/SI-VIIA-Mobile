import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/peminjaman.dart';

class PeminjamanService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  static Future<List<Peminjaman>> ambilPeminjaman() async {
    try {
      final response = await http
          .get(Uri.parse('$_baseUrl/posts'))
          .timeout(const Duration(seconds: 10));
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.take(10).map((e) => Peminjaman.fromJson(e)).toList();
      }
      throw Exception('Gagal memuat data (${response.statusCode})');
    } catch (e) {
      throw Exception('Error koneksi: $e');
    }
  }

  static Future<void> kirimPeminjaman(String namaRuang, String keterangan) async {
    try {
      final response = await http
          .post(
            Uri.parse('$_baseUrl/posts'),
            headers: {'Content-Type': 'application/json; charset=UTF-8'},
            body: jsonEncode({
              'title': namaRuang,
              'body': keterangan,
              'userId': 1,
            }),
          )
          .timeout(const Duration(seconds: 10));
      if (response.statusCode != 201 && response.statusCode != 200) {
        throw Exception('Gagal mengirim pengajuan');
      }
    } catch (e) {
      throw Exception('Error kirim: $e');
    }
  }
}