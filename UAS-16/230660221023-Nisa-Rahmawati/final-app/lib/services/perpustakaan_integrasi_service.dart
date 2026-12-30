import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/anggota_model.dart';
import '../models/detail_peminjaman_model.dart';

class PerpustakaanIntegrasiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<DetailPeminjamanModel>> ambilDaftarPeminjamanTerintegrasi() async {
    try {
      final responses = await Future.wait([
        http
            .get(Uri.parse('$_baseUrl/users'))
            .timeout(const Duration(seconds: 12)),
        http
            .get(Uri.parse('$_baseUrl/todos?_limit=12'))
            .timeout(const Duration(seconds: 12)),
      ]);

      if (responses[0].statusCode != 200 || responses[1].statusCode != 200) {
        throw Exception('Server perpustakaan tidak merespons dengan normal.');
      }

      final List<dynamic> jsonUsers =
          jsonDecode(responses[0].body) as List<dynamic>;
      final List<dynamic> jsonTodos =
          jsonDecode(responses[1].body) as List<dynamic>;

      final Map<int, AnggotaModel> petaAnggota = {
        for (final item in jsonUsers)
          (item['id'] as int):
              AnggotaModel.fromJson(item as Map<String, dynamic>)
      };

      return jsonTodos.map((raw) {
        final map = raw as Map<String, dynamic>;
        final int idTransaksi = map['id'] as int? ?? 0;
        final int userId = map['userId'] as int? ?? 0;
        final bool selesai = map['completed'] as bool? ?? false;
        final AnggotaModel? anggota = petaAnggota[userId];

        return DetailPeminjamanModel(
          id: idTransaksi,
          userId: userId,
          namaPeminjam: anggota?.nama ?? 'Mahasiswa #$userId',
          nimPeminjam: anggota?.nim ?? '230660220000',
          emailPeminjam: anggota?.email ?? 'mahasiswa@unsap.ac.id',
          judulBuku: (map['title'] as String?)?.trim().isNotEmpty == true
              ? map['title'] as String
              : 'Referensi Sistem Informasi #$idTransaksi',
          status: selesai
              ? StatusTransaksiPustaka.bebasPustakaTerverifikasi
              : StatusTransaksiPustaka.dipinjam,
        );
      }).toList();
    } catch (_) {
      throw Exception(
          'Gagal memuat data perpustakaan. Periksa koneksi internet Anda.');
    }
  }
}
