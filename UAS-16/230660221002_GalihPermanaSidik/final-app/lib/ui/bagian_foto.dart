// Tugas 14 PAB: bagian foto pada form, dipisah dari halaman.
// Nama: Galih Permana Sidik | NIM 230660221002 | SI-VIIA
//
// Logika dan tampilan sama dengan Tugas 12 dan 13 (pilih foto, batal bukan
// error, kartu kesalahan dengan Coba Lagi, pratinjau dengan tombol hapus).
// Bedanya, kini berupa widget sendiri yang memberi tahu form lewat callback,
// supaya halaman form tidak membesar.
//
// Bantuan: Claude, memindahkan bagian foto menjadi widget terpisah.

import 'package:flutter/material.dart';

import '../services/foto_service.dart';

class BagianFoto extends StatefulWidget {
  const BagianFoto({
    super.key,
    required this.onBerubah,
    this.onMemuat,
    this.aktif = true,
    this.fotoService,
  });

  final ValueChanged<LampiranFoto?> onBerubah;
  final ValueChanged<bool>? onMemuat;
  final bool aktif;
  final FotoService? fotoService;

  @override
  State<BagianFoto> createState() => _BagianFotoState();
}

class _BagianFotoState extends State<BagianFoto> {
  late final FotoService _fotoService = widget.fotoService ?? FotoService();

  LampiranFoto? _lampiran;
  bool _memuat = false;
  FotoException? _kesalahan;
  SumberFoto _sumberTerakhir = SumberFoto.galeri;

  Future<void> _pilihFoto(SumberFoto sumber) async {
    setState(() {
      _memuat = true;
      _kesalahan = null;
      _sumberTerakhir = sumber;
    });
    widget.onMemuat?.call(true);

    try {
      final hasil = await _fotoService.pilih(sumber);
      if (!mounted) return;
      setState(() {
        _memuat = false;
        if (hasil != null) _lampiran = hasil;
      });
      widget.onMemuat?.call(false);
      if (hasil != null) widget.onBerubah(hasil);
      if (hasil == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Pemilihan foto dibatalkan.')),
        );
      }
    } on FotoException catch (e) {
      if (!mounted) return;
      setState(() {
        _memuat = false;
        _kesalahan = e;
      });
      widget.onMemuat?.call(false);
    }
  }

  void _hapusFoto() {
    setState(() {
      _lampiran = null;
      _kesalahan = null;
    });
    widget.onBerubah(null);
  }

  @override
  Widget build(BuildContext context) {
    final warna = Theme.of(context).colorScheme;
    final bisaPilih = widget.aktif && !_memuat;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_memuat)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 12),
                  Text('Memproses foto...'),
                ],
              ),
            ),
          ),
        if (!_memuat && _kesalahan != null) _kartuKesalahan(_kesalahan!),
        if (!_memuat && _lampiran != null) _kartuPreview(_lampiran!),
        if (!_memuat && _lampiran == null && _kesalahan == null)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 24),
            decoration: BoxDecoration(
              border: Border.all(color: warna.outlineVariant),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Icon(Icons.photo_camera_outlined, size: 40, color: warna.outline),
                const SizedBox(height: 8),
                const Text(
                  'Belum ada foto. Foto membantu petugas menilai kerusakan.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: bisaPilih ? () => _pilihFoto(SumberFoto.kamera) : null,
                icon: const Icon(Icons.photo_camera),
                label: const Text('Kamera'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: bisaPilih ? () => _pilihFoto(SumberFoto.galeri) : null,
                icon: const Icon(Icons.photo_library),
                label: const Text('Galeri'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _kartuPreview(LampiranFoto foto) {
    return Card(
      margin: const EdgeInsets.only(bottom: 4),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.memory(foto.bytes, height: 180, fit: BoxFit.cover),
          ListTile(
            dense: true,
            title: Text(foto.nama, maxLines: 1, overflow: TextOverflow.ellipsis),
            subtitle: Text(foto.ukuranTeks),
            trailing: IconButton(
              tooltip: 'Hapus foto',
              icon: const Icon(Icons.delete_outline),
              onPressed: _hapusFoto,
            ),
          ),
        ],
      ),
    );
  }

  Widget _kartuKesalahan(FotoException e) {
    final warna = Theme.of(context).colorScheme;

    String judul;
    IconData ikon;
    switch (e.jenis) {
      case JenisKesalahanFoto.izinDitolak:
        judul = 'Izin ditolak';
        ikon = Icons.no_photography_outlined;
        break;
      case JenisKesalahanFoto.tidakValid:
        judul = 'Foto tidak dapat dipakai';
        ikon = Icons.image_not_supported_outlined;
        break;
      case JenisKesalahanFoto.gagal:
        judul = 'Foto gagal diambil';
        ikon = Icons.error_outline;
        break;
    }

    return Card(
      color: warna.errorContainer,
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(ikon, color: warna.onErrorContainer),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    judul,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: warna.onErrorContainer,
                        ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(e.pesan, style: TextStyle(color: warna.onErrorContainer)),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: widget.aktif ? () => _pilihFoto(_sumberTerakhir) : null,
                icon: const Icon(Icons.refresh),
                label: const Text('Coba Lagi'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
