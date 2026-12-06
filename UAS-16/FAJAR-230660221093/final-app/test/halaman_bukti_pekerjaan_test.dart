// Widget test halaman bukti pekerjaan (Pertemuan 11) — memakai FotoService
// tiruan agar state loading, berhasil, dibatalkan, izin ditolak, dan aturan
// "Tandai Selesai" dapat diuji tanpa membuka kamera atau galeri.

import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';

import 'package:pab_p1_230660221093/halaman-bukti-pekerjaan.dart';
import 'package:pab_p1_230660221093/services/foto_service.dart';

/// PNG 2x2 yang valid agar Image.memory dapat didekode selama pengujian.
final Uint8List _pngKecil = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAIAAAACCAYAAABytg0kAAAAAXNSR0IArs4c6QAAAARnQU1B'
  'AACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAAAUSURBVBhXY/jPAEZA3AAk////DwBG'
  'Twl4XmtEywAAAABJRU5ErkJggg==',
);

class _FotoServiceTiruan extends FotoService {
  _FotoServiceTiruan({this.hasil, this.error, this.pesanValidasi});

  final XFile? hasil;
  final Object? error;
  final String? pesanValidasi;
  int jumlahPemilihan = 0;

  @override
  Future<XFile?> pilihDariGaleri() => _ambil();

  @override
  Future<XFile?> ambilDenganKamera() => _ambil();

  Future<XFile?> _ambil() async {
    jumlahPemilihan++;
    if (error != null) {
      throw error!;
    }
    return hasil;
  }

  @override
  Future<String?> validasi(XFile foto) async => pesanValidasi;
}

XFile _fotoContoh() {
  return XFile.fromData(
    _pngKecil,
    // Pada dart:io, nama diambil dari path; parameter name hanya dipakai web.
    path: 'kaca.jpg',
    name: 'kaca.jpg',
    mimeType: 'image/jpeg',
  );
}

Widget _aplikasiUji(
  FotoService service, {
  bool sudahSelesai = false,
  VoidCallback? onSelesai,
}) {
  return MaterialApp(
    home: HalamanBuktiPekerjaan(
      layanan: 'Cleaning Kaca Rumah',
      namaPelanggan: 'Rani',
      kota: 'Sumedang',
      teknisi: 'Dimas',
      sudahSelesai: sudahSelesai,
      fotoService: service,
      onSelesai: onSelesai,
    ),
  );
}

/// Layar tinggi agar kedua slot dan tombol sudah terbangun tanpa menggulir.
void _aturLayarTinggi(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

/// Memberi waktu bagi Image.memory untuk selesai didekode.
Future<void> _tuntaskanGambar(WidgetTester tester) async {
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 50)),
  );
  await tester.pumpAndSettle();
}

const _keyGaleriSebelum = ValueKey('galeri-Foto Sebelum Pengerjaan');
const _keyGaleriSesudah = ValueKey('galeri-Foto Sesudah Pengerjaan');
const _keyHapusSebelum = ValueKey('hapus-Foto Sebelum Pengerjaan');
const _keyTandaiSelesai = Key('tandai-selesai');

ButtonStyleButton _tombol(WidgetTester tester, Key key) {
  return tester.widget<ButtonStyleButton>(find.byKey(key));
}

