class SuratValidator {
  static String? validasiJudul(String? nilai) {
    if (nilai == null || nilai.trim().isEmpty) {
      return 'Judul surat wajib diisi';
    }

    if (nilai.trim().length > 100) {
      return 'Judul surat maksimal 100 karakter';
    }

    return null;
  }

  static String? validasiPengirim(String? nilai) {
    if (nilai == null || nilai.trim().isEmpty) {
      return 'Pengirim wajib diisi';
    }

    if (nilai.trim().length > 100) {
      return 'Nama pengirim maksimal 100 karakter';
    }

    return null;
  }

  static String? validasiStatus(
    String? nilai,
    List<String> pilihanStatus,
  ) {
    if (nilai == null || !pilihanStatus.contains(nilai)) {
      return 'Pilih status surat yang tersedia';
    }

    return null;
  }
}
