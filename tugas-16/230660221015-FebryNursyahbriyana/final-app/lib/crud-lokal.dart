// Deklarasi Penggunaan AI: Gemini — membantu menyusun struktur Model Data, StatefulWidget CRUD, dan konfirmasi AlertDialog; hasil diverifikasi oleh penulis.

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// --- MODEL DATA ---
class Pesanan {
  final String id;
  final String namaPemesan;
  final int totalHarga;
  final String metode;
  String status; // Status bisa diubah (Update)

  Pesanan({
    required this.id,
    required this.namaPemesan,
    required this.totalHarga,
    required this.metode,
    this.status = 'Menunggu',
  });

  @override
  String toString() => 'Pesanan $id oleh $namaPemesan';
}

// State Global Sementara
List<Map<String, dynamic>> keranjangGlobal = [];
List<Pesanan> daftarPesananGlobal = [];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KampusFood MVP',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HalamanBeranda(),
        '/keranjang': (context) => const HalamanKeranjang(),
        '/form': (context) => const FormCheckout(),
        '/riwayat': (context) => const HalamanRiwayatPesanan(),
      },
    );
  }
}

// --- LAYAR 1: BERANDA ---
class HalamanBeranda extends StatelessWidget {
  const HalamanBeranda({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('KampusFood')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Selamat Datang di KampusFood', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/riwayat'),
              child: const Text('Lihat Riwayat Pesanan (CRUD)'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // Tambah data dummy untuk tes
                keranjangGlobal.add({'nama': 'Nasi Goreng', 'harga': 15000, 'toko': 'Warteg Bu Budi'});
                Navigator.pushNamed(context, '/keranjang');
              },
              child: const Text('Tambah Pesanan Baru (Keranjang)'),
            ),
          ],
        ),
      ),
    );
  }
}

// --- LAYAR 2: KERANJANG ---
class HalamanKeranjang extends StatelessWidget {
  const HalamanKeranjang({super.key});

  @override
  Widget build(BuildContext context) {
    int total = keranjangGlobal.fold(0, (sum, item) => sum + (item['harga'] as int));
    return Scaffold(
      appBar: AppBar(title: const Text('Keranjang')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: keranjangGlobal.length,
              itemBuilder: (context, index) => ListTile(
                title: Text(keranjangGlobal[index]['nama']),
                trailing: Text('Rp ${keranjangGlobal[index]['harga']}'),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/form', arguments: total),
              child: Text('Checkout - Total: Rp $total'),
            ),
          )
        ],
      ),
    );
  }
}

// --- LAYAR 3: FORM CHECKOUT (CREATE) ---
class FormCheckout extends StatefulWidget {
  const FormCheckout({super.key});

  @override
  State<FormCheckout> createState() => _FormCheckoutState();
}

class _FormCheckoutState extends State<FormCheckout> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  String _metode = 'Take Away';

  @override
  void dispose() {
    _namaController.dispose();
    super.dispose();
  }

  void _simpanPesanan() {
    if (!_formKey.currentState!.validate()) return;

    final total = ModalRoute.of(context)?.settings.arguments as int? ?? 0;

    // CREATE: Membuat objek Pesanan baru
    final pesananBaru = Pesanan(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      namaPemesan: _namaController.text.trim(),
      totalHarga: total,
      metode: _metode,
    );

    // Menyimpan ke daftar
    daftarPesananGlobal.add(pesananBaru);
    keranjangGlobal.clear(); // Bersihkan keranjang

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Pesanan berhasil dibuat!')),
    );
    
    // Lempar ke halaman riwayat
    Navigator.pushReplacementNamed(context, '/riwayat');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _namaController,
              decoration: const InputDecoration(labelText: 'Nama Pemesan', border: OutlineInputBorder()),
              validator: (val) => val == null || val.trim().isEmpty ? 'Wajib diisi' : null,
            ),
            const SizedBox(height: 16),
            RadioListTile(
              title: const Text('Take Away'),
              value: 'Take Away',
              groupValue: _metode,
              onChanged: (val) => setState(() => _metode = val.toString()),
            ),
            RadioListTile(
              title: const Text('Diantar'),
              value: 'Diantar',
              groupValue: _metode,
              onChanged: (val) => setState(() => _metode = val.toString()),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _simpanPesanan, child: const Text('Buat Pesanan')),
          ],
        ),
      ),
    );
  }
}

// --- LAYAR 4: RIWAYAT PESANAN (READ, UPDATE, DELETE) ---
class HalamanRiwayatPesanan extends StatefulWidget {
  const HalamanRiwayatPesanan({super.key});

  @override
  State<HalamanRiwayatPesanan> createState() => _HalamanRiwayatPesananState();
}

class _HalamanRiwayatPesananState extends State<HalamanRiwayatPesanan> {
  // UPDATE: Mengubah status pesanan
  void _ubahStatus(String id) {
    setState(() {
      final index = daftarPesananGlobal.indexWhere((p) => p.id == id);
      if (index != -1) {
        final pesanan = daftarPesananGlobal[index];
        pesanan.status = pesanan.status == 'Menunggu' ? 'Selesai' : 'Menunggu';
      }
    });
  }

  // DELETE: Menghapus pesanan dengan Konfirmasi
  void _konfirmasiHapus(Pesanan pesanan) async {
    final yakin = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Pesanan?'),
        content: Text('Pesanan atas nama ${pesanan.namaPemesan} akan dihapus permanen.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Hapus')),
        ],
      ),
    );

    if (yakin == true) {
      setState(() {
        daftarPesananGlobal.removeWhere((p) => p.id == pesanan.id);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Pesanan')),
      body: daftarPesananGlobal.isEmpty
          ? const Center(child: Text('Belum ada pesanan.'))
          : ListView.builder(
              itemCount: daftarPesananGlobal.length,
              itemBuilder: (context, index) {
                final pesanan = daftarPesananGlobal[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(pesanan.namaPemesan, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('${pesanan.metode} • Rp ${pesanan.totalHarga} • ${pesanan.status}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.refresh, color: Colors.blue),
                          onPressed: () => _ubahStatus(pesanan.id),
                          tooltip: 'Ubah Status',
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _konfirmasiHapus(pesanan),
                          tooltip: 'Hapus',
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}