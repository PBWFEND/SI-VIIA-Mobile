import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tugas12_app/main.dart';
import 'package:tugas12_app/services/keamanan_presensi_service.dart';

void main() {
  test('unit test validator nama, email, dan tanggal', () {
    expect(ValidasiPresensiHelper.validasiNama(''), 'Nama wajib diisi.');
    expect(
      ValidasiPresensiHelper.validasiNama('a' * 101),
      'Nama maksimal 100 karakter.',
    );
    expect(ValidasiPresensiHelper.validasiNama('Amelia Putri Latifah'), isNull);

    expect(
      ValidasiPresensiHelper.validasiEmail('email-salah'),
      'Format email tidak valid.',
    );
    expect(
      ValidasiPresensiHelper.validasiEmail('amelia@kampus.ac.id'),
      isNull,
    );

    expect(
      ValidasiPresensiHelper.validasiTanggalKegiatan('2026/12/12'),
      'Format tanggal harus YYYY-MM-DD.',
    );
    expect(
      ValidasiPresensiHelper.validasiTanggalKegiatan('2026-12-12'),
      isNull,
    );
  });

  testWidgets('TC-02: menolak nama kosong sebelum menyimpan data',
      (tester) async {
    await tester.pumpWidget(const AplikasiPresenGoTesting());
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email Kontak'),
      'amelia@kampus.ac.id',
    );
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();

    expect(find.text('Nama wajib diisi.'), findsOneWidget);
    expect(find.text('Belum ada pengajuan tersimpan.'), findsOneWidget);
  });

  testWidgets('TC-03: menolak format email salah', (tester) async {
    await tester.pumpWidget(const AplikasiPresenGoTesting());
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nama Pengaju'),
      'Amelia Putri Latifah',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email Kontak'),
      'nama@',
    );
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();

    expect(find.text('Format email tidak valid.'), findsOneWidget);
  });

  testWidgets('TC-01 & TC-04: simpan valid masuk sekali dan tidak ganda saat diklik berulang',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: HalamanPengajuanPresensiTesting(
          durasiSimulasi: Duration(milliseconds: 300),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nama Pengaju'),
      'Rapat Evaluasi Proker',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email Kontak'),
      'proker@organisasi.ac.id',
    );

    await tester.tap(find.text('Simpan'));
    await tester.pump();
    await tester.tap(find.text('Simpan'));

    await tester.pump(const Duration(milliseconds: 350));
    await tester.pumpAndSettle();

    expect(find.text('Rapat Evaluasi Proker'), findsOneWidget);
  });

  testWidgets('TC-05: menampilkan pesan aman saat API mengembalikan 403',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: HalamanPengajuanPresensiTesting(
          simulasiApiErrorCode: 403,
          durasiSimulasi: Duration(milliseconds: 100),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nama Pengaju'),
      'Pengajuan Ruang Aula',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email Kontak'),
      'aula@organisasi.ac.id',
    );
    await tester.tap(find.text('Simpan'));
    await tester.pump(const Duration(milliseconds: 150));
    await tester.pumpAndSettle();

    expect(
      find.text('Akun tidak memiliki hak akses untuk tindakan ini.'),
      findsOneWidget,
    );
  });
}