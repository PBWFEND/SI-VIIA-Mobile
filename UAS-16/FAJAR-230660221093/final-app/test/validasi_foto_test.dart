// Unit test aturan validasi foto bukti pekerjaan (Pertemuan 11) — tidak
// memerlukan package perangkat maupun jaringan.

import 'package:flutter_test/flutter_test.dart';

import 'package:pab_p1_230660221093/services/validasi_foto.dart';

void main() {
  group('ValidasiFoto.periksa', () {
    test('menerima JPG, JPEG, dan PNG tanpa membedakan huruf besar', () {
      for (final nama in ['kaca.jpg', 'kaca.JPEG', 'kaca.png', 'kaca.PnG']) {
        expect(
          ValidasiFoto.periksa(nama: nama, ukuranByte: 1000),
          isNull,
          reason: '$nama seharusnya diterima',
        );
      }
    });

    test('menolak format selain JPG dan PNG', () {
      expect(
        ValidasiFoto.periksa(nama: 'kaca.gif', ukuranByte: 1000),
        'Format foto tidak didukung. Gunakan JPG atau PNG.',
      );
    });

    test('menolak file kosong', () {
      expect(
        ValidasiFoto.periksa(nama: 'kaca.jpg', ukuranByte: 0),
        'File foto kosong atau tidak dapat dibaca.',
      );
    });

    test('menerima tepat 5 MB dan menolak di atas batas', () {
      expect(
        ValidasiFoto.periksa(
          nama: 'kaca.jpg',
          ukuranByte: ValidasiFoto.batasByte,
        ),
        isNull,
      );
      expect(
        ValidasiFoto.periksa(
          nama: 'kaca.jpg',
          ukuranByte: ValidasiFoto.batasByte + 1,
        ),
        contains('melebihi batas 5 MB'),
      );
    });

    test('memakai MIME bila nama file tidak memiliki ekstensi', () {
      expect(
        ValidasiFoto.periksa(
          nama: 'kaca',
          mimeType: 'image/png',
          ukuranByte: 1000,
        ),
        isNull,
      );
      expect(
        ValidasiFoto.periksa(nama: 'kaca', ukuranByte: 1000),
        'Format foto tidak didukung. Gunakan JPG atau PNG.',
      );
    });
  });
}
