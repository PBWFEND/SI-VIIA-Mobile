import 'package:flutter/material.dart';

import 'service-api.dart';
import 'validators/validasi_buku.dart';

/// Halaman katalog untuk latihan konsumsi REST API.
/// GET mengambil data dan POST mengirim data buku contoh.
/// Halaman ini tidak terhubung ke Libsys atau katalog resmi perpustakaan.
class HalamanApi extends StatefulWidget {
  const HalamanApi({super.key, this.kodeAwal});

  /// Diisi ketika halaman dibuka dari hasil pemindaian barcode.
  final String? kodeAwal;

  @override
  State<HalamanApi> createState() => _HalamanApiState();
}

class _HalamanApiState extends State<HalamanApi> {
  final BukuApiService _service = BukuApiService();
  late final TextEditingController _pencarianController;

  List<DataBuku> _daftarBuku = [];
  bool _sedangMemuat = false;
  bool _sedangMengirim = false;
  String? _pesanError;
  String _kataKunci = '';

  @override
  void initState() {
    super.initState();
    _kataKunci = widget.kodeAwal ?? '';
    _pencarianController = TextEditingController(text: _kataKunci);
    _muatKatalog();
  }

  @override
  void dispose() {
    _pencarianController.dispose();
    _service.close();
    super.dispose();
  }

  List<DataBuku> get _bukuTampil {
    final kata = _kataKunci.trim().toLowerCase();
    if (kata.isEmpty) return _daftarBuku;

    return _daftarBuku.where((buku) {
      return buku.judul.toLowerCase().contains(kata) ||
          buku.penulis.toLowerCase().contains(kata) ||
          buku.kodeBarcode.toLowerCase().contains(kata);
    }).toList();
  }

  /// Mengambil data buku dari server menggunakan GET.
  Future<void> _muatKatalog() async {
    setState(() {
      _sedangMemuat = true;
      _pesanError = null;
    });

    try {
      final hasil = await _service.ambilKatalog();
      if (!mounted) return;

      setState(() {
        _daftarBuku = hasil;
        _sedangMemuat = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _pesanError = error.toString().replaceFirst('Exception: ', '');
        _sedangMemuat = false;
      });
    }
  }

  /// Membuka form untuk menyiapkan data yang akan dikirim menggunakan POST.
  Future<void> _bukaFormTambah() async {
    final bukuBaru = await showDialog<DataBuku>(
      context: context,
      builder: (context) => const FormBukuApiDialog(),
    );

    if (!mounted || bukuBaru == null) return;
    await _kirimBuku(bukuBaru);
  }

  /// Mengirim buku ke server menggunakan POST.
  Future<void> _kirimBuku(DataBuku buku) async {
    setState(() => _sedangMengirim = true);

    try {
      final bukuDariServer = await _service.kirimBuku(buku);
      if (!mounted) return;

      setState(() {
        _daftarBuku = [bukuDariServer, ..._daftarBuku];
        _sedangMengirim = false;
      });

      _tampilkanPesan(
        'Data berhasil dikirim. ID server: ${bukuDariServer.id}',
      );
    } catch (error) {
      if (!mounted) return;

      setState(() => _sedangMengirim = false);
      final detailError = error.toString().replaceFirst('Exception: ', '');
      _tampilkanPesan('Pengiriman gagal: $detailError');
    }
  }

  void _tampilkanPesan(String pesan) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(pesan)));
  }

  Widget _pesanKosong(String judul, String keterangan) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        const SizedBox(height: 90),
        const Icon(Icons.menu_book_outlined, size: 64),
        const SizedBox(height: 12),
        Center(
          child: Text(
            judul,
            style: const TextStyle(fontWeight: FontWeight.w600),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 6),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Text(keterangan, textAlign: TextAlign.center),
        ),
      ],
    );
  }

  Widget _kontenHalaman() {
    if (_sedangMemuat) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 12),
            Text('Sedang mengambil katalog dari server...'),
          ],
        ),
      );
    }

    if (_pesanError != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cloud_off, size: 56),
              const SizedBox(height: 12),
              Text(
                'Katalog gagal dimuat',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(_pesanError!, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _muatKatalog,
                icon: const Icon(Icons.refresh),
                label: const Text('Coba Lagi'),
              ),
            ],
          ),
        ),
      );
    }

    if (_daftarBuku.isEmpty) {
      return _pesanKosong(
        'Belum ada data buku simulasi.',
        'Gunakan tombol "Kirim Buku (POST)" untuk menambahkan data latihan. '
            'Isi kode barcode DEMO-RAKUS-BOOK-001 agar dapat diuji dengan QR contoh.',
      );
    }

    final bukuTampil = _bukuTampil;
    if (bukuTampil.isEmpty) {
      return _pesanKosong(
        'Buku tidak ditemukan',
        'Tidak ada buku dengan judul, penulis, atau kode barcode '
            '"$_kataKunci". Periksa kode atau tambahkan buku contoh dengan kode yang sama.',
      );
    }

    return RefreshIndicator(
      onRefresh: _muatKatalog,
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 100),
        itemCount: bukuTampil.length,
        itemBuilder: (context, index) {
          final buku = bukuTampil[index];
          final tersedia = buku.stok > 0;

          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: CircleAvatar(
                child: Icon(
                  tersedia ? Icons.menu_book : Icons.book_outlined,
                ),
              ),
              title: Text(
                buku.judul,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Penulis: ${buku.penulis}'),
                    Text('Penerbit: ${buku.penerbit}'),
                    Text('Tahun: ${buku.tahunTerbit}'),
                    Text('Kategori: ${buku.kategori}'),
                    Text('Stok: ${buku.stok}'),
                    if (buku.kodeBarcode.isNotEmpty)
                      Text('Barcode: ${buku.kodeBarcode}'),
                    const SizedBox(height: 6),
                    Chip(
                      label: Text(buku.status),
                      visualDensity: VisualDensity.compact,
                    ),
                    Text(
                      'ID server: ${buku.id}',
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ],
                ),
              ),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SI RAKUS — REST API'),
        actions: [
          IconButton(
            tooltip: 'Muat ulang katalog (GET)',
            onPressed: _sedangMemuat ? null : _muatKatalog,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(12, 12, 12, 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.secondaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              'Mode latihan REST API. Data berasal dari API simulasi, bukan katalog resmi Libsys.',
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
            child: TextField(
              controller: _pencarianController,
              onChanged: (nilai) => setState(() => _kataKunci = nilai),
              decoration: InputDecoration(
                labelText: 'Cari judul, penulis, atau scan barcode',
                hintText: 'Contoh: DEMO-RAKUS-BOOK-001',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  tooltip: 'Hapus pencarian',
                  onPressed: _kataKunci.isEmpty
                      ? null
                      : () {
                          _pencarianController.clear();
                          setState(() => _kataKunci = '');
                        },
                  icon: const Icon(Icons.clear),
                ),
                border: const OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(child: _kontenHalaman()),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _sedangMengirim ? null : _bukaFormTambah,
        icon: _sedangMengirim
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(Icons.send),
        label: Text(
          _sedangMengirim ? 'Mengirim...' : 'Kirim Buku (POST)',
        ),
      ),
    );
  }
}

