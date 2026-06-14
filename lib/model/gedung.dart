class Gedung {
  final int id;
  final String nama;
  final String nomor;
  final String kode;
  final int lantai;

  Gedung({
    required this.id,
    required this.nama,
    required this.nomor,
    required this.kode,
    required this.lantai,
  });

  factory Gedung.fromJson(Map<String, dynamic> json) {
    return Gedung(
      id: json['id'],
      nama: json['nama'],
      nomor: json['nomor'],
      kode: json['kode'],
      lantai: json['lantai'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nama': nama,
      'nomor': nomor,
      'kode': kode,
      'lantai': lantai,
    };
  }
}