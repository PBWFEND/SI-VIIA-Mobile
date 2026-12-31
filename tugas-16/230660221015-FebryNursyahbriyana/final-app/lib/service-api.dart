import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

class Pesanan {
  const Pesanan({
    required this.id,
    required this.namaMitra,
    required this.itemPesanan,
    required this.pelangganId,
    required this.status,
    required this.metodePengambilan,
  });

  final int id;
  final String namaMitra;
  final String itemPesanan;
  final int pelangganId;
  final String status;
  final String metodePengambilan;

  factory Pesanan.fromJson(Map<String, dynamic> json) {
    return Pesanan(
      id: (json['id'] as num?)?.toInt() ?? 0,
      namaMitra: (json['namaMitra'] ?? json['title'] ?? 'Mitra Tanpa Nama').toString(),
      itemPesanan: (json['itemPesanan'] ?? json['body'] ?? '-').toString(),
      pelangganId: ((json['pelangganId'] ?? json['userId']) as num?)?.toInt() ?? 0,
      status: (json['status'] ?? 'menunggu').toString(),
      metodePengambilan: (json['metodePengambilan'] ?? 'ambil').toString(),
    );
  }
}

class PesananBaru {
  const PesananBaru({
    required this.namaMitra,
    required this.itemPesanan,
    required this.pelangganId,
    required this.metodePengambilan,
  });

  final String namaMitra;
  final String itemPesanan;
  final int pelangganId;
  final String metodePengambilan;

  Map<String, dynamic> toJson() {
    return {
      'title': namaMitra,
      'body': itemPesanan,
      'userId': pelangganId,
      'metodePengambilan': metodePengambilan,
      'status': 'menunggu',
    };
  }
}

class KampusFoodService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  static Future<List<Pesanan>> ambilDaftarPesanan() async {
    final url = Uri.parse('$_baseUrl/posts');

    try {
      final response = await http.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> dataMentah = jsonDecode(response.body) as List<dynamic>;
        return dataMentah.map((item) => Pesanan.fromJson(item as Map<String, dynamic>)).toList();
      } else if (response.statusCode == 404) {
        throw Exception('Data pesanan tidak ditemukan di server (404).');
      } else {
        throw Exception('Server mengembalikan kode error: ${response.statusCode}.');
      }
    } on TimeoutException {
      throw Exception('Koneksi terputus: waktu tunggu habis. Periksa jaringan Anda.');
    } on http.ClientException {
      throw Exception('Tidak dapat terhubung ke server. Pastikan perangkat terhubung internet.');
    } catch (e) {
      throw Exception('Gagal memuat data: $e');
    }
  }

  static Future<Pesanan> kirimPesanan(PesananBaru pesananBaru) async {
    final url = Uri.parse('$_baseUrl/posts');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode(pesananBaru.toJson()),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 201 || response.statusCode == 200) {
        final Map<String, dynamic> jsonItem = jsonDecode(response.body) as Map<String, dynamic>;
        return Pesanan.fromJson(jsonItem);
      } else {
        throw Exception('Gagal mengirim pesanan. HTTP ${response.statusCode}.');
      }
    } on TimeoutException {
      throw Exception('Pengiriman melebihi batas waktu. Silakan coba lagi.');
    } on http.ClientException {
      throw Exception('Tidak ada koneksi ke server. Periksa jaringan Anda.');
    } catch (e) {
      throw Exception('Gagal mengirim pesanan: $e');
    }
  }
}