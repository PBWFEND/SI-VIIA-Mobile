import 'package:image_picker/image_picker.dart';

/// Kontrak penyimpanan token aman (strategi: flutter_secure_storage pada produksi).
abstract class PenyimpananTokenAman {
  Future<void> simpanToken(String token);
  Future<String?> bacaToken();
  Future<void> hapusToken();
}

/// Implementasi memori sementara untuk keperluan simulasi/pengujian lokal tanpa kredensial nyata.
class PenyimpananTokenMemori implements PenyimpananTokenAman {
  String? _tokenSesi;

  @override
  Future<void> simpanToken(String token) async {
    _tokenSesi = token.trim();
  }

  @override
  Future<String?> bacaToken() async {
    return _tokenSesi;
  }

  @override
  Future<void> hapusToken() async {
    _tokenSesi = null;
  }
}

class ValidasiPresensiHelper {
  static final RegExp _polaEmail = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  static final RegExp _polaTanggalIso = RegExp(r'^\d{4}-\d{2}-\d{2}$');

  static String? validasiNama(String? nilai) {
    final String nama = (nilai ?? '').trim();
    if (nama.isEmpty) {
      return 'Nama wajib diisi (tidak boleh kosong atau hanya spasi).';
    }
    if (nama.length > 100) {
      return 'Nama maksimal 100 karakter.';
    }
    return null;
  }

  static String? validasiEmail(String? nilai) {
    final String email = (nilai ?? '').trim();
    if (email.isEmpty) {
      return 'Email wajib diisi.';
    }
    if (email.length > 120) {
      return 'Email maksimal 120 karakter.';
    }
    if (!_polaEmail.hasMatch(email)) {
      return 'Format email tidak valid (contoh: nama@organisasi.ac.id).';
    }
    return null;
  }

  static String? validasiTanggalKegiatan(
    String? nilai, {
    DateTime? batasAwal,
    DateTime? batasAkhir,
  }) {
    final String raw = (nilai ?? '').trim();
    if (raw.isEmpty) {
      return 'Tanggal kegiatan wajib diisi (format YYYY-MM-DD).';
    }
    if (!_polaTanggalIso.hasMatch(raw)) {
      return 'Format tanggal harus YYYY-MM-DD (contoh: 2026-12-05).';
    }

    final List<String> bagian = raw.split('-');
    final int tahun = int.parse(bagian[0]);
    final int bulan = int.parse(bagian[1]);
    final int hari = int.parse(bagian[2]);
    final DateTime? parsed = DateTime.tryParse(raw);

    if (parsed == null ||
        parsed.year != tahun ||
        parsed.month != bulan ||
        parsed.day != hari) {
      return 'Tanggal kalender tidak valid.';
    }

    final DateTime awal = batasAwal ?? DateTime(2025, 1, 1);
    final DateTime akhir = batasAkhir ?? DateTime(2027, 12, 31);
    final DateTime normalTanggal = DateTime(tahun, bulan, hari);

    if (normalTanggal.isBefore(awal) || normalTanggal.isAfter(akhir)) {
      return 'Tanggal harus berada dalam rentang ${awal.year}-${awal.month.toString().padLeft(2, '0')}-${awal.day.toString().padLeft(2, '0')} s.d. ${akhir.year}-${akhir.month.toString().padLeft(2, '0')}-${akhir.day.toString().padLeft(2, '0')}.';
    }
    return null;
  }

  static Future<String?> validasiLampiranFoto(XFile? file) async {
    if (file == null) {
      return null;
    }
    const int maksBytes = 5 * 1024 * 1024; // 5 MB
    const List<String> ekstensiSah = ['.jpg', '.jpeg', '.png', '.webp'];
    final String namaBawah = file.name.toLowerCase();

    final bool formatSah =
        ekstensiSah.any((ext) => namaBawah.endsWith(ext)) ||
            (file.mimeType?.startsWith('image/') ?? false);
    if (!formatSah && namaBawah.contains('.')) {
      return 'Format lampiran harus JPG, JPEG, PNG, atau WEBP.';
    }

    final int ukuran = await file.length();
    if (ukuran > maksBytes) {
      return 'Ukuran lampiran melebihi batas 5 MB.';
    }
    return null;
  }

  static String pesanErrorHttpAman(int statusCode) {
    if (statusCode == 401) {
      return 'Sesi tidak valid atau telah berakhir. Silakan masuk kembali.';
    }
    if (statusCode == 403) {
      return 'Akun tidak memiliki hak akses untuk melakukan aksi ini.';
    }
    if (statusCode >= 500) {
      return 'Layanan server sedang mengalami gangguan. Coba beberapa saat lagi.';
    }
    return 'Permintaan tidak dapat diproses (kode status: $statusCode).';
  }
}