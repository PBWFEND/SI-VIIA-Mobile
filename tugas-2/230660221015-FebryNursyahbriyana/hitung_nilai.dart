// Nama: Feby Nursyahbriyana
// NIM: 230660221015

// Aturan predikat:
// >= 86 -> A
// 76 - 85 -> B
// 61 - 75 -> C
// < 61 -> Perlu perbaikan
String predikat(double nilai) {
  if (nilai >= 86) {
    return 'A';
  } else if (nilai >= 76) {
    return 'B';
  } else if (nilai >= 61) {
    return 'C';
  } else {
    return 'Perlu perbaikan';
  }
}

double hitungRataRata(List<Map<String, Object>> komponen) {
  if (komponen.isEmpty) return 0.0;

  double totalSkor = 0;
  for (var item in komponen) {
    // Mengambil nilai dari Map dan mengubahnya ke double agar aman saat dijumlahkan
    totalSkor += (item['skor'] as num).toDouble();
  }

  // Skor rata-rata = jumlah seluruh skor / jumlah komponen
  return totalSkor / komponen.length;
}

void main() {
  final String namaMk = 'Pemrograman Aplikasi Bergerak';

  // List berisi Map dengan minimal 5 komponen penilaian
  final List<Map<String, Object>> komponen = [
    {'nama': 'Tugas 1', 'bobot': 20, 'skor': 85},
    {'nama': 'Tugas 2', 'bobot': 20, 'skor': 90},
    {'nama': 'Praktikum', 'bobot': 25, 'skor': 88},
    {'nama': 'UTS', 'bobot': 15, 'skor': 80},
    {'nama': 'UAS', 'bobot': 20, 'skor': 95},
  ];

  print('=========================================');
  print('Mata Kuliah: $namaMk');
  print('=========================================');
  print('Daftar Komponen Penilaian:');

  // Menampilkan daftar komponen
  for (var i = 0; i < komponen.length; i++) {
    final item = komponen[i];
    print('${i + 1}. ${item['nama']} | Bobot: ${item['bobot']}% | Skor: ${item['skor']}');
  }

  // Menghitung rata-rata
  final double rataRata = hitungRataRata(komponen);
  print('\nRata-rata Skor: ${rataRata.toStringAsFixed(2)}');

  // Menentukan predikat akhir
  final String hasilPredikat = predikat(rataRata);
  print('Predikat Akhir: $hasilPredikat');
  print('=========================================');
}