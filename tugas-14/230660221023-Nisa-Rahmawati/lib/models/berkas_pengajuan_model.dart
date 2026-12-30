import 'dart:typed_data';

class BerkasPengajuanModel {
  final String namaFile;
  final String ekstensi;
  final int ukuranBytes;
  final String jenisDokumen;
  final DateTime waktuUnggah;
  final Uint8List? bytes;

  const BerkasPengajuanModel({
    required this.namaFile,
    required this.ekstensi,
    required this.ukuranBytes,
    required this.jenisDokumen,
    required this.waktuUnggah,
    this.bytes,
  });

  String get ukuranTerformat {
    if (ukuranBytes < 1024) return '$ukuranBytes B';
    if (ukuranBytes < 1024 * 1024) {
      return '${(ukuranBytes / 1024).toStringAsFixed(1)} KB';
    }
    return '${(ukuranBytes / (1024 * 1024)).toStringAsFixed(2)} MB';
  }
}
