
class SuratMasukBaru {
  final String judul;
  final String pengirim;

  const SuratMasukBaru({
    required this.judul,
    required this.pengirim,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': judul,
      'body': pengirim,
      'userId': 1,
    };
  }
}
