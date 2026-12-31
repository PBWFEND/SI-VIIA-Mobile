
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

List<Map<String, dynamic>> keranjangGlobal = [];

class Menu {
  final String nama;
  final int harga;
  const Menu(this.nama, this.harga);
}

class Mitra {
  final String nama;
  final String kategori;
  final bool isBuka;
  final List<Menu> daftarMenu;
  
  const Mitra(this.nama, this.kategori, this.isBuka, this.daftarMenu);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KampusFood',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HalamanBeranda(),
        '/detail': (context) => const HalamanDetailToko(),
        '/keranjang': (context) => const HalamanKeranjang(),
        '/form': (context) => const FormCheckout(),
      },
    );
  }
}

class HalamanBeranda extends StatelessWidget {
  const HalamanBeranda({super.key});

  final List<Mitra> daftarMitra = const [
    Mitra('Warteg Bu Budi', 'Makanan Berat', true, [
      Menu('Nasi Goreng Spesial', 15000),
      Menu('Mie Ayam Bakso', 12000),
      Menu('Ayam Bakar Kecap', 18000),
      Menu('Nasi Telur Dadar', 10000),
      Menu('Tumis Kangkung', 8000),
    ]),
    Mitra('Ayam Geprek Mas Joko', 'Makanan Berat', true, [
      Menu('Geprek Sambal Bawang', 14000),
      Menu('Geprek Sambal Matah', 15000),
      Menu('Geprek Keju Leleh', 17000),
      Menu('Paket Geprek + Es Teh', 20000),
      Menu('Tahu Tempe Goreng', 5000),
    ]),
    Mitra('Kopi Senja & Snack', 'Minuman & Jajanan', true, [
      Menu('Es Kopi Susu Gula Aren', 10000),
      Menu('Americano Dingin', 12000),
      Menu('Matcha Latte', 15000),
      Menu('Kentang Goreng', 15000),
      Menu('Pisang Goreng Keju', 12000),
    ]),
    Mitra('Bakso Urat Pak Kumis', 'Makanan Berat', false, [
      Menu('Bakso Urat Jumbo', 20000),
      Menu('Mie Ayam Bakso', 15000),
      Menu('Bakso Beranak', 25000),
      Menu('Es Jeruk Segar', 5000),
    ]),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('KampusFood', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        foregroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => Navigator.pushNamed(context, '/keranjang'),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Mitra Terdekat',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  'Temukan makanan favoritmu di sekitar kampus',
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: daftarMitra.length,
              itemBuilder: (context, index) {
                final mitra = daftarMitra[index];
                final bool isBuka = mitra.isBuka;

                return Card(
                  elevation: 0,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    side: BorderSide(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      Navigator.pushNamed(context, '/detail', arguments: mitra);
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 24,
                            backgroundColor: isBuka ? Colors.orange.shade100 : Colors.grey.shade200,
                            child: Icon(
                              Icons.storefront,
                              color: isBuka ? Colors.orange.shade800 : Colors.grey,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  mitra.nama,
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  mitra.kategori,
                                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: isBuka ? Colors.green.shade50 : Colors.red.shade50,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: isBuka ? Colors.green.shade200 : Colors.red.shade200,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  isBuka ? Icons.check_circle : Icons.cancel,
                                  size: 14,
                                  color: isBuka ? Colors.green.shade700 : Colors.red.shade700,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  isBuka ? 'Buka' : 'Tutup',
                                  style: TextStyle(
                                    color: isBuka ? Colors.green.shade700 : Colors.red.shade700,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, '/keranjang'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        icon: const Icon(Icons.shopping_cart),
        label: const Text('Keranjang', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}

class HalamanDetailToko extends StatelessWidget {
  const HalamanDetailToko({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    final Mitra? mitra = args is Mitra ? args : null;

    if (mitra == null) return const Scaffold(body: Center(child: Text('Error')));

    return Scaffold(
      appBar: AppBar(
        title: Text(mitra.nama),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => Navigator.pushNamed(context, '/keranjang'),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text('Pilih Menu ${mitra.nama}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: mitra.daftarMenu.length,
              itemBuilder: (context, index) {
                final menu = mitra.daftarMenu[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  child: ListTile(
                    title: Text(menu.nama, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text('Rp ${menu.harga}'),
                    trailing: FilledButton(
                      onPressed: () {
                        keranjangGlobal.add({
                          'nama': menu.nama,
                          'harga': menu.harga,
                          'toko': mitra.nama,
                        });
                        
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${menu.nama} ditambahkan ke keranjang!')),
                        );
                      },
                      child: const Text('Tambah'),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class HalamanKeranjang extends StatelessWidget {
  const HalamanKeranjang({super.key});

  @override
  Widget build(BuildContext context) {
    int totalHarga = keranjangGlobal.fold(0, (sum, item) => sum + (item['harga'] as int));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Keranjang Belanja'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: keranjangGlobal.isEmpty
          ? const Center(child: Text('Keranjang masih kosong nih.'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: keranjangGlobal.length,
                    itemBuilder: (context, index) {
                      final item = keranjangGlobal[index];
                      return ListTile(
                        leading: const Icon(Icons.fastfood, color: Colors.orange),
                        title: Text(item['nama']),
                        subtitle: Text('Dari: ${item['toko']}'),
                        trailing: Text('Rp ${item['harga']}'),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    border: Border(top: BorderSide(color: Colors.grey.shade300)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total Harga:', style: TextStyle(fontWeight: FontWeight.bold)),
                          Text('Rp $totalHarga', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.orange)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: FilledButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/form', arguments: totalHarga);
                          },
                          child: const Text('Lanjut ke Checkout'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

class FormCheckout extends StatefulWidget {
  const FormCheckout({super.key});

  @override
  State<FormCheckout> createState() => _FormCheckoutState();
}

class _FormCheckoutState extends State<FormCheckout> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _catatanController = TextEditingController();
  String _metodePengambilan = 'Take Away'; 

  @override
  void dispose() {
    _namaController.dispose();
    _catatanController.dispose();
    super.dispose();
  }

  void _kirimPesanan(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;

    final nama = _namaController.text.trim();
    keranjangGlobal.clear(); 

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Pesanan "$nama" ($_metodePengambilan) berhasil!')),
    );
    
    Navigator.popUntil(context, ModalRoute.withName('/'));
  }

  @override
  Widget build(BuildContext context) {
    final int totalHarga = ModalRoute.of(context)?.settings.arguments as int? ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Checkout'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Total Tagihan: Rp $totalHarga', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.orange)),
            const SizedBox(height: 24),
            
            const Text('Metode Pengambilan', style: TextStyle(fontWeight: FontWeight.bold)),
            RadioListTile<String>(
              title: const Text('Take Away (Ambil Sendiri)'),
              value: 'Take Away',
              groupValue: _metodePengambilan,
              onChanged: (value) => setState(() => _metodePengambilan = value!),
            ),
            RadioListTile<String>(
              title: const Text('Diantar ke Kelas/Gedung'),
              value: 'Diantar',
              groupValue: _metodePengambilan,
              onChanged: (value) => setState(() => _metodePengambilan = value!),
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _namaController,
              decoration: const InputDecoration(labelText: 'Nama Pemesan', border: OutlineInputBorder()),
              validator: (value) {
                if (value == null || value.trim().isEmpty) return 'Nama pemesan wajib diisi.';
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _catatanController,
              decoration: const InputDecoration(labelText: 'Catatan (Opsional)', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => _kirimPesanan(context), 
              child: const Text('Kirim Pesanan')
            ),
          ],
        ),
      ),
    );
  }
}