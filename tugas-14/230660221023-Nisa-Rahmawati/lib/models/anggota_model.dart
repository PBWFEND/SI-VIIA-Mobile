class AnggotaModel {
  final int id;
  final String nama;
  final String email;
  final String nim;
  final String prodi;

  const AnggotaModel({
    required this.id,
    required this.nama,
    required this.email,
    required this.nim,
    required this.prodi,
  });

  factory AnggotaModel.fromJson(Map<String, dynamic> json) {
    final int idUser = json['id'] as int? ?? 0;
    final String namaAsli =
        (json['name'] as String?)?.trim().isNotEmpty == true
            ? json['name'] as String
            : 'Mahasiswa #$idUser';
    final String emailAsli =
        (json['email'] as String?)?.trim().isNotEmpty == true
            ? json['email'] as String
            : 'mhs$idUser@unsap.ac.id';

    return AnggotaModel(
      id: idUser,
      nama: namaAsli,
      email: emailAsli,
      nim: '23066022${idUser.toString().padLeft(4, '0')}',
      prodi: 'Sistem Informasi',
    );
  }
}
