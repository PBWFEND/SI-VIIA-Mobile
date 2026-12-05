import 'package:image_picker/image_picker.dart';

class ItemPengajuanPresensi {
  final String nama;
  final String email;
  final String tanggal;
  final String? namaLampiran;

  const ItemPengajuanPresensi({
    required this.nama,
    required this.email,
    required this.tanggal,
    this.namaLampiran,
  });
}

abstract class PenyimpananTokenAman {
  Future<void> simpanToken(String token);
  Future<String?> bacaToken();
  Future<void> hapusToken();
}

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
      return 'Nama wajib diisi.';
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
      return 'Format email tidak valid.';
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
      return 'Tanggal kegiatan wajib diisi.';
    }
    if (!_polaTanggalIso.hasMatch(raw)) {
      return 'Format tanggal harus YYYY-MM-DD.';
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
    final DateTime normal = DateTime(tahun, bulan, hari);

    if (normal.isBefore(awal) || normal.isAfter(akhir)) {
      return 'Tanggal di luar rentang yang diizinkan.';
    }
    return null;
  }

  static Future<String?> validasiLampiranFoto(XFile? file) async {
    if (file == null) {
      return null;
    }
    const int maksBytes = 5 * 1024 * 1024;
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
      return 'Sesi tidak valid atau kedaluwarsa. Silakan masuk ulang.';
    }
    if (statusCode == 403) {
      return 'Akun tidak memiliki hak akses untuk tindakan ini.';
    }
    if (statusCode >= 500) {
      return 'Layanan server sedang bermasalah. Coba lagi nanti.';
    }
    return 'Permintaan gagal diproses (kode $statusCode).';
  }
}