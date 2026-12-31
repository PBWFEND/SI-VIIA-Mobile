// Bantuan: ChatGPT — Menyusun struktur List<Map> dan fungsi perhitungan rata-rata

void main() {
  // 1. Deklarasi List<Map<String, Object>> berisi 5 komponen penilaian
  final List<Map<String, Object>> komponenPenilaian = [
    {'nama': 'Analisis Kebutuhan', 'bobot': 20, 'skor': 18},
    {'nama': 'Desain UI/UX', 'bobot': 20, 'skor': 19},
    {'nama': 'Implementasi Kode', 'bobot': 30, 'skor': 28},
    {'nama': 'Testing & Debugging', 'bobot': 15, 'skor': 14},
    {'nama': 'Dokumentasi', 'bobot': 15, 'skor': 15},
  ];

  // 2. Tampilkan nama mata kuliah
  print('=========================================');
  print('Mata Kuliah: Pengembangan Aplikasi RuangKita');
  print('=========================================');
  
  // 3. Tampilkan daftar komponen beserta bobot dan skornya
  print('Daftar Komponen Penilaian:');
  int totalBobot = 0;
  for (var i = 0; i < komponenPenilaian.length; i++) {
    final item = komponenPenilaian[i];
    print('${i + 1}. ${item['nama']} | Bobot: ${item['bobot']}% | Skor: ${item['skor']}');
    totalBobot += item['bobot'] as int;
  }
  print('\nTotal Bobot Keseluruhan: $totalBobot%');

  // 4. Hitung rata-rata dan tampilkan
  final rataRata = hitungRataRata(komponenPenilaian);
  print('Rata-rata Skor: ${rataRata.toStringAsFixed(2)}');
  
  // 5. Tampilkan predikat akhir
  print('Predikat Akhir: ${predikat(rataRata)}');
  print('=========================================');
}

// Fungsi menghitung rata-rata
double hitungRataRata(List<Map<String, Object>> komponen) {
  int totalSkor = 0;
  for (var item in komponen) {
    totalSkor += item['skor'] as int;
  }
  // Skor rata-rata = jumlah seluruh skor / jumlah komponen
  return totalSkor / komponen.length;
}

// Aturan predikat:
// >= 86 -> A
// 76 - 85.9 -> B
// 61 - 75.9 -> C
// < 61 -> Perlu perbaikan
String predikat(double nilai) {
  if (nilai >= 86) return 'A';
  if (nilai >= 76) return 'B';
  if (nilai >= 61) return 'C';
  return 'Perlu perbaikan';
}