
import 'dart:typed_data';

import 'package:image_picker/image_picker.dart';

class FotoProdukService {
  final ImagePicker _picker = ImagePicker();

  Future<Uint8List?> pilihFotoProduk() async {
    try {
      final XFile? foto = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1600,
        imageQuality: 80,
      );

      if (foto == null) {
        return null;
      }

      return await foto.readAsBytes();
    } catch (e) {
      throw Exception('Gagal memilih foto produk: $e');
    }
  }
}
