// hitung_nilai.dart
// Tugas 2 — Modul Hitung Nilai
// Nama  : Aqsal Susandi Putra
// NIM   : 230660221107
// Skema : Penilaian kedisiplinan kehadiran pekerja (domain: absensi Perum DAMRI)
//
// Bantuan: Claude — menyusun kerangka kode dan komentar; kode telah dijalankan
//          dan dipahami oleh penulis.

// Nilai yang tetap sejak awal memakai const.
const String namaMataKuliah = 'Pemrograman Aplikasi Bergerak';
const String namaSkema =
    'Penilaian Kedisiplinan Kehadiran Pekerja (Absensi Perum DAMRI)';
const int totalBobotSeharusnya = 100;

// Menghitung rata-rata skor seluruh komponen:
// jumlah seluruh skor dibagi jumlah komponen.
// Karena total bobot 100 dan ada 5 komponen, rata-rata maksimum adalah 20.
double hitungRataRata(List<Map<String, Object>> komponen) {
  if (komponen.isEmpty) return 0.0; // hindari pembagian dengan nol

  var totalSkor = 0; // var, karena nilainya berubah selama perulangan
  for (final item in komponen) {
    totalSkor += item['skor'] as int; // nilai Map bertipe Object, perlu cast
  }
  return totalSkor / komponen.length; // int / int selalu menghasilkan double
}

// Aturan predikat (skala rata-rata skor, maksimum 20):
//   nilai >= 17.0            -> A (Sangat disiplin)    (>= 85% dari maksimum)
//   15.0 <= nilai < 17.0     -> B (Disiplin)           (75% sampai < 85%)
//   12.0 <= nilai < 15.0     -> C (Cukup disiplin)     (60% sampai < 75%)
//   nilai < 12.0             -> Perlu pembinaan        (< 60%)
// Cabang else menangkap seluruh nilai lainnya, sehingga tidak ada nilai
// yang tidak tercakup.
String predikat(double nilai) {
  if (nilai >= 17.0) {
    return 'A (Sangat disiplin)';
  } else if (nilai >= 15.0) {
    return 'B (Disiplin)';
  } else if (nilai >= 12.0) {
    return 'C (Cukup disiplin)';
  } else {
    return 'Perlu pembinaan';
  }
}

void main() {
  // Setiap Map memakai kunci yang konsisten: nama, bobot, skor.
  // Skor maksimal sama dengan bobot; total bobot seluruh komponen = 100.
  final List<Map<String, Object>> komponen = [
    {'nama': 'Kehadiran', 'bobot': 30, 'skor': 26},
    {'nama': 'Ketepatan absen masuk', 'bobot': 25, 'skor': 20},
    {'nama': 'Ketepatan absen pulang', 'bobot': 15, 'skor': 12},
    {'nama': 'Kelengkapan catatan absen', 'bobot': 15, 'skor': 11},
    {'nama': 'Kepatuhan prosedur izin', 'bobot': 15, 'skor': 12},
  ];

  // 1. Nama mata kuliah
  print('Mata Kuliah : $namaMataKuliah');
  print('Skema       : $namaSkema');
  print('');

  // 2. Daftar komponen (satu baris per komponen)
  print('Daftar komponen:');
  var totalBobot = 0;
  for (final (i, item) in komponen.indexed) {
    final nama = item['nama'] as String;
    final bobot = item['bobot'] as int;
    final skor = item['skor'] as int;
    totalBobot += bobot;
    print(
      '${i + 1}. ${nama.padRight(26)} '
      'bobot: ${bobot.toString().padLeft(3)}  '
      'skor: ${skor.toString().padLeft(3)}',
    );
  }
  final statusBobot = totalBobot == totalBobotSeharusnya
      ? 'valid'
      : 'tidak valid (harus $totalBobotSeharusnya)';
  print('Total bobot : $totalBobot ($statusBobot)');
  print('');

  // 3. Rata-rata skor seluruh komponen
  final rataRata = hitungRataRata(komponen);
  final maksRataRata = totalBobot / komponen.length;
  print(
    'Rata-rata skor : ${rataRata.toStringAsFixed(1)} '
    '(maksimum ${maksRataRata.toStringAsFixed(1)})',
  );

  // 4. Predikat akhir berdasarkan rata-rata
  print('Predikat akhir : ${predikat(rataRata)}');
}
