class MGedung {
  final int id;
  final String nama;
  final String nomor;
  final String kode;
  final int lantai;

  MGedung({
    required this.id,
    required this.nama,
    required this.nomor,
    required this.kode,
    required this.lantai,
  });

  factory MGedung.fromJson(Map<String, dynamic> json) {
    return MGedung(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ?? 0,
      nama: json['nama'] ?? '',
      nomor: json['nomor'] ?? '',
      kode: json['kode'] ?? '',
      lantai: json['lantai'] is int ? json['lantai'] : int.tryParse(json['lantai'].toString()) ?? 0,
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