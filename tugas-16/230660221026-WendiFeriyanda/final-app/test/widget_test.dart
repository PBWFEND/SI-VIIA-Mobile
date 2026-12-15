
import 'package:flutter_test/flutter_test.dart';
import 'package:pab_p1_230660221026/main.dart';

void main() {
  testWidgets('Beranda SI RAKUS tampil dengan benar', (tester) async {
    await tester.pumpWidget(const SiRakusApp());

    expect(find.text('Sistem Rak Kampus'), findsOneWidget);
    expect(find.text('Katalog Buku — Tugas 9'), findsOneWidget);
    expect(find.text('Integrasi Data — Tugas 10'), findsOneWidget);
    expect(find.text('Pindai Barcode — Tugas 11'), findsOneWidget);
  });
}
