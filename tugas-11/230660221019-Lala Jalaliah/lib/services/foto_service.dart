
import 'package:image_picker/image_picker.dart';

class FotoService {
  final ImagePicker _picker = ImagePicker();

  Future<XFile?> ambilFoto() async {
    return await _picker.pickImage(
      source: ImageSource.camera,
      maxWidth: 1600,
      imageQuality: 80,
    );
  }
}
