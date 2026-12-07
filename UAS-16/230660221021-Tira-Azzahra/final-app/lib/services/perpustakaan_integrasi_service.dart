import '../models/pengajuan_buku_model.dart';

class PerpustakaanIntegrasiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  String? _tokenSesiAktif = 'session_230660221021_active';

  final List _daftarData = [
    const PengajuanBuku(
      id: 'PMJ-2026-001',
      namaMahasiswa: 'Tira Azzahra',
      nim: '230660221021',
      email: '230660221021@student.unsap.ac.id',
      judulBuku: 'Rekayasa Perangkat Lunak Berorientasi Objek',
      kodeBuku: 'RPL-101',
      durasiHari: 7,
      tanggalPengajuan: '15 Des 2026',
      ukuranLampiranMb: 1.4,
      status: StatusPengajuan.disetujui,
    ),
    const PengajuanBuku(
      id: 'PMJ-2026-002',
      namaMahasiswa: 'Nisa Rahmawati',
      nim: '230660221023',
      email: '230660221023@student.unsap.ac.id',
      judulBuku: 'Tata Kelola Teknologi Informasi (COBIT)',
      kodeBuku: 'TKTI-204',
      durasiHari: 10,
      tanggalPengajuan: '16 Des 2026',
      ukuranLampiranMb: 2.1,
      status: StatusPengajuan.menunggu,
    ),
  ];

  bool isEndpointAman(String url) {
    final uri = Uri.tryParse(url);
    return uri != null && uri.scheme == 'https';
  }

  bool get punyaSesiAktif =>
      _tokenSesiAktif != null && _tokenSesiAktif!.isNotEmpty;

  void aktifkanSesi(String nim) {
    _tokenSesiAktif = 'session_${nim}_${DateTime.now().millisecondsSinceEpoch}';
  }

  void logout() {
    _tokenSesiAktif = null;
  }

  Future ambilSemuaPengajuan({bool simulasiGagal = false}) async {
    await Future.delayed(const Duration(milliseconds: 250));
    if (simulasiGagal) {
      throw Exception(
        'Gagal terhubung ke server perpustakaan. Periksa koneksi lalu coba lagi.',
      );
    }
    return List.from(_daftarData);
  }

  PengajuanBuku? cariBerdasarkanId(String id) {
    for (final item in _daftarData) {
      if (item is PengajuanBuku && item.id == id) {
        return item;
      }
    }
    return null;
  }

  Future tambahPengajuan({
    required String namaMahasiswa,
    required String nim,
    required String email,
    required String judulBuku,
    required String kodeBuku,
    required int durasiHari,
    required double ukuranLampiranMb,
  }) async {
    if (!isEndpointAman('$baseUrl/posts')) {
      throw Exception('Koneksi ditolak: endpoint wajib HTTPS.');
    }
    if (!punyaSesiAktif) {
      throw Exception(
        'Sesi akses tidak ditemukan (HTTP 401). Aktifkan sesi terlebih dahulu.',
      );
    }

    await Future.delayed(const Duration(milliseconds: 300));

    final nomorUrut = (_daftarData.length + 1).toString().padLeft(3, '0');
    final pengajuanBaru = PengajuanBuku(
      id: 'PMJ-2026-$nomorUrut-${DateTime.now().millisecond}',
      namaMahasiswa: namaMahasiswa.trim(),
      nim: nim.trim(),
      email: email.trim(),
      judulBuku: judulBuku.trim(),
      kodeBuku: kodeBuku.trim().toUpperCase(),
      durasiHari: durasiHari,
      tanggalPengajuan: '16 Des 2026',
      ukuranLampiranMb: ukuranLampiranMb,
      status: StatusPengajuan.menunggu,
    );

    _daftarData.insert(0, pengajuanBaru);
    return pengajuanBaru;
  }

  Future ubahStatus(String id, StatusPengajuan statusBaru) async {
    await Future.delayed(const Duration(milliseconds: 150));
    final indeks = _daftarData.indexWhere(
      (item) => item is PengajuanBuku && item.id == id,
    );
    if (indeks == -1) {
      throw Exception('Data pengajuan dengan ID $id tidak ditemukan.');
    }
    final lama = _daftarData[indeks] as PengajuanBuku;
    final diperbarui = lama.copyWith(status: statusBaru);
    _daftarData[indeks] = diperbarui;
    return diperbarui;
  }

  Future hapusPengajuan(String id) async {
    await Future.delayed(const Duration(milliseconds: 150));
    _daftarData.removeWhere((item) => item is PengajuanBuku && item.id == id);
  }
}