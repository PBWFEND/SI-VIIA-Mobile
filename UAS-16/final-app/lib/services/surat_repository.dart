import 'package:flutter/foundation.dart';

import '../models/surat_masuk.dart';

class SuratRepository extends ChangeNotifier {
  SuratRepository._internal();

  static final SuratRepository instance =
      SuratRepository._internal();

  final List<SuratMasuk> _daftarSurat = [
    SuratMasuk(
      id: '1',
      judul: 'Undangan Rapat UKM',
      pengirim: 'BEM Fakultas',
      status: 'Belum diperiksa',
    ),
    SuratMasuk(
      id: '2',
      judul: 'Permohonan Kerja Sama',
      pengirim: 'Himpunan Mahasiswa',
      status: 'Sudah diperiksa',
    ),
    SuratMasuk(
      id: '3',
      judul: 'Pemberitahuan Kegiatan',
      pengirim: 'Fakultas',
      status: 'Belum diperiksa',
    ),
    SuratMasuk(
      id: '4',
      judul: 'Undangan Seminar',
      pengirim: 'UKM Mahasiswa',
      status: 'Sudah diperiksa',
    ),
  ];

  List<SuratMasuk> get daftarSurat =>
      List.unmodifiable(_daftarSurat);

  void tambahSurat(SuratMasuk surat) {
    _daftarSurat.add(surat);
    notifyListeners();
  }

  void ubahSurat(SuratMasuk surat) {
    final index = _daftarSurat.indexWhere(
      (item) => item.id == surat.id,
    );

    if (index != -1) {
      _daftarSurat[index] = surat;
      notifyListeners();
    }
  }

  void hapusSurat(String id) {
    _daftarSurat.removeWhere(
      (item) => item.id == id,
    );
    notifyListeners();
  }
}