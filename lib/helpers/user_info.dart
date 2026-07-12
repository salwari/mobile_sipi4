import 'package:shared_preferences/shared_preferences.dart';

class UserInfo {
  // --- Token ---
  Future setToken(String value) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.setString("token", value);
  }

  Future<String?> getToken() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString("token");
  }

  // --- User ID ---
  Future setUserID(int value) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.setInt("userID", value);
  }

  Future<int?> getUserID() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt("userID");
  }

  // --- Username ---
  static Future<bool> setUsername(String value) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return await pref.setString("username", value); 
  }

  static Future<String?> getUsername() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString("username");
  }

  // --- Role (Baru ditambahkan) ---
  static Future<bool> setRole(int value) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.setInt('role', value);
  }

  static Future<int?> getRole() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt('role');
  }
  // Future setRole(int value) async {
  //   final SharedPreferences pref = await SharedPreferences.getInstance();
  //   return pref.setInt("role", value);
  // }

  // Future<int> getRole() async {
  //   final SharedPreferences pref = await SharedPreferences.getInstance();
  //   return pref.getInt("role") ?? 2; // Default ke 2 (Member) jika role belum ada
  // }

  // --- Logout ---
  Future logout() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    await pref.clear();
  }
}