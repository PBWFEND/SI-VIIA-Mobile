import 'package:flutter/material.dart';

import 'services/file_service.dart';

// ==========================================
// VALIDASI INPUT
// ==========================================

// Memeriksa apakah input wajib sudah diisi.
String? validasiTeksWajib(String? nilai, String namaField) {
  if (nilai == null || nilai.trim().isEmpty) {
    return '$namaField wajib diisi.';
  }
  return null;
}

// Memeriksa panjang teks.
String? validasiPanjangTeks(
  String? nilai,
  String namaField, {
  required int minimal,
  required int maksimal,
}) {
  final pesan = validasiTeksWajib(nilai, namaField);
  if (pesan != null) return pesan;

  final panjang = nilai!.trim().length;

  if (panjang < minimal) {
    return '$namaField minimal $minimal karakter.';
  }

  if (panjang > maksimal) {
    return '$namaField maksimal $maksimal karakter.';
  }

  return null;
}

// Validasi nama ruangan.
String? validasiNamaRuangan(String? nilai) {
  return validasiPanjangTeks(nilai, 'Nama ruangan', minimal: 2, maksimal: 50);
}

// Validasi kategori.
String? validasiKategori(String? nilai) {
  return validasiPanjangTeks(nilai, 'Kategori', minimal: 3, maksimal: 40);
}

// Validasi tujuan peminjaman.
String? validasiTujuan(String? nilai) {
  return validasiPanjangTeks(nilai, 'Tujuan', minimal: 5, maksimal: 200);
}

// Validasi tanggal.
// Menerima format DD-MM-YYYY dan DD NamaBulan YYYY.
String? validasiTanggal(String? nilai) {
  final pesan = validasiTeksWajib(nilai, 'Tanggal');
  if (pesan != null) return pesan;

  final teks = nilai!.trim();

  int? hari;
  int? bulan;
  int? tahun;

  final formatAngka = RegExp(r'^(\d{2})-(\d{2})-(\d{4})$').firstMatch(teks);

  if (formatAngka != null) {
    hari = int.parse(formatAngka.group(1)!);
    bulan = int.parse(formatAngka.group(2)!);
    tahun = int.parse(formatAngka.group(3)!);
  } else {
    final namaBulan = <String, int>{
      'januari': 1,
      'februari': 2,
      'maret': 3,
      'april': 4,
      'mei': 5,
      'juni': 6,
      'juli': 7,
      'agustus': 8,
      'september': 9,
      'oktober': 10,
      'november': 11,
      'desember': 12,
    };

    final formatTeks = RegExp(
      r'^(\d{1,2})\s+([a-zA-Z]+)\s+(\d{4})$',
      caseSensitive: false,
    ).firstMatch(teks);

    if (formatTeks == null) {
      return 'Gunakan format DD-MM-YYYY atau DD NamaBulan YYYY.';
    }

    hari = int.parse(formatTeks.group(1)!);
    bulan = namaBulan[formatTeks.group(2)!.toLowerCase()];
    tahun = int.parse(formatTeks.group(3)!);

    if (bulan == null) {
      return 'Nama bulan tidak valid.';
    }
  }

  if (tahun < 1) {
    return 'Tanggal tidak valid.';
  }

  final tanggal = DateTime(tahun, bulan, hari);

  if (tanggal.day != hari || tanggal.month != bulan || tanggal.year != tahun) {
    return 'Tanggal tidak valid.';
  }

  return null;
}

// Validasi waktu dengan format HH.mm - HH.mm.
String? validasiWaktu(String? nilai) {
  final pesan = validasiTeksWajib(nilai, 'Waktu');
  if (pesan != null) return pesan;

  final cocok = RegExp(
    r'^([01]\d|2[0-3])\.([0-5]\d)\s*-\s*([01]\d|2[0-3])\.([0-5]\d)$',
  ).firstMatch(nilai!.trim());

  if (cocok == null) {
    return 'Waktu harus berformat HH.mm - HH.mm.';
  }

  final jamMulai = int.parse(cocok.group(1)!);
  final menitMulai = int.parse(cocok.group(2)!);
  final jamSelesai = int.parse(cocok.group(3)!);
  final menitSelesai = int.parse(cocok.group(4)!);

  final mulai = jamMulai * 60 + menitMulai;
  final selesai = jamSelesai * 60 + menitSelesai;

  if (selesai <= mulai) {
    return 'Waktu selesai harus setelah waktu mulai.';
  }

  return null;
}

// ==========================================
// MODEL DATA PEMINJAMAN
// ==========================================

class Peminjaman {
  final String id;
  final String namaRuangan;
  final String kategori;
  final String tanggal;
  final String waktu;
  final String tujuan;
  final String status;

