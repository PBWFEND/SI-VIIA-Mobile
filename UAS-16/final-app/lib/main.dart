
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'services/foto_produk_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AplikasiWarungApp());
}

// ===============================
// MODEL DATA BARANG
// ===============================

class Barang {
  final String id;
  final String nama;
  final String kategori;
  final int harga;
  final int stok;
  final int batasStokMinimum;
  final Uint8List? fotoBytes;

  const Barang({
    required this.id,
    required this.nama,
    required this.kategori,
    required this.harga,
    required this.stok,
    this.batasStokMinimum = 3,
    this.fotoBytes,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nama': nama,
      'kategori': kategori,
      'harga': harga,
      'stok': stok,
      'batasStokMinimum': batasStokMinimum,
      'fotoBytes':
          fotoBytes == null ? null : base64Encode(fotoBytes!),
    };
  }

  factory Barang.fromJson(Map<String, dynamic> json) {
    return Barang(
      id: json['id'] as String,
      nama: json['nama'] as String,
      kategori: json['kategori'] as String,
      harga: json['harga'] as int,
      stok: json['stok'] as int,
      batasStokMinimum:
          json['batasStokMinimum'] as int? ?? 3,
      fotoBytes: json['fotoBytes'] == null
          ? null
          : base64Decode(json['fotoBytes'] as String),
    );
  }

  @override
  String toString() {
    return 'Barang(id: $id, nama: $nama, kategori: $kategori, '
        'harga: $harga, stok: $stok)';
  }
}

// ===============================
// APLIKASI UTAMA
// ===============================

class AplikasiWarungApp extends StatelessWidget {
  const AplikasiWarungApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Penjualan Warung',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
        ),
        useMaterial3: true,
      ),
      home: const DashboardWarungPage(),
    );
  }
}

// ===============================
// HALAMAN DASHBOARD
// ===============================

class DashboardWarungPage extends StatefulWidget {
  const DashboardWarungPage({super.key});

  @override
  State<DashboardWarungPage> createState() =>
      _DashboardWarungPageState();
}

