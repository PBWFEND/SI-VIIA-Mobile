import 'package:image_picker/image_picker.dart';

class DeviceFeatureService {
  final ImagePicker _picker = ImagePicker();

  Future<XFile?> ambilFotoKamera() async {
    try {
      return await _picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1600,
        imageQuality: 80,
      );
    } catch (e) {
      throw Exception('Gagal membuka kamera: $e');
    }
  }

  Future<XFile?> pilihDariGaleri() async {
    try {
      return await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1600,
        imageQuality: 80,
      );
    } catch (e) {
      throw Exception('Gagal membuka galeri: $e');
    }
  }
}