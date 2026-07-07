class Registrasi {
  int? code;
  bool? error;
  dynamic data;

  Registrasi({this.code, this.error, this.data});

  factory Registrasi.fromJson(Map<String, dynamic> obj) {
    return Registrasi(
      code: obj['code'],
      error: obj['error'],
      data: obj['data'],
    );
  }
}