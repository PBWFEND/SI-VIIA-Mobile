import 'package:flutter_test/flutter_test.dart';
import 'package:si_angkut/services/validasi_input.dart';

void main() {
  group('Pengujian Validasi Nama', () {
    test('Nama valid diterima', () {
      expect(ValidasiInput.nama('Clara'), isNull);
    });

    test('Nama kosong ditolak', () {
      expect(
        ValidasiInput.nama(''),
        'Nama pelapor harus diisi',
      );
    });

    test('Nama kurang dari 3 karakter ditolak', () {
      expect(
        ValidasiInput.nama('Ab'),
        'Nama minimal 3 karakter',
      );
    });
    test('Nama lebih dari 50 karakter ditolak', () {
      expect(
        ValidasiInput.nama('A' * 51),
        'Nama maksimal 50 karakter',
      );
    });
  });

  group('Pengujian Validasi Alamat', () {
    test('Alamat valid diterima', () {
      expect(ValidasiInput.alamat('Desa Cimalaka'), isNull);
    });

    test('Alamat kosong ditolak', () {
      expect(
        ValidasiInput.alamat(''),
        'Alamat harus diisi',
      );
    });
    test('Alamat kurang dari 5 karakter ditolak', () {
      expect(
        ValidasiInput.alamat('Jln'),
        'Alamat minimal 5 karakter',
      );
    });
  });

  group('Pengujian Validasi Keterangan', () {
    test('Keterangan valid diterima', () {
      expect(
        ValidasiInput.keterangan('Sampah belum diangkut'),
        isNull,
      );
    });

    test('Keterangan kosong ditolak', () {
      expect(
        ValidasiInput.keterangan(''),
        'Keterangan laporan harus diisi',
      );
    });

    test('Keterangan kurang dari 10 karakter ditolak', () {
      expect(
        ValidasiInput.keterangan('Sampah'),
        'Keterangan minimal 10 karakter',
      );
    });
  });
}

