// Widget test halaman integrasi (Pertemuan 10) — memakai sumber data tiruan
// agar keempat kondisi halaman dapat diuji tanpa jaringan: loading, sukses,
// kosong, dan error + coba lagi.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pab_p1_230660221093/main.dart';
import 'package:pab_p1_230660221093/models/pesanan_ringkas.dart';
import 'package:pab_p1_230660221093/services/integrasi_service.dart';

PesananRingkas _pesanan(int id, StatusPesanan status) {
  return PesananRingkas(
    id: id,
    userId: ((id - 1) % 10) + 1,
    layanan: 'Layanan $id',
    namaPelanggan: 'Pelanggan $id',
    kota: 'Kota $id',
    status: status,
  );
}

/// 20 pesanan dengan sebaran status seperti data API simulasi:
/// 5 selesai, 7 dijadwalkan, dan 8 menunggu.
List<PesananRingkas> _dataSukses() {
  const selesai = {4, 8, 10, 11, 12};
  return [
    for (var id = 1; id <= 20; id++)
      _pesanan(
        id,
        id > 12
            ? StatusPesanan.menunggu
            : selesai.contains(id)
            ? StatusPesanan.selesai
            : StatusPesanan.dijadwalkan,
      ),
  ];
}

Widget _aplikasiUji(
  Future<List<PesananRingkas>> Function() ambilData,
) {
  return MaterialApp(home: HalamanDaftarPesanan(pengambilData: ambilData));
}

void main() {
  testWidgets('loading tetap tampil sampai data selesai dimuat', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      _aplikasiUji(
        () => Future.delayed(
          const Duration(seconds: 3),
          () => const <PesananRingkas>[],
        ),
      ),
    );

    // Indikator tampil sejak frame pertama dan masih tampil pada detik ke-2.
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Setelah jeda 3 detik selesai, data kosong ditampilkan.
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.text('Belum ada pesanan'), findsOneWidget);
  });

  testWidgets('sukses menampilkan 20 pesanan dan ringkasan status', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_aplikasiUji(() async => _dataSukses()));
    await tester.pumpAndSettle();

    expect(find.text('20'), findsOneWidget);
    expect(find.text('20 data'), findsOneWidget);
    expect(find.text('8 Menunggu'), findsOneWidget);
    expect(find.text('7 Dijadwalkan'), findsOneWidget);
    expect(find.text('5 Selesai'), findsOneWidget);
    expect(find.byType(KartuPesanan), findsNWidgets(20));
  });

  testWidgets('kosong menampilkan ajakan muat ulang, bukan error', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      _aplikasiUji(() async => const <PesananRingkas>[]),
    );
    await tester.pumpAndSettle();

    expect(find.text('Belum ada pesanan'), findsOneWidget);
    expect(find.text('Muat Ulang'), findsOneWidget);
    expect(find.text('Coba Lagi'), findsNothing);
  });

  testWidgets('error menampilkan pesan dan Coba Lagi memuat ulang', (
    WidgetTester tester,
  ) async {
    var jumlahPanggilan = 0;
    final penantian = Completer<List<PesananRingkas>>();

    await tester.pumpWidget(
      _aplikasiUji(() {
        jumlahPanggilan++;
        if (jumlahPanggilan == 1) {
          throw const ApiException(
            'Data pelanggan tidak ditemukan di server (HTTP 404).',
          );
        }
        return penantian.future;
      }),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('HTTP 404'), findsOneWidget);
    expect(find.text('Coba Lagi'), findsOneWidget);

    // Tekan Coba Lagi: halaman kembali ke kondisi loading.
    await tester.tap(find.text('Coba Lagi'));
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Data berhasil dimuat setelah percobaan kedua.
    penantian.complete(const <PesananRingkas>[]);
    await tester.pumpAndSettle();
    expect(jumlahPanggilan, 2);
    expect(find.text('Belum ada pesanan'), findsOneWidget);
  });

  testWidgets('mengetuk pesanan membuka halaman bukti pekerjaan', (
    WidgetTester tester,
  ) async {
    // Layar tinggi agar kedua slot foto ikut terbangun tanpa menggulir.
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      _aplikasiUji(() async => [_pesanan(1, StatusPesanan.dijadwalkan)]),
    );
    await tester.pumpAndSettle();

    // Kartu pesanan kini menjadi pintu masuk fitur foto (F-05).
    await tester.tap(find.byType(KartuPesanan));
    await tester.pumpAndSettle();

    expect(find.text('Bukti Pekerjaan'), findsOneWidget);
    expect(find.text('Foto Sebelum Pengerjaan'), findsOneWidget);
    expect(find.text('Foto Sesudah Pengerjaan'), findsOneWidget);
    expect(find.text('Tandai Selesai'), findsOneWidget);
  });
}
