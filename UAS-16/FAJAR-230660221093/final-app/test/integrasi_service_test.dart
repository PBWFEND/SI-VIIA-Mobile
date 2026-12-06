// Unit test aturan integrasi data (Pertemuan 10) — tidak memerlukan jaringan.
// Menguji parsing model, penggabungan berdasarkan identifier, aturan status
// pesanan, serta penerjemahan kegagalan HTTP menjadi ApiException.

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:pab_p1_230660221093/models/data_pelanggan.dart';
import 'package:pab_p1_230660221093/models/data_pesanan.dart';
import 'package:pab_p1_230660221093/models/data_progres.dart';
import 'package:pab_p1_230660221093/models/pesanan_ringkas.dart';
import 'package:pab_p1_230660221093/services/integrasi_service.dart';

/// Klien tiruan yang meniru bentuk respons ketiga endpoint.
MockClient _klienSukses() {
  final pelanggan = [
    {
      'id': 1,
      'name': 'Leanne Graham',
      'address': {'city': 'Gwenborough'},
    },
  ];
  final pesanan = List.generate(20, (i) {
    final id = i + 1;
    return {'id': id, 'userId': 1, 'title': 'Pesanan $id'};
  });
  final progres = List.generate(12, (i) {
    final id = i + 1;
    // Pola yang sama dengan data /todos simulasi: id 4, 8, 10, 11, 12 selesai.
    const selesai = {4, 8, 10, 11, 12};
    return {'id': id, 'completed': selesai.contains(id)};
  });

  return MockClient((request) async {
    switch (request.url.path) {
      case '/users':
        return http.Response(jsonEncode(pelanggan), 200);
      case '/posts':
        return http.Response(jsonEncode(pesanan), 200);
      case '/todos':
        return http.Response(jsonEncode(progres), 200);
      default:
        return http.Response('[]', 404);
    }
  });
}

