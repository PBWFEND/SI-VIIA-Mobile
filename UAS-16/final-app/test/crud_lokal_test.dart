import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pab_p1_230660221010/crud_lokal.dart';
import 'package:pab_p1_230660221010/services/file_service.dart';

typedef FileAction = Future<DokumenTerpilih?> Function();

class FakeCrudFileService extends FileService {
  FakeCrudFileService(this.actions);

  final List<FileAction> actions;
  int _index = 0;

  @override
  Future<DokumenTerpilih?> pilihFile() async {
    if (_index >= actions.length) {
      throw StateError('Tidak ada respons pengujian berikutnya.');
    }

    return actions[_index++]();
  }
}

void main() {
  testWidgets('TC-20: Lampiran lama dihapus jika pemilihan berikutnya gagal', (
    tester,
  ) async {
    final service = FakeCrudFileService([
      () async =>
          const DokumenTerpilih(nama: 'dokumen_lama.pdf', ukuran: 900 * 1024),
      () async {
        throw Exception('Simulasi kegagalan pemilihan dokumen.');
      },
    ]);

    await tester.pumpWidget(
      MaterialApp(home: DaftarPeminjamanPage(fileService: service)),
    );

    await tester.tap(find.text('Tambah Peminjaman'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Pilih Lampiran'));
    await tester.pumpAndSettle();

    expect(find.textContaining('dokumen_lama.pdf'), findsOneWidget);

    await tester.tap(find.text('Pilih Lampiran'));
    await tester.pumpAndSettle();

    expect(find.textContaining('dokumen_lama.pdf'), findsNothing);
    expect(find.text('Simulasi kegagalan pemilihan dokumen.'), findsOneWidget);
  });
}
