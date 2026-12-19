import 'package:flutter/material.dart';

import '../models/detail_peminjaman_model.dart';
import 'halaman_pengajuan_berkas.dart';

class HalamanDetailPeminjaman extends StatefulWidget {
  final DetailPeminjamanModel transaksi;

  const HalamanDetailPeminjaman({super.key, required this.transaksi});

  @override
  State<HalamanDetailPeminjaman> createState() =>
      _HalamanDetailPeminjamanState();
}

class _HalamanDetailPeminjamanState extends State<HalamanDetailPeminjaman> {
  late DetailPeminjamanModel _data;

  @override
  void initState() {
    super.initState();
    _data = widget.transaksi;
  }

  Future<void> _bukaFormPengajuan() async {
    final hasil = await Navigator.push<DetailPeminjamanModel>(
      context,
      MaterialPageRoute(
        builder: (_) => HalamanPengajuanBerkas(transaksi: _data),
      ),
    );
    if (hasil != null && mounted) {
      setState(() => _data = hasil);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Transaksi #${_data.id}'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'ID Transaksi: #${_data.id}',
                          style: tema.textTheme.labelLarge?.copyWith(
                            color: tema.colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Chip(label: Text(_data.labelStatus)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _data.judulBuku,
                      style: tema.textTheme.titleLarge
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const Divider(height: 24),
                    _barisInfo('Nama Peminjam', _data.namaPeminjam),
                    _barisInfo('NIM Mahasiswa', _data.nimPeminjam),
                    _barisInfo('Email', _data.emailPeminjam),
                    _barisInfo('Durasi Pinjam', '${_data.lamaPinjamHari} hari'),
                    _barisInfo(
                      'Berkas Lampiran',
                      _data.berkasLampiran != null
                          ? '${_data.berkasLampiran!.namaFile} (${_data.berkasLampiran!.ukuranTerformat})'
                          : 'Belum ada berkas diunggah',
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 48,
                      child: FilledButton.icon(
                        onPressed: _bukaFormPengajuan,
                        icon: const Icon(Icons.attach_file),
                        label: const Text(
                            'Lengkapi / Unggah Berkas Administrasi'),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 48,
                      child: OutlinedButton.icon(
                        onPressed: () => Navigator.pop(context, _data),
                        icon: const Icon(Icons.arrow_back),
                        label: const Text('Kembali ke Daftar Peminjaman'),
                      ),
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

  Widget _barisInfo(String label, String nilai) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(label,
                style: const TextStyle(color: Colors.black54, fontSize: 13.5)),
          ),
          Expanded(
            child: Text(nilai,
                style: const TextStyle(
                    fontWeight: FontWeight.w600, fontSize: 13.5)),
          ),
        ],
      ),
    );
  }
}


