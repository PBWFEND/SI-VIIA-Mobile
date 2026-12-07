import 'package:image_picker/image_picker.dart';

class FotoService {
  final ImagePicker _picker = ImagePicker();

  static const int batasUkuranFoto = 5 * 1024 * 1024;

  Future<XFile?> ambilFoto() async {
    final XFile? foto = await _picker.pickImage(
      source: ImageSource.camera,
      maxWidth: 1600,
      imageQuality: 80,
    );

    if (foto == null) {
      return null;
    }

    final int ukuranFoto = await foto.length();

    if (ukuranFoto > batasUkuranFoto) {
      throw Exception('Ukuran foto melebihi 5 MB');
    }

    return foto;
  }
}
