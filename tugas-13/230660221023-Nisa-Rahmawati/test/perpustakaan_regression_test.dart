import 'package:flutter_test/flutter_test.dart';
import 'package:perpustakaan_test_dan_bugfix/services/berkas_perangkat_service.dart';
import 'package:perpustakaan_test_dan_bugfix/validators/perpustakaan_validator.dart';

void main() {
  final BerkasPerangkatService service = BerkasPerangkatService();

  group('Pengujian 8 Skenario & Regresi Sistem Informasi Perpustakaan', () {
    test('TC-01: Fitur berhasil dengan seluruh input & berkas valid', () async {
      expect(
        PerpustakaanValidator.validasiNamaMahasiswa('Nisa Rahmawati'),
        isNull,
      );
      expect(PerpustakaanValidator.validasiNim('230660221023'), isNull);
      expect(
        PerpustakaanValidator.validasiEmail('nisa.mhs@unsap.ac.id'),
        isNull,
      );
      expect(PerpustakaanValidator.validasiLamaPinjam('7'), isNull);

      final berkas = await service.prosesHasilBerkas(
        dibatalkanPengguna: false,
        namaFile: 'ktm_nisa.pdf',
        ekstensi: 'pdf',
        ukuranBytes: 512 * 1024,
      );

      expect(berkas, isNotNull);
      expect(berkas!.namaFile, 'ktm_nisa.pdf');
      expect(berkas.ekstensi, 'PDF');
    });

    test('TC-02: Input wajib kosong mengembalikan pesan error yang sesuai', () {
      expect(
        PerpustakaanValidator.validasiNamaMahasiswa(''),
        'Nama lengkap mahasiswa wajib diisi.',
      );
      expect(
        PerpustakaanValidator.validasiNim(''),
        'NIM wajib diisi.',
      );
      expect(
        PerpustakaanValidator.validasiEmail(''),
        'Email wajib diisi.',
      );
    });

    test('TC-03: Format NIM dan email tidak valid ditolak', () {
      expect(
        PerpustakaanValidator.validasiNim('23066022'),
        'Format NIM tidak valid. Masukkan tepat 12 digit angka.',
      );
      expect(
        PerpustakaanValidator.validasiEmail('nisa.kampus.ac.id'),
        'Format email tidak valid (contoh: nama@kampus.ac.id).',
      );
    });

    test('TC-04: Lama peminjaman di luar rentang 1-14 hari ditolak', () {
      expect(
        PerpustakaanValidator.validasiLamaPinjam('0'),
        'Lama peminjaman harus berada pada rentang 1 hingga 14 hari.',
      );
      expect(
        PerpustakaanValidator.validasiLamaPinjam('21'),
        'Lama peminjaman harus berada pada rentang 1 hingga 14 hari.',
      );
    });

    test('TC-05: Pengguna membatalkan pemilihan file mengembalikan null (bukan error)', () async {
      final berkas = await service.prosesHasilBerkas(dibatalkanPengguna: true);
      expect(berkas, isNull);
    });

    test('TC-06: Berkas dengan format berbahaya (.exe) ditolak', () {
      final hasil = PerpustakaanValidator.validasiBerkasLampiran(
        namaFile: 'installer.exe',
        ekstensi: 'exe',
        ukuranBytes: 2048,
      );
      expect(
        hasil,
        'Format file .exe tidak didukung. Gunakan PDF, JPG, atau PNG.',
      );
    });

    test('TC-07: Permission ditolak & error perangkat melempar exception informatif', () async {
      expect(
        () => service.prosesHasilBerkas(
          dibatalkanPengguna: false,
          permissionDitolak: true,
        ),
        throwsA(isA<PermissionBerkasException>()),
      );

      expect(
        () => service.prosesHasilBerkas(
          dibatalkanPengguna: false,
          errorPerangkat: true,
        ),
        throwsException,
      );
    });

    test('TC-08 (Regresi BUG-01): Ekstensi huruf kapital/spasi & spasi pada NIM diterima', () async {
      // Sebelum perbaikan BUG-01, ekstensi "PDF " (dengan spasi) & NIM berspasi gagal divalidasi
      expect(
        PerpustakaanValidator.validasiNim('2306 6022 1023'),
        isNull,
      );

      final berkas = await service.prosesHasilBerkas(
        dibatalkanPengguna: false,
        namaFile: '  Surat_Bebas_Pustaka.PDF  ',
        ekstensi: ' PDF ',
        ukuranBytes: 1024 * 1024,
      );

      expect(berkas, isNotNull);
      expect(berkas!.namaFile, 'Surat_Bebas_Pustaka.PDF');
      expect(berkas.ekstensi, 'PDF');
    });
  });
}