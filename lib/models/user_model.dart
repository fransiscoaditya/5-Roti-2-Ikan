class User {
  final String id;
  final String fullName;
  final String email;
  final String phoneNumber;
  final String profilePictureUrl;
  final DateTime createdAt;

  User({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.profilePictureUrl,
    required this.createdAt,
  });

  // Factory constructor untuk membuat User dari JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      fullName: json['full_name'] ?? 'Nama Tidak Ditemukan',
      email: json['email'] ?? 'Email Tidak Ditemukan',
      phoneNumber: json['phone_number'] ?? '-',
      profilePictureUrl: json['profile_picture_url'] ?? '',
      // Parsing tanggal dari string ISO 8601
      createdAt: DateTime.parse(json['created_at'] ?? DateTime.now().toIso8601String()),
    );
  }
}