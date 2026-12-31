import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pesanan.dart';

class KampusFoodService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  static Future<List<Pesanan>> ambilPesanan() async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/posts')).timeout(const Duration(seconds: 10));
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.take(10).map((e) => Pesanan.fromJson(e)).toList(); // Ambil 10 saja
      }
      throw Exception('Gagal memuat pesanan (${response.statusCode})');
    } catch (e) {
      throw Exception('Error koneksi: $e');
    }
  }

  static Future<void> kirimPesanan(String mitra, String item) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/posts'),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode({'title': mitra, 'body': item, 'userId': 1}),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode != 201 && response.statusCode != 200) {
        throw Exception('Gagal mengirim pesanan');
      }
    } catch (e) {
      throw Exception('Error kirim: $e');
    }
  }
}