void main() {
  group('fromJson', () {
    test('DataPelanggan membaca field bersarang address.city', () {
      final pelanggan = DataPelanggan.fromJson({
        'id': 7,
        'name': 'Rani',
        'address': {'city': 'Sumedang'},
      });

      expect(pelanggan.id, 7);
      expect(pelanggan.nama, 'Rani');
      expect(pelanggan.kota, 'Sumedang');
    });

    test('DataPelanggan memakai nilai default bila field tidak lengkap', () {
      final pelanggan = DataPelanggan.fromJson({});

      expect(pelanggan.id, 0);
      expect(pelanggan.nama, 'Tanpa Nama');
      expect(pelanggan.kota, '-');
    });

    test('DataPesanan memetakan title menjadi layanan', () {
      final pesanan = DataPesanan.fromJson({
        'id': 3,
        'userId': 2,
        'title': 'Cleaning Kaca Rumah',
      });

      expect(pesanan.id, 3);
      expect(pesanan.userId, 2);
      expect(pesanan.layanan, 'Cleaning Kaca Rumah');
    });

    test('DataProgres memetakan completed menjadi selesai', () {
      final progres = DataProgres.fromJson({'id': 3, 'completed': true});

      expect(progres.id, 3);
      expect(progres.selesai, isTrue);
    });
  });

  group('tentukanStatus', () {
    test('tanpa catatan progres berarti menunggu', () {
      expect(IntegrasiService.tentukanStatus(null), StatusPesanan.menunggu);
    });

    test('progres belum selesai berarti dijadwalkan', () {
      final progres = DataProgres.fromJson({'id': 1, 'completed': false});

      expect(
        IntegrasiService.tentukanStatus(progres),
        StatusPesanan.dijadwalkan,
      );
    });

    test('progres selesai berarti selesai', () {
      final progres = DataProgres.fromJson({'id': 1, 'completed': true});

      expect(IntegrasiService.tentukanStatus(progres), StatusPesanan.selesai);
    });
  });

  group('gabungkan', () {
    test('menggabungkan pelanggan dan progres berdasarkan identifier', () {
      final hasil = IntegrasiService.gabungkan(
        pelanggan: const [
          DataPelanggan(id: 1, nama: 'Rani', kota: 'Sumedang'),
        ],
        pesanan: const [
          DataPesanan(id: 10, userId: 1, layanan: 'Cleaning Kanopi'),
          DataPesanan(id: 11, userId: 1, layanan: 'Nanocoating Kaca Shower'),
        ],
        progres: const [DataProgres(id: 10, selesai: true)],
      );

      expect(hasil, hasLength(2));

      final pertama = hasil[0];
      expect(pertama.id, 10);
      expect(pertama.userId, 1);
      expect(pertama.layanan, 'Cleaning Kanopi');
      expect(pertama.namaPelanggan, 'Rani');
      expect(pertama.kota, 'Sumedang');
      expect(pertama.status, StatusPesanan.selesai);

      // Pesanan 11 tidak memiliki catatan progres.
      expect(hasil[1].status, StatusPesanan.menunggu);
    });

    test('memakai nilai default bila pelanggan tidak ditemukan', () {
      final hasil = IntegrasiService.gabungkan(
        pelanggan: const [],
        pesanan: const [
          DataPesanan(id: 1, userId: 99, layanan: 'Cleaning Kaca Rumah'),
        ],
        progres: const [],
      );

      expect(hasil.single.namaPelanggan, 'Pelanggan tidak dikenal');
      expect(hasil.single.kota, '-');
      expect(hasil.single.status, StatusPesanan.menunggu);
    });

    test('daftar pesanan kosong menghasilkan daftar ringkas kosong', () {
      final hasil = IntegrasiService.gabungkan(
        pelanggan: const [],
        pesanan: const [],
        progres: const [],
      );

      expect(hasil, isEmpty);
    });
  });

  group('service HTTP (klien tiruan)', () {
    test('menggabungkan 20 pesanan dan menerapkan aturan status', () async {
      final hasil = await IntegrasiService.ambilDataTerintegrasi(
        klien: _klienSukses(),
      );

      expect(hasil, hasLength(20));
      expect(hasil.first.namaPelanggan, 'Leanne Graham');
      expect(hasil.where((p) => p.status == StatusPesanan.selesai).length, 5);
      expect(
        hasil.where((p) => p.status == StatusPesanan.dijadwalkan).length,
        7,
      );
      expect(hasil.where((p) => p.status == StatusPesanan.menunggu).length, 8);

      // Pesanan 13-20 tidak memiliki catatan progres.
      for (final pesanan in hasil.where((p) => p.id >= 13)) {
        expect(pesanan.status, StatusPesanan.menunggu);
      }
    });

    test('HTTP 404 pada data pelanggan menjadi ApiException', () async {
      final klien = MockClient(
        (request) async => http.Response('not found', 404),
      );

      await expectLater(
        IntegrasiService.ambilPelanggan(klien: klien),
        throwsA(
          isA<ApiException>()
              .having((e) => e.pesan, 'pesan', contains('pelanggan'))
              .having((e) => e.pesan, 'pesan', contains('HTTP 404')),
        ),
      );
    });

    test('satu sumber gagal membuat seluruh integrasi gagal', () async {
      final klien = MockClient((request) async {
        if (request.url.path == '/users') {
          return http.Response('not found', 404);
        }
        return http.Response('[]', 200);
      });

      await expectLater(
        IntegrasiService.ambilDataTerintegrasi(klien: klien),
        throwsA(
          isA<ApiException>().having(
            (e) => e.pesan,
            'pesan',
            contains('pelanggan'),
          ),
        ),
      );
    });

    test('kegagalan koneksi diterjemahkan menjadi pesan yang jelas', () async {
      final klien = MockClient((request) async {
        throw http.ClientException('Connection refused', request.url);
      });

      await expectLater(
        IntegrasiService.ambilPelanggan(klien: klien),
        throwsA(
          isA<ApiException>().having(
            (e) => e.pesan,
            'pesan',
            contains('Tidak dapat terhubung ke server'),
          ),
        ),
      );
    });
  });
}
