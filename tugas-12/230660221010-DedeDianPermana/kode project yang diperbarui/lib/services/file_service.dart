
import 'package:file_picker/file_picker.dart';

class FileService {
  static const List<String> ekstensiDiizinkan = [
    'pdf',
    'doc',
    'docx',
  ];

  static const int ukuranMaksimal = 5 * 1024 * 1024;

  Future<PlatformFile?> pilihFile() async {
    PlatformFile? file;

    try {
      file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: ekstensiDiizinkan,
      );
    } catch (_) {
      throw Exception(
        'Tidak dapat membuka pemilih dokumen. Silakan coba lagi.',
      );
    }

    // Jika pengguna membatalkan pemilihan.
    if (file == null) {
      return null;
    }

    // Memeriksa ekstensi dokumen.
    final ekstensi = file.extension?.toLowerCase();

    if (ekstensi == null ||
        !ekstensiDiizinkan.contains(ekstensi)) {
      throw Exception(
        'Format dokumen harus PDF, DOC, atau DOCX.',
      );
    }

    // Mengambil ukuran file menggunakan API file_picker v13.
    final int? ukuran =
        file.lengthSync() ?? await file.length();

    if (ukuran == null) {
      throw Exception(
        'Ukuran dokumen tidak dapat diperiksa.',
      );
    }

    // Memeriksa batas maksimal ukuran file.
    if (ukuran > ukuranMaksimal) {
      throw Exception(
        'Ukuran dokumen maksimal 5 MB.',
      );
    }

    return file;
  }
}
