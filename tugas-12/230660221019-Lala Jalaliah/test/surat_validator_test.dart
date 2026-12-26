import 'package:flutter_test/flutter_test.dart';
import 'package:aplikasi_surat_ukm/validators/surat_validator.dart';

void main() {
  group('Pengujian Validator Surat', () {
    group('Validasi Judul', () {
      test('Menolak judul kosong', () {
        expect(
          SuratValidator.validasiJudul(''),
          'Judul surat wajib diisi',
        );
      });

      test('Menolak judul lebih dari 100 karakter', () {
        expect(
          SuratValidator.validasiJudul('A' * 101),
          'Judul surat maksimal 100 karakter',
        );
      });

      test('Menerima judul yang valid', () {
        expect(SuratValidator.validasiJudul('Undangan Rapat'), isNull);
      });
    });

    group('Validasi Pengirim', () {
      test('Menolak pengirim kosong', () {
        expect(
          SuratValidator.validasiPengirim(''),
          'Pengirim wajib diisi',
        );
      });

      test('Menolak pengirim lebih dari 100 karakter', () {
        expect(
          SuratValidator.validasiPengirim('A' * 101),
          'Nama pengirim maksimal 100 karakter',
        );
      });

      test('Menerima pengirim yang valid', () {
        expect(SuratValidator.validasiPengirim('BEM'), isNull);
      });
    });

    group('Validasi Status', () {
      const pilihanStatus = ['Belum diperiksa', 'Sudah diperiksa'];

      test('Menolak status kosong', () {
        expect(
          SuratValidator.validasiStatus(null, pilihanStatus),
          'Pilih status surat yang tersedia',
        );
      });

      test('Menolak status yang tidak tersedia', () {
        expect(
          SuratValidator.validasiStatus('Ditolak', pilihanStatus),
          'Pilih status surat yang tersedia',
        );
      });

      test('Menerima status yang tersedia', () {
        expect(
          SuratValidator.validasiStatus(
            'Belum diperiksa',
            pilihanStatus,
          ),
          isNull,
        );
      });
    });
  });
}
