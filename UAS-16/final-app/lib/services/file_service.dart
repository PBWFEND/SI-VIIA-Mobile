
import 'package:file_picker/file_picker.dart';

class DokumenTerpilih {
  final String nama;
  final int ukuran;

  const DokumenTerpilih({
    required this.nama,
    required this.ukuran,
  });
}

class FileService {
  static const List<String> ekstensiDiizinkan = [
    'pdf',
    'doc',
    'docx',
  ];

  static const int ukuranMaksimal = 5 * 1024 * 1024;

  Future<DokumenTerpilih?> pilihFile() async {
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

    if (file == null) {
      return null;
    }

    final ekstensi = file.extension?.toLowerCase();

    if (ekstensi == null ||
        !ekstensiDiizinkan.contains(ekstensi)) {
      throw Exception(
        'Format dokumen harus PDF, DOC, atau DOCX.',
      );
    }

    final int? ukuran =
        file.lengthSync() ?? await file.length();

    if (ukuran == null) {
      throw Exception(
        'Ukuran dokumen tidak dapat diperiksa.',
      );
    }

    if (ukuran > ukuranMaksimal) {
      throw Exception(
        'Ukuran dokumen maksimal 5 MB.',
      );
    }

    return DokumenTerpilih(
      nama: file.name,
      ukuran: ukuran,
    );
  }
}
