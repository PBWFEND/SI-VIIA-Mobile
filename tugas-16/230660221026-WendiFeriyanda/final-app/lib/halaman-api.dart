import 'package:flutter/material.dart';

import 'service-api.dart';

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

    return LayoutBuilder(
      builder: (context, constraints) {
        // Pada layar lebar, kartu buku ditata dua kolom. Pada layar sempit,
        // kartu menggunakan satu kolom agar informasi tetap mudah dibaca.
        final lebarKonten = constraints.maxWidth.clamp(0.0, 1200.0).toDouble();
        final duaKolom = lebarKonten >= 720;
        final paddingHorizontal = duaKolom ? 20.0 : 12.0;
        final jarakKartu = duaKolom ? 16.0 : 12.0;
        final lebarArea = lebarKonten - (paddingHorizontal * 2);
        final lebarKartu = duaKolom
            ? (lebarArea - jarakKartu) / 2
            : lebarArea;

        return RefreshIndicator(
          onRefresh: _muatKatalog,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.fromLTRB(
              paddingHorizontal,
              8,
              paddingHorizontal,
              112,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: SizedBox(
                  width: lebarKonten,
                  child: Wrap(
                    spacing: jarakKartu,
                    runSpacing: jarakKartu,
                    children: [
                      for (final buku in bukuTampil)
                        SizedBox(
                          width: lebarKartu,
                          child: _kartuBukuResponsif(buku),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  /// Kartu ringkas yang tetap menampilkan informasi inti buku pada
  /// layar sempit maupun lebar.
  Widget _kartuBukuResponsif(DataBuku buku) {
    final tersedia = buku.stok > 0;
    final tema = Theme.of(context);

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  child: Icon(
                    tersedia ? Icons.menu_book : Icons.book_outlined,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    buku.judul,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: tema.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _detailBuku('Penulis', buku.penulis),
            _detailBuku('Penerbit', buku.penerbit),
            _detailBuku('Tahun', buku.tahunTerbit.toString()),
            _detailBuku('Kategori', buku.kategori),
            _detailBuku('Stok', buku.stok.toString()),
            if (buku.kodeBarcode.isNotEmpty)
              _detailBuku('Barcode', buku.kodeBarcode),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Chip(
                  label: Text(buku.status),
                  visualDensity: VisualDensity.compact,
                ),
                Text(
                  'ID server: ${buku.id}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: tema.textTheme.labelSmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailBuku(String label, String nilai) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 3),
      child: Text(
        '$label: $nilai',
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.bodyMedium,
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
      body: LayoutBuilder(
        builder: (context, constraints) {
          final lebarKonten = constraints.maxWidth.clamp(0.0, 1200.0).toDouble();
          final paddingHorizontal = lebarKonten >= 720 ? 20.0 : 12.0;

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: SizedBox(
                width: lebarKonten,
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      margin: EdgeInsets.fromLTRB(
                        paddingHorizontal,
                        12,
                        paddingHorizontal,
                        8,
                      ),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.secondaryContainer,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'Mode latihan REST API. Data berasal dari API simulasi, '
                        'bukan katalog resmi Libsys.',
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(
                        paddingHorizontal,
                        0,
                        paddingHorizontal,
                        8,
                      ),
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
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        tooltip: 'Tambah dan kirim data buku melalui POST',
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

  String? _wajibDiisi(String? nilai, String namaField) {
    if (nilai == null || nilai.trim().isEmpty) {
      return '$namaField wajib diisi.';
    }
    return null;
  }

  void _kirimForm() {
    if (!_formKey.currentState!.validate()) return;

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
    final ukuranLayar = MediaQuery.sizeOf(context);
    final lebarDialog =
        (ukuranLayar.width - 80).clamp(240.0, 520.0).toDouble();
    final tinggiKonten =
        (ukuranLayar.height * 0.65).clamp(240.0, 640.0).toDouble();

    return AlertDialog(
      title: Text(
        'Simulasi Kirim Data Buku',
        style: Theme.of(context).textTheme.titleLarge,
      ),
      content: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: lebarDialog,
          maxHeight: tinggiKonten,
        ),
        child: SizedBox(
          width: lebarDialog,
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _field(_judulController, 'Judul buku'),
                  _field(_penulisController, 'Penulis'),
                  _field(_penerbitController, 'Penerbit'),
                  _field(
                    _tahunController,
                    'Tahun terbit',
                    keyboardType: TextInputType.number,
                    validator: (nilai) {
                      if (nilai == null || nilai.trim().isEmpty) {
                        return 'Tahun terbit wajib diisi.';
                      }
                      final angka = int.tryParse(nilai.trim());
                      if (angka == null || angka < 1000 || angka > 2100) {
                        return 'Masukkan tahun antara 1000–2100.';
                      }
                      return null;
                    },
                  ),
                  _field(_kategoriController, 'Kategori'),
                  _field(
                    _ringkasanController,
                    'Ringkasan',
                    maxLines: 3,
                  ),
                  _field(
                    _stokController,
                    'Jumlah stok',
                    keyboardType: TextInputType.number,
                    validator: (nilai) {
                      if (nilai == null || nilai.trim().isEmpty) {
                        return 'Jumlah stok wajib diisi.';
                      }
                      final angka = int.tryParse(nilai.trim());
                      if (angka == null || angka < 0) {
                        return 'Stok harus bilangan bulat minimal 0.';
                      }
                      return null;
                    },
                  ),
                  _field(
                    _kodeBarcodeController,
                    'Kode barcode / ISBN (opsional)',
                    validator: (_) => null,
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
      ),
      actionsPadding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
      actions: [
        TextButton(
          style: TextButton.styleFrom(
            minimumSize: const Size(48, 48),
          ),
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        FilledButton.icon(
          style: FilledButton.styleFrom(
            minimumSize: const Size(48, 48),
          ),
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
        textInputAction:
            maxLines > 1 ? TextInputAction.newline : TextInputAction.next,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: validator ?? (nilai) => _wajibDiisi(nilai, label),
      ),
    );
  }
}
