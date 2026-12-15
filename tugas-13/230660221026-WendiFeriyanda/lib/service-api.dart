import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:http/http.dart' as http;

/// Model buku SI RAKUS untuk latihan konsumsi REST API.
class DataBuku {
  const DataBuku({
    required this.id,
    required this.judul,
    required this.penulis,
    required this.penerbit,
    required this.tahunTerbit,
    required this.kategori,
    required this.ringkasan,
    required this.stok,
    this.kodeBarcode = '',
  });

  final String id;
  final String judul;
  final String penulis;
  final String penerbit;
  final int tahunTerbit;
  final String kategori;
  final String ringkasan;
  final int stok;
  final String kodeBarcode;

  String get status => stok > 0 ? 'Tersedia' : 'Stok habis';

  /// Mengubah response JSON API menjadi objek DataBuku.
  /// Bentuk response simulasi: {id, name, data: {...}}.
  factory DataBuku.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'];
    final data = rawData is Map
        ? Map<String, dynamic>.from(rawData)
        : <String, dynamic>{};

    final tahun = data['tahunTerbit'];
    final jumlahStok = data['stok'];

    return DataBuku(
      id: json['id']?.toString() ?? '',
      judul: json['name']?.toString() ?? '-',
      penulis: data['penulis']?.toString() ?? '-',
      penerbit: data['penerbit']?.toString() ?? '-',
      tahunTerbit: tahun is num
          ? tahun.toInt()
          : int.tryParse(tahun?.toString() ?? '') ?? 0,
      kategori: data['kategori']?.toString() ?? '-',
      ringkasan: data['ringkasan']?.toString() ?? '-',
      stok: jumlahStok is num
          ? jumlahStok.toInt()
          : int.tryParse(jumlahStok?.toString() ?? '') ?? 0,
      // Record lama mungkin belum memiliki kodeBarcode.
      kodeBarcode: data['kodeBarcode']?.toString() ?? '',
    );
  }

  /// Mengubah objek DataBuku ke format body JSON API simulasi.
  /// ID tidak dikirim karena akan dibuat oleh server.
  Map<String, dynamic> toApiJson() {
    return {
      'name': judul,
      'data': {
        'jenisData': 'buku',
        'penulis': penulis,
        'penerbit': penerbit,
        'tahunTerbit': tahunTerbit,
        'kategori': kategori,
        'ringkasan': ringkasan,
        'stok': stok,
        'kodeBarcode': kodeBarcode,
      },
    };
  }
}

/// Service untuk memisahkan request HTTP dari widget antarmuka.
///
/// Perbaikan Tugas 13:
/// hasil POST disimpan pada cache sesi aplikasi. Halaman katalog yang dibuka
/// kembali setelah scan barcode dapat menggabungkan data GET dengan data POST
/// yang dibuat pada sesi yang sama. Cache ini tidak permanen dan akan kosong
/// ketika aplikasi dimulai ulang.
class BukuApiService {
  BukuApiService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  static final Uri _url = Uri.parse('https://api.restful-api.dev/objects');
  static const Duration _batasWaktu = Duration(seconds: 10);

  // Key menggunakan ID yang diberikan server agar tidak membuat data ganda.
  static final Map<String, DataBuku> _bukuHasilPostSesiIni = {};

  /// Menutup HTTP client ketika service tidak lagi digunakan.
  void close() => _client.close();

  @visibleForTesting
  static void clearCacheForTesting() => _bukuHasilPostSesiIni.clear();

  /// GET: mengambil daftar objek, menyaring buku, lalu menggabungkan cache POST.
  Future<List<DataBuku>> ambilKatalog() async {
    try {
      final response = await _client.get(_url).timeout(_batasWaktu);

      if (response.statusCode != 200) {
        throw Exception(
          'Gagal mengambil katalog. Kode HTTP: ${response.statusCode}',
        );
      }

      final decoded = jsonDecode(response.body);
      if (decoded is! List) {
        throw const FormatException('Format daftar katalog tidak sesuai.');
      }

      final daftar = <DataBuku>[];
      for (final item in decoded) {
        if (item is! Map) continue;
        final jsonItem = Map<String, dynamic>.from(item);
        final rawData = jsonItem['data'];
        if (rawData is Map && rawData['jenisData'] == 'buku') {
          daftar.add(DataBuku.fromJson(jsonItem));
        }
      }

      // Record POST yang belum muncul pada response GET ditambahkan dari cache.
      for (final bukuCache in _bukuHasilPostSesiIni.values) {
        final sudahAda = daftar.any((buku) => buku.id == bukuCache.id);
        if (!sudahAda) {
          daftar.insert(0, bukuCache);
        }
      }

      return daftar;
    } on TimeoutException {
      throw Exception('Waktu tunggu habis. Periksa jaringan lalu coba lagi.');
    } on FormatException {
      throw Exception('Format response katalog tidak sesuai.');
    } on http.ClientException {
      throw Exception(
        'Tidak dapat terhubung ke layanan katalog. Periksa jaringan.',
      );
    } catch (error) {
      if (error is Exception && error.toString().startsWith('Exception:')) {
        rethrow;
      }
      throw Exception('Terjadi gangguan saat mengambil katalog. Coba lagi.');
    }
  }

  /// POST: mengirim data buku contoh ke API simulasi dan menyimpan hasil sesi.
  Future<DataBuku> kirimBuku(DataBuku buku) async {
    try {
      final response = await _client
          .post(
            _url,
            headers: {
              'Content-Type': 'application/json; charset=UTF-8',
            },
            body: jsonEncode(buku.toApiJson()),
          )
          .timeout(_batasWaktu);

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw Exception(
          'Gagal mengirim data. Kode HTTP: ${response.statusCode}',
        );
      }

      final decoded = jsonDecode(response.body);
      if (decoded is! Map) {
        throw const FormatException('Format response POST tidak sesuai.');
      }

      final bukuDariServer =
          DataBuku.fromJson(Map<String, dynamic>.from(decoded));

      if (bukuDariServer.id.isNotEmpty) {
        _bukuHasilPostSesiIni[bukuDariServer.id] = bukuDariServer;
      }

      return bukuDariServer;
    } on TimeoutException {
      throw Exception('Waktu pengiriman habis. Silakan coba lagi.');
    } on FormatException {
      throw Exception('Format response pengiriman tidak sesuai.');
    } on http.ClientException {
      throw Exception(
        'Tidak dapat mengirim data ke layanan katalog. Periksa jaringan.',
      );
    } catch (error) {
      if (error is Exception && error.toString().startsWith('Exception:')) {
        rethrow;
      }
      throw Exception('Terjadi gangguan saat mengirim data. Coba lagi.');
    }
  }
}
