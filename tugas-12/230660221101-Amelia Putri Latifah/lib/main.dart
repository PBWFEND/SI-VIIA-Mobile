import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'services/keamanan_presensi_service.dart';

void main() {
  runApp(const AplikasiPresenGoKeamanan());
}

class AplikasiPresenGoKeamanan extends StatelessWidget {
  const AplikasiPresenGoKeamanan({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PresenGo — Validasi & Keamanan Praktis',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const HalamanPengajuanPresensiAman(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HalamanPengajuanPresensiAman extends StatefulWidget {
  const HalamanPengajuanPresensiAman({super.key});

  @override
  State<HalamanPengajuanPresensiAman> createState() =>
      _HalamanPengajuanPresensiAmanState();
}

class _HalamanPengajuanPresensiAmanState
    extends State<HalamanPengajuanPresensiAman> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _tanggalController =
      TextEditingController(text: '2026-12-05');

  final ImagePicker _picker = ImagePicker();
  final PenyimpananTokenAman _tokenStorage = PenyimpananTokenMemori();

  bool _sedangMemproses = false;
  bool _sesiAktif = true;
  XFile? _fotoLampiran;
  String? _statusPesan;
  String? _errorPesan;

  @override
  void initState() {
    super.initState();
    _muatSesiAwal();
  }

  Future<void> _muatSesiAwal() async {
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

  /// Permission kamera/galeri hanya diminta saat tombol lampiran ditekan.
  Future<void> _pilihFotoSaatDibutuhkan(ImageSource sumber) async {
    setState(() {
      _sedangMemproses = true;
      _errorPesan = null;
    });

    try {
      final XFile? file = await _picker.pickImage(
        source: sumber,
        maxWidth: 1600,
        imageQuality: 80,
      );

      if (!mounted) return;

      if (file == null) {
        setState(() {
          _sedangMemproses = false;
          _statusPesan =
              'Pemilihan foto dibatalkan; lampiran sebelumnya dipertahankan.';
        });
        return;
      }

      final String? validasiFile =
          await ValidasiPresensiHelper.validasiLampiranFoto(file);
      if (!mounted) return;

      if (validasiFile != null) {
        setState(() {
          _sedangMemproses = false;
          _errorPesan = validasiFile;
        });
        return;
      }

      setState(() {
        _sedangMemproses = false;
        _fotoLampiran = file;
        _statusPesan = 'Lampiran tervalidasi: ${file.name}';
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _sedangMemproses = false;
        _errorPesan =
            'Akses perangkat gagal atau ditolak. Periksa izin aplikasi lalu coba lagi.';
      });
    }
  }

  Future<void> _kirimPengajuan() async {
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
        _errorPesan = 'Periksa kembali isian form yang belum sesuai.';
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

    setState(() => _sedangMemproses = true);

    final String namaBersih = _namaController.text.trim();
    final String emailBersih = _emailController.text.trim();
    final String tanggalBersih = _tanggalController.text.trim();

    // Simulasi pengiriman melalui endpoint HTTPS tanpa mencetak token/data sensitif ke log.
    const String endpointHttps = 'https://api.presengo.example.org/v1/presensi';
    await Future<void>.delayed(const Duration(milliseconds: 300));

    if (!mounted) return;
    setState(() {
      _sedangMemproses = false;
      _statusPesan =
          'Data tervalidasi siap dikirim ke $endpointHttps untuk $namaBersih ($emailBersih) pada tanggal $tanggalBersih.';
    });
  }

  Future<void> _logout() async {
    await _tokenStorage.hapusToken();
    if (!mounted) return;
    setState(() {
      _sesiAktif = false;
      _fotoLampiran = null;
      _errorPesan = null;
      _statusPesan = 'Sesi berakhir dan token telah dihapus dari penyimpanan.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PresenGo — Validasi & Keamanan'),
        actions: [
          TextButton(
            onPressed: _sesiAktif ? _logout : _muatSesiAwal,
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
              Text(
                'Status Sesi: ${_sesiAktif ? 'Aktif (HTTPS)' : 'Tidak Aktif'}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama Pengaju / Anggota',
                  border: OutlineInputBorder(),
                ),
                validator: ValidasiPresensiHelper.validasiNama,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email Kontak',
                  border: OutlineInputBorder(),
                ),
                validator: ValidasiPresensiHelper.validasiEmail,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _tanggalController,
                keyboardType: TextInputType.datetime,
                decoration: const InputDecoration(
                  labelText: 'Tanggal Kegiatan (YYYY-MM-DD)',
                  border: OutlineInputBorder(),
                ),
                validator: ValidasiPresensiHelper.validasiTanggalKegiatan,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _sedangMemproses
                          ? null
                          : () => _pilihFotoSaatDibutuhkan(ImageSource.camera),
                      icon: const Icon(Icons.camera_alt),
                      label: const Text('Kamera'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _sedangMemproses
                          ? null
                          : () => _pilihFotoSaatDibutuhkan(ImageSource.gallery),
                      icon: const Icon(Icons.photo_library),
                      label: const Text('Galeri'),
                    ),
                  ),
                ],
              ),
              if (_fotoLampiran != null) ...[
                const SizedBox(height: 8),
                Text('File terpilih: ${_fotoLampiran!.name}'),
              ],
              const SizedBox(height: 16),
              if (_sedangMemproses)
                const Center(child: CircularProgressIndicator())
              else
                FilledButton(
                  onPressed: _kirimPengajuan,
                  child: const Text('Validasi & Kirim Pengajuan'),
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
            ],
          ),
        ),
      ),
    );
  }
}