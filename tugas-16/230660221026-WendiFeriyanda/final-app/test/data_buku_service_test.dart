import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:pab_p1_230660221026/service-api.dart';

void main() {
  setUp(BukuApiService.clearCacheForTesting);

  group('DataBuku model', () {
    test('fromJson membaca field buku dan kode barcode', () {
      final buku = DataBuku.fromJson({
        'id': 'book-001',
        'name': 'Dasar Flutter',
        'data': {
          'penulis': 'Andi',
          'penerbit': 'Pustaka Kampus',
          'tahunTerbit': 2024,
          'kategori': 'Informatika',
          'ringkasan': 'Pengenalan Flutter untuk pemula.',
          'stok': 4,
          'kodeBarcode': 'DEMO-RAKUS-001',
        },
      });

      expect(buku.id, 'book-001');
      expect(buku.judul, 'Dasar Flutter');
      expect(buku.penulis, 'Andi');
      expect(buku.tahunTerbit, 2024);
      expect(buku.stok, 4);
      expect(buku.kodeBarcode, 'DEMO-RAKUS-001');
    });

    test('fromJson tetap membaca data lama tanpa kode barcode', () {
      final buku = DataBuku.fromJson({
        'id': 'book-legacy',
        'name': 'Buku Lama',
        'data': {
          'penulis': 'Penulis Lama',
          'penerbit': 'Penerbit Lama',
          'tahunTerbit': 2020,
          'kategori': 'Umum',
          'ringkasan': 'Data buku dari versi sebelumnya.',
          'stok': 0,
        },
      });

      expect(buku.kodeBarcode, isEmpty);
      expect(buku.status, 'Stok habis');
    });

    test('toApiJson mengirim barcode tetapi tidak mengirim ID lokal', () {
      const buku = DataBuku(
        id: 'id-lokal',
        judul: 'Buku Uji',
        penulis: 'Penulis Uji',
        penerbit: 'Penerbit Uji',
        tahunTerbit: 2025,
        kategori: 'Informatika',
        ringkasan: 'Ringkasan buku untuk pengujian model.',
        stok: 2,
        kodeBarcode: 'TEST-BOOK-13',
      );

      final payload = buku.toApiJson();
      final data = payload['data'] as Map<String, dynamic>;

      expect(payload.containsKey('id'), isFalse);
      expect(payload['name'], 'Buku Uji');
      expect(data['kodeBarcode'], 'TEST-BOOK-13');
      expect(data['jenisData'], 'buku');
    });

    test('status buku ditentukan dari jumlah stok', () {
      const tersedia = DataBuku(
        id: 'a',
        judul: 'Buku A',
        penulis: 'Penulis',
        penerbit: 'Penerbit',
        tahunTerbit: 2024,
        kategori: 'Umum',
        ringkasan: 'Ringkasan buku A.',
        stok: 1,
      );
      const habis = DataBuku(
        id: 'b',
        judul: 'Buku B',
        penulis: 'Penulis',
        penerbit: 'Penerbit',
        tahunTerbit: 2024,
        kategori: 'Umum',
        ringkasan: 'Ringkasan buku B.',
        stok: 0,
      );

      expect(tersedia.status, 'Tersedia');
      expect(habis.status, 'Stok habis');
    });
  });

  group('BukuApiService cache sesi POST', () {
    test('hasil POST tetap ditemukan setelah service katalog dibuat ulang', () async {
      final bukuTersimpan = {
        'id': 'server-book-regresi-13',
        'name': 'Buku Regresi SI RAKUS',
        'data': {
          'jenisData': 'buku',
          'penulis': 'Penulis Uji',
          'penerbit': 'Penerbit Uji',
          'tahunTerbit': 2025,
          'kategori': 'Informatika',
          'ringkasan': 'Buku untuk menguji retensi data POST dalam sesi.',
          'stok': 3,
          'kodeBarcode': 'REGRESI-SIRAKUS-013',
        },
      };

      final clientPost = MockClient((request) async {
        expect(request.method, 'POST');
        final body = jsonDecode(request.body) as Map<String, dynamic>;
        final data = body['data'] as Map<String, dynamic>;
        expect(data['kodeBarcode'], 'REGRESI-SIRAKUS-013');
        return http.Response(
          jsonEncode(bukuTersimpan),
          201,
          headers: {'content-type': 'application/json'},
        );
      });
      final servicePost = BukuApiService(client: clientPost);
      addTearDown(servicePost.close);

      const bukuInput = DataBuku(
        id: '',
        judul: 'Buku Regresi SI RAKUS',
        penulis: 'Penulis Uji',
        penerbit: 'Penerbit Uji',
        tahunTerbit: 2025,
        kategori: 'Informatika',
        ringkasan: 'Buku untuk menguji retensi data POST dalam sesi.',
        stok: 3,
        kodeBarcode: 'REGRESI-SIRAKUS-013',
      );

      await servicePost.kirimBuku(bukuInput);

      // Simulasi halaman katalog baru: GET API tidak mengembalikan data POST.
      final clientGet = MockClient((request) async {
        expect(request.method, 'GET');
        return http.Response('[]', 200);
      });
      final serviceGet = BukuApiService(client: clientGet);
      addTearDown(serviceGet.close);

      final katalog = await serviceGet.ambilKatalog();
      final hasil = katalog
          .where((buku) => buku.kodeBarcode == 'REGRESI-SIRAKUS-013')
          .toList();

      expect(hasil, hasLength(1));
      expect(hasil.single.id, 'server-book-regresi-13');
      expect(hasil.single.judul, 'Buku Regresi SI RAKUS');
    });

    test('cache tidak menggandakan ID yang sudah dikirim oleh GET', () async {
      final bukuTersimpan = {
        'id': 'server-book-duplicate-check',
        'name': 'Buku Cek Duplikasi',
        'data': {
          'jenisData': 'buku',
          'penulis': 'Penulis Uji',
          'penerbit': 'Penerbit Uji',
          'tahunTerbit': 2025,
          'kategori': 'Informatika',
          'ringkasan': 'Uji agar satu ID tidak muncul dua kali.',
          'stok': 1,
          'kodeBarcode': 'DUPLIKAT-TEST-013',
        },
      };

      final servicePost = BukuApiService(
        client: MockClient((request) async {
          return http.Response(jsonEncode(bukuTersimpan), 201);
        }),
      );
      addTearDown(servicePost.close);

      const bukuInput = DataBuku(
        id: '',
        judul: 'Buku Cek Duplikasi',
        penulis: 'Penulis Uji',
        penerbit: 'Penerbit Uji',
        tahunTerbit: 2025,
        kategori: 'Informatika',
        ringkasan: 'Uji agar satu ID tidak muncul dua kali.',
        stok: 1,
        kodeBarcode: 'DUPLIKAT-TEST-013',
      );
      await servicePost.kirimBuku(bukuInput);

      final serviceGet = BukuApiService(
        client: MockClient((request) async {
          return http.Response(jsonEncode([bukuTersimpan]), 200);
        }),
      );
      addTearDown(serviceGet.close);

      final katalog = await serviceGet.ambilKatalog();
      final hasil = katalog
          .where((buku) => buku.id == 'server-book-duplicate-check')
          .toList();

      expect(hasil, hasLength(1));
    });
  });
}
