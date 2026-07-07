import 'dart:convert';
import 'package:mobile_sipi4/helpers/api.dart';
import 'package:mobile_sipi4/helpers/api_url.dart';
import 'package:mobile_sipi4/model/login.dart';

class LoginBloc {
  static Future<Login> login({String? username, String? password}) async {
    String apiUrl = ApiUrl.login;

    var body = {"username": username, "password": password};
    var response = await Api().post(apiUrl, body);
    var jsonObj = json.decode(response.body);
    return Login.fromJson(jsonObj);
  }
}