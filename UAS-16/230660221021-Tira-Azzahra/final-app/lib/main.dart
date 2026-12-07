import 'package:flutter/material.dart';
import 'models/pengajuan_buku_model.dart';
import 'services/perpustakaan_integrasi_service.dart';
import 'validators/pengajuan_validator.dart';

void main() {
  runApp(const SiPerpustakaanReleaseApp());
}

class SiPerpustakaanReleaseApp extends StatelessWidget {
  const SiPerpustakaanReleaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    final skemaWarna = ColorScheme.fromSeed(
      seedColor: const Color(0xFF1E40AF),
      brightness: Brightness.light,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SI Perpustakaan Kampus (v1.0.0)',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: skemaWarna,
        scaffoldBackgroundColor: skemaWarna.surface,
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(color: skemaWarna.outlineVariant),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            minimumSize: const Size(48, 48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(48, 48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      home: const HalamanUtamaPerpustakaan(),
    );
  }
}

class HalamanUtamaPerpustakaan extends StatefulWidget {
  const HalamanUtamaPerpustakaan({super.key});

  @override
  State<HalamanUtamaPerpustakaan> createState() =>
      _HalamanUtamaPerpustakaanState();
}

class _HalamanUtamaPerpustakaanState extends State<HalamanUtamaPerpustakaan> {
  final _service = PerpustakaanIntegrasiService();

  List _semuaPengajuan = [];
  StatusPengajuan? _filterStatus;
  String? _idTerpilih;
  bool _sedangMemuat = true;
  String? _pesanError;
  bool _simulasiGagal = false;

  @override
  void initState() {
    super.initState();
    _muatData();
  }

  Future _muatData() async {
    setState(() {
      _sedangMemuat = true;
      _pesanError = null;
    });

    try {
      final hasil = await _service.ambilSemuaPengajuan(
        simulasiGagal: _simulasiGagal,
      );
      if (!mounted) return;
      setState(() {
        _semuaPengajuan = hasil;
        _sedangMemuat = false;
        if (_semuaPengajuan.isNotEmpty &&
            (_idTerpilih == null ||
                _service.cariBerdasarkanId(_idTerpilih!) == null)) {
          _idTerpilih = (_semuaPengajuan.first as PengajuanBuku).id;
        }
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _sedangMemuat = false;
        _pesanError = e.toString().replaceFirst('Exception: ', '');
      });
    }
  }

  List get _daftarTersaring {
    if (_filterStatus == null) return _semuaPengajuan;
    return _semuaPengajuan
        .where((item) => item is PengajuanBuku && item.status == _filterStatus)
        .toList();
  }

  Future _bukaFormTambah() async {
    final pengajuanBaru = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => HalamanFormPengajuan(service: _service),
      ),
    );

