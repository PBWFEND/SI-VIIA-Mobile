import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:si_perpustakaan_kampus/main.dart';

void main() {
  testWidgets('Alur integrasi: tambah pengajuan muncul di daftar dan detail',
      (tester) async {
    tester.view.physicalSize = const Size(1000, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const SiPerpustakaanReleaseApp());
    await tester.pumpAndSettle();

    // 1. Buka halaman form tambah pengajuan
    await tester.tap(find.byKey(const Key('fab_tambah_pengajuan')));
    await tester.pumpAndSettle();

    // 2. Isi form dengan data valid
    await tester.enterText(
        find.byKey(const Key('input_nama')), 'Tira Azzahra');
    await tester.enterText(
        find.byKey(const Key('input_nim')), '230660221021');
    await tester.enterText(find.byKey(const Key('input_email')),
        '230660221021@student.unsap.ac.id');
    await tester.enterText(
        find.byKey(const Key('input_judul')), 'Arsitektur Sistem Enterprise');
    await tester.enterText(find.byKey(const Key('input_kode')), 'ASE-402');

    // 3. Simpan dan kembali ke daftar
    await tester.tap(find.byKey(const Key('btn_simpan_form')));
    await tester.pumpAndSettle();

    // 4. Verifikasi item baru langsung tampil di daftar dan panel detail
    expect(find.text('Arsitektur Sistem Enterprise'), findsAtLeastNWidgets(1));
    expect(find.byKey(const Key('panel_detail_pengajuan')), findsOneWidget);
  });

  testWidgets('Ubah status pada detail langsung memperbarui daftar & filter',
      (tester) async {
    tester.view.physicalSize = const Size(1000, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const SiPerpustakaanReleaseApp());
    await tester.pumpAndSettle();

    // Klik item kedua (Menunggu Verifikasi)
    await tester.tap(find.text('Tata Kelola Teknologi Informasi (COBIT)'));
    await tester.pumpAndSettle();

    // Ubah status menjadi Disetujui
    await tester.tap(find.byKey(const Key('btn_setujui_status')));
    await tester.pumpAndSettle();

    expect(find.textContaining('Disetujui'), findsAtLeastNWidgets(2));
  });

  testWidgets('Tata letak responsif pada lebar sempit 400 px tanpa overflow',
      (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const SiPerpustakaanReleaseApp());
    await tester.pumpAndSettle();

    // Pada lebar 400 px (< 720 px), panel detail samping tidak dirender langsung
    expect(find.byKey(const Key('panel_detail_pengajuan')), findsNothing);
    expect(tester.takeException(), isNull);
  });
}