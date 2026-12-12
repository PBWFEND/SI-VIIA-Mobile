// Tugas 14 PAB: repository, satu-satunya sumber kebenaran untuk layar.
// Nama: Galih Permana Sidik | NIM 230660221002 | SI-VIIA
//
// Daftar, detail, dan form membaca dari repository ini. Ketika status diubah di
// detail atau laporan ditambah dari form, semua layar yang mendengarkan ikut
// diperbarui lewat ChangeNotifier.
//
// Dua hal yang disimpan secara lokal karena JSONPlaceholder tidak menyimpan
// apa pun: laporan yang dibuat pengguna, dan status yang diubah pengguna.
// Keduanya digabung kembali setiap kali daftar dimuat ulang, supaya tarik
// segarkan tidak menghapus pekerjaan pengguna. Id laporan baru dibuat lokal
// (id terbesar + 1) karena server selalu membalas id 101.
//
// Bantuan: Claude, merancang penggabungan data server dan data lokal.

import 'package:flutter/foundation.dart';

import '../models/laporan.dart';
import '../services/sumber_data.dart';

class LaporanRepository extends ChangeNotifier {
  LaporanRepository(this._sumber);

  final SumberData _sumber;

  List<Laporan> _dariServer = const [];
  final List<Laporan> _dibuatLokal = [];
  final Map<int, StatusLaporan> _statusLokal = {};

  bool _memuat = false;
  String? _pesanError;

  bool get memuat => _memuat;
  String? get pesanError => _pesanError;

  List<Laporan> get daftar {
    return List.unmodifiable([
      for (final l in [..._dibuatLokal, ..._dariServer])
        _statusLokal.containsKey(l.id)
            ? l.salinDengan(status: _statusLokal[l.id])
            : l,
    ]);
  }

  Laporan? cari(int id) {
    for (final l in daftar) {
      if (l.id == id) return l;
    }
    return null;
  }

  int jumlah([StatusLaporan? status]) {
    final semua = daftar;
    if (status == null) return semua.length;
    return semua.where((l) => l.status == status).length;
  }

  Future<void> muat({bool senyap = false}) async {
    if (_memuat) return;
    if (!senyap) {
      _memuat = true;
      _pesanError = null;
      notifyListeners();
    }
    try {
      _dariServer = await _sumber.ambilDaftar();
      _pesanError = null;
    } on ApiException catch (e) {
      _pesanError = e.pesan;
    } finally {
      _memuat = false;
      notifyListeners();
    }
  }

  /// Mengirim laporan baru. Bila sumber gagal, ApiException diteruskan ke
  /// pemanggil dan daftar tidak berubah.
  Future<Laporan> tambah(LaporanBaru baru, {String namaPelapor = 'Anda'}) async {
    await _sumber.kirim(baru);
    final laporan = Laporan(
      id: _idBerikut(),
      judul: baru.judul,
      deskripsi: baru.deskripsi,
      namaPelapor: namaPelapor,
      status: StatusLaporan.menunggu,
      tanggalKejadian: baru.tanggalKejadian,
      emailKontak: baru.email,
      foto: baru.fotoBytes,
    );
    _dibuatLokal.insert(0, laporan);
    notifyListeners();
    return laporan;
  }

  void ubahStatus(int id, StatusLaporan status) {
    _statusLokal[id] = status;
    notifyListeners();
  }

  int _idBerikut() {
    var terbesar = 0;
    for (final l in [..._dibuatLokal, ..._dariServer]) {
      if (l.id > terbesar) terbesar = l.id;
    }
    return terbesar + 1;
  }
}
