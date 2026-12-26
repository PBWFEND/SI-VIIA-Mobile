
import 'dart:typed_data';

class SuratMasuk {
  final String id;
  final String judul;
  final String pengirim;
  final String status;
  final Uint8List? fotoBytes;

  SuratMasuk({
    required this.id,
    required this.judul,
    required this.pengirim,
    required this.status,
    this.fotoBytes,
  });

  @override
  String toString() {
    return 'SuratMasuk(id: $id, judul: $judul, pengirim: $pengirim, status: $status)';
  }
}
