import 'package:flutter_test/flutter_test.dart';
import 'package:si_faskam_app/service-api.dart';

void main() {
  test('BUG01 - Lokasi dan deskripsi harus tetap sama setelah konversi JSON',
      () {
    const pengaduanAwal = Pengaduan(
      id: 0,
      kategori: 'Fasilitas Kelas',
      lokasi: 'Ruang Kelas 1',
      deskripsi: 'Proyektor tidak dapat digunakan',
      status: 'Menunggu',
    );

    final json = pengaduanAwal.toJson();
    final hasil = Pengaduan.fromJson(json);

    expect(hasil.kategori, 'Fasilitas Kelas');
    expect(hasil.lokasi, 'Ruang Kelas 1');
    expect(hasil.deskripsi, 'Proyektor tidak dapat digunakan');
  });
}
