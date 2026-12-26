
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tugas_12_penjualan_warung/main.dart';

void main() {
  Future<void> bukaAplikasi(WidgetTester tester) async {
    await tester.pumpWidget(const AplikasiWarungApp());
    await tester.pumpAndSettle();
  }

  Future<void> bukaFormTambah(WidgetTester tester) async {
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
  }

  Future<void> isiForm(
    WidgetTester tester, {
    required String nama,
    required String kategori,
    required String harga,
    required String stok,
  }) async {
    final fields = find.byType(TextFormField);

    await tester.ensureVisible(fields.at(0));
    await tester.enterText(fields.at(0), nama);

    await tester.ensureVisible(fields.at(1));
    await tester.enterText(fields.at(1), kategori);

    await tester.ensureVisible(fields.at(2));
    await tester.enterText(fields.at(2), harga);

    await tester.ensureVisible(fields.at(3));
    await tester.enterText(fields.at(3), stok);
  }

  group('Pengujian Aplikasi Penjualan Warung', () {
    testWidgets('TC-01 Dashboard menampilkan data barang awal',
        (tester) async {
      await bukaAplikasi(tester);

      expect(find.text('Penjualan Warung'), findsOneWidget);
      expect(find.text('Stok Barang Warung'), findsOneWidget);
      expect(find.text('Minyak Goreng 1L'), findsOneWidget);
      expect(find.text('Beras Premium 5kg'), findsOneWidget);
    });

    testWidgets('TC-02 Form menolak data kosong', (tester) async {
      await bukaAplikasi(tester);
      await bukaFormTambah(tester);

      expect(find.byType(AlertDialog), findsOneWidget);

      await tester.tap(find.text('Simpan'));
      await tester.pumpAndSettle();

      expect(find.text('Nama barang wajib diisi'), findsOneWidget);
      expect(find.text('Kategori wajib diisi'), findsOneWidget);
      expect(find.text('Harga wajib diisi'), findsOneWidget);
      expect(find.text('Stok wajib diisi'), findsOneWidget);
      expect(find.byType(AlertDialog), findsOneWidget);
    });

    testWidgets('TC-03 Barang baru berhasil ditambahkan',
        (tester) async {
      await bukaAplikasi(tester);
      await bukaFormTambah(tester);

      await isiForm(
        tester,
        nama: 'Gula Pasir 1kg',
        kategori: 'Sembako',
        harga: '17000',
        stok: '10',
      );

      await tester.ensureVisible(find.text('Simpan'));
      await tester.tap(find.text('Simpan'));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsNothing);

      await tester.drag(find.byType(ListView), const Offset(0, -500));
      await tester.pumpAndSettle();

      expect(find.text('Gula Pasir 1kg'), findsOneWidget);
      expect(find.text('Rp 17.000'), findsOneWidget);
      expect(find.text('Stok: 10'), findsOneWidget);
    });

    testWidgets('TC-04 Nama barang berhasil diperbarui',
        (tester) async {
      await bukaAplikasi(tester);

      final menu = find.byType(PopupMenuButton<String>).first;
      await tester.tap(menu);
      await tester.pumpAndSettle();

      await tester.tap(find.text('Edit'));
      await tester.pumpAndSettle();

      expect(find.text('Edit Barang'), findsOneWidget);

      await isiForm(
        tester,
        nama: 'Minyak Goreng 2L',
        kategori: 'Sembako',
        harga: '16000',
        stok: '12',
      );

      await tester.ensureVisible(find.text('Simpan'));
      await tester.tap(find.text('Simpan'));
      await tester.pumpAndSettle();

      expect(find.text('Minyak Goreng 2L'), findsOneWidget);
      expect(find.text('Minyak Goreng 1L'), findsNothing);
    });

    testWidgets('TC-05 Harga nol ditolak', (tester) async {
      await bukaAplikasi(tester);
      await bukaFormTambah(tester);

      await isiForm(
        tester,
        nama: 'Gula Pasir',
        kategori: 'Sembako',
        harga: '0',
        stok: '10',
      );

      await tester.ensureVisible(find.text('Simpan'));
      await tester.tap(find.text('Simpan'));
      await tester.pumpAndSettle();

      expect(
        find.text('Harga harus berupa angka lebih dari 0'),
        findsOneWidget,
      );
      expect(find.byType(AlertDialog), findsOneWidget);
    });

    testWidgets('TC-06 Stok nol diterima', (tester) async {
      await bukaAplikasi(tester);
      await bukaFormTambah(tester);

      await isiForm(
        tester,
        nama: 'Teh Celup',
        kategori: 'Minuman',
        harga: '5000',
        stok: '0',
      );

      await tester.ensureVisible(find.text('Simpan'));
      await tester.tap(find.text('Simpan'));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsNothing);

      await tester.drag(find.byType(ListView), const Offset(0, -500));
      await tester.pumpAndSettle();

      expect(find.text('Teh Celup'), findsOneWidget);
      expect(find.text('Stok: 0'), findsWidgets);
    });

    testWidgets('TC-07 Penghapusan barang dapat dibatalkan',
        (tester) async {
      await bukaAplikasi(tester);

      final menu = find.byType(PopupMenuButton<String>).first;
      await tester.tap(menu);
      await tester.pumpAndSettle();

      await tester.tap(find.text('Hapus'));
      await tester.pumpAndSettle();

      expect(find.text('Hapus Barang?'), findsOneWidget);

      await tester.tap(find.text('Batal'));
      await tester.pumpAndSettle();

      expect(find.text('Minyak Goreng 1L'), findsOneWidget);
    });

    testWidgets('TC-08 Penghapusan barang dapat dikonfirmasi',
        (tester) async {
      await bukaAplikasi(tester);

      final menu = find.byType(PopupMenuButton<String>).first;
      await tester.tap(menu);
      await tester.pumpAndSettle();

      await tester.tap(find.text('Hapus'));
      await tester.pumpAndSettle();

      expect(find.text('Hapus Barang?'), findsOneWidget);

      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.text('Hapus'),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Minyak Goreng 1L'), findsNothing);
    });

    testWidgets('TC-09 Stok nol menampilkan status Habis',
        (tester) async {
      await bukaAplikasi(tester);
      await bukaFormTambah(tester);

      await isiForm(
        tester,
        nama: 'Barang Stok Habis',
        kategori: 'Sembako',
        harga: '10000',
        stok: '0',
      );

      await tester.ensureVisible(find.text('Simpan'));
      await tester.tap(find.text('Simpan'));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsNothing);

      await tester.drag(find.byType(ListView), const Offset(0, -500));
      await tester.pumpAndSettle();

      expect(find.text('Barang Stok Habis'), findsOneWidget);
      expect(find.text('Habis'), findsWidgets);
    });
  });
}
