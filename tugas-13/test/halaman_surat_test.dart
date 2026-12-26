import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aplikasi_surat_ukm/main.dart';

void main() {
  Future<void> bukaAplikasi(WidgetTester tester) async {
    await tester.pumpWidget(const AplikasiSurat());
    await tester.pumpAndSettle();
  }

  Future<void> bukaFormTambah(WidgetTester tester) async {
    await tester.tap(find.text('Tambah Surat'));
    await tester.pumpAndSettle();
  }

  group('Pengujian Aplikasi Pengelolaan Surat Masuk UKM', () {
    testWidgets('TC-01 Aplikasi berhasil ditampilkan',
        (WidgetTester tester) async {
      await bukaAplikasi(tester);

      expect(find.byType(MaterialApp), findsOneWidget);
      expect(find.text('Undangan Rapat UKM'), findsOneWidget);
    });

    testWidgets('TC-02 Form tambah surat berhasil dibuka',
        (WidgetTester tester) async {
      await bukaAplikasi(tester);
      await bukaFormTambah(tester);

      expect(find.text('Judul Surat'), findsOneWidget);
      expect(find.text('Pengirim'), findsOneWidget);
      expect(find.text('Simpan'), findsOneWidget);
    });

    testWidgets('TC-03 Judul kosong ditolak',
        (WidgetTester tester) async {
      await bukaAplikasi(tester);
      await bukaFormTambah(tester);

      await tester.tap(find.text('Simpan'));
      await tester.pumpAndSettle();

      expect(find.text('Judul surat wajib diisi'), findsOneWidget);
    });

    testWidgets('TC-04 Pengirim kosong ditolak',
        (WidgetTester tester) async {
      await bukaAplikasi(tester);
      await bukaFormTambah(tester);

      await tester.enterText(find.byType(TextFormField).at(0), 'Surat Pengujian');
      await tester.tap(find.text('Simpan'));
      await tester.pumpAndSettle();

      expect(find.text('Pengirim wajib diisi'), findsOneWidget);
    });

    testWidgets('TC-05 Surat dengan data valid berhasil ditambahkan',
        (WidgetTester tester) async {
      await bukaAplikasi(tester);
      await bukaFormTambah(tester);

      await tester.enterText(find.byType(TextFormField).at(0), 'Surat Hasil Pengujian');
      await tester.enterText(find.byType(TextFormField).at(1), 'Panitia Pengujian');

      await tester.tap(find.text('Simpan'));
      await tester.pumpAndSettle();

      await tester.drag(find.byType(ListView), const Offset(0, -1000));
      await tester.pumpAndSettle();

      expect(find.text('Surat Hasil Pengujian'), findsOneWidget);
      expect(find.text('Panitia Pengujian'), findsOneWidget);
    });
  });
}