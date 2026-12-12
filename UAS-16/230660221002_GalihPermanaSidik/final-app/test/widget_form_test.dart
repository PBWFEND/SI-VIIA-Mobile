// Tugas 14 PAB: widget test form Buat Laporan (HalamanForm).
// Nama: Galih Permana Sidik | NIM 230660221002 | SI-VIIA
//
// Dibawa dari Tugas 13 dan disesuaikan: form kini menerima repository.
// Memerlukan Flutter 3.10 atau lebih baru (tester.view).
//
// Jalankan: flutter test test/widget_form_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:silapor_kampus/data/laporan_repository.dart';
import 'package:silapor_kampus/ui/halaman_form.dart';

import 'sumber_data_palsu.dart';

Future<void> _pasangHalaman(WidgetTester tester) async {
  tester.view.physicalSize = const Size(800, 2400);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final repo = LaporanRepository(SumberDataPalsu());
  await tester.pumpWidget(MaterialApp(home: HalamanForm(repo: repo)));
}

Future<void> _tekanKirim(WidgetTester tester) async {
  await tester.tap(find.text('Kirim laporan'));
  await tester.pump();
}

void main() {
  testWidgets('kondisi awal menampilkan bagian foto kosong', (tester) async {
    await _pasangHalaman(tester);

    expect(
      find.text('Belum ada foto. Foto membantu petugas menilai kerusakan.'),
      findsOneWidget,
    );
    expect(find.text('Kamera'), findsOneWidget);
    expect(find.text('Galeri'), findsOneWidget);
  });

  testWidgets('form kosong menampilkan semua pesan wajib dan tidak mengirim',
      (tester) async {
    await _pasangHalaman(tester);

    await _tekanKirim(tester);

    expect(find.text('Lokasi wajib diisi.'), findsOneWidget);
    expect(find.text('Kategori wajib dipilih.'), findsOneWidget);
    expect(find.text('Tanggal kejadian wajib dipilih.'), findsOneWidget);
    expect(find.text('Deskripsi wajib diisi.'), findsOneWidget);
    expect(find.text('Mengirim...'), findsNothing);
  });

  testWidgets('deskripsi kurang dari 10 karakter ditolak', (tester) async {
    await _pasangHalaman(tester);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Deskripsi'),
      'rusak',
    );
    await _tekanKirim(tester);

    expect(find.text('Deskripsi minimal 10 karakter.'), findsOneWidget);
  });

  testWidgets('email tidak lengkap ditolak', (tester) async {
    await _pasangHalaman(tester);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email kontak (opsional)'),
      'dina@kampus',
    );
    await _tekanKirim(tester);

    expect(find.text('Format email tidak valid.'), findsOneWidget);
  });

  testWidgets('email valid tidak memunculkan pesan format', (tester) async {
    await _pasangHalaman(tester);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email kontak (opsional)'),
      'dina@kampus.ac.id',
    );
    await _tekanKirim(tester);

    expect(find.text('Format email tidak valid.'), findsNothing);
  });
}
