class UserModel {
  final int id;
  final String nama;
  final String role;
  final String? kelas;
  final String? nis;
  final String? nip;
  final String? email;

  UserModel({
    required this.id,
    required this.nama,
    required this.role,
    this.kelas,
    this.nis,
    this.nip,
    this.email,
  });

  factory UserModel.fromJson(Map<String, dynamic> json, String role) {
    return UserModel(
      id: json['id'],
      nama: json['nama'],
      role: role,
      kelas: json['kelas'],
      nis: json['nis'],
      nip: json['nip'],
      email: json['email'],
    );
  }
}