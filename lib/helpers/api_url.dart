class ApiUrl {
  static const String baseUrl = 'http://localhost:8080';
  // static const String baseUrl = 'http://192.168.137.26:8081';

  static const String registrasi = baseUrl + '/registrasi';
  static const String login = baseUrl + '/login';
  static const String listProduk = baseUrl + '/produk';
  static const String createProduk = baseUrl + '/produk';
  static const String createPeminjaman = baseUrl+ '/peminjaman';
  static const String listPeminjaman = baseUrl+ '/peminjaman';

  static String updateProduk(int id) {
    return baseUrl + '/produk/' + id.toString() + '/update';
  }

  static String showProduk(int id) {
    return baseUrl + '/produk/' + id.toString();
  }

  static String deleteProduk(int id) {
    return baseUrl + '/produk/' + id.toString();
  }
}