  // Informasi lampiran dokumen.
  final String? namaDokumen;
  final int? ukuranDokumen;

  const Peminjaman({
    required this.id,
    required this.namaRuangan,
    required this.kategori,
    required this.tanggal,
    required this.waktu,
    required this.tujuan,
    required this.status,
    this.namaDokumen,
    this.ukuranDokumen,
  });

  @override
  String toString() {
    return 'Peminjaman(id: $id, ruangan: $namaRuangan, '
        'tanggal: $tanggal, status: $status, '
        'dokumen: $namaDokumen)';
  }
}

// ==========================================
// APLIKASI SIRUANG KAMPUS
// ==========================================

void main() {
  runApp(const SiRuangKampusApp());
}

class SiRuangKampusApp extends StatelessWidget {
  const SiRuangKampusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SiRuang Kampus',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const DaftarPeminjamanPage(),
    );
  }
}

// ==========================================
// HALAMAN DAFTAR PEMINJAMAN
// ==========================================

class DaftarPeminjamanPage extends StatefulWidget {
  final FileService? fileService;

  const DaftarPeminjamanPage({super.key, this.fileService});

  @override
  State<DaftarPeminjamanPage> createState() => _DaftarPeminjamanPageState();
}

class _DaftarPeminjamanPageState extends State<DaftarPeminjamanPage> {
  late final FileService _fileService;

  // Form key untuk menjalankan validasi.
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Data peminjaman sementara.
  final List<Peminjaman> daftarPeminjaman = [
    const Peminjaman(
      id: 'PMJ001',
      namaRuangan: 'Ruang 1',
      kategori: 'Ruang Kelas',
      tanggal: '10 November 2026',
      waktu: '09.00 - 11.00',
      tujuan: 'Diskusi tugas kelompok',
      status: 'Menunggu',
    ),
    const Peminjaman(
      id: 'PMJ002',
      namaRuangan: 'Ruang 2',
      kategori: 'Laboratorium',
      tanggal: '12 November 2026',
      waktu: '13.00 - 15.00',
      tujuan: 'Praktikum mahasiswa',
      status: 'Disetujui',
    ),
  ];

  // Controller input.
  final TextEditingController namaController = TextEditingController();

  final TextEditingController kategoriController = TextEditingController();

  final TextEditingController tanggalController = TextEditingController();

  final TextEditingController waktuController = TextEditingController();

