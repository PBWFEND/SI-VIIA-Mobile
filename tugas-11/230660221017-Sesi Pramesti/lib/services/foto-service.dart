import 'package:image_picker/image_picker.dart';

class FotoService {
  final ImagePicker _picker = ImagePicker();

  // Mengambil foto dari kamera
  Future<XFile?> ambilFotoKamera() async {
    try {
      return await _picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1600,
        imageQuality: 80,
      );
    } catch (e) {
      throw Exception('Gagal mengambil foto dari kamera: $e');
    }
  }

  // Memilih foto dari galeri
  Future<XFile?> pilihFotoGaleri() async {
    try {
      return await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1600,
        imageQuality: 80,
      );
    } catch (e) {
      throw Exception('Gagal memilih foto dari galeri: $e');
    }
  }
}