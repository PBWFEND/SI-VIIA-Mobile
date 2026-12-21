// lib/services/integrasi_service.dart
// Tugas 10 — Integrasi Data dan Proses Bisnis
// Aplikasi : Absensi Pekerja DAMRI
// Nama     : Aqsal Susandi Putra
// NIM      : 230660221107
//
// Service integrasi: mengambil dua endpoint, memeriksa status code, mengurai
// JSON menjadi model, menggabungkan data berdasarkan identifier, dan menerapkan
// aturan proses bisnis. Widget hanya menerima List<PengajuanRingkas>.
//
// API simulasi (JSONPlaceholder):
//   GET /users -> pekerja    (id, name)
//   GET /todos -> pengajuan  (userId, id, title, completed)
//   Identifier penghubung: todos.userId = users.id
//
// Bantuan: Claude — menyusun kerangka kode dan komentar; pemetaan identifier,
//          perbaikan service, dan pengujian dilakukan serta diverifikasi oleh penulis.

import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../models/data_pengajuan.dart';
import '../../../models/data_pengguna.dart';
import '../../../models/pengajuan_ringkas.dart';

// ---------------------------------------------------------------------------
// Konfigurasi
// ---------------------------------------------------------------------------
const String urlDasar = 'https://jsonplaceholder.typicode.com';
const String pathPengguna = '/users'; // uji error: ubah menjadi '/usersx'
const String pathPengajuan = '/todos'; // uji error: ubah menjadi '/todosx'

const Duration batasWaktu = Duration(seconds: 10);

// Jeda buatan (detik) agar indikator loading sempat difoto.
// Isi 3 saat mengambil screenshot loading, lalu KEMBALIKAN ke 0.
const int jedaSimulasiDetik = 0;

// Aturan ringkasan: setiap pekerja ditampilkan maksimal sekian pengajuan.
const int maksPengajuanPerPekerja = 2;

// ---------------------------------------------------------------------------
// Error dengan pesan siap tampil (tanpa stack trace untuk pengguna).
// ---------------------------------------------------------------------------
class ApiException implements Exception {
  const ApiException(this.pesan);

  final String pesan;

  @override
  String toString() => pesan;
}

class IntegrasiService {
  IntegrasiService._(); // kelas utilitas: tidak dibuat instance-nya

  // Request 1: daftar pekerja.
  static Future<List<DataPengguna>> ambilPengguna() async {
    try {
      final data = await _ambilDaftarJson(pathPengguna, 'pekerja');
      return data
          .map((item) => DataPengguna.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw _terjemahkan(e);
    }
  }

  // Request 2: daftar pengajuan izin.
  static Future<List<DataPengajuan>> ambilPengajuan() async {
    try {
      final data = await _ambilDaftarJson(pathPengajuan, 'pengajuan izin');
      return data
          .map((item) => DataPengajuan.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw _terjemahkan(e);
    }
  }

  // Dua request tidak saling bergantung (pengajuan tidak membutuhkan hasil
  // pekerja untuk diminta), sehingga dijalankan bersamaan dengan Future.wait.
  // Bila salah satu gagal, seluruh proses gagal dengan pesan yang menyebut
  // data mana yang bermasalah.
  static Future<List<PengajuanRingkas>> ambilDataTerintegrasi() async {
    try {
      await Future<void>.delayed(const Duration(seconds: jedaSimulasiDetik));

      final hasil = await Future.wait([ambilPengguna(), ambilPengajuan()]);
      final pengguna = hasil[0] as List<DataPengguna>;
      final pengajuan = hasil[1] as List<DataPengajuan>;

      return _gabung(pengguna, pengajuan);
    } catch (e) {
      throw _terjemahkan(e);
    }
  }

  // GET + pemeriksaan status code + timeout + decode JSON menjadi List.
  static Future<List<dynamic>> _ambilDaftarJson(
    String path,
    String namaData,
  ) async {
    final response = await http
        .get(Uri.parse('$urlDasar$path'))
        .timeout(batasWaktu);

    if (response.statusCode != 200) {
      throw ApiException(
        'Data $namaData tidak dapat dimuat: '
        '${_deskripsiStatus(response.statusCode)}.',
      );
    }
    return jsonDecode(response.body) as List<dynamic>;
  }

  // ---------------- Penggabungan dan aturan proses bisnis ----------------
  static List<PengajuanRingkas> _gabung(
    List<DataPengguna> pengguna,
    List<DataPengajuan> pengajuan,
  ) {
    // Kamus identifier -> nama untuk pencarian cepat.
    final namaPerId = {for (final p in pengguna) p.id: p.nama};

    // Aturan 1: tiap pekerja ditampilkan maksimal 2 pengajuan agar ringkas.
    final jumlahPerPekerja = <int, int>{};
    final terpilih = <DataPengajuan>[];
    for (final p in pengajuan) {
      final sudah = jumlahPerPekerja[p.userId] ?? 0;
      if (sudah < maksPengajuanPerPekerja) {
        terpilih.add(p);
        jumlahPerPekerja[p.userId] = sudah + 1;
      }
    }

    // Gabungkan berdasarkan identifier userId = id pekerja.
    // Bila identifier tidak ditemukan, tampilkan "Pekerja #id" (bukan gagal).
    final ringkas = terpilih
        .map(
          (p) => PengajuanRingkas(
            id: p.id,
            namaPemohon: namaPerId[p.userId] ?? 'Pekerja #${p.userId}',
            perihal: p.perihal,
            status: p.status,
          ),
        )
        .toList();

    // Aturan 2: pengajuan yang menunggu keputusan atasan ditampilkan lebih dulu.
    ringkas.sort((a, b) {
      final urut = _prioritas(a.status).compareTo(_prioritas(b.status));
      return urut != 0 ? urut : a.id.compareTo(b.id);
    });
    return ringkas;
  }

  static int _prioritas(StatusPengajuan status) {
    if (status == StatusPengajuan.menunggu) {
      return 0;
    } else if (status == StatusPengajuan.disetujui) {
      return 1;
    }
    return 2;
  }

  // ---------------- Penanganan error ----------------
  static String _deskripsiStatus(int kode) {
    if (kode == 404) {
      return 'tidak ditemukan di server (404)';
    }
    if (kode == 400) {
      return 'permintaan tidak valid (400)';
    }
    if (kode >= 500) {
      return 'server sedang bermasalah ($kode)';
    }
    return 'server mengembalikan kode $kode';
  }

  // Menerjemahkan segala jenis kegagalan menjadi ApiException berpesan ramah.
  static ApiException _terjemahkan(Object error) {
    if (error is ApiException) {
      return error; // sudah berupa pesan siap tampil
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
    if (error is FormatException || error is TypeError) {
      return const ApiException(
        'Data dari server tidak sesuai format yang diharapkan.',
      );
    }
    return const ApiException('Terjadi kegagalan tak terduga. Coba lagi.');
  }
}
