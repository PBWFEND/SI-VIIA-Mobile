import '../models/pengajuan_berkas_perpustakaan.dart';
import '../validators/perpustakaan_validator.dart';

class PermissionBerkasException implements Exception {
  final String pesan;
  const PermissionBerkasException(this.pesan);

  @override
  String toString() => pesan;
}

class BerkasPerangkatService {
  /// Memproses hasil pemilihan berkas (termasuk kondisi batal / null, permission ditolak, dan error)
  Future<BerkasTerpilihModel?> prosesHasilBerkas({
    required bool dibatalkanPengguna,
    bool permissionDitolak = false,
    bool errorPerangkat = false,
    String? namaFile,
    String? ekstensi,
    int? ukuranBytes,
  }) async {
    if (permissionDitolak) {
      throw const PermissionBerkasException(
        'Izin akses penyimpanan perangkat ditolak. Aktifkan izin file lalu coba lagi.',
      );
    }

    if (errorPerangkat) {
      throw Exception('Gagal mengakses sistem berkas perangkat (Storage Error).');
    }

    if (dibatalkanPengguna) {
      return null;
    }

    final String? errorValidasi = PerpustakaanValidator.validasiBerkasLampiran(
      namaFile: namaFile,
      ekstensi: ekstensi,
      ukuranBytes: ukuranBytes,
    );

    if (errorValidasi != null) {
      throw Exception(errorValidasi);
    }

    final String extNormal = (ekstensi ?? '').trim().isNotEmpty
        ? ekstensi!.trim().toUpperCase()
        : namaFile!.trim().split('.').last.toUpperCase();

    return BerkasTerpilihModel(
      namaFile: namaFile!.trim(),
      ekstensi: extNormal,
      ukuranBytes: ukuranBytes!,
    );
  }
}