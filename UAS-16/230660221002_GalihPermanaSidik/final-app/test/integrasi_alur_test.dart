// Tugas 14 PAB: test alur terintegrasi daftar, detail, dan form.
// Nama: Galih Permana Sidik | NIM 230660221002 | SI-VIIA
//
// Seluruh aplikasi (SiLaporApp) dijalankan dengan sumber data palsu. Yang
// diuji: satu sumber data dipakai bersama, perubahan di satu layar terlihat di
// layar lain, dan tata letak tidak overflow pada beberapa lebar layar.
// Memerlukan Flutter 3.10 atau lebih baru (tester.view).
//
// Jalankan: flutter test test/integrasi_alur_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:silapor_kampus/data/laporan_repository.dart';
import 'package:silapor_kampus/main.dart';
import 'package:silapor_kampus/models/laporan.dart';

import 'sumber_data_palsu.dart';

void _ukuranLayar(WidgetTester tester, double lebar, double tinggi) {
  tester.view.physicalSize = Size(lebar, tinggi);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

Future<(LaporanRepository, SumberDataPalsu)> _jalankan(
  WidgetTester tester,
  SumberDataPalsu sumber, {
  double lebar = 400,
  double tinggi = 900,
}) async {
  _ukuranLayar(tester, lebar, tinggi);
  final repo = LaporanRepository(sumber);
  await tester.pumpWidget(SiLaporApp(repo: repo));
  await tester.pumpAndSettle();
  return (repo, sumber);
}

void main() {
  testWidgets('daftar menampilkan data dari sumber', (tester) async {
    await _jalankan(
      tester,
      SumberDataPalsu(data: [
        contohLaporan(1, judul: 'Proyektor di R. 204'),
        contohLaporan(2, judul: 'AC di Ruang 6A'),
      ]),
    );

    expect(find.text('Proyektor di R. 204'), findsOneWidget);
    expect(find.text('AC di Ruang 6A'), findsOneWidget);
    expect(find.text('Semua (2)'), findsOneWidget);
  });

  testWidgets('data kosong menampilkan pesan kosong, bukan error',
      (tester) async {
    await _jalankan(tester, SumberDataPalsu());

    expect(
      find.text('Belum ada laporan. Buat laporan pertama Anda.'),
      findsOneWidget,
    );
    expect(find.text('Coba Lagi'), findsNothing);
  });

  testWidgets('error menampilkan pesan dan Coba Lagi memuat ulang',
      (tester) async {
    final sumber = SumberDataPalsu(data: [contohLaporan(1)], gagal: true);
    await _jalankan(tester, sumber);

    expect(find.text('Tidak dapat terhubung ke server.'), findsOneWidget);
    expect(find.text('Coba Lagi'), findsOneWidget);

    sumber.gagal = false;
    await tester.tap(find.text('Coba Lagi'));
    await tester.pumpAndSettle();

    expect(find.text('Proyektor di R. 204'), findsOneWidget);
    expect(find.text('Coba Lagi'), findsNothing);
  });

  testWidgets('ubah status di detail langsung terlihat di daftar',
      (tester) async {
    await _jalankan(
      tester,
      SumberDataPalsu(data: [contohLaporan(1)]),
    );
    expect(find.text('Menunggu (1)'), findsOneWidget);

    await tester.tap(find.text('Proyektor di R. 204'));
    await tester.pumpAndSettle();
    expect(find.text('Ubah status (simulasi petugas)'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Selesai'));
    await tester.pumpAndSettle();

    await tester.pageBack();
    await tester.pumpAndSettle();

    expect(find.text('Selesai (1)'), findsOneWidget);
    expect(find.text('Menunggu (0)'), findsOneWidget);
  });

  testWidgets('filter hanya menyaring tampilan, data tidak berubah',
      (tester) async {
    final (repo, _) = await _jalankan(
      tester,
      SumberDataPalsu(data: [
        contohLaporan(1, judul: 'Laporan Satu'),
        contohLaporan(2, judul: 'Laporan Dua', status: StatusLaporan.selesai),
      ]),
    );

    await tester.tap(find.widgetWithText(ChoiceChip, 'Selesai (1)'));
    await tester.pumpAndSettle();

    expect(find.text('Laporan Dua'), findsOneWidget);
    expect(find.text('Laporan Satu'), findsNothing);
    expect(repo.daftar.length, 2);
  });

  testWidgets('filter tanpa hasil menampilkan pesan khusus', (tester) async {
    await _jalankan(tester, SumberDataPalsu(data: [contohLaporan(1)]));

    await tester.tap(find.widgetWithText(ChoiceChip, 'Diproses (0)'));
    await tester.pumpAndSettle();

    expect(find.text('Tidak ada laporan berstatus diproses.'), findsOneWidget);
  });

  testWidgets('form menambah laporan baru ke daftar', (tester) async {
    final (repo, sumber) = await _jalankan(
      tester,
      SumberDataPalsu(data: [contohLaporan(1)]),
      tinggi: 2400,
    );

    await tester.tap(find.text('Buat Laporan'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Lokasi'),
      'Ruang 6A',
    );
    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('AC').last);
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(TextFormField, 'Tanggal kejadian'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Deskripsi'),
      'AC ruang 6A bocor',
    );
    await tester.tap(find.text('Kirim laporan'));
    await tester.pumpAndSettle();

    expect(find.text('AC di Ruang 6A'), findsOneWidget);
    expect(find.text('Laporan berhasil dikirim.'), findsOneWidget);
    expect(repo.daftar.length, 2);
    expect(sumber.terkirim.length, 1);
  });

  testWidgets('kirim gagal: form tetap terisi dan pesan tampil',
      (tester) async {
    final sumber = SumberDataPalsu(data: [contohLaporan(1)]);
    final (repo, _) = await _jalankan(tester, sumber, tinggi: 2400);

    await tester.tap(find.text('Buat Laporan'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Lokasi'),
      'Ruang 6A',
    );
    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('AC').last);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextFormField, 'Tanggal kejadian'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Deskripsi'),
      'AC ruang 6A bocor',
    );

    sumber.gagal = true;
    await tester.tap(find.text('Kirim laporan'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Laporan belum terkirim.'), findsOneWidget);
    expect(find.text('Ruang 6A'), findsOneWidget);
    expect(find.text('Kirim laporan'), findsOneWidget);
    expect(repo.daftar.length, 1);
  });

  for (final lebar in [360.0, 400.0, 900.0, 1200.0]) {
    testWidgets('daftar dan detail tanpa overflow pada lebar $lebar',
        (tester) async {
      await _jalankan(
        tester,
        SumberDataPalsu(data: [
          for (var i = 1; i <= 6; i++)
            contohLaporan(
              i,
              judul: 'Laporan kerusakan fasilitas nomor $i di gedung kampus',
            ),
        ]),
        lebar: lebar,
        tinggi: 800,
      );
      expect(tester.takeException(), isNull);

      await tester.tap(find.textContaining('nomor 1 ').first);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('form tanpa overflow pada layar sempit 360 x 640',
      (tester) async {
    await _jalankan(
      tester,
      SumberDataPalsu(data: [contohLaporan(1)]),
      lebar: 360,
      tinggi: 640,
    );

    await tester.tap(find.text('Buat Laporan'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
