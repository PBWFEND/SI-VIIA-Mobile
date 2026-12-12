// Tugas 14 PAB: test SumberDataApi memakai MockClient (tanpa internet).
// Nama: Galih Permana Sidik | NIM 230660221002 | SI-VIIA
//
// Jalankan: flutter test test/sumber_data_api_test.dart

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:silapor_kampus/models/laporan.dart';
import 'package:silapor_kampus/services/sumber_data.dart';

http.Response _json(Object isi, [int kode = 200]) => http.Response(
      jsonEncode(isi),
      kode,
      headers: {'content-type': 'application/json; charset=utf-8'},
    );

void main() {
  test('ambilDaftar menggabungkan posts dengan nama pengguna lewat userId',
      () async {
    final klien = MockClient((req) async {
      if (req.url.path == '/users') {
        return _json([
          {'id': 1, 'name': 'Dina'},
          {'id': 2, 'name': 'Asep'},
        ]);
      }
      return _json([
        {'id': 1, 'userId': 1, 'title': 'Satu', 'body': 'isi satu'},
        {'id': 2, 'userId': 2, 'title': 'Dua', 'body': 'isi dua'},
        {'id': 3, 'userId': 9, 'title': 'Tiga', 'body': 'isi tiga'},
      ]);
    });

    final hasil = await SumberDataApi(klien: klien).ambilDaftar();

    expect(hasil.length, 3);
    expect(hasil[0].namaPelapor, 'Dina');
    expect(hasil[1].namaPelapor, 'Asep');
    expect(hasil[2].namaPelapor, 'Pelapor tidak dikenal');
    expect(hasil[1].status, StatusLaporan.diproses);
  });

  test('kode selain 200 menjadi ApiException tanpa teks teknis', () async {
    final klien = MockClient((_) async => http.Response('x', 500));

    await expectLater(
      SumberDataApi(klien: klien).ambilDaftar(),
      throwsA(
        isA<ApiException>().having((e) => e.pesan, 'pesan', contains('500')),
      ),
    );
  });

  test('gangguan jaringan menjadi pesan bahasa Indonesia', () async {
    final klien = MockClient((_) async => throw http.ClientException('mati'));

    await expectLater(
      SumberDataApi(klien: klien).ambilDaftar(),
      throwsA(
        isA<ApiException>().having(
          (e) => e.pesan,
          'pesan',
          isNot(contains('mati')),
        ),
      ),
    );
  });

  test('JSON rusak menjadi ApiException', () async {
    final klien = MockClient((_) async => http.Response('bukan json', 200));

    await expectLater(
      SumberDataApi(klien: klien).ambilDaftar(),
      throwsA(isA<ApiException>()),
    );
  });

  test('kirim berhasil bila server membalas 201 dan hanya mengirim 3 kolom',
      () async {
    late Map<String, dynamic> terkirim;
    final klien = MockClient((req) async {
      terkirim = jsonDecode(req.body) as Map<String, dynamic>;
      return _json({'id': 101}, 201);
    });

    await SumberDataApi(klien: klien).kirim(
      LaporanBaru(
        kategori: 'AC',
        lokasi: 'Ruang 6A',
        deskripsi: 'AC ruang 6A bocor',
        tanggalKejadian: DateTime(2026, 11, 20),
        email: 'dina@kampus.ac.id',
      ),
    );

    expect(terkirim.keys.toSet(), {'title', 'body', 'userId'});
    expect(terkirim['title'], 'AC di Ruang 6A');
  });

  test('kirim gagal bila server tidak membalas 201', () async {
    final klien = MockClient((_) async => http.Response('', 500));

    await expectLater(
      SumberDataApi(klien: klien).kirim(
        LaporanBaru(
          kategori: 'AC',
          lokasi: 'Ruang 6A',
          deskripsi: 'AC ruang 6A bocor',
          tanggalKejadian: DateTime(2026, 11, 20),
        ),
      ),
      throwsA(isA<ApiException>()),
    );
  });
}
