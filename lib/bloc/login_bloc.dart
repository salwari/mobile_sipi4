import 'dart:convert';
import 'package:mobile_sipi4/helpers/api.dart';
import 'package:mobile_sipi4/helpers/api_url.dart';
import 'package:mobile_sipi4/model/login.dart';
// import 'package:shared_preferences/shared_preferences.dart';

class LoginBloc {
  static Future<Login> login({String? username, String? password}) async {
    String apiUrl = ApiUrl.login;

    var body = {"username": username, "password": password};
    var response = await Api().post(apiUrl, body);
    var jsonObj = json.decode(response.body);

    // if (jsonObj['status'] == true && jsonObj['data'] != null) {
    //   final prefs = await SharedPreferences.getInstance();
    //   String loggedInUser = jsonObj['data']['username'] ?? '';
    //   await prefs.setString('username', loggedInUser);
    // }

    return Login.fromJson(jsonObj);
  }
}