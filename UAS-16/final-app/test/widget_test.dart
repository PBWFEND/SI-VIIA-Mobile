
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tugas_12_penjualan_warung/main.dart';

void main() {
  Future<void> bukaAplikasi(WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const AplikasiWarungApp());

    final tombolTambah = find.byType(FloatingActionButton);

    for (int i = 0; i < 50; i++) {
      await tester.pump(const Duration(milliseconds: 100));

      if (tombolTambah.evaluate().isNotEmpty) {
        break;
      }
    }

    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();

    expect(tombolTambah, findsOneWidget);
  }

  group('Pengujian Aplikasi Penjualan Warung', () {
    testWidgets('TC-01 Dashboard berhasil dibuka', (tester) async {
      await bukaAplikasi(tester);

      expect(find.byType(Scaffold), findsWidgets);
      expect(find.byType(FloatingActionButton), findsOneWidget);
    });

    testWidgets('TC-02 Form tambah barang berhasil dibuka dan ditutup',
        (tester) async {
      await bukaAplikasi(tester);

      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      expect(find.byType(TextFormField), findsNWidgets(4));

      await tester.tap(find.text('Batal'));
      await tester.pumpAndSettle();

      expect(find.byType(TextFormField), findsNothing);
    });
  });
}
