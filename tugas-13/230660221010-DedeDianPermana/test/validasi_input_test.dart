
import 'package:flutter_test/flutter_test.dart';
import 'package:pab_p1_230660221010/crud_lokal.dart' as crud;

void main() {
  group('Pengujian Validator SiRuang Kampus', () {

    test('TC-01: Input wajib tidak boleh kosong', () {
      expect(
        crud.validasiTeksWajib('', 'Nama'),
        'Nama wajib diisi.',
      );

      expect(
        crud.validasiTeksWajib('   ', 'Nama'),
        'Nama wajib diisi.',
      );

      expect(
        crud.validasiTeksWajib('Andi', 'Nama'),
        isNull,
      );
    });

    test('TC-02: Nama ruangan harus minimal 2 karakter', () {
      expect(
        crud.validasiNamaRuangan('A'),
        'Nama ruangan minimal 2 karakter.',
      );

      expect(
        crud.validasiNamaRuangan('Ruang 1'),
        isNull,
      );
    });

    test('TC-03: Nama ruangan tidak boleh lebih dari 50 karakter', () {
      final nama = 'A' * 51;

      expect(
        crud.validasiNamaRuangan(nama),
        'Nama ruangan maksimal 50 karakter.',
      );
    });

    test('TC-04: Kategori harus memenuhi batas karakter', () {
      expect(
        crud.validasiKategori('AB'),
        'Kategori minimal 3 karakter.',
      );

      expect(
        crud.validasiKategori('Ruang Kelas'),
        isNull,
      );
    });

    test('TC-05: Tanggal dengan format angka harus valid', () {
      expect(
        crud.validasiTanggal('10-11-2026'),
        isNull,
      );

      expect(
        crud.validasiTanggal('31-02-2026'),
        'Tanggal tidak valid.',
      );
    });

    test('TC-06: Tanggal dengan nama bulan harus valid', () {
      expect(
        crud.validasiTanggal('10 November 2026'),
        isNull,
      );
    });

    test('TC-07: Format tanggal yang salah harus ditolak', () {
      expect(
        crud.validasiTanggal('2026/11/10'),
        isNotNull,
      );
    });

    test('TC-08: Rentang waktu yang benar harus diterima', () {
      expect(
        crud.validasiWaktu('09.00 - 11.00'),
        isNull,
      );
    });

    test('TC-09: Waktu selesai tidak boleh lebih awal', () {
      expect(
        crud.validasiWaktu('15.00 - 13.00'),
        'Waktu selesai harus setelah waktu mulai.',
      );
    });

    test('TC-10: Format waktu yang salah harus ditolak', () {
      expect(
        crud.validasiWaktu('09:00 sampai 11:00'),
        isNotNull,
      );
    });

    test('TC-11: Tujuan peminjaman minimal 5 karakter', () {
      expect(
        crud.validasiTujuan('Tes'),
        'Tujuan minimal 5 karakter.',
      );

      expect(
        crud.validasiTujuan('Diskusi kelompok'),
        isNull,
      );
    });

    test('TC-12: Tujuan peminjaman maksimal 200 karakter', () {
      final tujuan = 'A' * 201;

      expect(
        crud.validasiTujuan(tujuan),
        'Tujuan maksimal 200 karakter.',
      );
    });
  });
}
