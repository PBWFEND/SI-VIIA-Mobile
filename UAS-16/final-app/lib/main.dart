
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'halaman-api.dart';
import 'models/data-pengajuan-ringkas.dart';
import 'services/service-integrasi.dart';
import 'services/foto-service.dart';

void main() {
  runApp(const SiFaskamApp());
}

// MODEL PENGADUAN
class Pengaduan {
  final String id;
  final String kategori;
  final String lokasi;
  final String deskripsi;
  final String status;
  final Uint8List? fotoBytes;

  Pengaduan({
    String? id,
    required this.kategori,
    required this.lokasi,
    required this.deskripsi,
    this.status = 'Menunggu',
    this.fotoBytes,
  }) : id = id ?? DateTime.now().microsecondsSinceEpoch.toString();

  Pengaduan copyWith({
    String? kategori,
    String? lokasi,
    String? deskripsi,
    String? status,
    Uint8List? fotoBytes,
  }) {
    return Pengaduan(
      id: id,
      kategori: kategori ?? this.kategori,
      lokasi: lokasi ?? this.lokasi,
      deskripsi: deskripsi ?? this.deskripsi,
      status: status ?? this.status,
      fotoBytes: fotoBytes ?? this.fotoBytes,
    );
  }
}

// APLIKASI UTAMA
class SiFaskamApp extends StatelessWidget {
  const SiFaskamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SI-FASKAM',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      home: const HalamanUtama(),
    );
  }
}

