import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

class Peminjaman {
  const Peminjaman({
    required this.id,
    required this.namaRuang,
    required this.keterangan,
    required this.status,
  });

  final int id;
  final String namaRuang;
  final String keterangan;
  final String status;

  factory Peminjaman.fromJson(Map<String, dynamic> json) {
    return Peminjaman(
      id: (json['id'] as num?)?.toInt() ?? 0,
      namaRuang: (json['title'] ?? 'Ruang Tanpa Nama').toString(),
      keterangan: (json['body'] ?? '-').toString(),
      status: (json['status'] ?? 'Menunggu').toString(),
    );
  }
}

class PeminjamanBaru {
  const PeminjamanBaru({
    required this.namaRuang,
    required this.keterangan,
  });

  final String namaRuang;
  final String keterangan;

  Map<String, dynamic> toJson() {
    return {
      'title': namaRuang,
      'body': keterangan,
      'userId': 1,
      'status': 'Menunggu',
    };
  }
}

class RuangKitaService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  static Future<List<Peminjaman>> ambilDaftarPeminjaman() async {
    final url = Uri.parse('$_baseUrl/posts');

    try {
      final response = await http.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> dataMentah = jsonDecode(response.body) as List<dynamic>;
        return dataMentah
            .take(10)
            .map((item) => Peminjaman.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Gagal memuat data (HTTP ${response.statusCode})');
      }
    } on TimeoutException {
      throw Exception('Koneksi terputus: waktu tunggu habis. Periksa jaringan Anda.');
    } catch (e) {
      throw Exception('Gagal memuat data: $e');
    }
  }

  static Future<Peminjaman> kirimPeminjaman(PeminjamanBaru dataBaru) async {
    final url = Uri.parse('$_baseUrl/posts');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode(dataBaru.toJson()),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 201 || response.statusCode == 200) {
        final Map<String, dynamic> jsonItem = jsonDecode(response.body) as Map<String, dynamic>;
        return Peminjaman.fromJson(jsonItem);
      } else {
        throw Exception('Gagal mengirim pengajuan (HTTP ${response.statusCode})');
      }
    } catch (e) {
      throw Exception('Gagal mengirim: $e');
    }
  }
}