// Tugas 14 PAB: sumber data tunggal untuk daftar dan pengiriman laporan.
// Nama: Galih Permana Sidik | NIM 230660221002 | SI-VIIA
//
// SumberData adalah kontrak. SumberDataApi memakainya lewat JSONPlaceholder
// (layanan simulasi). Tes memakai pengganti palsu, jadi widget dan repository
// dapat diuji tanpa internet.
//
// Pesan kesalahan untuk pengguna ditulis di sini, dalam bahasa Indonesia, dan
// tidak pernah meneruskan teks pengecualian asli.
//
// Bantuan: Claude, menyusun pembungkus _jalankan dan pemetaan kesalahan.

import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/laporan.dart';

class ApiException implements Exception {
  const ApiException(this.pesan);
  final String pesan;

  @override
  String toString() => 'ApiException: $pesan';
}

abstract class SumberData {
  Future<List<Laporan>> ambilDaftar();
  Future<void> kirim(LaporanBaru laporan);
}

class SumberDataApi implements SumberData {
  SumberDataApi({http.Client? klien}) : _klien = klien ?? http.Client();

  final http.Client _klien;
  static const String _host = 'jsonplaceholder.typicode.com';
  static const Duration _batasWaktu = Duration(seconds: 10);

  @override
  Future<List<Laporan>> ambilDaftar() {
    return _jalankan(() async {
      final hasil = await Future.wait<dynamic>([
        _ambil('/users'),
        _ambil('/posts', {'_limit': '10'}),
      ]);
      final pengguna = <int, String>{
        for (final u in hasil[0] as List) (u['id'] as int): u['name'] as String,
      };
      return [
        for (final p in hasil[1] as List)
          Laporan.dariApi(
            p as Map<String, dynamic>,
            namaPelapor: pengguna[p['userId']] ?? 'Pelapor tidak dikenal',
          ),
      ];
    });
  }

  @override
  Future<void> kirim(LaporanBaru laporan) {
    return _jalankan(() async {
      final res = await _klien.post(
        Uri.https(_host, '/posts'),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode(laporan.toJson()),
      );
      if (res.statusCode != 201) {
        throw ApiException('Server membalas dengan kode ${res.statusCode}.');
      }
    });
  }

  Future<dynamic> _ambil(String path, [Map<String, String>? query]) async {
    final res = await _klien.get(Uri.https(_host, path, query));
    if (res.statusCode != 200) {
      throw ApiException('Server membalas dengan kode ${res.statusCode}.');
    }
    return jsonDecode(res.body);
  }

  Future<T> _jalankan<T>(Future<T> Function() kerja) async {
    try {
      return await kerja().timeout(_batasWaktu);
    } on ApiException {
      rethrow;
    } on TimeoutException {
      throw const ApiException(
        'Server terlalu lama merespons. Coba lagi beberapa saat lagi.',
      );
    } on http.ClientException {
      throw const ApiException(
        'Tidak dapat terhubung ke server. Periksa koneksi internet Anda.',
      );
    } on FormatException {
      throw const ApiException('Data dari server tidak dapat dibaca.');
    } catch (_) {
      throw const ApiException('Terjadi kesalahan. Silakan coba lagi.');
    }
  }
}