void main() {
  testWidgets('awal: dua slot kosong dan Tandai Selesai nonaktif', (
    WidgetTester tester,
  ) async {
    _aturLayarTinggi(tester);
    await tester.pumpWidget(_aplikasiUji(_FotoServiceTiruan()));

    expect(find.text('Foto Sebelum Pengerjaan'), findsOneWidget);
    expect(find.text('Foto Sesudah Pengerjaan'), findsOneWidget);
    expect(find.text('Belum ada foto'), findsNWidgets(2));
    expect(_tombol(tester, _keyTandaiSelesai).onPressed, isNull);
    expect(
      find.textContaining('Lampirkan foto sebelum dan sesudah'),
      findsOneWidget,
    );
  });

  testWidgets('dua foto berhasil dilampirkan mengaktifkan Tandai Selesai', (
    WidgetTester tester,
  ) async {
    _aturLayarTinggi(tester);
    final service = _FotoServiceTiruan(hasil: _fotoContoh());
    var selesaiDipanggil = false;

    await tester.pumpWidget(
      _aplikasiUji(service, onSelesai: () => selesaiDipanggil = true),
    );

    await tester.tap(find.byKey(_keyGaleriSebelum));
    await _tuntaskanGambar(tester);
    expect(find.byKey(_keyHapusSebelum), findsOneWidget);
    expect(_tombol(tester, _keyTandaiSelesai).onPressed, isNull);

    await tester.tap(find.byKey(_keyGaleriSesudah));
    await _tuntaskanGambar(tester);

    expect(service.jumlahPemilihan, 2);
    expect(_tombol(tester, _keyTandaiSelesai).onPressed, isNotNull);

    await tester.tap(find.byKey(_keyTandaiSelesai));
    await tester.pump();

    expect(selesaiDipanggil, isTrue);
    expect(find.text('Pekerjaan Selesai'), findsOneWidget);
    expect(find.textContaining('Pekerjaan ditandai selesai'), findsOneWidget);

    // Kedua slot dikunci setelah pekerjaan selesai.
    expect(_tombol(tester, _keyGaleriSebelum).onPressed, isNull);
    expect(_tombol(tester, _keyGaleriSesudah).onPressed, isNull);
  });

  testWidgets('pembatalan memberi info dan bukan error', (
    WidgetTester tester,
  ) async {
    _aturLayarTinggi(tester);
    await tester.pumpWidget(_aplikasiUji(_FotoServiceTiruan()));

    await tester.tap(find.byKey(_keyGaleriSebelum));
    await tester.pumpAndSettle();

    expect(
      find.text('Pemilihan foto sebelum pengerjaan dibatalkan.'),
      findsOneWidget,
    );
    expect(find.textContaining('Terjadi kesalahan'), findsNothing);
    expect(
      find.byKey(const ValueKey('coba-lagi-Foto Sebelum Pengerjaan')),
      findsNothing,
    );
  });

  testWidgets('izin ditolak menampilkan pesan dan tombol Coba Lagi', (
    WidgetTester tester,
  ) async {
    _aturLayarTinggi(tester);
    final service = _FotoServiceTiruan(
      error: const IzinDitolakException(
        'Izin kamera atau galeri ditolak. Aktifkan izin pada Pengaturan '
        'perangkat, atau pilih foto dari sumber lain.',
      ),
    );

    await tester.pumpWidget(_aplikasiUji(service));
    await tester.tap(find.byKey(_keyGaleriSebelum));
    await tester.pumpAndSettle();

    expect(
      find.textContaining('Izin kamera atau galeri ditolak'),
      findsOneWidget,
    );

    const keyCobaLagi = ValueKey('coba-lagi-Foto Sebelum Pengerjaan');
    final cobaLagi = find.byKey(keyCobaLagi);
    expect(cobaLagi, findsOneWidget);
    expect(_tombol(tester, keyCobaLagi).onPressed, isNotNull);

    await tester.tap(cobaLagi);
    await tester.pumpAndSettle();
    expect(service.jumlahPemilihan, 2);
  });

  testWidgets('validasi gagal menampilkan alasan dan tombol Coba Lagi', (
    WidgetTester tester,
  ) async {
    _aturLayarTinggi(tester);
    final service = _FotoServiceTiruan(
      hasil: _fotoContoh(),
      pesanValidasi: 'Format foto tidak didukung. Gunakan JPG atau PNG.',
    );

    await tester.pumpWidget(_aplikasiUji(service));
    await tester.tap(find.byKey(_keyGaleriSebelum));
    await tester.pumpAndSettle();

    expect(
      find.text('Format foto tidak didukung. Gunakan JPG atau PNG.'),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('coba-lagi-Foto Sebelum Pengerjaan')),
      findsOneWidget,
    );
    expect(_tombol(tester, _keyTandaiSelesai).onPressed, isNull);
  });

  testWidgets('pesanan yang sudah selesai langsung terkunci', (
    WidgetTester tester,
  ) async {
    _aturLayarTinggi(tester);
    await tester.pumpWidget(
      _aplikasiUji(_FotoServiceTiruan(), sudahSelesai: true),
    );

    expect(find.text('Pekerjaan Selesai'), findsOneWidget);
    expect(_tombol(tester, _keyTandaiSelesai).onPressed, isNull);
    expect(_tombol(tester, _keyGaleriSebelum).onPressed, isNull);
    expect(_tombol(tester, _keyGaleriSesudah).onPressed, isNull);
  });
}
