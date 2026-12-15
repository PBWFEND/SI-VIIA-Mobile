import 'package:flutter_test/flutter_test.dart';
import 'package:pab_p1_230660221026/validators/validasi_buku.dart';

void main() {
  group('ValidasiBuku.teksWajib', () {
    test('menolak teks kosong', () {
      expect(
        ValidasiBuku.teksWajib(
          '   ', namaField: 'Judul buku', minimal: 2, maksimal: 120,
        ),
        'Judul buku wajib diisi.',
      );
    });

    test('menolak teks yang terlalu pendek', () {
      expect(
        ValidasiBuku.teksWajib(
          'A', namaField: 'Penulis', minimal: 2, maksimal: 80,
        ),
        'Penulis minimal 2 karakter.',
      );
    });

    test('menolak teks yang melebihi batas', () {
      expect(
        ValidasiBuku.teksWajib(
          List<String>.filled(121, 'A').join(), namaField: 'Judul buku', minimal: 2, maksimal: 120,
        ),
        'Judul buku maksimal 120 karakter.',
      );
    });

    test('menerima teks dalam rentang', () {
      expect(
        ValidasiBuku.teksWajib(
          'Pemrograman Flutter', namaField: 'Judul buku', minimal: 2, maksimal: 120,
        ),
        isNull,
      );
    });
  });

  group('ValidasiBuku.tahunTerbit', () {
    test('menerima tahun dalam rentang', () {
      expect(ValidasiBuku.tahunTerbit('2024'), isNull);
    });

    test('menolak format bukan bilangan bulat', () {
      expect(
        ValidasiBuku.tahunTerbit('20xx'),
        'Tahun terbit harus berupa bilangan bulat.',
      );
    });

    test('menolak tahun di luar rentang', () {
      expect(ValidasiBuku.tahunTerbit('999'), 'Masukkan tahun antara 1000–2100.');
      expect(ValidasiBuku.tahunTerbit('2101'), 'Masukkan tahun antara 1000–2100.');
    });
  });

  group('ValidasiBuku.jumlahStok', () {
    test('menerima nol dan bilangan bulat positif', () {
      expect(ValidasiBuku.jumlahStok('0'), isNull);
      expect(ValidasiBuku.jumlahStok('12'), isNull);
    });

    test('menolak nilai negatif, desimal, dan di atas batas', () {
      expect(ValidasiBuku.jumlahStok('-1'), 'Stok harus berada pada rentang 0–9999.');
      expect(ValidasiBuku.jumlahStok('1.5'), 'Stok harus berupa bilangan bulat.');
      expect(ValidasiBuku.jumlahStok('10000'), 'Stok harus berada pada rentang 0–9999.');
    });
  });

  group('ValidasiBuku.kodeBarcode', () {
    test('mengizinkan barcode kosong karena opsional', () {
      expect(ValidasiBuku.kodeBarcode(''), isNull);
    });

    test('menerima kode barcode demo', () {
      expect(ValidasiBuku.kodeBarcode('DEMO-RAKUS-BOOK-001'), isNull);
    });

    test('menolak karakter yang tidak diizinkan', () {
      expect(
        ValidasiBuku.kodeBarcode('KODE#001'),
        'Kode barcode hanya boleh berisi huruf, angka, dan tanda hubung.',
      );
    });
  });
}
