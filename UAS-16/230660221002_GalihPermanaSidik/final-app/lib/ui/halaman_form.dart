// Tugas 14 PAB: halaman form Buat Laporan.
// Nama: Galih Permana Sidik | NIM 230660221002 | SI-VIIA
//
// Form dari Tugas 12 dan 13 (enam validator, tanggal, email opsional, foto)
// kini mengirim lewat LaporanRepository. Saat mengirim, tombol dinonaktifkan
// dan berubah menjadi "Mengirim..." agar tidak terkirim dua kali. Bila gagal,
// isian tidak dikosongkan dan pengguna bisa mencoba lagi.
//
// Bantuan: Claude, menyambungkan form ke repository dan menyusun status
// mengirim. Validator dan aturannya dibawa dari Tugas 12 dan 13.

import 'package:flutter/material.dart';

import '../data/laporan_repository.dart';
import '../models/laporan.dart';
import '../services/foto_service.dart';
import '../services/sumber_data.dart';
import '../validators/validator_laporan.dart';
import 'bagian_foto.dart';
import 'tampilan_status.dart';
import 'tema.dart';

class HalamanForm extends StatefulWidget {
  const HalamanForm({super.key, required this.repo});

  final LaporanRepository repo;

  @override
  State<HalamanForm> createState() => _HalamanFormState();
}

class _HalamanFormState extends State<HalamanForm> {
  final _formKey = GlobalKey<FormState>();
  final _lokasiController = TextEditingController();
  final _deskripsiController = TextEditingController();
  final _tanggalController = TextEditingController();
  final _emailController = TextEditingController();

  String? _kategori;
  DateTime? _tanggal;
  LampiranFoto? _lampiran;
  bool _fotoMemuat = false;
  bool _mengirim = false;

  @override
  void dispose() {
    _lokasiController.dispose();
    _deskripsiController.dispose();
    _tanggalController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _pilihTanggal() async {
    final sekarang = DateTime.now();
    final hariIni = DateTime(sekarang.year, sekarang.month, sekarang.day);
    final hasil = await showDatePicker(
      context: context,
      initialDate: _tanggal ?? hariIni,
      firstDate: hariIni.subtract(
        const Duration(days: ValidatorLaporan.batasHariKebelakang),
      ),
      lastDate: hariIni,
    );
    if (!mounted || hasil == null) return;
    setState(() {
      _tanggal = hasil;
      _tanggalController.text = formatTanggal(hasil);
    });
  }

  Future<void> _kirim() async {
    if (!_formKey.currentState!.validate()) return;

    final email = _emailController.text.trim();
    setState(() => _mengirim = true);
    try {
      final laporan = await widget.repo.tambah(
        LaporanBaru(
          kategori: _kategori!,
          lokasi: _lokasiController.text.trim(),
          deskripsi: _deskripsiController.text.trim(),
          tanggalKejadian: _tanggal!,
          email: email.isEmpty ? null : email,
          fotoBytes: _lampiran?.bytes,
        ),
      );
      if (!mounted) return;
      Navigator.pop(context, laporan);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _mengirim = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Laporan belum terkirim. ${e.pesan}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buat Laporan')),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(Jarak.m),
              children: [
                TextFormField(
                  controller: _lokasiController,
                  enabled: !_mengirim,
                  decoration: const InputDecoration(
                    labelText: 'Lokasi',
                    hintText: 'Contoh: Gedung B, R. 204',
                    border: OutlineInputBorder(),
                  ),
                  validator: ValidatorLaporan.lokasi,
                ),
                const SizedBox(height: Jarak.m),
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(
                    labelText: 'Kategori',
                    border: OutlineInputBorder(),
                  ),
                  hint: const Text('Pilih kategori'),
                  items: ValidatorLaporan.kategoriValid
                      .map((k) => DropdownMenuItem(value: k, child: Text(k)))
                      .toList(),
                  onChanged: _mengirim ? null : (v) => _kategori = v,
                  validator: ValidatorLaporan.kategori,
                ),
                const SizedBox(height: Jarak.m),
                TextFormField(
                  controller: _tanggalController,
                  readOnly: true,
                  onTap: _mengirim ? null : _pilihTanggal,
                  decoration: const InputDecoration(
                    labelText: 'Tanggal kejadian',
                    hintText: 'Pilih tanggal',
                    suffixIcon: Icon(Icons.calendar_today),
                    border: OutlineInputBorder(),
                  ),
                  validator: (_) => ValidatorLaporan.tanggalKejadian(_tanggal),
                ),
                const SizedBox(height: Jarak.m),
                TextFormField(
                  controller: _deskripsiController,
                  enabled: !_mengirim,
                  maxLines: 4,
                  maxLength: ValidatorLaporan.maxDeskripsi,
                  decoration: const InputDecoration(
                    labelText: 'Deskripsi',
                    hintText: 'Jelaskan kerusakan singkat',
                    alignLabelWithHint: true,
                    border: OutlineInputBorder(),
                  ),
                  validator: ValidatorLaporan.deskripsi,
                ),
                const SizedBox(height: Jarak.s),
                TextFormField(
                  controller: _emailController,
                  enabled: !_mengirim,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email kontak (opsional)',
                    hintText: 'nama@kampus.ac.id',
                    border: OutlineInputBorder(),
                  ),
                  validator: ValidatorLaporan.email,
                ),
                const SizedBox(height: Jarak.l),
                Text(
                  'Foto kerusakan (opsional)',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: Jarak.s),
                BagianFoto(
                  aktif: !_mengirim,
                  onBerubah: (f) => _lampiran = f,
                  onMemuat: (m) => setState(() => _fotoMemuat = m),
                ),
                const SizedBox(height: Jarak.l),
                FilledButton(
                  onPressed: (_mengirim || _fotoMemuat) ? null : _kirim,
                  child: Text(_mengirim ? 'Mengirim...' : 'Kirim laporan'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
