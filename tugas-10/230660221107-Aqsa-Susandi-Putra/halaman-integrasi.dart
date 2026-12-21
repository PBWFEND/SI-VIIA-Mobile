// lib/pages/halaman_integrasi.dart
// Tugas 10 — Integrasi Data dan Proses Bisnis
// Aplikasi : Absensi Pekerja DAMRI
// Nama     : Aqsal Susandi Putra
// NIM      : 230660221107
//
// Halaman daftar pengajuan izin terintegrasi. Halaman membedakan empat kondisi:
// loading, data (sukses), data kosong, dan error (dengan tombol "Coba Lagi").
// Tidak ada kode HTTP maupun parsing JSON di file ini: semuanya ada di
// IntegrasiService.
//
// Bantuan: Claude — menyusun kerangka kode dan komentar; pemetaan identifier,
//          perbaikan service, dan pengujian dilakukan serta diverifikasi oleh penulis.

import 'package:flutter/material.dart';

import '../models/data_pengajuan.dart';
import '../models/pengajuan_ringkas.dart';
import '../services/integrasi_service.dart';

class HalamanIntegrasi extends StatefulWidget {
  const HalamanIntegrasi({super.key});

  @override
  State<HalamanIntegrasi> createState() => _HalamanIntegrasiState();
}

class _HalamanIntegrasiState extends State<HalamanIntegrasi> {
  bool _sedangMemuat =
      true; // true sejak awal agar loading tampil di frame pertama
  String? _pesanError; // tidak null = kondisi error
  List<PengajuanRingkas> _daftar = [];
  StatusPengajuan? _filter; // null = semua status

  @override
  void initState() {
    super.initState();
    _muatData();
  }

  // Alur: loading -> panggil service -> simpan hasil / simpan pesan error.
  // Dipanggil juga oleh tombol "Coba Lagi" dan tombol muat ulang.
  Future<void> _muatData() async {
    setState(() {
      _sedangMemuat = true;
      _pesanError = null;
    });
    try {
      final hasil = await IntegrasiService.ambilDataTerintegrasi();
      if (!mounted) {
        return;
      }
      setState(() {
        _daftar = hasil;
        _sedangMemuat = false;
      });
    } on ApiException catch (e) {
      if (!mounted) {
        return;
      }
      setState(() {
        _pesanError = e.pesan;
        _sedangMemuat = false;
      });
    }
  }

  // Daftar yang tampil: seluruh data atau yang sesuai filter status.
  List<PengajuanRingkas> get _daftarTampil {
    if (_filter == null) {
      return _daftar;
    }
    return _daftar.where((p) => p.status == _filter).toList();
  }

  int _hitung(StatusPengajuan status) {
    return _daftar.where((p) => p.status == status).length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengajuan Izin Pekerja'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Muat ulang',
            // Dinonaktifkan selama memuat agar permintaan tidak ganda.
            onPressed: _sedangMemuat ? null : _muatData,
          ),
        ],
      ),
      body: _bangunKonten(),
    );
  }

  Widget _bangunKonten() {
    // 1. Loading
    if (_sedangMemuat) {
      return const Center(child: CircularProgressIndicator());
    }
    // 2. Error + tombol coba lagi
    if (_pesanError != null) {
      return PesanError(pesan: _pesanError!, onCobaLagi: _muatData);
    }

    // 3 dan 4. Kosong atau sukses: filter tetap tampil agar dapat diubah.
    final tampil = _daftarTampil;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Wrap(
            spacing: 8,
            children: [
              _bangunChip('Semua (${_daftar.length})', null),
              _bangunChip(
                'Menunggu (${_hitung(StatusPengajuan.menunggu)})',
                StatusPengajuan.menunggu,
              ),
              _bangunChip(
                'Disetujui (${_hitung(StatusPengajuan.disetujui)})',
                StatusPengajuan.disetujui,
              ),
              _bangunChip(
                'Ditolak (${_hitung(StatusPengajuan.ditolak)})',
                StatusPengajuan.ditolak,
              ),
            ],
          ),
        ),
        Expanded(
          child: tampil.isEmpty
              // Data kosong dibedakan dari error: ini bukan kegagalan.
              ? PesanKosong(
                  pesan: _daftar.isEmpty
                      ? 'Belum ada pengajuan izin.'
                      : 'Tidak ada pengajuan dengan status ini.',
                )
              : ListView.builder(
                  padding: const EdgeInsets.only(top: 4, bottom: 16),
                  itemCount: tampil.length,
                  itemBuilder: (context, index) {
                    return ItemPengajuan(data: tampil[index]);
                  },
                ),
        ),
      ],
    );
  }

  Widget _bangunChip(String label, StatusPengajuan? nilai) {
    return ChoiceChip(
      label: Text(label),
      selected: _filter == nilai,
      onSelected: (_) {
        setState(() {
          _filter = nilai;
        });
      },
    );
  }
}

// Satu baris pengajuan: nama pemohon (dari /users) + perihal dan status (dari /todos).
class ItemPengajuan extends StatelessWidget {
  const ItemPengajuan({super.key, required this.data});

  final PengajuanRingkas data;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    // Warna status dari tema (bukan ditulis langsung).
    final Color warnaStatus = data.status == StatusPengajuan.disetujui
        ? skema.primary
        : data.status == StatusPengajuan.ditolak
        ? skema.error
        : skema.tertiary;

    final inisial = data.namaPemohon.isNotEmpty ? data.namaPemohon[0] : '?';

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        isThreeLine: true,
        leading: CircleAvatar(child: Text(inisial)),
        title: Text(
          data.perihal,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: teks.titleMedium,
        ),
        subtitle: Text(
          'Pemohon: ${data.namaPemohon}  •  #${data.id}',
          style: teks.bodySmall?.copyWith(color: skema.onSurfaceVariant),
        ),
        trailing: Chip(
          label: Text(data.status.label),
          labelStyle: TextStyle(
            color: warnaStatus,
            fontWeight: FontWeight.bold,
          ),
          side: BorderSide(color: warnaStatus),
        ),
      ),
    );
  }
}

// Kondisi error: pesan informatif + tombol "Coba Lagi".
class PesanError extends StatelessWidget {
  const PesanError({super.key, required this.pesan, required this.onCobaLagi});

  final String pesan;
  final VoidCallback onCobaLagi;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cloud_off, size: 64, color: skema.error),
            const SizedBox(height: 12),
            Text('Gagal memuat data', style: teks.titleMedium),
            const SizedBox(height: 4),
            Text(
              pesan,
              textAlign: TextAlign.center,
              style: teks.bodyMedium?.copyWith(color: skema.onSurfaceVariant),
            ),
            const SizedBox(height: 16),
            FilledButton(onPressed: onCobaLagi, child: const Text('Coba Lagi')),
          ],
        ),
      ),
    );
  }
}

// Kondisi data kosong: bukan error, tidak ada tombol coba lagi.
class PesanKosong extends StatelessWidget {
  const PesanKosong({super.key, required this.pesan});

  final String pesan;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.inbox_outlined, size: 64, color: skema.outline),
            const SizedBox(height: 12),
            Text(
              pesan,
              textAlign: TextAlign.center,
              style: teks.bodyMedium?.copyWith(color: skema.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}
