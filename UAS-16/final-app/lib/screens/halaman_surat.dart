
import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../models/surat_masuk.dart';
import '../services/foto_service.dart';
import '../services/surat_repository.dart';

class HasilFormSurat {
  final String judul;
  final String pengirim;
  final String status;
  final Uint8List? fotoBytes;

  HasilFormSurat({
    required this.judul,
    required this.pengirim,
    required this.status,
    this.fotoBytes,
  });
}

class HalamanSurat extends StatefulWidget {
  const HalamanSurat({super.key});

  @override
  State<HalamanSurat> createState() => _HalamanSuratState();
}

class _HalamanSuratState extends State<HalamanSurat> {
  final SuratRepository _repository = SuratRepository.instance;

  List<SuratMasuk> get _daftarSurat => _repository.daftarSurat;

  String _role = 'Pengurus';
  String _kataKunci = '';

  bool get _adalahSekretaris => _role == 'Sekretaris';

  @override
  void initState() {
    super.initState();
    _repository.addListener(_perbaruiTampilan);
  }

  void _perbaruiTampilan() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _repository.removeListener(_perbaruiTampilan);
    super.dispose();
  }

  // CREATE - TAMBAH SURAT
  Future<void> _tambahSurat() async {
    final hasil = await showDialog<HasilFormSurat>(
      context: context,
      builder: (context) => const FormSuratDialog(
        judulDialog: 'Tambah Surat',
        teksTombol: 'Simpan',
        bolehUbahStatus: false,
      ),
    );

    if (!mounted || hasil == null) return;

    final suratBaru = SuratMasuk(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      judul: hasil.judul,
      pengirim: hasil.pengirim,
      status: 'Belum diperiksa',
      fotoBytes: hasil.fotoBytes,
    );

    _repository.tambahSurat(suratBaru);
    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Surat berhasil ditambahkan'),
      ),
    );
  }

  // UPDATE - EDIT SURAT
  Future<void> _editSurat(SuratMasuk surat) async {
    if (!_adalahSekretaris) return;

    final hasil = await showDialog<HasilFormSurat>(
      context: context,
      builder: (context) => FormSuratDialog(
        judulDialog: 'Edit Surat',
        teksTombol: 'Simpan Perubahan',
        surat: surat,
        fotoAwal: surat.fotoBytes,
        bolehUbahStatus: true,
      ),
    );

    if (!mounted || hasil == null) return;

    _repository.ubahSurat(
      SuratMasuk(
        id: surat.id,
        judul: hasil.judul,
        pengirim: hasil.pengirim,
        status: hasil.status,
        fotoBytes: hasil.fotoBytes,
      ),
    );
    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Surat berhasil diperbarui'),
      ),
    );
  }

  // DELETE - HAPUS SURAT
  Future<void> _konfirmasiHapus(SuratMasuk surat) async {
    if (!_adalahSekretaris) return;

    final yakin = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Surat'),
        content: Text(
          'Apakah Anda yakin ingin menghapus surat "${surat.judul}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (!mounted || yakin != true) return;

    _repository.hapusSurat(surat.id);
    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Surat berhasil dihapus'),
      ),
    );
  }

  // READ - DETAIL SURAT
  void _lihatDetail(SuratMasuk surat) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Detail Surat'),
        content: SizedBox(
          width: 400,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Judul Surat',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(surat.judul),
                const SizedBox(height: 12),
                const Text(
                  'Pengirim',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(surat.pengirim),
                const SizedBox(height: 12),
                const Text(
                  'Status',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(surat.status),
                const SizedBox(height: 16),
                const Text(
                  'Dokumentasi Surat',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                if (surat.fotoBytes != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.memory(
                      surat.fotoBytes!,
                      width: double.infinity,
                      height: 200,
                      fit: BoxFit.contain,
                    ),
                  )
                else
                  Container(
                    width: double.infinity,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.image_not_supported_outlined,
                          size: 36,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Belum ada dokumentasi foto',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  // PENCARIAN
  List<SuratMasuk> get _suratDitampilkan {
    if (_kataKunci.isEmpty) return _daftarSurat;

    return _daftarSurat.where((surat) {
      final kataKunci = _kataKunci.toLowerCase();

      return surat.judul.toLowerCase().contains(kataKunci) ||
          surat.pengirim.toLowerCase().contains(kataKunci);
    }).toList();
  }

  Color _warnaStatus(String status) {
    return status == 'Belum diperiksa'
        ? Colors.redAccent
        : Colors.deepPurple;
  }

  Widget _lencanaStatus(String status) {
    final belumDiperiksa = status == 'Belum diperiksa';

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: belumDiperiksa
            ? const Color(0xFFFFE5E5)
            : const Color(0xFFF1E8FF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: _warnaStatus(status),
        ),
      ),
    );
  }

  // KARTU RINGKASAN
  Widget _kartuRingkasan({
    required String judul,
    required int jumlah,
    required IconData ikon,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 14,
          horizontal: 10,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(ikon, color: Colors.deepPurple, size: 24),
            const SizedBox(height: 6),
            Text(
              judul,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              jumlah.toString(),
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bagianRingkasan() {
    final belumDicek = _daftarSurat
        .where((surat) => surat.status == 'Belum diperiksa')
        .length;

    return Row(
      children: [
        _kartuRingkasan(
          judul: 'Total Surat',
          jumlah: _daftarSurat.length,
          ikon: Icons.mail_outline,
        ),
        const SizedBox(width: 12),
        _kartuRingkasan(
          judul: 'Belum Dicek',
          jumlah: belumDicek,
          ikon: Icons.mark_email_unread_outlined,
        ),
      ],
    );
  }

  // ITEM DAFTAR SURAT
  Widget _itemSurat(SuratMasuk surat) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 8),
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 6,
        ),
        leading: const CircleAvatar(
          radius: 20,
          backgroundColor: Color(0xFFF1E8FF),
          child: Icon(
            Icons.mail_outline,
            color: Colors.deepPurple,
            size: 20,
          ),
        ),
        title: Text(
          surat.judul,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                surat.pengirim,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 6),
              _lencanaStatus(surat.status),
              if (surat.fotoBytes != null) ...[
                const SizedBox(height: 5),
                const Row(
                  children: [
                    Icon(
                      Icons.camera_alt_outlined,
                      size: 13,
                      color: Colors.deepPurple,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'Memiliki dokumentasi foto',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
        onTap: () => _lihatDetail(surat),
        trailing: _adalahSekretaris
            ? PopupMenuButton<String>(
                onSelected: (pilihan) {
                  if (pilihan == 'edit') {
                    _editSurat(surat);
                  } else if (pilihan == 'hapus') {
                    _konfirmasiHapus(surat);
                  }
                },
                itemBuilder: (context) => const [
                  PopupMenuItem(
                    value: 'edit',
                    child: Text('Edit'),
                  ),
                  PopupMenuItem(
                    value: 'hapus',
                    child: Text(
                      'Hapus',
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ],
              )
            : const Icon(
                Icons.chevron_right,
                color: Colors.grey,
              ),
      ),
    );
  }

  // KONDISI KOSONG
  Widget _kondisiKosong() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.inbox_outlined,
            size: 56,
            color: Colors.grey,
          ),
          const SizedBox(height: 10),
          Text(
            _daftarSurat.isEmpty
                ? 'Belum ada surat masuk'
                : 'Surat tidak ditemukan',
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  // TAMPILAN UTAMA
  @override
  Widget build(BuildContext context) {
    final daftarTampil = _suratDitampilkan;

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 2),
              child: Text(
                'Surat Masuk UKM',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Kelola surat masuk dengan mudah',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.black54,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _bagianRingkasan(),
            ),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Icon(
                    Icons.person_outline,
                    size: 18,
                    color: Colors.deepPurple,
                  ),
                  const SizedBox(width: 6),
                  const Text(
                    'Masuk sebagai: ',
                    style: TextStyle(fontSize: 13),
                  ),
                  DropdownButton<String>(
                    value: _role,
                    isDense: true,
                    underline: const SizedBox(),
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.deepPurple,
                      fontWeight: FontWeight.w600,
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'Pengurus',
                        child: Text('Pengurus'),
                      ),
                      DropdownMenuItem(
                        value: 'Sekretaris',
                        child: Text('Sekretaris'),
                      ),
                    ],
                    onChanged: (nilai) {
                      if (nilai != null) {
                        setState(() {
                          _role = nilai;
                        });
                      }
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                maxLength: 100,
                style: const TextStyle(fontSize: 14),
                decoration: InputDecoration(
                  hintText: 'Cari judul atau pengirim...',
                  counterText: '',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide(
                      color: Colors.grey.shade300,
                    ),
                  ),
                ),
                onChanged: (nilai) {
                  setState(() {
                    _kataKunci = nilai.trim();
                  });
                },
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Text(
                    'Daftar Surat',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${daftarTampil.length} surat',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: daftarTampil.isEmpty
                  ? _kondisiKosong()
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(
                        16,
                        0,
                        16,
                        90,
                      ),
                      itemCount: daftarTampil.length,
                      itemBuilder: (context, index) {
                        return _itemSurat(daftarTampil[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _tambahSurat,
        backgroundColor: const Color(0xFFE9D7FF),
        foregroundColor: Colors.deepPurple,
        icon: const Icon(Icons.add),
        label: const Text('Tambah Surat'),
      ),
    );
  }
}

// FORM TAMBAH DAN EDIT SURAT
class FormSuratDialog extends StatefulWidget {
  final String judulDialog;
  final String teksTombol;
  final SuratMasuk? surat;
  final bool bolehUbahStatus;
  final Uint8List? fotoAwal;

  const FormSuratDialog({
    super.key,
    required this.judulDialog,
    required this.teksTombol,
    this.surat,
    this.fotoAwal,
    required this.bolehUbahStatus,
  });

  @override
  State<FormSuratDialog> createState() => _FormSuratDialogState();
}

class _FormSuratDialogState extends State<FormSuratDialog> {
  final _formKey = GlobalKey<FormState>();
  final FotoService _fotoService = FotoService();

  late final TextEditingController _judulController;
  late final TextEditingController _pengirimController;

  String _status = 'Belum diperiksa';
  Uint8List? _fotoBytes;

  bool _sedangMemuatFoto = false;
  String? _pesanError;

  final List<String> _pilihanStatus = [
    'Belum diperiksa',
    'Sudah diperiksa',
  ];

  @override
  void initState() {
    super.initState();

    _judulController = TextEditingController(
      text: widget.surat?.judul ?? '',
    );

    _pengirimController = TextEditingController(
      text: widget.surat?.pengirim ?? '',
    );

    _status = widget.surat?.status ?? 'Belum diperiksa';
    _fotoBytes = widget.fotoAwal;
  }

  @override
  void dispose() {
    _judulController.dispose();
    _pengirimController.dispose();
    super.dispose();
  }

  // AMBIL FOTO DENGAN PEMERIKSAAN UKURAN
  Future<void> _ambilFoto() async {
    setState(() {
      _sedangMemuatFoto = true;
      _pesanError = null;
    });

    try {
      final hasil = await _fotoService.ambilFoto();

      if (!mounted) return;

      if (hasil != null) {
        final bytes = await hasil.readAsBytes();
        if (bytes.length > 5 * 1024 * 1024) {
          throw Exception('Ukuran foto melebihi 5 MB');
        }

        if (!mounted) return;

        setState(() {
          _fotoBytes = bytes;
          _sedangMemuatFoto = false;
        });
      } else {
        setState(() {
          _sedangMemuatFoto = false;
        });
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _sedangMemuatFoto = false;

        if (e.toString().contains('Ukuran foto melebihi 5 MB')) {
          _pesanError =
              'Ukuran foto terlalu besar. Maksimal ukuran foto adalah 5 MB.';
        } else {
          _pesanError =
              'Foto gagal diambil. Periksa izin kamera dan coba lagi.';
        }
      });
    }
  }

  // VALIDASI DAN SIMPAN FORM
  void _simpanForm() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.pop(
      context,
      HasilFormSurat(
        judul: _judulController.text.trim(),
        pengirim: _pengirimController.text.trim(),
        status: _status,
        fotoBytes: _fotoBytes,
      ),
    );
  }

  // TAMPILAN FOTO
  Widget _bagianFoto() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Dokumentasi Surat',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Container(
          height: 170,
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFFF5F0FA),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.deepPurple.shade100),
          ),
          child: _sedangMemuatFoto
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : _fotoBytes != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.memory(
                        _fotoBytes!,
                        fit: BoxFit.contain,
                      ),
                    )
                  : const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.camera_alt_outlined,
                          size: 48,
                          color: Colors.deepPurple,
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Belum ada foto surat',
                          style: TextStyle(color: Colors.black54),
                        ),
                      ],
                    ),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: _sedangMemuatFoto ? null : _ambilFoto,
          icon: const Icon(Icons.camera_alt),
          label: Text(
            _fotoBytes == null ? 'Ambil Foto Surat' : 'Ambil Foto Lagi',
          ),
        ),
        if (_pesanError != null) ...[
          const SizedBox(height: 6),
          Text(
            _pesanError!,
            style: const TextStyle(
              color: Colors.red,
              fontSize: 12,
            ),
          ),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.judulDialog),
      content: SizedBox(
        width: 400,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // VALIDASI JUDUL SURAT
                TextFormField(
                  controller: _judulController,
                  maxLength: 100,
                  decoration: const InputDecoration(
                    labelText: 'Judul Surat',
                    prefixIcon: Icon(Icons.description_outlined),
                    counterText: '',
                  ),
                  validator: (nilai) {
                    if (nilai == null || nilai.trim().isEmpty) {
                      return 'Judul surat wajib diisi';
                    }

                    if (nilai.trim().length > 100) {
                      return 'Judul surat maksimal 100 karakter';
                    }

                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // VALIDASI PENGIRIM
                TextFormField(
                  controller: _pengirimController,
                  maxLength: 100,
                  decoration: const InputDecoration(
                    labelText: 'Pengirim',
                    prefixIcon: Icon(Icons.person_outline),
                    counterText: '',
                  ),
                  validator: (nilai) {
                    if (nilai == null || nilai.trim().isEmpty) {
                      return 'Pengirim wajib diisi';
                    }

                    if (nilai.trim().length > 100) {
                      return 'Nama pengirim maksimal 100 karakter';
                    }

                    return null;
                  },
                ),
                const SizedBox(height: 20),

                _bagianFoto(),

                // VALIDASI STATUS SAAT EDIT
                if (widget.bolehUbahStatus) ...[
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    initialValue: _status,
                    decoration: const InputDecoration(
                      labelText: 'Status Surat',
                      prefixIcon: Icon(Icons.flag_outlined),
                    ),
                    items: _pilihanStatus.map((status) {
                      return DropdownMenuItem<String>(
                        value: status,
                        child: Text(status),
                      );
                    }).toList(),
                    validator: (nilai) {
                      if (nilai == null ||
                          !_pilihanStatus.contains(nilai)) {
                        return 'Pilih status surat yang tersedia';
                      }

                      return null;
                    },
                    onChanged: (nilai) {
                      if (nilai != null) {
                        setState(() {
                          _status = nilai;
                        });
                      }
                    },
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _sedangMemuatFoto
              ? null
              : () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        ElevatedButton(
          onPressed: _sedangMemuatFoto ? null : _simpanForm,
          child: Text(widget.teksTombol),
        ),
      ],
    );
  }
}