class _DashboardWarungPageState
    extends State<DashboardWarungPage> {
  static const String _kunciPenyimpanan = 'daftar_barang';

  final List<Barang> daftarBarang = [];

  bool sedangMemuat = true;
  String? pesanKesalahan;

  // DATA AWAL APLIKASI
  List<Barang> get dataAwal => [
        const Barang(
          id: '1',
          nama: 'Minyak Goreng 1L',
          kategori: 'Sembako',
          harga: 16000,
          stok: 12,
        ),
        const Barang(
          id: '2',
          nama: 'Beras Premium 5kg',
          kategori: 'Sembako',
          harga: 68000,
          stok: 3,
        ),
        const Barang(
          id: '3',
          nama: 'Mie Instan Goreng',
          kategori: 'Makanan',
          harga: 3100,
          stok: 0,
        ),
        const Barang(
          id: '4',
          nama: 'Kopi Instant Sachet',
          kategori: 'Minuman',
          harga: 1500,
          stok: 25,
        ),
      ];

  @override
  void initState() {
    super.initState();
    muatDataBarang();
  }

  // ===============================
  // MEMUAT DATA DARI PENYIMPANAN
  // ===============================

  Future<void> muatDataBarang() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final dataTersimpan = prefs.getString(_kunciPenyimpanan);

      List<Barang> data;

      if (dataTersimpan == null) {
        // Pertama kali aplikasi dijalankan.
        data = dataAwal;

        await prefs.setString(
          _kunciPenyimpanan,
          jsonEncode(data.map((barang) => barang.toJson()).toList()),
        );
      } else {
        final List<dynamic> hasilDecode =
            jsonDecode(dataTersimpan) as List<dynamic>;

        data = hasilDecode
            .map(
              (item) => Barang.fromJson(
                Map<String, dynamic>.from(item as Map),
              ),
            )
            .toList();
      }

      if (!mounted) return;

      setState(() {
        daftarBarang
          ..clear()
          ..addAll(data);
        sedangMemuat = false;
        pesanKesalahan = null;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        sedangMemuat = false;
        pesanKesalahan = 'Data tidak dapat dimuat: $e';
      });
    }
  }

  // ===============================
  // MENYIMPAN DATA KE PENYIMPANAN
  // ===============================

  Future<void> simpanDataBarang() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final dataJson = jsonEncode(
        daftarBarang.map((barang) => barang.toJson()).toList(),
      );

      final berhasil = await prefs.setString(
        _kunciPenyimpanan,
        dataJson,
      );

      if (!berhasil && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Data gagal disimpan.'),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Terjadi kesalahan saat menyimpan data: $e'),
        ),
      );
    }
  }

  // FORMAT HARGA RUPIAH
  String formatRupiah(int angka) {
    final teks = angka.toString();
    final hasil = StringBuffer();

    for (int i = 0; i < teks.length; i++) {
      if (i > 0 && (teks.length - i) % 3 == 0) {
        hasil.write('.');
      }
      hasil.write(teks[i]);
    }

    return 'Rp ${hasil.toString()}';
  }

  // STATUS STOK BARANG
  String statusStok(Barang barang) {
    if (barang.stok == 0) {
      return 'Habis';
    } else if (barang.stok <= barang.batasStokMinimum) {
      return 'Stok Menipis';
    }

    return 'Tersedia';
  }

  // KARTU RINGKASAN DASHBOARD
  Widget _kartuRingkasan(
    String judul,
    int jumlah,
    Color warna,
    IconData ikon,
  ) {
    return Card(
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 12,
          horizontal: 6,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              ikon,
              color: warna,
              size: 25,
            ),
            const SizedBox(height: 6),
            Text(
              jumlah.toString(),
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: warna,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              judul,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===============================
  // TAMBAH DAN EDIT BARANG
  // ===============================

  Future<void> tampilkanFormBarang({Barang? barang}) async {
    final hasil = await showDialog<Barang>(
      context: context,
      builder: (dialogContext) {
        return FormBarangDialog(barang: barang);
      },
    );

    if (!mounted || hasil == null) return;

    setState(() {
      if (barang == null) {
        daftarBarang.add(hasil);
      } else {
        final index = daftarBarang.indexWhere(
          (item) => item.id == barang.id,
        );

        if (index != -1) {
          daftarBarang[index] = hasil;
        }
      }
    });

    await simpanDataBarang();
  }

  // ===============================
  // HAPUS BARANG
  // ===============================

  Future<void> hapusBarang(Barang barang) async {
    final konfirmasi = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Hapus Barang?'),
          content: Text(
            'Apakah kamu yakin ingin menghapus ${barang.nama}?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );

    if (konfirmasi == true && mounted) {
      setState(() {
        daftarBarang.removeWhere(
          (item) => item.id == barang.id,
        );
      });

      await simpanDataBarang();
    }
  }

  // ===============================
  // TAMPILAN DASHBOARD
  // ===============================

  @override
  Widget build(BuildContext context) {
    final warna = Theme.of(context).colorScheme;

    final totalBarang = daftarBarang.length;

    final jumlahStokMenipis = daftarBarang
        .where(
          (barang) =>
              barang.stok > 0 &&
              barang.stok <= barang.batasStokMinimum,
        )
        .length;

    final jumlahStokHabis = daftarBarang
        .where((barang) => barang.stok == 0)
        .length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Penjualan Warung'),
        backgroundColor: warna.surface,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: sedangMemuat
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : pesanKesalahan != null
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.error_outline,
                              size: 45,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              pesanKesalahan!,
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton.icon(
                              onPressed: () {
                                setState(() {
                                  sedangMemuat = true;
                                  pesanKesalahan = null;
                                });
                                muatDataBarang();
                              },
                              icon: const Icon(Icons.refresh),
                              label: const Text('Coba Lagi'),
                            ),
                          ],
                        ),
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Stok Barang Warung',
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall,
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Kelola data dan pantau kondisi stok barang.',
                          ),
                          const SizedBox(height: 16),

                          // KARTU RINGKASAN STOK
                          Row(
                            children: [
                              Expanded(
                                child: _kartuRingkasan(
                                  'Total Barang',
                                  totalBarang,
                                  Colors.blue,
                                  Icons.inventory_2,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: _kartuRingkasan(
                                  'Stok Menipis',
                                  jumlahStokMenipis,
                                  Colors.orange,
                                  Icons.warning_amber,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: _kartuRingkasan(
                                  'Stok Habis',
                                  jumlahStokHabis,
                                  warna.error,
                                  Icons.remove_shopping_cart,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),

                          // DAFTAR BARANG
                          Expanded(
                            child: daftarBarang.isEmpty
                                ? const Center(
                                    child: Text(
                                      'Belum ada data barang',
                                    ),
                                  )
                                : ListView.builder(
                                    itemCount: daftarBarang.length,
                                    itemBuilder: (context, index) {
                                      final barang =
                                          daftarBarang[index];

                                      final Color warnaStok =
                                          barang.stok == 0
                                              ? warna.error
                                              : barang.stok <=
                                                      barang.batasStokMinimum
                                                  ? Colors.orange
                                                  : Colors.green;

                                      return Card(
                                        margin: const EdgeInsets.only(
                                          bottom: 10,
                                        ),
                                        child: ListTile(
                                          leading: SizedBox(
                                            width: 55,
                                            height: 55,
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              child: barang.fotoBytes != null
                                                  ? Image.memory(
                                                      barang.fotoBytes!,
                                                      width: 55,
                                                      height: 55,
                                                      fit: BoxFit.cover,
                                                    )
                                                  : Container(
                                                      color: warna
                                                          .primaryContainer,
                                                      child: Icon(
                                                        Icons
                                                            .inventory_2_outlined,
                                                        color: warna
                                                            .onPrimaryContainer,
                                                      ),
                                                    ),
                                            ),
                                          ),
                                          title: Text(
                                            barang.nama,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          subtitle: Padding(
                                            padding:
                                                const EdgeInsets.only(top: 6),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(barang.kategori),
                                                Text(
                                                  formatRupiah(barang.harga),
                                                ),
                                                Text('Stok: ${barang.stok}'),
                                                const SizedBox(height: 5),
                                                Text(
                                                  statusStok(barang),
                                                  style: TextStyle(
                                                    color: warnaStok,
                                                    fontWeight:
                                                        FontWeight.w600,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          trailing:
                                              PopupMenuButton<String>(
                                            onSelected: (pilihan) {
                                              if (pilihan == 'edit') {
                                                tampilkanFormBarang(
                                                  barang: barang,
                                                );
                                              } else if (pilihan == 'hapus') {
                                                hapusBarang(barang);
                                              }
                                            },
                                            itemBuilder: (context) => [
                                              const PopupMenuItem(
                                                value: 'edit',
                                                child: Text('Edit'),
                                              ),
                                              const PopupMenuItem(
                                                value: 'hapus',
                                                child: Text('Hapus'),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                          ),
                        ],
                      ),
          ),
        ),
      ),
      floatingActionButton: sedangMemuat || pesanKesalahan != null
          ? null
          : FloatingActionButton.extended(
              onPressed: () {
                tampilkanFormBarang();
              },
              icon: const Icon(Icons.add),
              label: const Text('Tambah Barang'),
            ),
    );
  }
}

// ===============================
// FORM TAMBAH DAN EDIT BARANG
// ===============================

class FormBarangDialog extends StatefulWidget {
  final Barang? barang;

  const FormBarangDialog({
    super.key,
    this.barang,
  });

  @override
  State<FormBarangDialog> createState() =>
      _FormBarangDialogState();
}

class _FormBarangDialogState extends State<FormBarangDialog> {
  final formKey = GlobalKey<FormState>();

  late final TextEditingController namaController;
  late final TextEditingController kategoriController;
  late final TextEditingController hargaController;
  late final TextEditingController stokController;

  final FotoProdukService fotoProdukService =
      FotoProdukService();

  Uint8List? fotoBytes;
  bool sedangMemilihFoto = false;

  @override
  void initState() {
    super.initState();

    final barang = widget.barang;

    namaController = TextEditingController(
      text: barang?.nama ?? '',
    );

    kategoriController = TextEditingController(
      text: barang?.kategori ?? '',
    );

    hargaController = TextEditingController(
      text: barang?.harga.toString() ?? '',
    );

    stokController = TextEditingController(
      text: barang?.stok.toString() ?? '',
    );

    fotoBytes = barang?.fotoBytes;
  }

  @override
  void dispose() {
    namaController.dispose();
    kategoriController.dispose();
    hargaController.dispose();
    stokController.dispose();
    super.dispose();
  }

  // MEMILIH FOTO PRODUK
  Future<void> pilihFoto() async {
    setState(() {
      sedangMemilihFoto = true;
    });

    try {
      final hasilFoto =
          await fotoProdukService.pilihFotoProduk();

      if (!mounted) return;

      if (hasilFoto != null) {
        setState(() {
          fotoBytes = hasilFoto;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Foto produk berhasil dipilih.'),
          ),
        );
      }
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Foto tidak dapat dipilih. Silakan coba kembali.',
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

  // MENGHAPUS FOTO PILIHAN
  void hapusFoto() {
    setState(() {
      fotoBytes = null;
    });
  }

  // VALIDASI DAN MENYIMPAN DATA BARANG
  void simpanBarang() {
    if (!formKey.currentState!.validate()) return;

    final barangLama = widget.barang;

    final dataBaru = Barang(
      id: barangLama?.id ??
          DateTime.now().microsecondsSinceEpoch.toString(),
      nama: namaController.text.trim(),
      kategori: kategoriController.text.trim(),
      harga: int.parse(hargaController.text.trim()),
      stok: int.parse(stokController.text.trim()),
      batasStokMinimum:
          barangLama?.batasStokMinimum ?? 3,
      fotoBytes: fotoBytes,
    );

    Navigator.pop(context, dataBaru);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.barang == null ? 'Tambah Barang' : 'Edit Barang',
      ),
      content: SizedBox(
        width: 400,
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // PREVIEW FOTO PRODUK
                Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .colorScheme
                        .surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: fotoBytes != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.memory(
                            fotoBytes!,
                            fit: BoxFit.cover,
                            width: 150,
                            height: 150,
                          ),
                        )
                      : const Icon(
                          Icons.image_outlined,
                          size: 65,
                        ),
                ),

                const SizedBox(height: 12),

                // TOMBOL PILIH FOTO
                OutlinedButton.icon(
                  onPressed:
                      sedangMemilihFoto ? null : pilihFoto,
                  icon: sedangMemilihFoto
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.photo_library_outlined),
                  label: Text(
                    sedangMemilihFoto
                        ? 'Memilih foto...'
                        : 'Pilih Foto Produk',
                  ),
                ),

                if (fotoBytes != null)
                  TextButton.icon(
                    onPressed: hapusFoto,
                    icon: const Icon(Icons.delete_outline),
                    label: const Text('Hapus Foto'),
                  ),

                const SizedBox(height: 12),

                // VALIDASI NAMA BARANG
                TextFormField(
                  controller: namaController,
                  maxLength: 100,
                  decoration: const InputDecoration(
                    labelText: 'Nama Barang',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    final teks = value?.trim() ?? '';

                    if (teks.isEmpty) {
                      return 'Nama barang wajib diisi';
                    }

                    if (teks.length > 100) {
                      return 'Nama barang maksimal 100 karakter';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 12),

                // VALIDASI KATEGORI
                TextFormField(
                  controller: kategoriController,
                  maxLength: 50,
                  decoration: const InputDecoration(
                    labelText: 'Kategori',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    final teks = value?.trim() ?? '';

                    if (teks.isEmpty) {
                      return 'Kategori wajib diisi';
                    }

                    if (teks.length > 50) {
                      return 'Kategori maksimal 50 karakter';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 12),

                // VALIDASI HARGA
                TextFormField(
                  controller: hargaController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  decoration: const InputDecoration(
                    labelText: 'Harga',
                    border: OutlineInputBorder(),
                    helperText: 'Harga harus lebih dari 0',
                  ),
                  validator: (value) {
                    final teks = value?.trim() ?? '';
                    final angka = int.tryParse(teks);

                    if (teks.isEmpty) {
                      return 'Harga wajib diisi';
                    }

                    if (angka == null || angka <= 0) {
                      return 'Harga harus berupa angka lebih dari 0';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 12),

                // VALIDASI STOK
                TextFormField(
                  controller: stokController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  decoration: const InputDecoration(
                    labelText: 'Stok',
                    border: OutlineInputBorder(),
                    helperText: 'Stok tidak boleh negatif',
                  ),
                  validator: (value) {
                    final teks = value?.trim() ?? '';
                    final angka = int.tryParse(teks);

                    if (teks.isEmpty) {
                      return 'Stok wajib diisi';
                    }

                    if (angka == null || angka < 0) {
                      return 'Stok harus berupa bilangan bulat minimal 0';
                    }

                    return null;
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: sedangMemilihFoto
              ? null
              : () {
                  Navigator.pop(context);
                },
          child: const Text('Batal'),
        ),
        ElevatedButton(
          onPressed: sedangMemilihFoto ? null : simpanBarang,
          child: const Text('Simpan'),
        ),
      ],
    );
  }
}
