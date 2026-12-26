import 'package:image_picker/image_picker.dart';

class FotoService {
  final ImagePicker _picker = ImagePicker();

  static const int batasUkuranFoto = 5 * 1024 * 1024;

  static const List<String> formatDiizinkan = [
    'jpg',
    'jpeg',
    'png',
    'webp',
  ];

  Future<XFile?> ambilFotoKamera() async {
    return _ambilFoto(ImageSource.camera);
  }

  Future<XFile?> pilihFotoGaleri() async {
    return _ambilFoto(ImageSource.gallery);
  }

  Future<XFile?> _ambilFoto(ImageSource sumber) async {
    XFile? foto;

    try {
      foto = await _picker.pickImage(
        source: sumber,
        maxWidth: 1600,
        imageQuality: 80,
      );
    } catch (_) {
      throw Exception(
        'Foto tidak dapat diakses. Periksa izin kamera atau galeri.',
      );
    }

    if (foto == null) {
      return null;
    }

    final namaFile = foto.name.toLowerCase();
    final ekstensi = namaFile.contains('.')
        ? namaFile.split('.').last
        : '';

    if (!formatDiizinkan.contains(ekstensi)) {
      throw Exception(
        'Format foto harus JPG, JPEG, PNG, atau WEBP.',
      );
    }

    final ukuranFile = await foto.length();

    if (ukuranFile > batasUkuranFoto) {
      throw Exception(
        'Ukuran foto maksimal 5 MB.',
      );
    }

    return foto;
  }
}
