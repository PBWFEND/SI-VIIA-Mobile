class PerpustakaanValidator {
  static const List<String> ekstensiDiizinkan = ['pdf', 'jpg', 'jpeg', 'png'];
  static const int batasMaksimalBytes = 5 * 1024 * 1024; // 5 MB

  /// 1. Validator Nama Lengkap Mahasiswa (wajib, 3-60 karakter, huruf & tanda baca nama)
  static String? validasiNamaMahasiswa(String? nilai) {
    final teks = nilai?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Nama lengkap mahasiswa wajib diisi.';
    }
    if (teks.length < 3) {
      return 'Nama mahasiswa minimal terdiri dari 3 karakter.';
    }
    if (teks.length > 60) {
      return 'Nama mahasiswa maksimal 60 karakter.';
    }
    final polaNama = RegExp(r"^[a-zA-Z\s.,']+$");
    if (!polaNama.hasMatch(teks)) {
      return 'Nama hanya boleh berisi huruf, spasi, titik, atau koma.';
    }
    return null;
  }

  /// 2. Validator NIM Mahasiswa (12 digit angka, toleran terhadap spasi pemisah)
  static String? validasiNim(String? nilai) {
    final teks = (nilai ?? '').replaceAll(' ', '').trim();
    if (teks.isEmpty) {
      return 'NIM wajib diisi.';
    }
    final polaNim = RegExp(r'^\d{12}$');
    if (!polaNim.hasMatch(teks)) {
      return 'Format NIM tidak valid. Masukkan tepat 12 digit angka.';
    }
    return null;
  }

  /// 3. Validator Email Mahasiswa
  static String? validasiEmail(String? nilai) {
    final teks = nilai?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Email wajib diisi.';
    }
    if (teks.length > 100) {
      return 'Panjang email maksimal 100 karakter.';
    }
    final polaEmail = RegExp(r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!polaEmail.hasMatch(teks)) {
      return 'Format email tidak valid (contoh: nama@kampus.ac.id).';
    }
    return null;
  }

  /// 4. Validator Lama Peminjaman Buku (rentang 1-14 hari)
  static String? validasiLamaPinjam(String? nilai) {
    final teks = nilai?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Lama peminjaman wajib diisi.';
    }
    final int? hari = int.tryParse(teks);
    if (hari == null) {
      return 'Lama peminjaman harus berupa angka bulat.';
    }
    if (hari < 1 || hari > 14) {
      return 'Lama peminjaman harus berada pada rentang 1 hingga 14 hari.';
    }
    return null;
  }

  /// 5. Validator Berkas Lampiran (Sudah diperbaiki: trim & lowercase ekstensi serta fallback dari namaFile)
  static String? validasiBerkasLampiran({
    required String? namaFile,
    required String? ekstensi,
    required int? ukuranBytes,
  }) {
    final namaBersih = namaFile?.trim() ?? '';
    if (namaBersih.isEmpty || ukuranBytes == null) {
      return 'Berkas lampiran (KTM / Bebas Pustaka) wajib dipilih.';
    }

    // Ambil ekstensi dari parameter, atau ekstrak otomatis dari namaFile jika parameter kosong
    String extBersih = (ekstensi ?? '').trim().toLowerCase().replaceAll('.', '');
    if (extBersih.isEmpty && namaBersih.contains('.')) {
      extBersih = namaBersih.split('.').last.trim().toLowerCase();
    }

    if (!ekstensiDiizinkan.contains(extBersih)) {
      return 'Format file .$extBersih tidak didukung. Gunakan PDF, JPG, atau PNG.';
    }
    if (ukuranBytes <= 0) {
      return 'Berkas kosong (0 Byte) tidak dapat diunggah.';
    }
    if (ukuranBytes > batasMaksimalBytes) {
      final ukuranMb = (ukuranBytes / (1024 * 1024)).toStringAsFixed(2);
      return 'Ukuran file ($ukuranMb MB) melebihi batas maksimal 5 MB.';
    }
    return null;
  }
}