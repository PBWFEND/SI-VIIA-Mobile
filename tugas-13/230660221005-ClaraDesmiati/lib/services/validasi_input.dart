class ValidasiInput {
  static String? nama(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Nama pelapor harus diisi';
    }
    if (value.trim().length < 3) {
      return 'Nama minimal 3 karakter';
    }
    if (value.trim().length > 50) {
      return 'Nama maksimal 50 karakter';
    }
    return null;
  }

  static String? alamat(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Alamat harus diisi';
    }
    if (value.trim().length < 5) {
      return 'Alamat minimal 5 karakter';
    }
    if (value.trim().length > 120) {
      return 'Alamat maksimal 120 karakter';
    }
    return null;
  }

  static String? keterangan(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Keterangan laporan harus diisi';
    }
    if (value.trim().length < 10) {
      return 'Keterangan minimal 10 karakter';
    }
    if (value.trim().length > 500) {
      return 'Keterangan maksimal 500 karakter';
    }
    return null;
  }
}
