class Peminjaman {
  int? idPeminjaman;
  String? namaRuangan;
  String? nomorRuangan;
  String? gedung;
  String? tanggal;
  String? jam;
  String? namaKegiatan;
  String? penanggungJawab;
  String? namaOrganisasi;
  String? noWa;
  String? scanBerkas;

  Peminjaman({
    this.idPeminjaman,
    this.namaRuangan,
    this.nomorRuangan,
    this.gedung,
    this.tanggal,
    this.jam,
    this.namaKegiatan,
    this.penanggungJawab,
    this.namaOrganisasi,
    this.noWa,
    this.scanBerkas,
  });

  factory Peminjaman.fromJson(Map<String, dynamic> json) {
    return Peminjaman(
      idPeminjaman: json['id_peminjaman'] != null
          ? int.parse(json['id_peminjaman'].toString())
          : null,
      namaRuangan: json['nama_ruangan'],
      nomorRuangan: json['nomor_ruangan'],
      gedung: json['gedung'],
      tanggal: json['tanggal'],
      jam: json['jam'],
      namaKegiatan: json['nama_kegiatan'],
      penanggungJawab: json['penanggung_jawab'],
      namaOrganisasi: json['nama_organisasi'],
      noWa: json['no_wa'],
      scanBerkas: json['scan_berkas'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_peminjaman': idPeminjaman,
      'nama_ruangan': namaRuangan,
      'nomor_ruangan': nomorRuangan,
      'gedung': gedung,
      'tanggal': tanggal,
      'jam': jam,
      'nama_kegiatan': namaKegiatan,
      'penanggung_jawab': penanggungJawab,
      'nama_organisasi': namaOrganisasi,
      'no_wa': noWa,
      'scan_berkas': scanBerkas,
    };
  }
}