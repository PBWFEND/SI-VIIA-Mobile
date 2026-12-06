
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

// ==========================================
// MODEL DATA PENGADUAN
// ==========================================

class Pengaduan {
  final int id;
  final String kategori;
  final String lokasi;
  final String deskripsi;
  final String status;

  const Pengaduan({
    required this.id,
    required this.kategori,
    required this.lokasi,
    required this.deskripsi,
    required this.status,
  });

  factory Pengaduan.fromJson(Map<String, dynamic> json) {
    return Pengaduan(
      id: json['id'] as int? ?? 0,
      kategori: json['title'] as String? ?? 'Tidak diketahui',
      lokasi: json['userId']?.toString() ?? '-',
      deskripsi: json['body'] as String? ?? '-',
      status: json['status'] as String? ?? 'Menunggu',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': kategori,
      'body': 'Lokasi: $lokasi\nDeskripsi: $deskripsi',
      'userId': 1,
    };
  }
}

// ==========================================
// SERVICE API
// ==========================================

class ServiceApi {
  static const String baseUrl =
      'https://jsonplaceholder.typicode.com';

  // GET: Mengambil daftar pengaduan
  static Future<List<Pengaduan>> ambilPengaduan() async {
    final url = Uri.parse('$baseUrl/posts');

    try {
      final response = await http
          .get(url)
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);

        return data
            .take(10)
            .map((item) => Pengaduan.fromJson(
                item as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception(
            'Gagal mengambil data. HTTP ${response.statusCode}');
      }
    } on TimeoutException {
      throw Exception('Koneksi timeout. Silakan coba kembali.');
    } on SocketException {
      throw Exception('Tidak ada koneksi internet.');
    } catch (e) {
      throw Exception('Terjadi kesalahan: $e');
    }
  }

  // POST: Mengirim pengaduan baru
  static Future<Pengaduan> kirimPengaduan({
    required String kategori,
    required String lokasi,
    required String deskripsi,
  }) async {
    final url = Uri.parse('$baseUrl/posts');

    try {
      final pengaduan = Pengaduan(
        id: 0,
        kategori: kategori,
        lokasi: lokasi,
        deskripsi: deskripsi,
        status: 'Menunggu',
      );

      final response = await http
          .post(
            url,
            headers: {
              'Content-Type': 'application/json; charset=UTF-8',
            },
            body: jsonEncode(pengaduan.toJson()),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 201) {
        final Map<String, dynamic> data =
            jsonDecode(response.body);

        return Pengaduan.fromJson(data);
      } else {
        throw Exception(
            'Gagal mengirim pengaduan. HTTP ${response.statusCode}');
      }
    } on TimeoutException {
      throw Exception('Pengiriman timeout. Coba kembali.');
    } on SocketException {
      throw Exception('Tidak ada koneksi internet.');
    } catch (e) {
      throw Exception('Pengiriman gagal: $e');
    }
  }
}