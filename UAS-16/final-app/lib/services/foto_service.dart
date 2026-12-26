import 'package:image_picker/image_picker.dart';

class FotoService {
  final ImagePicker _picker = ImagePicker();

  Future<XFile?> ambilFoto() async {
    final XFile? foto = await _picker.pickImage(
      source: ImageSource.camera,
    );

    return foto;
  }
}