// HALAMAN UTAMA SI-FASKAM
class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  final TextEditingController pencarianController = TextEditingController();

  final List<Pengaduan> daftarPengaduan = [
    Pengaduan(
      kategori: 'Fasilitas Kelas',
      lokasi: 'Gedung A - Ruang 101',
      deskripsi: 'Proyektor tidak dapat digunakan.',
      status: 'Diproses',
    ),
    Pengaduan(
      kategori: 'Toilet',
      lokasi: 'Gedung B - Lantai 2',
      deskripsi: 'Keran air mengalami kerusakan.',
    ),
  ];

  @override
  void dispose() {
    pencarianController.dispose();
    super.dispose();
  }

  Future<void> tambahPengaduan() async {
    final hasil = await Navigator.push<Pengaduan>(
      context,
      MaterialPageRoute(builder: (_) => const FormPengaduan()),
    );

    if (!mounted || hasil == null) return;

    setState(() => daftarPengaduan.insert(0, hasil));

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Pengaduan berhasil ditambahkan.'),
        backgroundColor: Colors.green,
      ),
    );
  }

  Future<void> editPengaduan(Pengaduan item) async {
    final hasil = await Navigator.push<Pengaduan>(
      context,
      MaterialPageRoute(
        builder: (_) => FormPengaduan(pengaduanAwal: item),
      ),
    );

    if (!mounted || hasil == null) return;

    final index = daftarPengaduan.indexWhere((e) => e.id == item.id);
    if (index == -1) return;

    setState(() => daftarPengaduan[index] = hasil);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Pengaduan berhasil diperbarui.'),
        backgroundColor: Colors.green,
      ),
    );
  }

  Future<void> hapusPengaduan(Pengaduan item) async {
    final yakin = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Pengaduan?'),
        content: Text(
          'Yakin ingin menghapus pengaduan "${item.kategori}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (yakin == true && mounted) {
      setState(() => daftarPengaduan.removeWhere((e) => e.id == item.id));

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pengaduan berhasil dihapus.'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  void ubahStatus(Pengaduan item, String status) {
    const statusDiizinkan = ['Menunggu', 'Diproses', 'Selesai'];

    if (!statusDiizinkan.contains(status)) return;

    final index = daftarPengaduan.indexWhere((e) => e.id == item.id);
    if (index == -1) return;

    setState(() {
      daftarPengaduan[index] = item.copyWith(status: status);
    });
  }

  Color warnaStatus(String status) {
    switch (status) {
      case 'Menunggu':
        return Colors.orange.shade100;
      case 'Diproses':
        return Colors.blue.shade100;
      case 'Selesai':
        return Colors.green.shade100;
      default:
        return Colors.grey.shade200;
    }
  }

  @override
  Widget build(BuildContext context) {
    final kataKunci = pencarianController.text.toLowerCase().trim();

    final hasil = daftarPengaduan.where((item) {
      return item.kategori.toLowerCase().contains(kataKunci) ||
          item.lokasi.toLowerCase().contains(kataKunci) ||
          item.deskripsi.toLowerCase().contains(kataKunci) ||
          item.status.toLowerCase().contains(kataKunci);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SI-FASKAM',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Tugas 9 - REST API',
            icon: const Icon(Icons.cloud_sync),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const HalamanApi(),
                ),
              );
            },
          ),
          IconButton(
            tooltip: 'Tugas 10 - Integrasi Data',
            icon: const Icon(Icons.integration_instructions),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const HalamanIntegrasi(),
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Sistem Informasi Pengaduan Fasilitas Kampus',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Pantau dan sampaikan pengaduan fasilitas kampus dengan mudah.',
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: pencarianController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Cari pengaduan...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    pencarianController.clear();
                    setState(() {});
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Daftar Pengaduan',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('${daftarPengaduan.length} Pengaduan'),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: hasil.isEmpty
                  ? const Center(
                      child: Text('Pengaduan tidak ditemukan.'),
                    )
                  : ListView.builder(
                      itemCount: hasil.length,
                      itemBuilder: (context, index) {
                        final item = hasil[index];

                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(12),
                            leading: item.fotoBytes != null
                                ? CircleAvatar(
                                    backgroundImage: MemoryImage(
                                      item.fotoBytes!,
                                    ),
                                  )
                                : const CircleAvatar(
                                    backgroundColor: Color(0xFFE3F2FD),
                                    child: Icon(
                                      Icons.report_problem,
                                      color: Colors.blue,
                                    ),
                                  ),
                            title: Text(
                              item.kategori,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 5),
                                Text(item.lokasi),
                                const SizedBox(height: 5),
                                Text(
                                  item.deskripsi,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 8),
                                Chip(
                                  label: Text(item.status),
                                  backgroundColor: warnaStatus(item.status),
                                  visualDensity: VisualDensity.compact,
                                ),
                              ],
                            ),
                            trailing: PopupMenuButton<String>(
                              tooltip: 'Kelola Pengaduan',
                              icon: const Icon(Icons.more_vert),
                              onSelected: (value) {
                                if (value == 'edit') {
                                  editPengaduan(item);
                                } else if (value == 'hapus') {
                                  hapusPengaduan(item);
                                } else {
                                  ubahStatus(item, value);
                                }
                              },
                              itemBuilder: (_) => [
                                const PopupMenuItem<String>(
                                  value: 'edit',
                                  child: Row(
                                    children: [
                                      Icon(Icons.edit, color: Colors.blue),
                                      SizedBox(width: 10),
                                      Text('Edit Pengaduan'),
                                    ],
                                  ),
                                ),
                                const PopupMenuItem<String>(
                                  value: 'hapus',
                                  child: Row(
                                    children: [
                                      Icon(Icons.delete, color: Colors.red),
                                      SizedBox(width: 10),
                                      Text('Hapus Pengaduan'),
                                    ],
                                  ),
                                ),
                                const PopupMenuDivider(),
                                const PopupMenuItem(
                                  value: 'Menunggu',
                                  child: Text('Ubah status: Menunggu'),
                                ),
                                const PopupMenuItem(
                                  value: 'Diproses',
                                  child: Text('Ubah status: Diproses'),
                                ),
                                const PopupMenuItem(
                                  value: 'Selesai',
                                  child: Text('Ubah status: Selesai'),
                                ),
                              ],
                            ),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => HalamanDetail(
                                    pengaduan: item,
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: tambahPengaduan,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Buat Pengaduan'),
      ),
    );
  }
}

// FORM PENGADUAN
class FormPengaduan extends StatefulWidget {
  final Pengaduan? pengaduanAwal;

  const FormPengaduan({super.key, this.pengaduanAwal});

  @override
  State<FormPengaduan> createState() => _FormPengaduanState();
}

