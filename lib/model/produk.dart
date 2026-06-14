class Produk{
  int? id;
  int? code;
  String? kodeProduk;
  String? namaProduk;
  int? hargaProduk;

  Produk({this.code, this.hargaProduk, this.id, this.kodeProduk, this.namaProduk});

  factory Produk.fromJson(Map<String, dynamic> obj) {
    return Produk(
      code: obj['id'],
      kodeProduk: obj['kode_produk'],
      namaProduk: obj['nama_produk'],
      hargaProduk: obj['harga']
    );
  }
}