/// Form sederhana untuk menyiapkan payload POST.
/// Kode barcode opsional; isi untuk menguji pencarian hasil scan.
class FormBukuApiDialog extends StatefulWidget {
  const FormBukuApiDialog({super.key});

  @override
  State<FormBukuApiDialog> createState() => _FormBukuApiDialogState();
}

class _FormBukuApiDialogState extends State<FormBukuApiDialog> {
  final _formKey = GlobalKey<FormState>();

  final _judulController = TextEditingController();
  final _penulisController = TextEditingController();
  final _penerbitController = TextEditingController();
  final _tahunController = TextEditingController(text: '2024');
  final _kategoriController = TextEditingController(text: 'Informatika');
  final _ringkasanController = TextEditingController();
  final _stokController = TextEditingController(text: '1');
  final _kodeBarcodeController = TextEditingController();

  @override
  void dispose() {
    _judulController.dispose();
    _penulisController.dispose();
    _penerbitController.dispose();
    _tahunController.dispose();
    _kategoriController.dispose();
    _ringkasanController.dispose();
    _stokController.dispose();
    _kodeBarcodeController.dispose();
    super.dispose();
  }

  void _kirimForm() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final buku = DataBuku(
      id: '',
      judul: _judulController.text.trim(),
      penulis: _penulisController.text.trim(),
      penerbit: _penerbitController.text.trim(),
      tahunTerbit: int.parse(_tahunController.text.trim()),
      kategori: _kategoriController.text.trim(),
      ringkasan: _ringkasanController.text.trim(),
      stok: int.parse(_stokController.text.trim()),
      kodeBarcode: _kodeBarcodeController.text.trim(),
    );

    Navigator.pop(context, buku);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Simulasi Kirim Data Buku'),
      content: SizedBox(
        width: 440,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _field(
                  _judulController,
                  'Judul buku',
                  validator: (nilai) => ValidasiBuku.teksWajib(
                    nilai,
                    namaField: 'Judul buku',
                    minimal: 2,
                    maksimal: 120,
                  ),
                ),
                _field(
                  _penulisController,
                  'Penulis',
                  validator: (nilai) => ValidasiBuku.teksWajib(
                    nilai,
                    namaField: 'Penulis',
                    minimal: 2,
                    maksimal: 80,
                  ),
                ),
                _field(
                  _penerbitController,
                  'Penerbit',
                  validator: (nilai) => ValidasiBuku.teksWajib(
                    nilai,
                    namaField: 'Penerbit',
                    minimal: 2,
                    maksimal: 80,
                  ),
                ),
                _field(
                  _tahunController,
                  'Tahun terbit',
                  keyboardType: TextInputType.number,
                  validator: ValidasiBuku.tahunTerbit,
                ),
                _field(
                  _kategoriController,
                  'Kategori',
                  validator: (nilai) => ValidasiBuku.teksWajib(
                    nilai,
                    namaField: 'Kategori',
                    minimal: 2,
                    maksimal: 40,
                  ),
                ),
                _field(
                  _ringkasanController,
                  'Ringkasan',
                  maxLines: 3,
                  validator: (nilai) => ValidasiBuku.teksWajib(
                    nilai,
                    namaField: 'Ringkasan',
                    minimal: 10,
                    maksimal: 500,
                  ),
                ),
                _field(
                  _stokController,
                  'Jumlah stok',
                  keyboardType: TextInputType.number,
                  validator: ValidasiBuku.jumlahStok,
                ),
                _field(
                  _kodeBarcodeController,
                  'Kode barcode / ISBN (opsional)',
                  validator: ValidasiBuku.kodeBarcode,
                ),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Untuk pengujian QR contoh, isi: DEMO-RAKUS-BOOK-001',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        FilledButton.icon(
          onPressed: _kirimForm,
          icon: const Icon(Icons.send),
          label: const Text('Kirim'),
        ),
      ],
    );
  }

  Widget _field(
    TextEditingController controller,
    String label, {
    TextInputType? keyboardType,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: validator,
      ),
    );
  }
}
