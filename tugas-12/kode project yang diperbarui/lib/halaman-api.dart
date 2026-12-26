
import 'package:flutter/material.dart';
import 'service-api.dart';

class HalamanApi extends StatefulWidget {
  const HalamanApi({super.key});

  @override
  State<HalamanApi> createState() => _HalamanApiState();
}

class _HalamanApiState extends State<HalamanApi> {
  List<Pengaduan> daftarPengaduan = [];

  bool sedangMemuat = false;
  bool sedangMengirim = false;
  String? pesanError;

  final kategoriController = TextEditingController();
  final lokasiController = TextEditingController();
  final deskripsiController = TextEditingController();

  @override
  void initState() {
    super.initState();
    muatData();
  }

  @override
  void dispose() {
    kategoriController.dispose();
    lokasiController.dispose();
    deskripsiController.dispose();
    super.dispose();
  }

  // ==========================================
  // GET DATA
  // ==========================================

  Future<void> muatData() async {
    setState(() {
      sedangMemuat = true;
      pesanError = null;
    });

    try {
      final hasil = await ServiceApi.ambilPengaduan();

      if (!mounted) return;

      setState(() {
        daftarPengaduan = hasil;
        sedangMemuat = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        pesanError = e.toString();
        sedangMemuat = false;
      });
    }
  }

  // ==========================================
  // POST DATA
  // ==========================================

  Future<void> kirimData() async {
    if (kategoriController.text.trim().isEmpty ||
        lokasiController.text.trim().isEmpty ||
        deskripsiController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Semua kolom wajib diisi!'),
        ),
      );
      return;
    }

    setState(() {
      sedangMengirim = true;
    });

    try {
      await ServiceApi.kirimPengaduan(
        kategori: kategoriController.text.trim(),
        lokasi: lokasiController.text.trim(),
        deskripsi: deskripsiController.text.trim(),
      );

      if (!mounted) return;

      kategoriController.clear();
      lokasiController.clear();
      deskripsiController.clear();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pengaduan berhasil dikirim!'),
          backgroundColor: Colors.green,
        ),
      );

      await muatData();
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal mengirim: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          sedangMengirim = false;
        });
      }
    }
  }

  // ==========================================
  // FORM PENGADUAN
  // ==========================================

  void tampilkanForm() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Buat Pengaduan',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: kategoriController,
                  decoration: const InputDecoration(
                    labelText: 'Kategori Pengaduan',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: lokasiController,
                  decoration: const InputDecoration(
                    labelText: 'Lokasi Fasilitas',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: deskripsiController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Deskripsi Pengaduan',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: sedangMengirim
                        ? null
                        : () async {
                            await kirimData();

                            if (context.mounted &&
                                pesanError == null) {
                              Navigator.pop(context);
                            }
                          },
                    child: sedangMengirim
                        ? const CircularProgressIndicator()
                        : const Text('Kirim Pengaduan'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ==========================================
  // TAMPILAN
  // ==========================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SI-FASKAM - REST API'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: muatData,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: bangunKonten(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: tampilkanForm,
        icon: const Icon(Icons.add),
        label: const Text('Buat Pengaduan'),
      ),
    );
  }

  Widget bangunKonten() {
    if (sedangMemuat) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (pesanError != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 60,
                color: Colors.red,
              ),
              const SizedBox(height: 12),
              const Text(
                'Gagal Memuat Data',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                pesanError!,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: muatData,
                icon: const Icon(Icons.refresh),
                label: const Text('Coba Lagi'),
              ),
            ],
          ),
        ),
      );
    }

    if (daftarPengaduan.isEmpty) {
      return const Center(
        child: Text('Belum ada data pengaduan.'),
      );
    }

    return RefreshIndicator(
      onRefresh: muatData,
      child: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: daftarPengaduan.length,
        itemBuilder: (context, index) {
          final data = daftarPengaduan[index];

          return Card(
            elevation: 3,
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.report_problem),
              ),
              title: Text(data.kategori),
              subtitle: Text(
                'Lokasi: ${data.lokasi}\n'
                '${data.deskripsi}',
              ),
              isThreeLine: true,
              trailing: const Chip(
                label: Text('Menunggu'),
              ),
            ),
          );
        },
      ),
    );
  }
}