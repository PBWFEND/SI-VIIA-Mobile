class Peminjaman {
  const Peminjaman({
    required this.id,
    required this.userId,
    required this.roomId,
    required this.status,
  });

  final int id;
  final int userId;
  final int roomId;
  final String status;

  factory Peminjaman.fromJson(Map<String, dynamic> json) {
    return Peminjaman(
      id: json['id'] as int? ?? 0,
      userId: json['userId'] as int? ?? 0,
      roomId: (json['id'] as int? ?? 0) % 10 + 1, // Simulasi roomId dari id
      status: 'Menunggu', // Simulasi status
    );
  }
}