    if (pengajuanBaru is PengajuanBuku) {
      await _muatData();
      if (!mounted) return;
      setState(() {
        _idTerpilih = pengajuanBaru.id;
        _filterStatus = null;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Pengajuan "${pengajuanBaru.judulBuku}" berhasil ditambahkan.',
          ),
        ),
      );
    }
  }

  Future _ubahStatusItem(String id, StatusPengajuan statusBaru) async {
    await _service.ubahStatus(id, statusBaru);
    await _muatData();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Status diperbarui menjadi ${statusBaru.label}.'),
      ),
    );
  }

  Future _hapusItem(PengajuanBuku item) async {
    final konfirmasi = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Pengajuan?'),
        content: Text(
          'Pengajuan buku "${item.judulBuku}" (${item.id}) akan dihapus dari daftar.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (konfirmasi != true) return;

    await _service.hapusPengajuan(item.id);
    if (_idTerpilih == item.id) {
      _idTerpilih = null;
    }
    await _muatData();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Data pengajuan berhasil dihapus.')),
    );
  }

  Color _warnaStatus(StatusPengajuan status, ColorScheme scheme) {
    switch (status) {
      case StatusPengajuan.menunggu:
        return scheme.tertiaryContainer;
      case StatusPengajuan.disetujui:
        return scheme.secondaryContainer;
      case StatusPengajuan.ditolak:
        return scheme.errorContainer;
    }
  }

  Color _warnaTeksStatus(StatusPengajuan status, ColorScheme scheme) {
    switch (status) {
      case StatusPengajuan.menunggu:
        return scheme.onTertiaryContainer;
      case StatusPengajuan.disetujui:
        return scheme.onSecondaryContainer;
      case StatusPengajuan.ditolak:
        return scheme.onErrorContainer;
    }
  }

  Widget _bangunBilanganFilter(ColorScheme scheme) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        ChoiceChip(
          label: const Text('Semua'),
          selected: _filterStatus == null,
          onSelected: (_) => setState(() => _filterStatus = null),
        ),
        ...StatusPengajuan.values.map(
          (status) => ChoiceChip(
            label: Text(status.label),
            selected: _filterStatus == status,
            onSelected: (_) => setState(() => _filterStatus = status),
          ),
        ),
      ],
    );
  }

  Widget _bangunKartuRingkasanSesi(ColorScheme scheme) {
    final aktif = _service.punyaSesiAktif;
    return Card(
      color: scheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Icon(
              aktif ? Icons.verified_user : Icons.lock_outline,
              color: aktif ? scheme.primary : scheme.error,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                aktif
                    ? 'Sesi Mahasiswa Aktif (HTTPS Ready)'
                    : 'Sesi Belum Login (HTTP 401 saat kirim)',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  if (aktif) {
                    _service.logout();
                  } else {
                    _service.aktifkanSesi('230660221021');
                  }
                });
              },
              child: Text(aktif ? 'Logout' : 'Aktifkan Sesi'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bangunDetailKartu(PengajuanBuku item, ColorScheme scheme) {
    return Card(
      key: const Key('panel_detail_pengajuan'),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Detail Pengajuan (${item.id})',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _warnaStatus(item.status, scheme),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    item.status.label,
                    style: TextStyle(
                      color: _warnaTeksStatus(item.status, scheme),
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            Text(
              item.judulBuku,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 8),
            Text('Kode Buku: ${item.kodeBuku}'),
            Text('Pemohon: ${item.namaMahasiswa} (${item.nim})'),
            Text('Email: ${item.email}'),
            Text('Durasi Pinjam: ${item.durasiHari} hari • ${item.tanggalPengajuan}'),
            Text('Lampiran Kondisi Buku: ${item.ukuranLampiranMb.toStringAsFixed(1)} MB'),
            const SizedBox(height: 16),
            Text(
              'Perbarui Status Verifikasi:',
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton.icon(
                  key: const Key('btn_setujui_status'),
                  onPressed: item.status == StatusPengajuan.disetujui
                      ? null
                      : () =>
                          _ubahStatusItem(item.id, StatusPengajuan.disetujui),
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Setujui'),
                ),
                OutlinedButton.icon(
                  key: const Key('btn_tolak_status'),
                  onPressed: item.status == StatusPengajuan.ditolak
                      ? null
                      : () => _ubahStatusItem(item.id, StatusPengajuan.ditolak),
                  icon: const Icon(Icons.cancel_outlined),
                  label: const Text('Tolak'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _bangunDaftarPanel(ColorScheme scheme, bool layarLebar) {
    final items = _daftarTersaring;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _bangunKartuRingkasanSesi(scheme),
        const SizedBox(height: 12),
        _bangunBilanganFilter(scheme),
        const SizedBox(height: 12),
        if (_sedangMemuat)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 32),
            child: Column(
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 12),
                Text('Memuat daftar pengajuan buku...'),
              ],
            ),
          )
        else if (_pesanError != null)
          Card(
            color: scheme.errorContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Terjadi Kendala Koneksi',
                    style: TextStyle(
                      color: scheme.onErrorContainer,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _pesanError!,
                    style: TextStyle(color: scheme.onErrorContainer),
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: () {
                      _simulasiGagal = false;
                      _muatData();
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('Coba Lagi'),
                  ),
                ],
              ),
            ),
          )
        else if (items.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Icon(Icons.inbox_outlined, size: 40, color: scheme.outline),
                  const SizedBox(height: 8),
                  const Text(
                    'Tidak ada data pengajuan pada filter ini.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: () => setState(() => _filterStatus = null),
                    child: const Text('Tampilkan Semua Data'),
                  ),
                ],
              ),
            ),
          )
        else
          ...items.map((raw) {
            final item = raw as PengajuanBuku;
            final terpilih = item.id == _idTerpilih;
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              color: terpilih ? scheme.primaryContainer.withValues(alpha: 0.35) : null,
              child: ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                title: Text(
                  item.judulBuku,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    '${item.namaMahasiswa} (${item.nim}) • ${item.status.label}',
                  ),
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  tooltip: 'Hapus Pengajuan ${item.id}',
                  constraints:
                      const BoxConstraints(minWidth: 48, minHeight: 48),
                  onPressed: () => _hapusItem(item),
                ),
                onTap: () {
                  setState(() => _idTerpilih = item.id);
                  if (!layarLebar) {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      builder: (_) => Padding(
                        padding: const EdgeInsets.all(16),
                        child: SingleChildScrollView(
                          child: _bangunDetailKartu(
                            _service.cariBerdasarkanId(item.id) ?? item,
                            scheme,
                          ),
                        ),
                      ),
                    );
                  }
                },
              ),
            );
          }),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('SI Perpustakaan Kampus'),
        actions: [
          IconButton(
            tooltip: 'Simulasi Error Koneksi',
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            onPressed: () {
              _simulasiGagal = !_simulasiGagal;
              _muatData();
            },
            icon: Icon(
              _simulasiGagal ? Icons.wifi_off : Icons.wifi,
            ),
          ),
          IconButton(
            tooltip: 'Muat Ulang Data',
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            onPressed: _muatData,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('fab_tambah_pengajuan'),
        onPressed: _bukaFormTambah,
        icon: const Icon(Icons.add),
        label: const Text('Ajukan Pinjam'),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final layarLebar = constraints.maxWidth >= 720;
          final itemTerpilih = _idTerpilih != null
              ? _service.cariBerdasarkanId(_idTerpilih!)
              : null;

          if (!layarLebar) {
            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 88),
              children: [
                _bangunDaftarPanel(scheme, false),
              ],
            );
          }

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1120),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 5,
                      child: SingleChildScrollView(
                        child: _bangunDaftarPanel(scheme, true),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 4,
                      child: itemTerpilih != null
                          ? _bangunDetailKartu(itemTerpilih, scheme)
                          : const Card(
                              child: Padding(
                                padding: EdgeInsets.all(24),
                                child: Text(
                                  'Pilih salah satu pengajuan di sebelah kiri untuk melihat detail.',
                                ),
                              ),
                            ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class HalamanFormPengajuan extends StatefulWidget {
  const HalamanFormPengajuan({super.key, required this.service});

  final PerpustakaanIntegrasiService service;

  @override
  State<HalamanFormPengajuan> createState() => _HalamanFormPengajuanState();
}

class _HalamanFormPengajuanState extends State<HalamanFormPengajuan> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _nimController = TextEditingController();
  final _emailController = TextEditingController();
  final _judulController = TextEditingController();
  final _kodeController = TextEditingController();
  final _durasiController = TextEditingController(text: '7');

  double _ukuranLampiranMb = 1.6;
  bool _sedangMenyimpan = false;
  String? _pesanGagal;

  @override
  void dispose() {
    _namaController.dispose();
    _nimController.dispose();
    _emailController.dispose();
    _judulController.dispose();
    _kodeController.dispose();
    _durasiController.dispose();
    super.dispose();
  }

  Future _simpanPengajuan() async {
    if (_sedangMenyimpan) return;

    setState(() => _pesanGagal = null);

    final validForm = _formKey.currentState?.validate() ?? false;
    final errLampiran =
        PengajuanValidator.validasiUkuranLampiran(_ukuranLampiranMb);

    if (!validForm || errLampiran != null) {
      setState(() {
        _pesanGagal = errLampiran ??
            'Periksa kembali kolom input yang masih belum sesuai aturan.';
      });
      return;
    }

    setState(() => _sedangMenyimpan = true);

    try {
      final hasil = await widget.service.tambahPengajuan(
        namaMahasiswa: _namaController.text,
        nim: _nimController.text,
        email: _emailController.text,
        judulBuku: _judulController.text,
        kodeBuku: _kodeController.text,
        durasiHari: int.parse(_durasiController.text.trim()),
        ukuranLampiranMb: _ukuranLampiranMb,
      );

      if (!mounted) return;
      Navigator.of(context).pop(hasil);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _sedangMenyimpan = false;
        _pesanGagal = e.toString().replaceFirst('Exception: ', '');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Pengajuan Peminjaman'),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final lebarForm = constraints.maxWidth >= 720 ? 640.0 : double.infinity;

          return Center(
            child: SizedBox(
              width: lebarForm,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextFormField(
                        key: const Key('input_nama'),
                        controller: _namaController,
                        decoration: const InputDecoration(
                          labelText: 'Nama Lengkap Mahasiswa',
                          border: OutlineInputBorder(),
                        ),
                        validator: PengajuanValidator.validasiNama,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        key: const Key('input_nim'),
                        controller: _nimController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'NIM (12 Digit)',
                          border: OutlineInputBorder(),
                        ),
                        validator: PengajuanValidator.validasiNim,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        key: const Key('input_email'),
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          labelText: 'Email Mahasiswa',
                          border: OutlineInputBorder(),
                        ),
                        validator: PengajuanValidator.validasiEmail,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        key: const Key('input_judul'),
                        controller: _judulController,
                        decoration: const InputDecoration(
                          labelText: 'Judul Buku',
                          border: OutlineInputBorder(),
                        ),
                        validator: PengajuanValidator.validasiJudulBuku,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        key: const Key('input_kode'),
                        controller: _kodeController,
                        decoration: const InputDecoration(
                          labelText: 'Kode Katalog Buku (contoh: SI-301)',
                          border: OutlineInputBorder(),
                        ),
                        validator: PengajuanValidator.validasiKodeBuku,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        key: const Key('input_durasi'),
                        controller: _durasiController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Durasi Peminjaman (1–14 Hari)',
                          border: OutlineInputBorder(),
                        ),
                        validator: PengajuanValidator.validasiDurasiHari,
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Lampiran Foto Kondisi Buku: '
                        '${_ukuranLampiranMb.toStringAsFixed(1)} MB (Maks. 5.0 MB)',
                      ),
                      Slider(
                        value: _ukuranLampiranMb,
                        min: 0.5,
                        max: 7.5,
                        divisions: 14,
                        label: '${_ukuranLampiranMb.toStringAsFixed(1)} MB',
                        onChanged: (val) =>
                            setState(() => _ukuranLampiranMb = val),
                      ),
                      if (_pesanGagal != null) ...[
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: scheme.errorContainer,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            _pesanGagal!,
                            style: TextStyle(color: scheme.onErrorContainer),
                          ),
                        ),
                      ],
                      const SizedBox(height: 16),
                      FilledButton.icon(
                        key: const Key('btn_simpan_form'),
                        onPressed: _sedangMenyimpan ? null : _simpanPengajuan,
                        icon: _sedangMenyimpan
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(Icons.save_outlined),
                        label: Text(
                          _sedangMenyimpan
                              ? 'Menyimpan Pengajuan...'
                              : 'Simpan & Kirim Pengajuan',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}