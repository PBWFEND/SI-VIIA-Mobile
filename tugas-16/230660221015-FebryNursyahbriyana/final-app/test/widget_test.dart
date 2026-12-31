import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pab_p1_230660221015/halaman-validasi.dart'; 
// *Catatan: Jika nama package project kamu berbeda, sesuaikan baris import di atas.

void main() {
  testWidgets('TC-02: Menampilkan pesan error jika nama kosong', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HalamanValidasi()));

    // Tekan tombol tanpa mengisi apa-apa
    await tester.tap(find.text('Kirim Pesanan'));
    await tester.pumpAndSettle();

    // Harus muncul pesan error
    expect(find.text('Nama wajib diisi'), findsOneWidget);
  });

  testWidgets('TC-03: Menolak nomor HP yang tidak diawali 08', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HalamanValidasi()));

    await tester.enterText(find.byType(TextFormField).at(0), 'Feby');
    await tester.enterText(find.byType(TextFormField).at(1), '1234567890'); // Salah format
    await tester.tap(find.text('Kirim Pesanan'));
    await tester.pumpAndSettle();

    expect(find.text('Nomor HP harus diawali 08'), findsOneWidget);
  });

  testWidgets('TC-04: Menolak input form jika bukan angka', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HalamanValidasi()));

    await tester.enterText(find.byType(TextFormField).at(0), 'Feby');
    await tester.enterText(find.byType(TextFormField).at(1), '081234567890');
    await tester.enterText(find.byType(TextFormField).at(2), 'sepuluh ribu'); // Bukan angka
    await tester.tap(find.text('Kirim Pesanan'));
    await tester.pumpAndSettle();

    expect(find.text('Harus berupa angka'), findsOneWidget);
  });

  testWidgets('TC-01: Berhasil mengirim jika data valid', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HalamanValidasi()));

    await tester.enterText(find.byType(TextFormField).at(0), 'Feby');
    await tester.enterText(find.byType(TextFormField).at(1), '081234567890');
    await tester.enterText(find.byType(TextFormField).at(2), '50000');
    
    await tester.tap(find.text('Kirim Pesanan'));
    await tester.pump(); // Mulai proses

    // Memastikan tombol berubah jadi loading (mencegah double submit)
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Tunggu simulasi delay 2 detik selesai
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Harus muncul Snackbar sukses
    expect(find.text('Pesanan valid dan siap dikirim!'), findsOneWidget);
  });
}