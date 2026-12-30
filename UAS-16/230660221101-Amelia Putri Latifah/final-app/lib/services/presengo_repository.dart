import 'package:image_picker/image_picker.dart';
import '../models/pengajuan_presensi.dart';

abstract class PenyimpananTokenAman {
  Future<void> simpanToken(String token);
  Future<String?> bacaToken();
  Future<void> hapusToken();
}

class PenyimpananTokenMemori implements PenyimpananTokenAman {
  String? _token;

  @override
  Future<void> simpanToken(String token) async {
    _token = token.trim().isEmpty ? null : token.trim();
  }

  @override
  Future<String?> bacaToken() async => _token;

  @override
  Future<void> hapusToken() async {
    _token = null;
  }
}

class ValidasiPresensi {
  static final RegExp _polaEmail = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  static final RegExp _polaTanggal = RegExp(r'^\d{4}-\d{2}-\d{2}$');

  static String? wajibTeks(String? nilai, String label, {int maks = 100}) {
    final String bersih = (nilai ?? '').trim();
    if (bersih.isEmpty) {
      return '$label wajib diisi.';
    }
    if (bersih.length > maks) {
      return '$label maksimal $maks karakter.';
    }
    return null;
  }

  static String? email(String? nilai) {
    final String bersih = (nilai ?? '').trim();
    if (bersih.isEmpty) {
      return 'Email wajib diisi.';
    }
    if (bersih.length > 120) {
      return 'Email maksimal 120 karakter.';
    }
    if (!_polaEmail.hasMatch(bersih)) {
      return 'Format email tidak valid.';
    }
    return null;
  }

  static String? tanggal(String? nilai) {
    final String bersih = (nilai ?? '').trim();
    if (bersih.isEmpty) {
      return 'Tanggal wajib diisi.';
    }
    if (!_polaTanggal.hasMatch(bersih)) {
      return 'Format tanggal harus YYYY-MM-DD.';
    }
    final List<String> bagian = bersih.split('-');
    final int thn = int.parse(bagian[0]);
    final int bln = int.parse(bagian[1]);
    final int hri = int.parse(bagian[2]);
    final DateTime? parsed = DateTime.tryParse(bersih);
    if (parsed == null ||
        parsed.year != thn ||
        parsed.month != bln ||
        parsed.day != hri) {
      return 'Tanggal kalender tidak valid.';
    }
    return null;
  }

  static Future<String?> validasiFileLampiran(XFile file) async {
    const int maksBytes = 5 * 1024 * 1024;
    const List<String> ekstensiSah = ['.jpg', '.jpeg', '.png', '.webp'];
    final String namaLower = file.name.toLowerCase();
    final bool formatOk = ekstensiSah.any((e) => namaLower.endsWith(e)) ||
        (file.mimeType?.startsWith('image/') ?? false);
    if (!formatOk && namaLower.contains('.')) {
      return 'Format lampiran harus JPG, JPEG, PNG, atau WEBP.';
    }
    final int ukuran = await file.length();
    if (ukuran > maksBytes) {
      return 'Ukuran lampiran melebihi 5 MB.';
    }
    return null;
  }

  static String pesanErrorAman(int statusCode) {
    if (statusCode == 401) {
      return 'Sesi berakhir. Silakan masuk kembali.';
    }
    if (statusCode == 403) {
      return 'Akses ditolak untuk peran atau akun saat ini.';
    }
    if (statusCode >= 500) {
      return 'Layanan belum tersedia. Silakan coba lagi.';
    }
    return 'Permintaan gagal diproses (kode $statusCode).';
  }
}

class PresenGoRepository {
  PresenGoRepository({PenyimpananTokenAman? tokenStorage})
      : _tokenStorage = tokenStorage ?? PenyimpananTokenMemori();

  final PenyimpananTokenAman _tokenStorage;
  final List<PengajuanPresensi> _items = [
    const PengajuanPresensi(
      id: 'PG-101',
      judul: 'Rapat BPH Mingguan',
      pemohon: 'Amelia Putri Latifah',
      email: '230660221101@stundent.unsap.ac.id',
      ruang: 'Sekretariat Himsif',
      tanggal: '2026-12-19',
      waktuLabel: '10:00 WIB',
      status: StatusPengajuan.menunggu,
      statusKehadiran: StatusKehadiran.segera,
    ),
    const PengajuanPresensi(
      id: 'PG-102',
      judul: 'Rapat Koordinasi Program Kerja Himsif',
      pemohon: 'Raka Pratama',
      email: 'raka@organisasi.ac.id',
      ruang: 'Sekretariat Himsif',
      tanggal: '2026-12-20',
      waktuLabel: '13:30 - 15:00',
      status: StatusPengajuan.disetujui,
      statusKehadiran: StatusKehadiran.selesai,
    ),
  ];

  int _counter = 103;
  bool simulasiGagalMuat = false;

  Future<void> mulaiSesi() async {
    await _tokenStorage.simpanToken('session-final-placeholder');
  }

  Future<void> akhiriSesi() async {
    await _tokenStorage.hapusToken();
  }

  Future<bool> punyaSesiAktif() async {
    final String? token = await _tokenStorage.bacaToken();
    return token != null && token.isNotEmpty;
  }

  Future<List<PengajuanPresensi>> muatSemua() async {
    await Future<void>.delayed(const Duration(milliseconds: 180));
    if (simulasiGagalMuat) {
      throw Exception('Gagal memuat data pengajuan.');
    }
    return List<PengajuanPresensi>.unmodifiable(_items);
  }

  Future<PengajuanPresensi> tambahPengajuan({
    required String judul,
    required String pemohon,
    required String email,
    required String ruang,
    required String tanggal,
    String waktuLabel = '09:00 WIB',
    LampiranBukti? lampiran,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    final bool aktif = await punyaSesiAktif();
    if (!aktif) {
      throw StateError(ValidasiPresensi.pesanErrorAman(401));
    }

    final PengajuanPresensi baru = PengajuanPresensi(
      id: 'PG-${_counter++}',
      judul: judul.trim(),
      pemohon: pemohon.trim(),
      email: email.trim(),
      ruang: ruang.trim(),
      tanggal: tanggal.trim(),
      waktuLabel: waktuLabel.trim(),
      status: StatusPengajuan.menunggu,
      statusKehadiran: StatusKehadiran.segera,
      lampiran: lampiran,
    );
    _items.insert(0, baru);
    return baru;
  }

  Future<void> ubahStatus(String id, StatusPengajuan statusBaru) async {
    await Future<void>.delayed(const Duration(milliseconds: 120));
    final int idx = _items.indexWhere((item) => item.id == id);
    if (idx != -1) {
      _items[idx] = _items[idx].salinDengan(status: statusBaru);
    }
  }

  Future<void> toggleKehadiran(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 120));
    final int idx = _items.indexWhere((item) => item.id == id);
    if (idx != -1) {
      final StatusKehadiran berikutnya =
          _items[idx].statusKehadiran == StatusKehadiran.segera
              ? StatusKehadiran.selesai
              : StatusKehadiran.segera;
      _items[idx] = _items[idx].salinDengan(statusKehadiran: berikutnya);
    }
  }

  Future<void> simpanLampiranBukti(String id, LampiranBukti bukti) async {
    await Future<void>.delayed(const Duration(milliseconds: 120));
    final int idx = _items.indexWhere((item) => item.id == id);
    if (idx != -1) {
      _items[idx] = _items[idx].salinDengan(lampiran: bukti);
    }
  }

  Future<void> hapusItem(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 120));
    _items.removeWhere((item) => item.id == id);
  }
}