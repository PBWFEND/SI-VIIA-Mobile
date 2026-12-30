import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tugas14_app/main.dart';

void main() {
  testWidgets('menampilkan halaman utama PresenGo dan item awal gabungan',
      (WidgetTester tester) async {
    await tester.pumpWidget(const AplikasiPresenGo());
    await tester.pumpAndSettle();

    expect(find.text('PresenGo'), findsOneWidget);
    expect(find.text('Daftar Pengajuan Kegiatan'), findsOneWidget);
    expect(find.text('Rapat BPH Mingguan'), findsAtLeastNWidgets(1));
    expect(find.text('Ajukan'), findsOneWidget);
  });

  testWidgets('membuka form pengajuan dan menampilkan pesan validasi saat kosong',
      (WidgetTester tester) async {
    await tester.pumpWidget(const AplikasiPresenGo());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Ajukan'));
    await tester.pumpAndSettle();

    expect(find.text('Form Pengajuan Kegiatan'), findsOneWidget);

    await tester.drag(
      find.byType(SingleChildScrollView).last,
      const Offset(0, -250),
    );
    await tester.pumpAndSettle();

    final Finder tombolSimpan = find.widgetWithText(
      FilledButton,
      'Simpan Pengajuan',
    );
    await tester.tap(tombolSimpan.last);
    await tester.pumpAndSettle();

    expect(find.text('Judul kegiatan wajib diisi.'), findsOneWidget);
  });

  testWidgets('mengubah status kehadiran item langsung dari daftar',
      (WidgetTester tester) async {
    await tester.pumpWidget(const AplikasiPresenGo());
    await tester.pumpAndSettle();

    expect(find.text('Segera • PG-101'), findsAtLeastNWidgets(1));

    await tester.tap(find.byTooltip('Tandai kehadiran Rapat BPH Mingguan'));
    await tester.pumpAndSettle();

    expect(find.text('Selesai • PG-101'), findsAtLeastNWidgets(1));
  });
}