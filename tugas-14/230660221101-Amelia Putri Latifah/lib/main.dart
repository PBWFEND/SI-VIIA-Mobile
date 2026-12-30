import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'models/pengajuan_presensi.dart';
import 'services/presengo_repository.dart';

void main() {
  runApp(const AplikasiPresenGo());
}

class AplikasiPresenGo extends StatelessWidget {
  const AplikasiPresenGo({super.key, this.repository, this.picker});

  final PresenGoRepository? repository;
  final ImagePicker? picker;

  @override
  Widget build(BuildContext context) {
    final ColorScheme skemaWarna = ColorScheme.fromSeed(
      seedColor: const Color(0xFF283593),
      brightness: Brightness.light,
    );

    return MaterialApp(
      title: 'PresenGo — Final App (UAS)',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: skemaWarna,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF4F6FB),
        appBarTheme: AppBarTheme(
          backgroundColor: skemaWarna.surface,
          foregroundColor: skemaWarna.onSurface,
          elevation: 0,
          scrolledUnderElevation: 1,
        ),
        cardTheme: CardThemeData(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: skemaWarna.outlineVariant.withValues(alpha: 0.6),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      home: HalamanIntegrasiPresenGo(
        repository: repository,
        picker: picker,
      ),
    );
  }
}

class HalamanIntegrasiPresenGo extends StatefulWidget {
  const HalamanIntegrasiPresenGo({
    super.key,
    this.repository,
    this.picker,
  });

  final PresenGoRepository? repository;
  final ImagePicker? picker;

  @override
  State<HalamanIntegrasiPresenGo> createState() =>
      _HalamanIntegrasiPresenGoState();
}

class _HalamanIntegrasiPresenGoState extends State<HalamanIntegrasiPresenGo> {
  late final PresenGoRepository _repo;
  late final ImagePicker _picker;

  KeadaanData _keadaan = KeadaanData.memuat;
  List<PengajuanPresensi> _semuaData = [];
  StatusPengajuan? _filterStatus;
  String? _selectedId;
  String? _pesanError;
  bool _sesiAktif = true;

  @override
  void initState() {
    super.initState();
    _repo = widget.repository ?? PresenGoRepository();
    _picker = widget.picker ?? ImagePicker();
    _muatDataAwal();
  }

  Future<void> _muatDataAwal() async {
    setState(() {
      _keadaan = KeadaanData.memuat;
      _pesanError = null;
    });
    await _repo.mulaiSesi();
    final bool aktif = await _repo.punyaSesiAktif();
    try {
      final List<PengajuanPresensi> hasil = await _repo.muatSemua();
      if (!mounted) return;
      setState(() {
        _sesiAktif = aktif;
        _semuaData = hasil;
        _keadaan = hasil.isEmpty ? KeadaanData.kosong : KeadaanData.berhasil;
        if (_selectedId == null && hasil.isNotEmpty) {
          _selectedId = hasil.first.id;
        }
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _sesiAktif = aktif;
        _keadaan = KeadaanData.gagal;
        _pesanError = 'Gagal memuat daftar pengajuan. Silakan coba lagi.';
      });
    }
  }

  List<PengajuanPresensi> get _dataTersaring {
    if (_filterStatus == null) return _semuaData;
    return _semuaData.where((item) => item.status == _filterStatus).toList();
  }

  PengajuanPresensi? get _itemTerpilih {
    if (_selectedId == null) return null;
    try {
      return _semuaData.firstWhere((item) => item.id == _selectedId);
    } catch (_) {
      return _semuaData.isNotEmpty ? _semuaData.first : null;
    }
  }

  int _hitungStatus(StatusPengajuan status) {
    return _semuaData.where((item) => item.status == status).length;
  }

  Future<void> _sinkronkanData() async {
    final List<PengajuanPresensi> terbaru = await _repo.muatSemua();
    if (!mounted) return;
    setState(() {
      _semuaData = terbaru;
      _keadaan = terbaru.isEmpty ? KeadaanData.kosong : KeadaanData.berhasil;
      if (_selectedId != null &&
          !terbaru.any((element) => element.id == _selectedId)) {
        _selectedId = terbaru.isNotEmpty ? terbaru.first.id : null;
      }
    });
  }