class _FormPengaduanState extends State<FormPengaduan> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final FotoService fotoService = FotoService();

  late final TextEditingController lokasiController;
  late final TextEditingController deskripsiController;

  String? kategoriTerpilih;
  Uint8List? fotoBytes;

  bool sedangMengirim = false;
  bool sedangMemilihFoto = false;

  final List<String> daftarKategori = [
    'Fasilitas Kelas',
    'Toilet',
    'Laboratorium',
    'Perpustakaan',
    'Area Parkir',
    'Fasilitas Lainnya',
  ];

  bool get modeEdit => widget.pengaduanAwal != null;

  @override
  void initState() {
    super.initState();

    lokasiController = TextEditingController(
      text: widget.pengaduanAwal?.lokasi ?? '',
    );

    deskripsiController = TextEditingController(
      text: widget.pengaduanAwal?.deskripsi ?? '',
    );

    kategoriTerpilih = widget.pengaduanAwal?.kategori;
    fotoBytes = widget.pengaduanAwal?.fotoBytes;
  }

  @override
  void dispose() {
    lokasiController.dispose();
    deskripsiController.dispose();
    super.dispose();
  }

  // MEMILIH FOTO DARI KAMERA ATAU GALERI
  Future<void> pilihFoto(ImageSource source) async {
    if (sedangMemilihFoto) return;

    setState(() {
      sedangMemilihFoto = true;
    });

    try {
      final hasil = source == ImageSource.camera
          ? await fotoService.ambilFotoKamera()
          : await fotoService.pilihFotoGaleri();

      if (!mounted) return;

      // Pembatalan tidak menghapus foto sebelumnya.
      if (hasil == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Pemilihan foto dibatalkan.'),
          ),
        );
        return;
      }

      final bytes = await hasil.readAsBytes();

      if (!mounted) return;

      setState(() {
        fotoBytes = bytes;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Foto berhasil dipilih.'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Foto gagal dipilih. Periksa izin kamera atau galeri, lalu coba kembali.'),
          backgroundColor: Colors.red,
          action: SnackBarAction(
            label: 'Coba Lagi',
            onPressed: () => pilihFoto(source),
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          sedangMemilihFoto = false;
        });
      }
    }
  }

  // MENAMPILKAN PILIHAN SUMBER FOTO
  Future<void> tampilkanPilihanFoto() async {
    await showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) {
        return SafeArea(
          child: Wrap(
            children: [
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Pilih Sumber Foto',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(
                  Icons.camera_alt,
                  color: Colors.blue,
                ),
                title: const Text('Ambil Foto dari Kamera'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  pilihFoto(ImageSource.camera);
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.photo_library,
                  color: Colors.blue,
                ),
                title: const Text('Pilih dari Galeri'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  pilihFoto(ImageSource.gallery);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // MENGIRIM PENGADUAN
  Future<void> kirimPengaduan() async {
    if (sedangMengirim) return;

    FocusScope.of(context).unfocus();

    if (!formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Lengkapi semua data pengaduan terlebih dahulu.',
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => sedangMengirim = true);

    final dataBaru = Pengaduan(
      id: widget.pengaduanAwal?.id,
      kategori: kategoriTerpilih!,
      lokasi: lokasiController.text.trim(),
      deskripsi: deskripsiController.text.trim(),
      status: widget.pengaduanAwal?.status ?? 'Menunggu',
      fotoBytes: fotoBytes,
    );

    try {
      if (modeEdit) {
        Navigator.pop(context, dataBaru);
        return;
      }

      final hasil = await Navigator.push<Pengaduan>(
        context,
        MaterialPageRoute(
          builder: (_) => HalamanKonfirmasi(
            pengaduan: dataBaru,
          ),
        ),
      );

      if (!mounted) return;

      if (hasil != null) {
        Navigator.pop(context, hasil);
      }
    } finally {
      if (mounted) {
        setState(() => sedangMengirim = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          modeEdit ? 'Edit Pengaduan' : 'Formulir Pengaduan',
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                modeEdit ? 'Ubah Data Pengaduan' : 'Buat Pengaduan Baru',
                style: const TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Lengkapi informasi pengaduan fasilitas kampus.',
                style: TextStyle(color: Colors.black54),
              ),
              const SizedBox(height: 25),

              const Text(
                'Kategori Pengaduan',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: kategoriTerpilih,
                isExpanded: true,
                decoration: const InputDecoration(
                  hintText: 'Pilih kategori pengaduan',
                  prefixIcon: Icon(Icons.category),
                ),
                items: daftarKategori
                    .map(
                      (kategori) => DropdownMenuItem(
                        value: kategori,
                        child: Text(kategori),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() => kategoriTerpilih = value);
                },
                validator: (value) {
                  if (value == null || !daftarKategori.contains(value)) {
                    return 'Pilih kategori yang tersedia.';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),
              const Text(
                'Lokasi Fasilitas',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: lokasiController,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.location_on),
                  hintText: 'Contoh: Gedung A - Ruang 101',
                ),
                                maxLength: 100,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Lokasi fasilitas wajib diisi.';
                  }
                  if (value.trim().length > 100) {
                    return 'Lokasi maksimal 100 karakter.';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),
              const Text(
                'Deskripsi Pengaduan',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: deskripsiController,
                maxLines: 5,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.description),
                  hintText: 'Jelaskan masalah fasilitas kampus...',
                  alignLabelWithHint: true,
                ),
                                maxLength: 500,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Deskripsi wajib diisi.';
                  }
                  if (value.trim().length < 10) {
                    return 'Deskripsi minimal 10 karakter.';
                  }
                  if (value.trim().length > 500) {
                    return 'Deskripsi maksimal 500 karakter.';
                  }
                  return null;
                },
              ),

              // FITUR LAMPIRAN FOTO
              const SizedBox(height: 20),
              const Text(
                'Lampiran Foto',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.grey.shade300,
                  ),
                ),
                child: Column(
                  children: [
                    if (fotoBytes != null) ...[
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.memory(
                          fotoBytes!,
                          width: double.infinity,
                          height: 200,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 10),
                    ] else
                      const Padding(
                        padding: EdgeInsets.all(20),
                        child: Column(
                          children: [
                            Icon(
                              Icons.add_a_photo_outlined,
                              size: 45,
                              color: Colors.grey,
                            ),
                            SizedBox(height: 8),
                            Text('Belum ada foto yang dipilih'),
                          ],
                        ),
                      ),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: sedangMemilihFoto
                            ? null
                            : tampilkanPilihanFoto,
                        icon: sedangMemilihFoto
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.add_a_photo),
                        label: Text(
                          sedangMemilihFoto
                              ? 'Memproses foto...'
                              : fotoBytes != null
                                  ? 'Ganti Foto'
                                  : 'Pilih Foto',
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: sedangMengirim ? null : kirimPengaduan,
                  icon: sedangMengirim
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Icon(
                          modeEdit ? Icons.save : Icons.send,
                        ),
                  label: Text(
                    sedangMengirim
                        ? 'Memproses...'
                        : modeEdit
                            ? 'Simpan Perubahan'
                            : 'Kirim Pengaduan',
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Batal'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// WIDGET UNTUK MENAMPILKAN FOTO
class TampilanLampiranFoto extends StatelessWidget {
  final Uint8List? fotoBytes;

  const TampilanLampiranFoto({
    super.key,
    required this.fotoBytes,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Lampiran Foto',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        if (fotoBytes != null)
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.memory(
              fotoBytes!,
              width: double.infinity,
              height: 180,
              fit: BoxFit.cover,
            ),
          )
        else
          const Text('Tidak ada lampiran foto.'),
      ],
    );
  }
}

// HALAMAN KONFIRMASI
class HalamanKonfirmasi extends StatelessWidget {
  final Pengaduan pengaduan;

  const HalamanKonfirmasi({
    super.key,
    required this.pengaduan,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Konfirmasi Pengaduan'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 25),
            const Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 85,
            ),
            const SizedBox(height: 18),
            const Text(
              'Periksa Pengaduan Anda',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Kategori Pengaduan',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 5),
                    Text(pengaduan.kategori),
                    const Divider(height: 25),

                    const Text(
                      'Lokasi Fasilitas',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 5),
                    Text(pengaduan.lokasi),
                    const Divider(height: 25),

                    const Text(
                      'Deskripsi Pengaduan',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 5),
                    Text(pengaduan.deskripsi),
                    const Divider(height: 25),

                    TampilanLampiranFoto(
                      fotoBytes: pengaduan.fotoBytes,
                    ),
                    const Divider(height: 25),

                    const Text(
                      'Status',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 5),
                    const Chip(
                      label: Text('Menunggu'),
                      backgroundColor: Color(0xFFFFE0B2),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop<Pengaduan>(
                    context,
                    pengaduan,
                  );
                },
                icon: const Icon(Icons.check),
                label: const Text('Selesai dan Simpan Pengaduan'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Kembali ke Formulir'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// HALAMAN DETAIL
class HalamanDetail extends StatelessWidget {
  final Pengaduan pengaduan;

  const HalamanDetail({
    super.key,
    required this.pengaduan,
  });

  Color warnaStatus(String status) {
    switch (status) {
      case 'Menunggu':
        return Colors.orange.shade100;
      case 'Diproses':
        return Colors.blue.shade100;
      case 'Selesai':
        return Colors.green.shade100;
      default:
        return Colors.grey.shade200;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Pengaduan'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Informasi Pengaduan',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Kategori Pengaduan',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 6),
                        Text(pengaduan.kategori),
                        const Divider(height: 28),

                        const Text(
                          'Lokasi Fasilitas',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 6),
                        Text(pengaduan.lokasi),
                        const Divider(height: 28),

                        const Text(
                          'Deskripsi Pengaduan',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 6),
                        Text(pengaduan.deskripsi),
                        const Divider(height: 28),

                        TampilanLampiranFoto(
                          fotoBytes: pengaduan.fotoBytes,
                        ),
                        const Divider(height: 28),

                        const Text(
                          'Status Pengaduan',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 6),
                        Chip(
                          label: Text(pengaduan.status),
                          backgroundColor: warnaStatus(
                            pengaduan.status,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Kembali'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// HALAMAN INTEGRASI DATA TUGAS 10
class HalamanIntegrasi extends StatefulWidget {
  const HalamanIntegrasi({super.key});

  @override
  State<HalamanIntegrasi> createState() => _HalamanIntegrasiState();
}

class _HalamanIntegrasiState extends State<HalamanIntegrasi> {
  final ServiceIntegrasi service = ServiceIntegrasi();

  late Future<List<DataPengajuanRingkas>> futureData;

  @override
  void initState() {
    super.initState();
    futureData = service.ambilDataTerintegrasi();
  }

  void cobaLagi() {
    setState(() {
      futureData = service.ambilDataTerintegrasi();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Integrasi Data Tugas 10'),
        actions: [
          IconButton(
            onPressed: cobaLagi,
            icon: const Icon(Icons.refresh),
            tooltip: 'Muat ulang',
          ),
        ],
      ),
      body: FutureBuilder<List<DataPengajuanRingkas>>(
        future: futureData,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 12),
                  Text('Sedang mengambil data...'),
                ],
              ),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      color: Colors.red,
                      size: 60,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Gagal Memuat Data',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Data integrasi gagal dimuat. Periksa koneksi internet dan coba kembali.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: cobaLagi,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Coba Lagi'),
                    ),
                  ],
                ),
              ),
            );
          }

          final data = snapshot.data ?? [];

          if (data.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.inbox_outlined,
                    size: 60,
                    color: Colors.grey,
                  ),
                  const SizedBox(height: 12),
                  const Text('Tidak ada data pengajuan.'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: cobaLagi,
                    child: const Text('Coba Lagi'),
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                color: Colors.blue.shade50,
                child: Text(
                  'Berhasil menggabungkan ${data.length} data pengajuan.',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    final item = data[index];

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.judul,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                const Icon(
                                  Icons.person,
                                  size: 18,
                                  color: Colors.blue,
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(item.namaPengguna),
                                ),
                              ],
                            ),
                            const SizedBox(height: 5),
                            Row(
                              children: [
                                const Icon(
                                  Icons.email_outlined,
                                  size: 18,
                                  color: Colors.blue,
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(item.email),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(
                              item.deskripsi,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Text('ID: ${item.id}'),
                                Chip(
                                  label: Text(item.status),
                                  backgroundColor: Colors.orange.shade100,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}





