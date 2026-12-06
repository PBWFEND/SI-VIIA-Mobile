// Unit test service fitur foto (Pertemuan 11) — memakai ImagePicker tiruan
// sehingga tidak membuka kamera atau galeri sungguhan.

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';

import 'package:pab_p1_230660221093/services/foto_service.dart';

/// ImagePicker tiruan: mengembalikan [hasil] atau melempar [error].
class _PickerTiruan extends ImagePicker {
  _PickerTiruan({this.hasil, this.error});

  final XFile? hasil;
  final Object? error;

  ImageSource? sumberTerakhir;
  double? lebarMaksTerakhir;
  int? kualitasTerakhir;

  @override
  Future<XFile?> pickImage({
    required ImageSource source,
    double? maxWidth,
    double? maxHeight,
    int? imageQuality,
    CameraDevice preferredCameraDevice = CameraDevice.rear,
    bool requestFullMetadata = true,
  }) async {
    sumberTerakhir = source;
    lebarMaksTerakhir = maxWidth;
    kualitasTerakhir = imageQuality;
    if (error != null) {
      throw error!;
    }
    return hasil;
  }
}

XFile _fotoContoh({String nama = 'kaca.jpg', String mimeType = 'image/jpeg'}) {
  return XFile.fromData(
    Uint8List.fromList([1, 2, 3, 4]),
    // Pada dart:io, nama diambil dari path; parameter name hanya dipakai web.
    path: nama,
    name: nama,
    mimeType: mimeType,
  );
}

void main() {
  group('pemilihan foto', () {
    test(
      'galeri mengembalikan XFile dan memakai batas ukuran yang wajar',
      () async {
        final foto = _fotoContoh();
        final picker = _PickerTiruan(hasil: foto);
        final service = FotoService(picker: picker);

        final hasil = await service.pilihDariGaleri();

        expect(hasil, same(foto));
        expect(picker.sumberTerakhir, ImageSource.gallery);
        expect(picker.lebarMaksTerakhir, 1600);
        expect(picker.kualitasTerakhir, 80);
      },
    );

    test('kamera memakai ImageSource.camera', () async {
      final picker = _PickerTiruan(hasil: _fotoContoh());
      final service = FotoService(picker: picker);

      await service.ambilDenganKamera();

      expect(picker.sumberTerakhir, ImageSource.camera);
    });

    test('hasil null berarti pengguna membatalkan, bukan error', () async {
      final service = FotoService(picker: _PickerTiruan(hasil: null));

      expect(await service.pilihDariGaleri(), isNull);
    });

    test('izin ditolak dipetakan menjadi IzinDitolakException', () async {
      final service = FotoService(
        picker: _PickerTiruan(
          error: PlatformException(code: 'photo_access_denied'),
        ),
      );

      await expectLater(
        service.pilihDariGaleri(),
        throwsA(
          isA<IzinDitolakException>().having(
            (e) => e.pesan,
            'pesan',
            contains('Pengaturan'),
          ),
        ),
      );
    });

    test('PlatformException lain dipetakan menjadi FotoException', () async {
      final service = FotoService(
        picker: _PickerTiruan(error: PlatformException(code: 'camera_error')),
      );

      await expectLater(
        service.ambilDenganKamera(),
        throwsA(
          isA<FotoException>().having(
            (e) => e.pesan,
            'pesan',
            contains('camera_error'),
          ),
        ),
      );
    });

    test('kesalahan tak terduga tetap menjadi FotoException', () async {
      final service = FotoService(
        picker: _PickerTiruan(error: StateError('perangkat gagal')),
      );

      await expectLater(
        service.pilihDariGaleri(),
        throwsA(isA<FotoException>()),
      );
    });
  });

  group('validasi', () {
    test('foto JPG yang wajar diterima', () async {
      final service = FotoService(picker: _PickerTiruan());

      expect(await service.validasi(_fotoContoh()), isNull);
    });

    test('format tidak didukung menghasilkan pesan alasan', () async {
      final service = FotoService(picker: _PickerTiruan());

      expect(
        await service.validasi(_fotoContoh(nama: 'kaca.gif')),
        'Format foto tidak didukung. Gunakan JPG atau PNG.',
      );
    });

    test('foto yang tidak dapat dibaca menjadi FotoException', () async {
      final service = FotoService(picker: _PickerTiruan());

      await expectLater(
        service.validasi(XFile('folder-tidak-ada/kaca.jpg')),
        throwsA(isA<FotoException>()),
      );
    });
  });
}
