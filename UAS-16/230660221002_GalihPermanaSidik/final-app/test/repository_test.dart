// Tugas 14 PAB: unit test LaporanRepository.
// Nama: Galih Permana Sidik | NIM 230660221002 | SI-VIIA
//
// Jalankan: flutter test test/repository_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:silapor_kampus/data/laporan_repository.dart';
import 'package:silapor_kampus/models/laporan.dart';
import 'package:silapor_kampus/services/sumber_data.dart';

import 'sumber_data_palsu.dart';

LaporanBaru _baru() => LaporanBaru(
      kategori: 'AC',
      lokasi: 'Ruang 6A',
      deskripsi: 'AC ruang 6A bocor',
      tanggalKejadian: DateTime(2026, 11, 20),
    );

void main() {
  test('muat mengisi daftar dari sumber', () async {
    final repo = LaporanRepository(
      SumberDataPalsu(data: [contohLaporan(1), contohLaporan(2)]),
    );
    await repo.muat();

    expect(repo.daftar.length, 2);
    expect(repo.pesanError, isNull);
    expect(repo.memuat, isFalse);
  });

  test('muat gagal menyimpan pesan error dan daftar tetap kosong', () async {
    final repo = LaporanRepository(SumberDataPalsu(gagal: true));
    await repo.muat();

    expect(repo.pesanError, isNotNull);
    expect(repo.daftar, isEmpty);
  });

  test('tambah menaruh laporan baru di urutan pertama berstatus menunggu',
      () async {
    final sumber = SumberDataPalsu(data: [contohLaporan(1)]);
    final repo = LaporanRepository(sumber);
    await repo.muat();

    final baru = await repo.tambah(_baru());

    expect(repo.daftar.first.id, baru.id);
    expect(repo.daftar.first.judul, 'AC di Ruang 6A');
    expect(repo.daftar.first.status, StatusLaporan.menunggu);
    expect(sumber.terkirim.length, 1);
  });

  test('id laporan baru unik walau ditambah berulang', () async {
    final repo = LaporanRepository(
      SumberDataPalsu(data: [contohLaporan(1), contohLaporan(2)]),
    );
    await repo.muat();

    final a = await repo.tambah(_baru());
    final b = await repo.tambah(_baru());

    final id = repo.daftar.map((l) => l.id).toList();
    expect(id.toSet().length, id.length);
    expect(a.id, isNot(b.id));
  });

  test('tambah gagal melempar ApiException dan tidak mengubah daftar',
      () async {
    final sumber = SumberDataPalsu(data: [contohLaporan(1)]);
    final repo = LaporanRepository(sumber);
    await repo.muat();
    sumber.gagal = true;

    await expectLater(repo.tambah(_baru()), throwsA(isA<ApiException>()));
    expect(repo.daftar.length, 1);
  });

  test('ubahStatus hanya mengubah satu laporan dan memberi tahu pendengar',
      () async {
    final repo = LaporanRepository(
      SumberDataPalsu(data: [contohLaporan(1), contohLaporan(2)]),
    );
    await repo.muat();
    var dipanggil = 0;
    repo.addListener(() => dipanggil++);

    repo.ubahStatus(2, StatusLaporan.selesai);

    expect(repo.cari(2)!.status, StatusLaporan.selesai);
    expect(repo.cari(1)!.status, StatusLaporan.menunggu);
    expect(dipanggil, 1);
  });

  test('status dan laporan lokal bertahan setelah muat ulang', () async {
    final repo = LaporanRepository(
      SumberDataPalsu(data: [contohLaporan(1), contohLaporan(2)]),
    );
    await repo.muat();
    repo.ubahStatus(1, StatusLaporan.diproses);
    final baru = await repo.tambah(_baru());

    await repo.muat(senyap: true);

    expect(repo.cari(1)!.status, StatusLaporan.diproses);
    expect(repo.cari(baru.id), isNotNull);
    expect(repo.daftar.length, 3);
  });

  test('jumlah menghitung per status', () async {
    final repo = LaporanRepository(
      SumberDataPalsu(data: [
        contohLaporan(1),
        contohLaporan(2, status: StatusLaporan.diproses),
        contohLaporan(3, status: StatusLaporan.diproses),
      ]),
    );
    await repo.muat();

    expect(repo.jumlah(), 3);
    expect(repo.jumlah(StatusLaporan.menunggu), 1);
    expect(repo.jumlah(StatusLaporan.diproses), 2);
    expect(repo.jumlah(StatusLaporan.selesai), 0);
  });

  test('cari mengembalikan null untuk id yang tidak ada', () async {
    final repo = LaporanRepository(SumberDataPalsu());
    await repo.muat();
    expect(repo.cari(999), isNull);
  });
}
