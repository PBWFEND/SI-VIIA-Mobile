import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'services/keamanan_presensi_service.dart';

void main() {
  runApp(const AplikasiPresenGoTesting());
}

class AplikasiPresenGoTesting extends StatelessWidget {
  const AplikasiPresenGoTesting({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PresenGo — Testing & Debugging',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const HalamanPengajuanPresensiTesting(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HalamanPengajuanPresensiTesting extends StatefulWidget {
  const HalamanPengajuanPresensiTesting({
    super.key,
    this.picker,
    this.tokenStorage,
    this.simulasiApiErrorCode,
    this.durasiSimulasi = const Duration(milliseconds: 250),
  });

  final ImagePicker? picker;
  final PenyimpananTokenAman? tokenStorage;
  final int? simulasiApiErrorCode;
  final Duration durasiSimulasi;

  @override
  State<HalamanPengajuanPresensiTesting> createState() =>
      _HalamanPengajuanPresensiTestingState();
}

class _HalamanPengajuanPresensiTestingState
    extends State<HalamanPengajuanPresensiTesting> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _tanggalController =
      TextEditingController(text: '2026-12-12');

  late final ImagePicker _picker;
  late final PenyimpananTokenAman _tokenStorage;
  final List<ItemPengajuanPresensi> _daftarPengajuan = [];

  bool _sedangMengirim = false;
  bool _sesiAktif = true;
  XFile? _fotoLampiran;
  String? _statusPesan;
  String? _errorPesan;

  @override
  void initState() {
    super.initState();
    _picker = widget.picker ?? ImagePicker();
    _tokenStorage = widget.tokenStorage ?? PenyimpananTokenMemori();
    _inisialisasiSesi();
  }

  Future<void> _inisialisasiSesi() async {
    await _tokenStorage.simpanToken('session-placeholder-non-secret');
    final String? token = await _tokenStorage.bacaToken();
    if (!mounted) return;
    setState(() {
      _sesiAktif = token != null && token.isNotEmpty;
    });
  }

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _tanggalController.dispose();
    super.dispose();
  }

  Future<void> _pilihFotoSaatDibutuhkan(ImageSource sumber) async {
    if (_sedangMengirim) return;

    setState(() {
      _errorPesan = null;
      _statusPesan = null;
    });

    try {
      final XFile? file = await _picker.pickImage(source: sumber);
      if (!mounted) return;

      if (file == null) {
        setState(() {
          _statusPesan =
              'Pemilihan foto dibatalkan; data sebelumnya tetap aman.';
        });
        return;
      }

      final String? errFile =
          await ValidasiPresensiHelper.validasiLampiranFoto(file);
      if (!mounted) return;

      if (errFile != null) {
        setState(() {
          _errorPesan = errFile;
        });
        return;
      }

      setState(() {
        _fotoLampiran = file;
        _statusPesan = 'Lampiran dipilih: ${file.name}';
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _errorPesan =
            'Izin atau akses kamera belum tersedia. Periksa izin aplikasi lalu coba lagi.';
      });
    }
  }

  Future<void> _simpanPengajuan() async {
    // Guard anti-duplikasi: cegah eksekusi ganda saat proses kirim sedang berjalan.
    if (_sedangMengirim) return;

    FocusScope.of(context).unfocus();
    setState(() {
      _errorPesan = null;
      _statusPesan = null;
    });

    if (!_sesiAktif) {
      setState(() {
        _errorPesan = ValidasiPresensiHelper.pesanErrorHttpAman(401);
      });
      return;
    }

    final bool valid = _formKey.currentState?.validate() ?? false;
    if (!valid) {
      setState(() {
        _errorPesan = 'Periksa kembali input yang belum valid.';
      });
      return;
    }

    final String? errFoto =
        await ValidasiPresensiHelper.validasiLampiranFoto(_fotoLampiran);
    if (errFoto != null) {
      setState(() {
        _errorPesan = errFoto;
      });
      return;
    }

    setState(() {
      _sedangMengirim = true;
    });

    try {
      await Future<void>.delayed(widget.durasiSimulasi);
      if (!mounted) return;

      final int? kodeError = widget.simulasiApiErrorCode;
      if (kodeError != null) {
        setState(() {
          _errorPesan = ValidasiPresensiHelper.pesanErrorHttpAman(kodeError);
        });
        return;
      }

      final ItemPengajuanPresensi itemBaru = ItemPengajuanPresensi(
        nama: _namaController.text.trim(),
        email: _emailController.text.trim(),
        tanggal: _tanggalController.text.trim(),
        namaLampiran: _fotoLampiran?.name,
      );

      setState(() {
        _daftarPengajuan.add(itemBaru);
        _fotoLampiran = null;
        _namaController.clear();
        _emailController.clear();
        _statusPesan = 'Pengajuan berhasil disimpan (${_daftarPengajuan.length} data).';
      });
    } finally {
      if (mounted) {
        setState(() {
          _sedangMengirim = false;
        });
      }
    }
  }

  Future<void> _logout() async {
    await _tokenStorage.hapusToken();
    if (!mounted) return;
    setState(() {
      _sesiAktif = false;
      _fotoLampiran = null;
      _errorPesan = null;
      _statusPesan = 'Sesi berakhir dan token dihapus.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PresenGo — Pengujian & Perbaikan'),
        actions: [
          TextButton(
            onPressed: _sesiAktif ? _logout : _inisialisasiSesi,
            child: Text(_sesiAktif ? 'Logout' : 'Masuk Ulang'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Status Sesi: ${_sesiAktif ? 'Aktif' : 'Tidak Aktif'}'),
              const SizedBox(height: 12),
              TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama Pengaju',
                  border: OutlineInputBorder(),
                ),
                validator: ValidasiPresensiHelper.validasiNama,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email Kontak',
                  border: OutlineInputBorder(),
                ),
                validator: ValidasiPresensiHelper.validasiEmail,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _tanggalController,
                decoration: const InputDecoration(
                  labelText: 'Tanggal Kegiatan (YYYY-MM-DD)',
                  border: OutlineInputBorder(),
                ),
                validator: ValidasiPresensiHelper.validasiTanggalKegiatan,
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _sedangMengirim
                    ? null
                    : () => _pilihFotoSaatDibutuhkan(ImageSource.camera),
                icon: const Icon(Icons.camera_alt),
                label: const Text('Lampiran Foto'),
              ),
              if (_fotoLampiran != null) ...[
                const SizedBox(height: 6),
                Text('Lampiran: ${_fotoLampiran!.name}'),
              ],
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _sedangMengirim ? null : _simpanPengajuan,
                child: Text(_sedangMengirim ? 'Menyimpan...' : 'Simpan'),
              ),
              if (_errorPesan != null) ...[
                const SizedBox(height: 12),
                Text(
                  _errorPesan!,
                  style: const TextStyle(color: Colors.red),
                ),
              ],
              if (_statusPesan != null) ...[
                const SizedBox(height: 12),
                Text(
                  _statusPesan!,
                  style: const TextStyle(color: Colors.green),
                ),
              ],
              const SizedBox(height: 20),
              const Text(
                'Daftar Pengajuan',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              if (_daftarPengajuan.isEmpty)
                const Text('Belum ada pengajuan tersimpan.')
              else
                ..._daftarPengajuan.map(
                  (item) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(item.nama),
                    subtitle: Text('${item.email} • ${item.tanggal}'),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}