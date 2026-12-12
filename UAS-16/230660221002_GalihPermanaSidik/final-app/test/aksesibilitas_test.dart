// Tugas 14 PAB: pengukuran aksesibilitas dasar dengan pedoman bawaan Flutter.
// Nama: Galih Permana Sidik | NIM 230660221002 | SI-VIIA
//
// Tiga pedoman diukur pada tiga halaman:
// - androidTapTargetGuideline: target sentuh minimal 48 x 48 dp.
// - labeledTapTargetGuideline: setiap target sentuh punya label yang terbaca.
// - textContrastGuideline: kontras teks minimal 4,5:1 (teks besar 3:1).
//
// Hasilnya mengukur kode secara otomatis. Pembaca layar nyata (TalkBack)
// tetap perlu dicoba sendiri di perangkat.
//
// Jalankan: flutter test test/aksesibilitas_test.dart
//
// Bantuan: Claude, menyusun kerangka tes pedoman. Hasil dijalankan dan dibaca
// oleh penulis.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:silapor_kampus/data/laporan_repository.dart';
import 'package:silapor_kampus/main.dart';
import 'package:silapor_kampus/models/laporan.dart';
import 'package:silapor_kampus/ui/halaman_form.dart';

import 'sumber_data_palsu.dart';

void _ukuran(WidgetTester tester, double lebar, double tinggi) {
  tester.view.physicalSize = Size(lebar, tinggi);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

LaporanRepository _repo() => LaporanRepository(
      SumberDataPalsu(data: [
        contohLaporan(1),
        contohLaporan(2, status: StatusLaporan.diproses),
        contohLaporan(3, status: StatusLaporan.selesai),
      ]),
    );

Future<void> _periksaSemua(WidgetTester tester) async {
  await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
  await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  await expectLater(tester, meetsGuideline(textContrastGuideline));
}

void main() {
  testWidgets('daftar memenuhi pedoman aksesibilitas', (tester) async {
    final handle = tester.ensureSemantics();
    _ukuran(tester, 400, 900);
    await tester.pumpWidget(SiLaporApp(repo: _repo()));
    await tester.pumpAndSettle();

    await _periksaSemua(tester);
    handle.dispose();
  });

  testWidgets('detail memenuhi pedoman aksesibilitas', (tester) async {
    final handle = tester.ensureSemantics();
    _ukuran(tester, 400, 900);
    await tester.pumpWidget(SiLaporApp(repo: _repo()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Proyektor di R. 204').first);
    await tester.pumpAndSettle();

    await _periksaSemua(tester);
    handle.dispose();
  });

  testWidgets('form memenuhi pedoman aksesibilitas', (tester) async {
    final handle = tester.ensureSemantics();
    _ukuran(tester, 400, 1600);
    await tester.pumpWidget(
      MaterialApp(home: HalamanForm(repo: _repo())),
    );
    await tester.pumpAndSettle();

    await _periksaSemua(tester);
    handle.dispose();
  });
}
