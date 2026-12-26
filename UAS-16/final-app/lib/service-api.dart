import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

// MODEL DATA PENGADUAN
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
    final body = json['body'] is String ? json['body'] as String : '';
    final bagian = body.split('\nDeskripsi:');

    final lokasi = bagian.first.startsWith('Lokasi: ')
        ? bagian.first.substring('Lokasi: '.length)
        : '-';

    final deskripsi = (bagian.length > 1 ? bagian[1] : body).trim();

    return Pengaduan(
      id: json['id'] is int ? json['id'] as int : 0,
      kategori: json['title'] is String
          ? json['title'] as String
          : 'Tidak diketahui',
      lokasi: lokasi,
      deskripsi: deskripsi,
      status: json['status'] is String
          ? json['status'] as String
          : 'Menunggu',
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

// SERVICE API
class ServiceApi {
  static const String baseUrl =
      'https://jsonplaceholder.typicode.com';

  static bool validasiInput({
    required String kategori,
    required String lokasi,
    required String deskripsi,
  }) {
    return kategori.trim().isNotEmpty &&
        lokasi.trim().isNotEmpty &&
        lokasi.trim().length <= 100 &&
        deskripsi.trim().length >= 10 &&
        deskripsi.trim().length <= 500;
  }

  static Future<List<Pengaduan>> ambilPengaduan() async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/posts'))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw Exception('Server tidak dapat mengambil data.');
      }

      final dynamic hasilJson = jsonDecode(response.body);

      if (hasilJson is! List) {
        throw Exception('Format data server tidak sesuai.');
      }

      return hasilJson
          .take(10)
          .map((item) {
            if (item is! Map<String, dynamic>) {
              throw Exception('Format data tidak valid.');
            }
            return Pengaduan.fromJson(item);
          })
          .toList();
    } on TimeoutException {
      throw Exception('Koneksi timeout. Silakan coba kembali.');
    } on SocketException {
      throw Exception('Tidak ada koneksi internet.');
    } on FormatException {
      throw Exception('Data dari server tidak dapat dibaca.');
    } catch (_) {
      throw Exception('Gagal mengambil data. Silakan coba kembali.');
    }
  }

  static Future<Pengaduan> kirimPengaduan({
    required String kategori,
    required String lokasi,
    required String deskripsi,
  }) async {
    final kategoriBersih = kategori.trim();
    final lokasiBersih = lokasi.trim();
    final deskripsiBersih = deskripsi.trim();

    if (!validasiInput(
      kategori: kategoriBersih,
      lokasi: lokasiBersih,
      deskripsi: deskripsiBersih,
    )) {
      throw Exception('Periksa kembali data pengaduan.');
    }

    try {
      final pengaduan = Pengaduan(
        id: 0,
        kategori: kategoriBersih,
        lokasi: lokasiBersih,
        deskripsi: deskripsiBersih,
        status: 'Menunggu',
      );

      final response = await http
          .post(
            Uri.parse('$baseUrl/posts'),
            headers: {
              'Content-Type': 'application/json; charset=UTF-8',
            },
            body: jsonEncode(pengaduan.toJson()),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 201) {
        throw Exception('Server gagal menerima pengaduan.');
      }

      final dynamic hasilJson = jsonDecode(response.body);

      if (hasilJson is! Map<String, dynamic>) {
        throw Exception('Respons server tidak sesuai.');
      }

      return Pengaduan.fromJson(hasilJson);
    } on TimeoutException {
      throw Exception('Pengiriman timeout. Coba kembali.');
    } on SocketException {
      throw Exception('Tidak ada koneksi internet.');
    } on FormatException {
      throw Exception('Respons server tidak dapat dibaca.');
    } catch (_) {
      throw Exception('Pengiriman gagal. Silakan coba kembali.');
    }
  }
}