  Future<void> _bukaFormTambah(BuildContext context) async {
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    final PengajuanPresensi? hasilBaru =
        await Navigator.of(context).push<PengajuanPresensi>(
      MaterialPageRoute<PengajuanPresensi>(
        builder: (_) => HalamanFormPengajuan(
          repository: _repo,
          picker: _picker,
          sesiAktif: _sesiAktif,
        ),
      ),
    );
    if (hasilBaru != null && mounted) {
      _selectedId = hasilBaru.id;
      await _sinkronkanData();
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text('Pengajuan "${hasilBaru.judul}" tersimpan.'),
        ),
      );
    }
  }

  Future<void> _bukaDetail(PengajuanPresensi item) async {
    setState(() => _selectedId = item.id);
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => HalamanDetailPengajuan(
          itemId: item.id,
          repository: _repo,
          picker: _picker,
          onDiperbarui: _sinkronkanData,
        ),
      ),
    );
  }

  Future<void> _bukaBuktiKehadiran(PengajuanPresensi item) async {
    setState(() => _selectedId = item.id);
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => HalamanBuktiKehadiran(
          itemId: item.id,
          repository: _repo,
          picker: _picker,
          onDiperbarui: _sinkronkanData,
        ),
      ),
    );
  }

  Future<void> _ubahStatusLangsung(String id, StatusPengajuan statusBaru) async {
    await _repo.ubahStatus(id, statusBaru);
    await _sinkronkanData();
  }

  Future<void> _toggleKehadiranItem(String id) async {
    await _repo.toggleKehadiran(id);
    await _sinkronkanData();
  }

  Future<void> _hapusItemById(String id) async {
    await _repo.hapusItem(id);
    await _sinkronkanData();
  }

  Future<void> _toggleSesi() async {
    if (_sesiAktif) {
      await _repo.akhiriSesi();
    } else {
      await _repo.mulaiSesi();
    }
    final bool aktif = await _repo.punyaSesiAktif();
    if (!mounted) return;
    setState(() => _sesiAktif = aktif);
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme skema = Theme.of(context).colorScheme;
    final TextTheme teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: skema.primaryContainer,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.event_available_rounded,
                color: skema.onPrimaryContainer,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'PresenGo',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: _muatDataAwal,
            tooltip: 'Muat ulang data',
            icon: const Icon(Icons.refresh_rounded),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilledButton.tonalIcon(
              onPressed: _toggleSesi,
              style: FilledButton.styleFrom(minimumSize: const Size(48, 48)),
              icon: Icon(
                _sesiAktif ? Icons.logout_rounded : Icons.login_rounded,
                size: 18,
              ),
              label: Text(_sesiAktif ? 'Logout' : 'Masuk'),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _bukaFormTambah(context),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Ajukan'),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final bool modeDuaKolom = constraints.maxWidth >= 720;
          final Widget daftarWidget = _bangunDaftar(skema, teks);

          if (!modeDuaKolom) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: daftarWidget,
            );
          }

          final PengajuanPresensi? dipilih = _itemTerpilih;
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1280),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: daftarWidget),
                    const SizedBox(width: 24),
                    Expanded(
                      flex: 2,
                      child: Card(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(20),
                          child: dipilih == null
                              ? const Text(
                                  'Pilih pengajuan untuk melihat detail.',
                                )
                              : _bangunRingkasanDetail(dipilih, skema, teks),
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

  Widget _bangunDaftar(ColorScheme skema, TextTheme teks) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [skema.primary, skema.tertiary],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Daftar Pengajuan Kegiatan',
                      style: teks.titleLarge?.copyWith(
                        color: skema.onPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      _sesiAktif ? 'Sesi Aktif' : 'Sesi Nonaktif',
                      style: teks.labelMedium?.copyWith(
                        color: skema.onPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                'Total: ${_semuaData.length} pengajuan terdaftar',
                style: teks.bodyMedium?.copyWith(
                  color: skema.onPrimary.withValues(alpha: 0.9),
                ),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _chipStatistik(
                    'Menunggu: ${_hitungStatus(StatusPengajuan.menunggu)}',
                    skema,
                  ),
                  _chipStatistik(
                    'Disetujui: ${_hitungStatus(StatusPengajuan.disetujui)}',
                    skema,
                  ),
                  _chipStatistik(
                    'Ditolak: ${_hitungStatus(StatusPengajuan.ditolak)}',
                    skema,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              FilterChip(
                label: const Text('Semua'),
                selected: _filterStatus == null,
                onSelected: (_) => setState(() => _filterStatus = null),
              ),
              const SizedBox(width: 8),
              ...StatusPengajuan.values.map(
                (st) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(st.label),
                    selected: _filterStatus == st,
                    onSelected: (_) => setState(() => _filterStatus = st),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Expanded(child: _bangunIsiKeadaan(skema, teks)),
      ],
    );
  }

  Widget _chipStatistik(String label, ColorScheme skema) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: skema.onPrimary,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _bangunIsiKeadaan(ColorScheme skema, TextTheme teks) {
    if (_keadaan == KeadaanData.memuat) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Memuat data pengajuan...'),
          ],
        ),
      );
    }

    if (_keadaan == KeadaanData.gagal) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline_rounded, color: skema.error, size: 40),
            const SizedBox(height: 8),
            Text(_pesanError ?? 'Terjadi kesalahan saat memuat data.'),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _muatDataAwal,
              style: FilledButton.styleFrom(minimumSize: const Size(120, 48)),
              child: const Text('Coba Lagi'),
            ),
          ],
        ),
      );
    }

    final List<PengajuanPresensi> tampil = _dataTersaring;
    if (tampil.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.inbox_outlined,
              size: 40,
              color: skema.onSurfaceVariant,
            ),
            const SizedBox(height: 8),
            const Text('Belum ada pengajuan yang sesuai dengan filter.'),
            if (_filterStatus != null) ...[
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: () => setState(() => _filterStatus = null),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(120, 48),
                ),
                child: const Text('Reset Filter'),
              ),
            ],
          ],
        ),
      );
    }

    return ListView.separated(
      itemCount: tampil.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final PengajuanPresensi item = tampil[index];
        final bool terpilih = item.id == _selectedId;
        final bool selesai = item.statusKehadiran == StatusKehadiran.selesai;

        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: terpilih
                  ? skema.primary
                  : skema.outlineVariant.withValues(alpha: 0.6),
              width: terpilih ? 1.6 : 1,
            ),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () => _bukaDetail(item),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            _badgeStatus(item.status),
                            Text(
                              '${item.statusKehadiran.label} • ${item.id}',
                              style: teks.labelMedium?.copyWith(
                                color: skema.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item.judul,
                          style: teks.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 12,
                          runSpacing: 4,
                          children: [
                            _infoKecil(
                              Icons.schedule_rounded,
                              item.waktuLabel,
                              skema,
                            ),
                            _infoKecil(
                              Icons.meeting_room_outlined,
                              item.ruang,
                              skema,
                            ),
                            _infoKecil(
                              Icons.person_outline_rounded,
                              item.pemohon,
                              skema,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Tandai kehadiran ${item.judul}',
                    onPressed: () => _toggleKehadiranItem(item.id),
                    icon: Icon(
                      selesai
                          ? Icons.check_circle_rounded
                          : Icons.radio_button_unchecked_rounded,
                      color: selesai ? Colors.green.shade700 : skema.outline,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Bukti kehadiran ${item.judul}',
                    onPressed: () => _bukaBuktiKehadiran(item),
                    icon: const Icon(Icons.photo_camera_back_outlined),
                  ),
                  IconButton(
                    tooltip: 'Hapus ${item.judul}',
                    onPressed: () => _hapusItemById(item.id),
                    icon: Icon(
                      Icons.delete_outline_rounded,
                      color: skema.error,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Lihat detail ${item.judul}',
                    onPressed: () => _bukaDetail(item),
                    icon: const Icon(Icons.chevron_right_rounded),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _infoKecil(IconData ikon, String label, ColorScheme skema) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(ikon, size: 15, color: skema.onSurfaceVariant),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 13, color: skema.onSurfaceVariant),
          ),
        ),
      ],
    );
  }

  Widget _bangunRingkasanDetail(
    PengajuanPresensi item,
    ColorScheme skema,
    TextTheme teks,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            _badgeStatus(item.status),
            const Spacer(),
            Text(
              item.id,
              style: teks.labelLarge?.copyWith(color: skema.onSurfaceVariant),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          item.judul,
          style: teks.titleLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
        const Divider(height: 18),
        _barisMeta(Icons.person_outline_rounded, 'Pemohon', item.pemohon),
        _barisMeta(Icons.email_outlined, 'Email', item.email),
        _barisMeta(Icons.meeting_room_outlined, 'Ruang', item.ruang),
        _barisMeta(
          Icons.calendar_today_outlined,
          'Jadwal',
          '${item.tanggal} • ${item.waktuLabel}',
        ),
        _barisMeta(
          Icons.fact_check_outlined,
          'Kehadiran',
          item.statusKehadiran.label,
        ),
        _barisMeta(
          Icons.image_outlined,
          'Bukti',
          item.lampiran?.namaFile ?? 'Belum ada foto bukti',
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: () => _bukaBuktiKehadiran(item),
          style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
          icon: const Icon(Icons.camera_alt_outlined),
          label: const Text('Kelola Bukti Kehadiran'),
        ),
        const SizedBox(height: 12),
        Text(
          'Perbarui Status Pengajuan',
          style: teks.labelLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: StatusPengajuan.values.map((st) {
            final bool aktif = item.status == st;
            return aktif
                ? FilledButton(
                    onPressed: () => _ubahStatusLangsung(item.id, st),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(96, 48),
                    ),
                    child: Text(st.label),
                  )
                : OutlinedButton(
                    onPressed: () => _ubahStatusLangsung(item.id, st),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(96, 48),
                    ),
                    child: Text(st.label),
                  );
          }).toList(),
        ),
      ],
    );
  }

  Widget _barisMeta(IconData ikon, String label, String nilai) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(ikon, size: 18, color: Colors.black54),
          const SizedBox(width: 10),
          SizedBox(
            width: 78,
            child: Text(
              label,
              style: const TextStyle(color: Colors.black54, fontSize: 13),
            ),
          ),
          Expanded(
            child: Text(
              nilai,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}

Widget _badgeStatus(StatusPengajuan status) {
  final (Color latar, Color teks, IconData ikon) = switch (status) {
    StatusPengajuan.menunggu => (
      const Color(0xFFFFF3E0),
      const Color(0xFFE65100),
      Icons.schedule_rounded,
    ),
    StatusPengajuan.disetujui => (
      const Color(0xFFE8F5E9),
      const Color(0xFF1B5E20),
      Icons.check_circle_outline_rounded,
    ),
    StatusPengajuan.ditolak => (
      const Color(0xFFFFEBEE),
      const Color(0xFFB71C1C),
      Icons.cancel_outlined,
    ),
  };

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: latar,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(ikon, size: 14, color: teks),
        const SizedBox(width: 5),
        Text(
          status.label,
          style: TextStyle(
            color: teks,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}

class HalamanBuktiKehadiran extends StatefulWidget {
  const HalamanBuktiKehadiran({
    super.key,
    required this.itemId,
    required this.repository,
    required this.picker,
    this.onDiperbarui,
  });

  final String itemId;
  final PresenGoRepository repository;
  final ImagePicker picker;
  final Future<void> Function()? onDiperbarui;

  @override
  State<HalamanBuktiKehadiran> createState() => _HalamanBuktiKehadiranState();
}

class _HalamanBuktiKehadiranState extends State<HalamanBuktiKehadiran> {
  PengajuanPresensi? _item;
  bool _sedangProses = false;
  String? _pesanInfo;
  String? _pesanError;

  @override
  void initState() {
    super.initState();
    _muatItem();
  }

  Future<void> _muatItem() async {
    final List<PengajuanPresensi> semua = await widget.repository.muatSemua();
    if (!mounted) return;
    try {
      setState(() => _item = semua.firstWhere((e) => e.id == widget.itemId));
    } catch (_) {
      setState(() => _item = null);
    }
  }

  Future<void> _ambilBukti(ImageSource sumber, String labelSumber) async {
    if (_sedangProses || _item == null) return;
    setState(() {
      _sedangProses = true;
      _pesanError = null;
      _pesanInfo = null;
    });
    try {
      final XFile? file = await widget.picker.pickImage(source: sumber);
      if (!mounted) return;
      if (file == null) {
        setState(() {
          _pesanInfo =
              'Pemilihan foto dibatalkan. Lampiran sebelumnya tetap dipertahankan.';
        });
        return;
      }
      final String? err = await ValidasiPresensi.validasiFileLampiran(file);
      if (!mounted) return;
      if (err != null) {
        setState(() => _pesanError = err);
        return;
      }
      final int ukuran = await file.length();
      await widget.repository.simpanLampiranBukti(
        _item!.id,
        LampiranBukti(
          namaFile: file.name,
          sumberLabel: labelSumber,
          ukuranBytes: ukuran,
        ),
      );
      await _muatItem();
      if (widget.onDiperbarui != null) {
        await widget.onDiperbarui!();
      }
      if (!mounted) return;
      setState(() {
        _pesanInfo = 'Bukti kehadiran diperbarui: ${file.name}';
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _pesanError =
            'Akses kamera/galeri belum tersedia atau ditolak. Periksa izin lalu coba lagi.';
      });
    } finally {
      if (mounted) {
        setState(() => _sedangProses = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final PengajuanPresensi? data = _item;
    return Scaffold(
      appBar: AppBar(title: const Text('Bukti Kehadiran Kegiatan')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: data == null
                ? const Center(child: Text('Kegiatan tidak ditemukan.'))
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                data.judul,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Penanggung Jawab: ${data.pemohon} • ${data.ruang}',
                              ),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  Expanded(
                                    child: FilledButton.icon(
                                      onPressed: _sedangProses
                                          ? null
                                          : () => _ambilBukti(
                                                ImageSource.camera,
                                                'Kamera',
                                              ),
                                      style: FilledButton.styleFrom(
                                        minimumSize: const Size.fromHeight(48),
                                      ),
                                      icon: const Icon(Icons.camera_alt_outlined),
                                      label: const Text('Kamera'),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: OutlinedButton.icon(
                                      onPressed: _sedangProses
                                          ? null
                                          : () => _ambilBukti(
                                                ImageSource.gallery,
                                                'Galeri / File',
                                              ),
                                      style: OutlinedButton.styleFrom(
                                        minimumSize: const Size.fromHeight(48),
                                      ),
                                      icon: const Icon(
                                        Icons.photo_library_outlined,
                                      ),
                                      label: const Text('Galeri / File'),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (_pesanInfo != null) ...[
                        const SizedBox(height: 12),
                        Text(
                          _pesanInfo!,
                          style: TextStyle(color: Colors.indigo.shade800),
                        ),
                      ],
                      if (_pesanError != null) ...[
                        const SizedBox(height: 12),
                        Text(
                          _pesanError!,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ],
                      const SizedBox(height: 12),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(18),
                          child: data.lampiran == null
                              ? const Center(
                                  child: Text(
                                    'Belum ada foto bukti kehadiran yang dilampirkan.',
                                  ),
                                )
                              : Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Lampiran: ${data.lampiran!.namaFile}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Sumber: ${data.lampiran!.sumberLabel} • ${data.lampiran!.ukuranBytes} bytes',
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class HalamanDetailPengajuan extends StatefulWidget {
  const HalamanDetailPengajuan({
    super.key,
    required this.itemId,
    required this.repository,
    required this.picker,
    this.onDiperbarui,
  });

  final String itemId;
  final PresenGoRepository repository;
  final ImagePicker picker;
  final Future<void> Function()? onDiperbarui;

  @override
  State<HalamanDetailPengajuan> createState() => _HalamanDetailPengajuanState();
}

class _HalamanDetailPengajuanState extends State<HalamanDetailPengajuan> {
  PengajuanPresensi? _item;
  bool _sedangProses = false;

  @override
  void initState() {
    super.initState();
    _muatDetail();
  }

  Future<void> _muatDetail() async {
    final List<PengajuanPresensi> semua = await widget.repository.muatSemua();
    if (!mounted) return;
    try {
      final PengajuanPresensi ditemukan =
          semua.firstWhere((e) => e.id == widget.itemId);
      setState(() => _item = ditemukan);
    } catch (_) {
      setState(() => _item = null);
    }
  }

  Future<void> _setStatus(StatusPengajuan baru) async {
    if (_sedangProses) return;
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    setState(() => _sedangProses = true);
    try {
      await widget.repository.ubahStatus(widget.itemId, baru);
      await _muatDetail();
      if (widget.onDiperbarui != null) {
        await widget.onDiperbarui!();
      }
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text('Status diperbarui menjadi ${baru.label}.'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _sedangProses = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final PengajuanPresensi? data = _item;
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Pengajuan')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: data == null
                ? const Center(child: Text('Data pengajuan tidak ditemukan.'))
                : Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              _badgeStatus(data.status),
                              const Spacer(),
                              Text('ID: ${data.id}'),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            data.judul,
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const Divider(height: 24),
                          Text('Pemohon: ${data.pemohon} (${data.email})'),
                          const SizedBox(height: 6),
                          Text('Ruang: ${data.ruang}'),
                          const SizedBox(height: 6),
                          Text('Jadwal: ${data.tanggal} • ${data.waktuLabel}'),
                          const SizedBox(height: 6),
                          Text('Kehadiran: ${data.statusKehadiran.label}'),
                          const SizedBox(height: 6),
                          Text(
                            'Bukti kehadiran: ${data.lampiran?.namaFile ?? 'Belum ada'}',
                          ),
                          const SizedBox(height: 16),
                          OutlinedButton.icon(
                            onPressed: () async {
                              await Navigator.of(context).push<void>(
                                MaterialPageRoute<void>(
                                  builder: (_) => HalamanBuktiKehadiran(
                                    itemId: data.id,
                                    repository: widget.repository,
                                    picker: widget.picker,
                                    onDiperbarui: () async {
                                      await _muatDetail();
                                      if (widget.onDiperbarui != null) {
                                        await widget.onDiperbarui!();
                                      }
                                    },
                                  ),
                                ),
                              );
                            },
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size.fromHeight(48),
                            ),
                            icon: const Icon(Icons.camera_alt_outlined),
                            label: const Text('Buka Bukti Kehadiran'),
                          ),
                          const SizedBox(height: 20),
                          const Text(
                            'Ubah Status Pengajuan:',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: StatusPengajuan.values
                                .map(
                                  (st) => FilledButton(
                                    onPressed: _sedangProses
                                        ? null
                                        : () => _setStatus(st),
                                    style: FilledButton.styleFrom(
                                      minimumSize: const Size(104, 48),
                                    ),
                                    child: Text(st.label),
                                  ),
                                )
                                .toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

class HalamanFormPengajuan extends StatefulWidget {
  const HalamanFormPengajuan({
    super.key,
    required this.repository,
    required this.picker,
    required this.sesiAktif,
  });

  final PresenGoRepository repository;
  final ImagePicker picker;
  final bool sesiAktif;

  @override
  State<HalamanFormPengajuan> createState() => _HalamanFormPengajuanState();
}

class _HalamanFormPengajuanState extends State<HalamanFormPengajuan> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _judulController = TextEditingController();
  final TextEditingController _pemohonController =
      TextEditingController(text: 'Amelia Putri Latifah');
  final TextEditingController _emailController =
      TextEditingController(text: '230660221101@student.unsap.ac.id');
  final TextEditingController _ruangController =
      TextEditingController(text: 'Ruang Rapat A');
  final TextEditingController _tanggalController =
      TextEditingController(text: '2026-12-19');
  final TextEditingController _waktuController =
      TextEditingController(text: '10:00 WIB');

  bool _sedangMenyimpan = false;
  LampiranBukti? _lampiran;
  String? _pesanError;

  @override
  void dispose() {
    _judulController.dispose();
    _pemohonController.dispose();
    _emailController.dispose();
    _ruangController.dispose();
    _tanggalController.dispose();
    _waktuController.dispose();
    super.dispose();
  }

  Future<void> _pilihFoto(ImageSource sumber, String labelSumber) async {
    if (_sedangMenyimpan) return;
    setState(() => _pesanError = null);
    try {
      final XFile? file = await widget.picker.pickImage(source: sumber);
      if (!mounted) return;
      if (file == null) {
        setState(() {
          _pesanError =
              'Pemilihan foto dibatalkan; lampiran sebelumnya tetap aman.';
        });
        return;
      }
      final String? err = await ValidasiPresensi.validasiFileLampiran(file);
      if (!mounted) return;
      if (err != null) {
        setState(() => _pesanError = err);
        return;
      }
      final int ukuran = await file.length();
      if (!mounted) return;
      setState(() {
        _lampiran = LampiranBukti(
          namaFile: file.name,
          sumberLabel: labelSumber,
          ukuranBytes: ukuran,
        );
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _pesanError =
            'Akses kamera/galeri tidak tersedia atau ditolak. Periksa izin lalu coba lagi.';
      });
    }
  }

  Future<void> _simpan() async {
    if (_sedangMenyimpan) return;
    setState(() => _pesanError = null);

    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    setState(() => _sedangMenyimpan = true);
    try {
      final PengajuanPresensi dibuat = await widget.repository.tambahPengajuan(
        judul: _judulController.text,
        pemohon: _pemohonController.text,
        email: _emailController.text,
        ruang: _ruangController.text,
        tanggal: _tanggalController.text,
        waktuLabel: _waktuController.text,
        lampiran: _lampiran,
      );
      if (!mounted) return;
      Navigator.of(context).pop<PengajuanPresensi>(dibuat);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _pesanError = e is StateError
            ? e.message.toString()
            : 'Gagal menyimpan pengajuan. Silakan coba lagi.';
      });
    } finally {
      if (mounted) {
        setState(() => _sedangMenyimpan = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Pengajuan Kegiatan')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Status Sesi: ${widget.sesiAktif ? 'Aktif' : 'Tidak Aktif'}',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _judulController,
                        decoration: const InputDecoration(
                          labelText: 'Judul Kegiatan',
                        ),
                        validator: (v) =>
                            ValidasiPresensi.wajibTeks(v, 'Judul kegiatan'),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _pemohonController,
                        decoration: const InputDecoration(
                          labelText: 'Nama Pengaju / Anggota',
                        ),
                        validator: (v) =>
                            ValidasiPresensi.wajibTeks(v, 'Nama pengaju'),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _emailController,
                        decoration: const InputDecoration(
                          labelText: 'Email Kontak',
                        ),
                        validator: ValidasiPresensi.email,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _ruangController,
                        decoration: const InputDecoration(
                          labelText: 'Ruang / Lokasi',
                        ),
                        validator: (v) => ValidasiPresensi.wajibTeks(v, 'Ruang'),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _tanggalController,
                        decoration: const InputDecoration(
                          labelText: 'Tanggal Kegiatan (YYYY-MM-DD)',
                        ),
                        validator: ValidasiPresensi.tanggal,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _waktuController,
                        decoration: const InputDecoration(
                          labelText: 'Waktu / Keterangan Jadwal',
                        ),
                        validator: (v) =>
                            ValidasiPresensi.wajibTeks(v, 'Waktu kegiatan'),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: _sedangMenyimpan
                                  ? null
                                  : () => _pilihFoto(
                                        ImageSource.camera,
                                        'Kamera',
                                      ),
                              style: OutlinedButton.styleFrom(
                                minimumSize: const Size.fromHeight(48),
                              ),
                              icon: const Icon(Icons.camera_alt_outlined),
                              label: const Text('Kamera'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: _sedangMenyimpan
                                  ? null
                                  : () => _pilihFoto(
                                        ImageSource.gallery,
                                        'Galeri',
                                      ),
                              style: OutlinedButton.styleFrom(
                                minimumSize: const Size.fromHeight(48),
                              ),
                              icon: const Icon(Icons.photo_library_outlined),
                              label: const Text('Galeri'),
                            ),
                          ),
                        ],
                      ),
                      if (_lampiran != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          'Lampiran terpilih: ${_lampiran!.namaFile} (${_lampiran!.sumberLabel})',
                        ),
                      ],
                      if (_pesanError != null) ...[
                        const SizedBox(height: 10),
                        Text(
                          _pesanError!,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ],
                      const SizedBox(height: 18),
                      FilledButton.icon(
                        onPressed: _sedangMenyimpan ? null : _simpan,
                        style: FilledButton.styleFrom(
                          minimumSize: const Size.fromHeight(48),
                        ),
                        icon: const Icon(Icons.check_rounded),
                        label: Text(
                          _sedangMenyimpan
                              ? 'Menyimpan...'
                              : 'Simpan Pengajuan',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}