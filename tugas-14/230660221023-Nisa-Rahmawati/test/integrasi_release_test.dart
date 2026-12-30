import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:perpustakaan_candidate_release/models/detail_peminjaman_model.dart';
import 'package:perpustakaan_candidate_release/pages/halaman_daftar_peminjaman.dart';
import 'package:perpustakaan_candidate_release/services/perpustakaan_integrasi_service.dart';

class _FakePerpustakaanService extends PerpustakaanIntegrasiService {
  @override
  Future<List<DetailPeminjamanModel>> ambilDaftarPeminjamanTerintegrasi() async {
    return [
      DetailPeminjamanModel(
        id: 101,
        userId: 1,
        namaPeminjam: 'Nisa Rahmawati',
        nimPeminjam: '230660221023',
        emailPeminjam: 'nisa.mhs@unsap.ac.id',
        judulBuku: 'Rekayasa Perangkat Lunak Modern',
        status: StatusTransaksiPustaka.dipinjam,
      ),
    ];
  }
}

void main() {
  testWidgets('Alur terintegrasi daftar -> detail transaksi berdasarkan ID',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: HalamanDaftarPeminjaman(service: _FakePerpustakaanService()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('#101'), findsOneWidget);
    expect(find.textContaining('Nisa Rahmawati'), findsWidgets);

    await tester.tap(find.textContaining('#101'));
    await tester.pumpAndSettle();

    expect(find.text('Detail Transaksi #101'), findsOneWidget);
    expect(find.text('Lengkapi / Unggah Berkas Administrasi'), findsOneWidget);
  });
}

