import 'package:flutter_test/flutter_test.dart';
import 'package:perpustakaan_validasi_keamanan/validators/perpustakaan_validator.dart';

void main() {
  group('Pengujian Unit Validator Sistem Informasi Perpustakaan', () {
    test('Validator 1: Nama mahasiswa wajib diisi & panjang 3–60 karakter', () {
      expect(PerpustakaanValidator.validasiNamaMahasiswa(''), isNotNull);
      expect(PerpustakaanValidator.validasiNamaMahasiswa('Ab'), isNotNull);
      expect(PerpustakaanValidator.validasiNamaMahasiswa('Nisa123'), isNotNull);
      expect(
          PerpustakaanValidator.validasiNamaMahasiswa('Nisa Rahmawati'), isNull);
    });

    test('Validator 2: NIM harus tepat 12 digit angka', () {
      expect(PerpustakaanValidator.validasiNim(''), isNotNull);
      expect(PerpustakaanValidator.validasiNim('23066022'), isNotNull);
      expect(PerpustakaanValidator.validasiNim('23066022102A'), isNotNull);
      expect(PerpustakaanValidator.validasiNim('230660221023'), isNull);
    });

    test('Validator 3: Format email valid', () {
      expect(PerpustakaanValidator.validasiEmail(''), isNotNull);
      expect(PerpustakaanValidator.validasiEmail('nisa.kampus.ac.id'), isNotNull);
      expect(
          PerpustakaanValidator.validasiEmail('nisa.mhs@unsap.ac.id'), isNull);
    });

    test('Validator 4: Rentang lama peminjaman 1–14 hari', () {
      expect(PerpustakaanValidator.validasiLamaPinjam('0'), isNotNull);
      expect(PerpustakaanValidator.validasiLamaPinjam('15'), isNotNull);
      expect(PerpustakaanValidator.validasiLamaPinjam('tujuh'), isNotNull);
      expect(PerpustakaanValidator.validasiLamaPinjam('7'), isNull);
    });

    test('Validator 5: Ukuran & format file lampiran (PDF/JPG/PNG <= 5 MB)', () {
      expect(
        PerpustakaanValidator.validasiBerkasLampiran(
          namaFile: 'virus.exe',
          ekstensi: 'exe',
          ukuranBytes: 1024,
        ),
        isNotNull,
      );
      expect(
        PerpustakaanValidator.validasiBerkasLampiran(
          namaFile: 'ktm_besar.pdf',
          ekstensi: 'pdf',
          ukuranBytes: 6 * 1024 * 1024,
        ),
        isNotNull,
      );
      expect(
        PerpustakaanValidator.validasiBerkasLampiran(
          namaFile: 'ktm_nisa.pdf',
          ekstensi: 'pdf',
          ukuranBytes: 512 * 1024,
        ),
        isNull,
      );
    });
  });
}