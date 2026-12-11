import 'package:flutter/material.dart';

import '../models/berkas_pengajuan_model.dart';
import '../models/detail_peminjaman_model.dart';
import '../services/berkas_perangkat_service.dart';
import '../validators/perpustakaan_validator.dart';

class HalamanPengajuanBerkas extends StatefulWidget {
  final DetailPeminjamanModel transaksi;

  const HalamanPengajuanBerkas({super.key, required this.transaksi});

  @override
  State<HalamanPengajuanBerkas> createState() => _HalamanPengajuanBerkasState();
}

class _HalamanPengajuanBerkasState extends State<HalamanPengajuanBerkas> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final BerkasPerangkatService _berkasService = BerkasPerangkatService();

  late final TextEditingController _namaController;
  late final TextEditingController _nimController;
  late final TextEditingController _emailController;
  late final TextEditingController _lamaPinjamController;

  String _jenisDokumen = 'Surat Keterangan Bebas Pustaka';
  BerkasPengajuanModel? _berkasTerpilih;
  String? _pesanErrorBerkas;
  bool _sedangMemproses = false;

  @override
  void initState() {
    super.initState();
    _namaController =
        TextEditingController(text: widget.transaksi.namaPeminjam);
    _nimController = TextEditingController(text: widget.transaksi.nimPeminjam);
    _emailController =
        TextEditingController(text: widget.transaksi.emailPeminjam);
    _lamaPinjamController =
        TextEditingController(text: widget.transaksi.lamaPinjamHari.toString());
    _berkasTerpilih = widget.transaksi.berkasLampiran;
  }

  @override
  void dispose() {
    _namaController.dispose();
    _nimController.dispose();
    _emailController.dispose();
    _lamaPinjamController.dispose();
    super.dispose();
  }

  Future<void> _pilihBerkas() async {
    setState(() {
      _sedangMemproses = true;
      _pesanErrorBerkas = null;
    });

    try {
      final hasil =
          await _berkasService.pilihBerkas(jenisDokumen: _jenisDokumen);
      if (!mounted) return;
      setState(() {
        _sedangMemproses = false;
        if (hasil != null) _berkasTerpilih = hasil;
      });
    } on PermissionBerkasException catch (e) {
      if (!mounted) return;
      setState(() {
        _sedangMemproses = false;
        _pesanErrorBerkas = e.pesan;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _sedangMemproses = false;
        _pesanErrorBerkas = e.toString().replaceAll('Exception: ', '');
      });
    }
  }

  void _simpanDanKembali() {
    final bool validForm = _formKey.currentState?.validate() ?? false;
    final String? errorFile = PerpustakaanValidator.validasiBerkasLampiran(
      namaFile: _berkasTerpilih?.namaFile,
      ekstensi: _berkasTerpilih?.ekstensi,
      ukuranBytes: _berkasTerpilih?.ukuranBytes,
    );

    setState(() => _pesanErrorBerkas = errorFile);

    if (!validForm || errorFile != null || _berkasTerpilih == null) {
      return;
    }

    final diperbarui = DetailPeminjamanModel(
      id: widget.transaksi.id,
      userId: widget.transaksi.userId,
      namaPeminjam: _namaController.text.trim(),
      nimPeminjam: _nimController.text.trim(),
      emailPeminjam: _emailController.text.trim(),
      judulBuku: widget.transaksi.judulBuku,
      lamaPinjamHari: int.parse(_lamaPinjamController.text.trim()),
      status: StatusTransaksiPustaka.menungguVerifikasiBerkas,
      berkasLampiran: _berkasTerpilih,
    );

    Navigator.pop(context, diperbarui);
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Unggah Berkas (ID #${widget.transaksi.id})'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Validasi & Lampiran Dokumen Peminjaman',
                    style: tema.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _namaController,
                    decoration: const InputDecoration(
                      labelText: 'Nama Lengkap Mahasiswa *',
                      border: OutlineInputBorder(),
                    ),
                    validator: PerpustakaanValidator.validasiNamaMahasiswa,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _nimController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'NIM (12 Digit) *',
                      border: OutlineInputBorder(),
                    ),
                    validator: PerpustakaanValidator.validasiNim,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Email Mahasiswa *',
                      border: OutlineInputBorder(),
                    ),
                    validator: PerpustakaanValidator.validasiEmail,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _lamaPinjamController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Durasi Pinjam (1–14 Hari) *',
                      border: OutlineInputBorder(),
                    ),
                    validator: PerpustakaanValidator.validasiLamaPinjam,
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: _jenisDokumen,
                    decoration: const InputDecoration(
                      labelText: 'Jenis Dokumen Perpustakaan',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'Surat Keterangan Bebas Pustaka',
                        child: Text('Surat Keterangan Bebas Pustaka'),
                      ),
                      DropdownMenuItem(
                        value: 'Scan Kartu Tanda Mahasiswa (KTM)',
                        child: Text('Scan Kartu Tanda Mahasiswa (KTM)'),
                      ),
                      DropdownMenuItem(
                        value: 'Bukti Pembayaran Denda',
                        child: Text('Bukti Pembayaran Denda'),
                      ),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => _jenisDokumen = v);
                    },
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 48,
                    child: OutlinedButton.icon(
                      onPressed: _sedangMemproses ? null : _pilihBerkas,
                      icon: _sedangMemproses
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.upload_file),
                      label: Text(
                        _berkasTerpilih == null
                            ? 'Pilih Berkas Perangkat (PDF/JPG/PNG, maks. 5 MB)'
                            : '${_berkasTerpilih!.namaFile} (${_berkasTerpilih!.ukuranTerformat})',
                      ),
                    ),
                  ),
                  if (_pesanErrorBerkas != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      _pesanErrorBerkas!,
                      style: TextStyle(
                        color: tema.colorScheme.error,
                        fontSize: 12.5,
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 48,
                    child: FilledButton.icon(
                      onPressed: _simpanDanKembali,
                      icon: const Icon(Icons.check_circle_outline),
                      label: const Text('Simpan & Perbarui Status Transaksi'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


