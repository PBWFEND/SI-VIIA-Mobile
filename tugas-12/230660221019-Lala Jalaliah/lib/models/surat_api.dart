class SuratApi {
  final int id;
  final String judul;
  final String pengirim;
  final String status;

  const SuratApi({
    required this.id,
    required this.judul,
    required this.pengirim,
    required this.status,
  });

  factory SuratApi.fromJson(Map<String, dynamic> json) {
    return SuratApi(
      id: json['id'] as int? ?? 0,
      judul: json['title'] as String? ?? 'Tanpa Judul',
      pengirim: json['body'] as String? ?? 'Tidak diketahui',
      status: json['status'] as String? ?? 'Belum diperiksa',
    );
  }
}