  final TextEditingController tujuanController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _fileService = widget.fileService ?? FileService();
  }

  @override
  void dispose() {
    namaController.dispose();
    kategoriController.dispose();
    tanggalController.dispose();
    waktuController.dispose();
    tujuanController.dispose();
    super.dispose();
  }

  // Membersihkan seluruh input.
  void bersihkanForm() {
    namaController.clear();
    kategoriController.clear();
    tanggalController.clear();
    waktuController.clear();
    tujuanController.clear();
  }

  // Menampilkan form tambah dan edit.

  void tampilkanForm({Peminjaman? data}) {
    bersihkanForm();

    DokumenTerpilih? dokumenTerpilih;

    // Mempertahankan lampiran ketika data sedang diedit.
    if (data != null &&
        data.namaDokumen != null &&
        data.ukuranDokumen != null) {
      dokumenTerpilih = DokumenTerpilih(
        nama: data.namaDokumen!,
        ukuran: data.ukuranDokumen!,
      );
    }

    if (data != null) {
      namaController.text = data.namaRuangan;
      kategoriController.text = data.kategori;
      tanggalController.text = data.tanggal;
      waktuController.text = data.waktu;
      tujuanController.text = data.tujuan;
    }

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (dialogContext, setDialogState) {
            return AlertDialog(
              title: Text(
                data == null ? 'Tambah Peminjaman' : 'Edit Peminjaman',
              ),
              content: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextFormField(
                        controller: namaController,
                        decoration: const InputDecoration(
                          labelText: 'Nama Ruangan',
                          hintText: 'Contoh: Ruang 1',
                        ),
                        validator: validasiNamaRuangan,
                      ),
                      TextFormField(
                        controller: kategoriController,
                        decoration: const InputDecoration(
                          labelText: 'Kategori',
                          hintText: 'Contoh: Ruang Kelas',
                        ),
                        validator: validasiKategori,
                      ),
                      TextFormField(
                        controller: tanggalController,
                        decoration: const InputDecoration(
                          labelText: 'Tanggal',
                          hintText: '10-11-2026',
                        ),
                        validator: validasiTanggal,
                      ),
                      TextFormField(
                        controller: waktuController,
                        decoration: const InputDecoration(
                          labelText: 'Waktu',
                          hintText: '09.00 - 11.00',
                        ),
                        validator: validasiWaktu,
                      ),
                      TextFormField(
                        controller: tujuanController,
                        decoration: const InputDecoration(
                          labelText: 'Tujuan',
                          hintText: 'Tujuan peminjaman ruangan',
                        ),
                        maxLines: 2,
                        validator: validasiTujuan,
                      ),
                      const SizedBox(height: 16),

                      // Tombol memilih lampiran.
                      OutlinedButton.icon(
                        onPressed: () async {
                          try {
                            final hasil = await _fileService.pilihFile();

                            if (hasil != null) {
                              setDialogState(() {
                                dokumenTerpilih = hasil;
                              });
                            }
                          } catch (e) {
                            if (!mounted || !dialogContext.mounted) return;

                            setDialogState(() {
                              dokumenTerpilih = null;
                            });

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  e.toString().replaceFirst('Exception: ', ''),
                                ),
                              ),
                            );
                          }
                        },
                        icon: const Icon(Icons.attach_file),
                        label: const Text('Pilih Lampiran'),
                      ),

                      if (dokumenTerpilih != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            'Lampiran: ${dokumenTerpilih!.nama}\n'
                            'Ukuran: ${(dokumenTerpilih!.ukuran / 1024).toStringAsFixed(2)} KB',
                            textAlign: TextAlign.center,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Batal'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (!_formKey.currentState!.validate()) {
                      return;
                    }

                    if (data == null) {
                      final peminjamanBaru = Peminjaman(
                        id: DateTime.now().microsecondsSinceEpoch.toString(),
                        namaRuangan: namaController.text.trim(),
                        kategori: kategoriController.text.trim(),
                        tanggal: tanggalController.text.trim(),
                        waktu: waktuController.text.trim(),
                        tujuan: tujuanController.text.trim(),
                        status: 'Menunggu',
                        namaDokumen: dokumenTerpilih?.nama,
                        ukuranDokumen: dokumenTerpilih?.ukuran,
                      );

                      setState(() {
                        daftarPeminjaman.add(peminjamanBaru);
                      });
                    } else {
                      final dataDiperbarui = Peminjaman(
                        id: data.id,
                        namaRuangan: namaController.text.trim(),
                        kategori: kategoriController.text.trim(),
                        tanggal: tanggalController.text.trim(),
                        waktu: waktuController.text.trim(),
                        tujuan: tujuanController.text.trim(),
                        status: data.status,
                        namaDokumen: dokumenTerpilih?.nama,
                        ukuranDokumen: dokumenTerpilih?.ukuran,
                      );

                      setState(() {
                        final index = daftarPeminjaman.indexWhere(
                          (item) => item.id == data.id,
                        );

                        if (index != -1) {
                          daftarPeminjaman[index] = dataDiperbarui;
                        }
                      });
                    }

                    Navigator.pop(dialogContext);
                    bersihkanForm();
                  },
                  child: const Text('Simpan'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // Konfirmasi penghapusan data.
  void konfirmasiHapus(String id) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Konfirmasi Hapus'),
          content: const Text(
            'Apakah Anda yakin ingin menghapus data peminjaman ini?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                setState(() {
                  daftarPeminjaman.removeWhere((item) => item.id == id);
                });

                Navigator.pop(dialogContext);
              },
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );
  }

  // ==========================================
  // TAMPILAN APLIKASI
  // ==========================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SiRuang Kampus'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: daftarPeminjaman.isEmpty
          ? const Center(child: Text('Belum ada data peminjaman.'))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: daftarPeminjaman.length,
              itemBuilder: (context, index) {
                final data = daftarPeminjaman[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    key: ValueKey(data.id),
                    title: Text(
                      data.namaRuangan,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Kategori: ${data.kategori}'),
                        Text('Tanggal: ${data.tanggal}'),
                        Text('Waktu: ${data.waktu}'),
                        Text('Tujuan: ${data.tujuan}'),
                        Text('Status: ${data.status}'),
                      ],
                    ),
                    isThreeLine: true,
                    trailing: PopupMenuButton<String>(
                      onSelected: (pilihan) {
                        if (pilihan == 'edit') {
                          tampilkanForm(data: data);
                        } else if (pilihan == 'hapus') {
                          konfirmasiHapus(data.id);
                        }
                      },
                      itemBuilder: (context) => const [
                        PopupMenuItem(value: 'edit', child: Text('Edit')),
                        PopupMenuItem(value: 'hapus', child: Text('Hapus')),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => tampilkanForm(),
        icon: const Icon(Icons.add),
        label: const Text('Tambah Peminjaman'),
      ),
    );
  }
}
