class PerpustakaanValidator {
  static const List<String> ekstensiDiizinkan = ['pdf', 'jpg', 'jpeg', 'png'];
  static const int batasMaksimalBytes = 5 * 1024 * 1024;

  static String? validasiNamaMahasiswa(String? nilai) {
    final teks = nilai?.trim() ?? '';
    if (teks.isEmpty) return 'Nama lengkap mahasiswa wajib diisi.';
    if (teks.length < 3) return 'Nama minimal terdiri dari 3 karakter.';
    if (teks.length > 60) return 'Nama maksimal 60 karakter.';
    return null;
  }

  static String? validasiNim(String? nilai) {
    final teks = (nilai ?? '').replaceAll(' ', '').trim();
    if (teks.isEmpty) return 'NIM wajib diisi.';
    if (!RegExp(r'^\d{12}$').hasMatch(teks)) {
      return 'NIM harus terdiri dari tepat 12 digit angka.';
    }
    return null;
  }

  static String? validasiEmail(String? nilai) {
    final teks = nilai?.trim() ?? '';
    if (teks.isEmpty) return 'Email wajib diisi.';
    if (!RegExp(r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(teks)) {
      return 'Format email tidak valid (contoh: nama@unsap.ac.id).';
    }
    return null;
  }

  static String? validasiLamaPinjam(String? nilai) {
    final teks = nilai?.trim() ?? '';
    final int? hari = int.tryParse(teks);
    if (hari == null || hari < 1 || hari > 14) {
      return 'Lama peminjaman harus antara 1 hingga 14 hari.';
    }
    return null;
  }

  static String? validasiBerkasLampiran({
    required String? namaFile,
    required String? ekstensi,
    required int? ukuranBytes,
  }) {
    final namaBersih = namaFile?.trim() ?? '';
    if (namaBersih.isEmpty || ukuranBytes == null) {
      return 'Berkas lampiran wajib dipilih.';
    }
    String ext = (ekstensi ?? '').trim().toLowerCase().replaceAll('.', '');
    if (ext.isEmpty && namaBersih.contains('.')) {
      ext = namaBersih.split('.').last.trim().toLowerCase();
    }
    if (!ekstensiDiizinkan.contains(ext)) {
      return 'Format .$ext tidak didukung (gunakan PDF, JPG, atau PNG).';
    }
    if (ukuranBytes <= 0) return 'Berkas kosong (0 Byte) tidak dapat diunggah.';
    if (ukuranBytes > batasMaksimalBytes) {
      return 'Ukuran file melebihi batas maksimal 5 MB.';
    }
    return null;
  }
}
