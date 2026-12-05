/// Aturan validasi client untuk form tambah buku SI RAKUS.
///
/// Validasi ini memberi feedback cepat di aplikasi. Backend tetap harus
/// memeriksa ulang aturan bisnis sebelum data disimpan secara nyata.
class ValidasiBuku {
  ValidasiBuku._();

  static String? teksWajib(
    String? nilai, {
    required String namaField,
    required int minimal,
    required int maksimal,
  }) {
    final teks = nilai?.trim() ?? '';
    if (teks.isEmpty) return '$namaField wajib diisi.';
    if (teks.length < minimal) {
      return '$namaField minimal $minimal karakter.';
    }
    if (teks.length > maksimal) {
      return '$namaField maksimal $maksimal karakter.';
    }
    return null;
  }

  static String? tahunTerbit(String? nilai) {
    final teks = nilai?.trim() ?? '';
    if (teks.isEmpty) return 'Tahun terbit wajib diisi.';
    final angka = int.tryParse(teks);
    if (angka == null) return 'Tahun terbit harus berupa bilangan bulat.';
    if (angka < 1000 || angka > 2100) {
      return 'Masukkan tahun antara 1000–2100.';
    }
    return null;
  }

  static String? jumlahStok(String? nilai) {
    final teks = nilai?.trim() ?? '';
    if (teks.isEmpty) return 'Jumlah stok wajib diisi.';
    final angka = int.tryParse(teks);
    if (angka == null) return 'Stok harus berupa bilangan bulat.';
    if (angka < 0 || angka > 9999) {
      return 'Stok harus berada pada rentang 0–9999.';
    }
    return null;
  }

  /// Barcode opsional. Karakter alfanumerik dan tanda hubung diizinkan
  /// agar ISBN maupun kode demo seperti DEMO-RAKUS-BOOK-001 dapat dipakai.
  static String? kodeBarcode(String? nilai) {
    final kode = nilai?.trim() ?? '';
    if (kode.isEmpty) return null;
    if (kode.length < 3 || kode.length > 40) {
      return 'Kode barcode harus berisi 3–40 karakter.';
    }
    if (!RegExp(r'^[A-Za-z0-9-]+$').hasMatch(kode)) {
      return 'Kode barcode hanya boleh berisi huruf, angka, dan tanda hubung.';
    }
    return null;
  }
}
