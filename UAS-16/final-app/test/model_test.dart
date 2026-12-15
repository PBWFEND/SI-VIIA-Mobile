
import 'package:flutter_test/flutter_test.dart';
import 'package:pab_p1_230660221009/models/data_pengguna.dart';
import 'package:pab_p1_230660221009/models/data_pengajuan.dart';

void main() {
  group('Pengujian Model DataPengguna', () {
    test('Berhasil mengubah JSON menjadi DataPengguna', () {
      final pengguna = DataPengguna.fromJson({
        'id': 1,
        'name': 'Leanne Graham',
      });

      expect(pengguna.id, 1);
      expect(pengguna.nama, 'Leanne Graham');
    });

    test('Menggunakan nilai default jika data kosong', () {
      final pengguna = DataPengguna.fromJson({});

      expect(pengguna.id, 0);
      expect(pengguna.nama, 'Tanpa Nama');
    });
  });

  group('Pengujian Model DataPengajuan', () {
    test('Berhasil mengubah JSON menjadi DataPengajuan', () {
      final pengajuan = DataPengajuan.fromJson({
        'id': 1,
        'userId': 2,
        'title': 'Contoh Pengajuan',
        'body': 'Deskripsi contoh pengajuan',
      });

      expect(pengajuan.id, 1);
      expect(pengajuan.userId, 2);
      expect(pengajuan.judul, 'Contoh Pengajuan');
      expect(pengajuan.deskripsi, 'Deskripsi contoh pengajuan');
    });

    test('Menggunakan nilai default jika data kosong', () {
      final pengajuan = DataPengajuan.fromJson({});

      expect(pengajuan.id, 0);
      expect(pengajuan.userId, 0);
      expect(pengajuan.judul, 'Tanpa Judul');
      expect(pengajuan.deskripsi, 'Tidak ada deskripsi');
    });
  });
}
