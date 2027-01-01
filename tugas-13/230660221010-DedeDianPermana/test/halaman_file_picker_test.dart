
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pab_p1_230660221010/halaman_file_picker.dart';
import 'package:pab_p1_230660221010/services/file_service.dart';

// Service tiruan untuk pengujian tanpa membuka File Explorer.
typedef AksiFile = Future<DokumenTerpilih?> Function();

class FakeFileService extends FileService {
  FakeFileService(this.aksi);

  final List<AksiFile> aksi;
  int indeks = 0;

  @override
  Future<DokumenTerpilih?> pilihFile() {
    if (indeks >= aksi.length) {
      throw StateError('Tidak ada respons pengujian berikutnya.');
    }

    return aksi[indeks++]();
  }
}

Future<void> bukaHalaman(
  WidgetTester tester,
  FakeFileService service,
) async {
  await tester.pumpWidget(
    MaterialApp(
      home: HalamanFilePicker(fileService: service),
    ),
  );
}

Future<void> pilihDokumen(WidgetTester tester) async {
  await tester.tap(find.text('Pilih Dokumen'));
  await tester.pump();
  await tester.pumpAndSettle();
}

void main() {
  group('Pengujian Widget File Picker', () {

    testWidgets('TC-13: Halaman awal ditampilkan dengan benar',
        (tester) async {
      final service = FakeFileService([]);

      await bukaHalaman(tester, service);

      expect(find.text('Lampiran Dokumen'), findsOneWidget);
      expect(
        find.text('Belum ada dokumen yang dipilih.'),
        findsOneWidget,
      );
      expect(find.text('Pilih Dokumen'), findsOneWidget);
    });

    testWidgets('TC-14: Dokumen valid berhasil ditampilkan',
        (tester) async {
      final service = FakeFileService([
        () async => const DokumenTerpilih(
              nama: 'proposal.pdf',
              ukuran: 900 * 1024,
            ),
      ]);

      await bukaHalaman(tester, service);
      await pilihDokumen(tester);

      expect(find.text('proposal.pdf'), findsOneWidget);
      expect(find.text('Ukuran: 900.00 KB'), findsOneWidget);
      expect(
        find.text('Dokumen berhasil dipilih.'),
        findsOneWidget,
      );
    });

    testWidgets('TC-15: Pembatalan pemilihan ditangani',
        (tester) async {
      final service = FakeFileService([
        () async => null,
      ]);

      await bukaHalaman(tester, service);
      await pilihDokumen(tester);

      expect(
        find.text('Pemilihan dokumen dibatalkan.'),
        findsOneWidget,
      );
      expect(find.text('Coba Lagi'), findsNothing);
    });

    testWidgets('TC-16: Pesan error ditampilkan tanpa awalan Exception',
        (tester) async {
      final service = FakeFileService([
        () async {
          throw Exception('Ukuran dokumen maksimal 5 MB.');
        },
      ]);

      await bukaHalaman(tester, service);
      await pilihDokumen(tester);

      expect(
        find.text('Ukuran dokumen maksimal 5 MB.'),
        findsOneWidget,
      );
      expect(find.textContaining('Exception:'), findsNothing);
      expect(find.text('Coba Lagi'), findsOneWidget);
    });

    testWidgets('TC-17: Bug dokumen lama hilang setelah pemilihan gagal',
        (tester) async {
      final service = FakeFileService([
        () async => const DokumenTerpilih(
              nama: 'dokumen_lama.pdf',
              ukuran: 900 * 1024,
            ),
        () async {
          throw Exception('Ukuran dokumen maksimal 5 MB.');
        },
      ]);

      await bukaHalaman(tester, service);

      // Memilih dokumen pertama yang valid.
      await pilihDokumen(tester);

      expect(find.text('dokumen_lama.pdf'), findsOneWidget);

      // Pemilihan dokumen kedua mengalami kegagalan.
      await pilihDokumen(tester);

      // Dokumen lama harus dihapus dari tampilan.
      expect(find.text('dokumen_lama.pdf'), findsNothing);

      expect(
        find.text('Ukuran dokumen maksimal 5 MB.'),
        findsOneWidget,
      );
      expect(find.text('Coba Lagi'), findsOneWidget);
    });

    testWidgets('TC-18: Dokumen lama tetap ada jika pemilihan dibatalkan',
        (tester) async {
      final service = FakeFileService([
        () async => const DokumenTerpilih(
              nama: 'dokumen_lama.pdf',
              ukuran: 900 * 1024,
            ),
        () async => null,
      ]);

      await bukaHalaman(tester, service);

      await pilihDokumen(tester);
      await pilihDokumen(tester);

      expect(find.text('dokumen_lama.pdf'), findsOneWidget);
      expect(
        find.text('Pemilihan dokumen dibatalkan.'),
        findsOneWidget,
      );
    });

    testWidgets('TC-19: Tombol coba lagi dapat memilih dokumen',
        (tester) async {
      final service = FakeFileService([
        () async {
          throw Exception('Gagal memilih dokumen.');
        },
        () async => const DokumenTerpilih(
              nama: 'proposal_baru.pdf',
              ukuran: 500 * 1024,
            ),
      ]);

      await bukaHalaman(tester, service);

      await pilihDokumen(tester);

      expect(find.text('Coba Lagi'), findsOneWidget);

      await tester.tap(find.text('Coba Lagi'));
      await tester.pump();
      await tester.pumpAndSettle();

      expect(find.text('proposal_baru.pdf'), findsOneWidget);
      expect(find.text('Coba Lagi'), findsNothing);
    });
  });
}
