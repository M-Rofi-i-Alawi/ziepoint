class CatatanSiswa {
  final int idCatatan;
  final String jenis;
  final String tipe;
  final int poin;
  final String tanggal;
  final String? keterangan;
  final String? namaGuru;
  final String? namaSiswa;
  final String? kelas;
  final String? nis;

  CatatanSiswa({
    required this.idCatatan,
    required this.jenis,
    required this.tipe,
    required this.poin,
    required this.tanggal,
    this.keterangan,
    this.namaGuru,
    this.namaSiswa,
    this.kelas,
    this.nis,
  });

  factory CatatanSiswa.fromJson(Map<String, dynamic> json) => CatatanSiswa(
        idCatatan: json['id_catatan'],
        jenis: json['jenis'] ?? '',
        tipe: json['tipe'] ?? '',
        poin: json['poin'] ?? 0,
        tanggal: json['tanggal']?.toString().split('T')[0] ?? '',
        keterangan: json['keterangan'],
        namaGuru: json['nama_guru'],
        namaSiswa: json['nama_siswa'],
        kelas: json['kelas'],
        nis: json['nis'],
      );
}