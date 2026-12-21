// ignore_for_file: file_names
// service-api.dart
// Tugas 9 — Implementasi Konsumsi REST API
// Aplikasi : Absensi Pekerja DAMRI
// Nama     : Aqsal Susandi Putra
// NIM      : 230660221107
//
// Lapisan service: seluruh interaksi HTTP, parsing JSON, dan penerjemahan
// error berada di file ini. Widget (halaman-api.dart) tidak memanggil
// http.get atau http.post secara langsung.
//
// API yang dipakai: JSONPlaceholder (API tiruan, tidak menyimpan data sungguhan).
// Pemetaan field JSON ke domain absensi:
//   "id"     -> DataAbsensi.id         (dibuat server)
//   "userId" -> DataAbsensi.pekerjaId  (pekerja yang absen)
//   "title"  -> DataAbsensi.lokasi     (lokasi kerja)
//   "body"   -> DataAbsensi.catatan    (catatan absen)
//
// Bantuan: Claude — menyusun kerangka kode dan komentar; kode, penanganan
//          error, dan pengujian diverifikasi oleh penulis.
//
// Dependensi: package http. Pasang dengan `flutter pub add http`.

import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

// ---------------------------------------------------------------------------
// Konfigurasi
// ---------------------------------------------------------------------------
const String urlDasar = 'https://jsonplaceholder.typicode.com';
const String pathDaftar =
    '/posts'; // untuk menguji error 404: ubah menjadi '/postsx'
const String pathKirim = '/posts';

// Batas waktu tunggu setiap permintaan.
const Duration batasWaktu = Duration(seconds: 10);

// Jeda buatan (detik) agar indikator loading sempat difoto.
// Isi 3 saat mengambil screenshot loading, lalu KEMBALIKAN ke 0.
const int jedaSimulasiDetik = 0;

// Pekerja yang sedang masuk. Simulasi: autentikasi nyata dikerjakan pada Minggu 12.
const int pekerjaIdSimulasi = 1;

// ---------------------------------------------------------------------------
// Model data
// ---------------------------------------------------------------------------

// Data absensi yang diterima dari server.
class DataAbsensi {
  const DataAbsensi({
    required this.id,
    required this.pekerjaId,
    required this.lokasi,
    required this.catatan,
  });

  final int id;
  final int pekerjaId;
  final String lokasi;
  final String catatan;

  // Mengubah Map hasil jsonDecode menjadi objek DataAbsensi.
  // Operator ?? menyediakan nilai bawaan bila key tidak ada atau bernilai null,
  // sehingga satu field yang hilang tidak membuat aplikasi berhenti.
  factory DataAbsensi.fromJson(Map<String, dynamic> json) {
    return DataAbsensi(
      id: json['id'] as int? ?? 0,
      pekerjaId: json['userId'] as int? ?? 0,
      lokasi: json['title'] as String? ?? 'Tanpa lokasi',
      catatan: json['body'] as String? ?? '-',
    );
  }

  @override
  String toString() => 'DataAbsensi #$id — $lokasi (pekerja $pekerjaId)';
}

// Data absensi baru yang dikirim ke server (belum memiliki id).
class DataAbsensiBaru {
  const DataAbsensiBaru({
    required this.lokasi,
    required this.catatan,
    required this.pekerjaId,
  });

  final String lokasi;
  final String catatan;
  final int pekerjaId;

  // Mengubah objek menjadi Map untuk jsonEncode.
  Map<String, dynamic> toJson() {
    return {'title': lokasi, 'body': catatan, 'userId': pekerjaId};
  }
}

// ---------------------------------------------------------------------------
// Error: satu jenis exception dengan pesan yang siap ditampilkan ke pengguna.
// ---------------------------------------------------------------------------
class ApiException implements Exception {
  const ApiException(this.pesan);

  final String pesan;

  @override
  String toString() => pesan;
}

// ---------------------------------------------------------------------------
// Service
// ---------------------------------------------------------------------------
class AbsensiService {
  AbsensiService._(); // kelas utilitas: tidak dibuat instance-nya

  // GET: mengambil daftar absensi.
  static Future<List<DataAbsensi>> ambilDaftar() async {
    try {
      await Future<void>.delayed(const Duration(seconds: jedaSimulasiDetik));

      final response = await http
          .get(Uri.parse('$urlDasar$pathDaftar'))
          .timeout(batasWaktu);

      if (response.statusCode == 200) {
        final dataMentah = jsonDecode(response.body) as List<dynamic>;
        return dataMentah
            .take(10) // batasi 10 data
            .map((item) => DataAbsensi.fromJson(item as Map<String, dynamic>))
            .toList();
      }
      throw ApiException(_pesanStatus(response.statusCode));
    } catch (e) {
      throw _terjemahkan(e);
    }
  }

  // POST: mengirim absensi baru. Server membalas 201 Created.
  static Future<DataAbsensi> kirimAbsen(DataAbsensiBaru dataBaru) async {
    try {
      await Future<void>.delayed(const Duration(seconds: jedaSimulasiDetik));

      final response = await http
          .post(
            Uri.parse('$urlDasar$pathKirim'),
            // Tanpa header ini, server dapat salah membaca body sebagai teks biasa.
            headers: {'Content-Type': 'application/json; charset=UTF-8'},
            body: jsonEncode(dataBaru.toJson()),
          )
          .timeout(batasWaktu);

      if (response.statusCode == 201) {
        final item = jsonDecode(response.body) as Map<String, dynamic>;
        return DataAbsensi.fromJson(item);
      }
      throw ApiException(_pesanStatus(response.statusCode));
    } catch (e) {
      throw _terjemahkan(e);
    }
  }

  // Pesan untuk status code selain yang diharapkan.
  static String _pesanStatus(int kode) {
    if (kode == 400) {
      return 'Permintaan tidak valid (400). Periksa data yang dikirim.';
    }
    if (kode == 404) {
      return 'Data tidak ditemukan di server (404). Periksa alamat endpoint.';
    }
    if (kode >= 500) {
      return 'Server sedang bermasalah ($kode). Coba lagi beberapa saat.';
    }
    return 'Server mengembalikan kode $kode.';
  }

  // Menerjemahkan segala jenis kegagalan menjadi ApiException berpesan ramah.
  static ApiException _terjemahkan(Object error) {
    if (error is ApiException) {
      return error; // sudah berupa pesan siap tampil (mis. dari status code)
    }
    if (error is TimeoutException) {
      return const ApiException(
        'Waktu tunggu habis. Periksa jaringan Anda lalu coba lagi.',
      );
    }
    if (error is http.ClientException) {
      return const ApiException(
        'Tidak dapat terhubung ke server. Pastikan perangkat terhubung internet.',
      );
    }
    if (error is FormatException) {
      return const ApiException(
        'Data dari server tidak dapat dibaca (format JSON tidak sesuai).',
      );
    }
    return const ApiException('Terjadi kegagalan tak terduga. Coba lagi.');
  }
}
