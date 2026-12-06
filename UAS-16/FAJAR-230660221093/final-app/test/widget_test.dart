// Smoke test halaman integrasi data (Pertemuan 10): memastikan halaman awal
// aplikasi menampilkan indikator loading, lalu beralih ke tampilan error
// dengan tombol "Coba Lagi" ketika server tidak dapat diakses (lingkungan test
// memblokir permintaan jaringan).

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pab_p1_230660221093/main.dart';

void main() {
  testWidgets('Halaman pesanan terintegrasi menampilkan loading lalu error', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    // Frame pertama: ketiga permintaan HTTP masih berjalan.
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Tuntaskan timer jeda dan batas waktu pada lapisan service.
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 11));

    // Permintaan jaringan diblokir saat test, sehingga state error tampil.
    expect(find.text('Coba Lagi'), findsOneWidget);
  });
}
