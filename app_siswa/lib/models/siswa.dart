class Siswa {
  final int? id;
  final String nama;
  final String kelas;
  final String nis;
  final String? email;

  Siswa({this.id, required this.nama, required this.kelas, required this.nis, this.email});

  factory Siswa.fromJson(Map<String, dynamic> json) => Siswa(
        id: json['id'],
        nama: json['nama'],
        kelas: json['kelas'],
        nis: json['nis'],
        email: json['email'],
      );

  Map<String, dynamic> toJson() => {
        'nama': nama,
        'kelas': kelas,
        'nis': nis,
        'email': email,
        'password': 'siswa123',
      };
}