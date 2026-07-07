import 'dart:convert';
import 'package:mobile_sipi4/helpers/api_url.dart';
import 'package:mobile_sipi4/model/registrasi.dart';
import 'package:http/http.dart' as http;

class RegistrasiBloc {
  static Future<Registrasi> registrasi({
    String? nama,
    String? email,
    String? password,
  }) async {
    String apiUrl = ApiUrl.registrasi;

    var body = {"nama": nama, "email": email, "password": password};

    print("Menembak langsung ke URL: $apiUrl");
    print("Dengan body: $body");

    try {
      var response = await http
          .post(
            Uri.parse(apiUrl),
            headers: {"Content-Type": "application/x-www-form-urlencoded"},
            body: body,
          )
          .timeout(const Duration(seconds: 15));

      print("CI4 Merespon dengan Status Code: ${response.statusCode}");
      print("Isi Respon CI4: ${response.body}");

      var jsonObj = json.decode(response.body);
      return Registrasi.fromJson(jsonObj);
    } catch (e) {
      print("ERROR di RegistrasiBloc: $e");
      throw Exception("Gagal memproses respons dari server: $e");
    }
  }
}
