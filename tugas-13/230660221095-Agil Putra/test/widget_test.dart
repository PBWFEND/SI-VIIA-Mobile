import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pab_p1_230660221095/halaman-validasi.dart'; 

void main() {
  testWidgets('TC-02: Menampilkan pesan error jika nama kosong', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HalamanValidasi()));

    // Tekan tombol tanpa mengisi apa-apa
    await tester.tap(find.text('Kirim Peminjaman'));
    await tester.pumpAndSettle();

    // Harus muncul pesan error
    expect(find.text('Nama wajib diisi'), findsOneWidget);
  });

  testWidgets('TC-03: Menolak nomor HP yang tidak diawali 08', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HalamanValidasi()));

    await tester.enterText(find.byType(TextFormField).at(0), 'Agil');
    await tester.enterText(find.byType(TextFormField).at(1), '1234567890'); // Salah format
    await tester.tap(find.text('Kirim Peminjaman'));
    await tester.pumpAndSettle();

    expect(find.text('Nomor HP harus diawali 08'), findsOneWidget);
  });
}