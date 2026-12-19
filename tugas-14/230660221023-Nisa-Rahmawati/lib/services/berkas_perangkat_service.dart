import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';

import '../models/berkas_pengajuan_model.dart';
import '../validators/perpustakaan_validator.dart';

class PermissionBerkasException implements Exception {
  final String pesan;
  const PermissionBerkasException(this.pesan);

  @override
  String toString() => pesan;
}

class BerkasPerangkatService {
  Future<BerkasPengajuanModel?> pilihBerkas({
    required String jenisDokumen,
    bool simulasiPermissionDitolak = false,
  }) async {
    if (simulasiPermissionDitolak) {
      await Future.delayed(const Duration(milliseconds: 250));
      throw const PermissionBerkasException(
        'Izin akses penyimpanan perangkat ditolak. Aktifkan izin file lalu coba lagi.',
      );
    }

    try {
      final FilePickerResult? hasil = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: PerpustakaanValidator.ekstensiDiizinkan,
        withData: true,
      );

      if (hasil == null || hasil.files.isEmpty) return null;

      final PlatformFile file = hasil.files.first;
      final String? error = PerpustakaanValidator.validasiBerkasLampiran(
        namaFile: file.name,
        ekstensi: file.extension,
        ukuranBytes: file.size,
      );
      if (error != null) throw Exception(error);

      return BerkasPengajuanModel(
        namaFile: file.name.trim(),
        ekstensi: (file.extension ?? 'PDF').trim().toUpperCase(),
        ukuranBytes: file.size,
        jenisDokumen: jenisDokumen,
        waktuUnggah: DateTime.now(),
        bytes: file.bytes,
      );
    } on PlatformException {
      throw const PermissionBerkasException(
        'Akses penyimpanan ditolak oleh sistem perangkat.',
      );
    } catch (e) {
      if (e is PermissionBerkasException) rethrow;
      throw Exception(e.toString().replaceAll('Exception: ', ''));
    }
  }
}
