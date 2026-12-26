import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:si_faskam_app/main.dart';

void main() {
  testWidgets('TC01 - Halaman utama SI-FASKAM ditampilkan',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SiFaskamApp());

    expect(find.text('SI-FASKAM'), findsOneWidget);
    expect(find.text('Daftar Pengaduan'), findsOneWidget);
    expect(find.text('Buat Pengaduan'), findsOneWidget);
    expect(find.text('Fasilitas Kelas'), findsOneWidget);
  });

  testWidgets('TC02 - Pencarian menampilkan pesan jika data tidak ditemukan',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SiFaskamApp());

    await tester.enterText(
      find.byType(TextField).first,
      'DataTidakAda123',
    );
    await tester.pumpAndSettle();

    expect(find.text('Pengaduan tidak ditemukan.'), findsOneWidget);
  });

  testWidgets('TC03 - Formulir menolak kategori yang belum dipilih',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SiFaskamApp());

    await tester.tap(find.text('Buat Pengaduan'));
    await tester.pumpAndSettle();

    final tombolKirim = find.text('Kirim Pengaduan');
    await tester.ensureVisible(tombolKirim);
    await tester.tap(tombolKirim);
    await tester.pumpAndSettle();

    expect(find.text('Pilih kategori yang tersedia.'), findsOneWidget);
  });

  testWidgets('TC04 - Formulir menolak lokasi yang kosong',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SiFaskamApp());

    await tester.tap(find.text('Buat Pengaduan'));
    await tester.pumpAndSettle();

    final dropdownKategori =
        find.byType(DropdownButtonFormField<String>);
    await tester.ensureVisible(dropdownKategori);
    await tester.tap(dropdownKategori);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Fasilitas Kelas').last);
    await tester.pumpAndSettle();

    final tombolKirim = find.text('Kirim Pengaduan');
    await tester.ensureVisible(tombolKirim);
    await tester.tap(tombolKirim);
    await tester.pumpAndSettle();

    expect(find.text('Lokasi fasilitas wajib diisi.'), findsOneWidget);
  });

  testWidgets('TC05 - Formulir menolak deskripsi kurang dari 10 karakter',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SiFaskamApp());

    await tester.tap(find.text('Buat Pengaduan'));
    await tester.pumpAndSettle();

    final dropdownKategori =
        find.byType(DropdownButtonFormField<String>);
    await tester.ensureVisible(dropdownKategori);
    await tester.tap(dropdownKategori);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Fasilitas Kelas').last);
    await tester.pumpAndSettle();

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Ruang Kelas 1');
    await tester.enterText(fields.at(1), 'Rusak');

    final tombolKirim = find.text('Kirim Pengaduan');
    await tester.ensureVisible(tombolKirim);
    await tester.tap(tombolKirim);
    await tester.pumpAndSettle();

    expect(find.text('Deskripsi minimal 10 karakter.'), findsOneWidget);
  });

  testWidgets('TC06 - Pengaduan valid dapat dilanjutkan ke halaman konfirmasi',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SiFaskamApp());

    await tester.tap(find.text('Buat Pengaduan'));
    await tester.pumpAndSettle();

    final dropdownKategori =
        find.byType(DropdownButtonFormField<String>);
    await tester.ensureVisible(dropdownKategori);
    await tester.tap(dropdownKategori);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Fasilitas Kelas').last);
    await tester.pumpAndSettle();

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Ruang Kelas 1');
    await tester.enterText(
      fields.at(1),
      'Proyektor tidak dapat digunakan',
    );

    final tombolKirim = find.text('Kirim Pengaduan');
    await tester.ensureVisible(tombolKirim);
    await tester.tap(tombolKirim);
    await tester.pumpAndSettle();

    expect(find.text('Konfirmasi Pengaduan'), findsOneWidget);
    expect(find.text('Ruang Kelas 1'), findsOneWidget);
    expect(
      find.text('Proyektor tidak dapat digunakan'),
      findsOneWidget,
    );
  });
}
