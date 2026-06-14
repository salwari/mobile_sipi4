import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ApiService {
  static const String baseUrl = 'http://your-server.com/ci4_mobile_sipi4/api';
  final FlutterSecureStorage _storage = FlutterSecureStorage();

  Future<String?> getToken() async {
    return await _storage.read(key: 'token');
  }

  Future<Map<String, String>> _getHeaders() async {
    String? token = await getToken();
    return {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  // Get all gedung
  Future<List<dynamic>> getGedung() async {
    final response = await http.get(
      Uri.parse('$baseUrl/gedung'),
      headers: await _getHeaders(),
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load gedung');
    }
  }

  // Get gedung by kode and lantai
  Future<List<dynamic>> getGedungByKodeAndLantai(String kode, int lantai) async {
    final response = await http.get(
      Uri.parse('$baseUrl/gedung/kode/$kode/lantai/$lantai'),
      headers: await _getHeaders(),
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load gedung');
    }
  }

  // Create ruangan
  Future<Map<String, dynamic>> createRuangan(Map<String, dynamic> data) async {
    final response = await http.post(
      Uri.parse('$baseUrl/gedung'),
      headers: await _getHeaders(),
      body: json.encode(data),
    );

    if (response.statusCode == 201) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to create ruangan');
    }
  }

  // Update ruangan
  Future<Map<String, dynamic>> updateRuangan(int id, Map<String, dynamic> data) async {
    final response = await http.put(
      Uri.parse('$baseUrl/gedung/$id'),
      headers: await _getHeaders(),
      body: json.encode(data),
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to update ruangan');
    }
  }

  // Get user profile
  Future<Map<String, dynamic>> getUserProfile() async {
    final response = await http.get(
      Uri.parse('$baseUrl/user/profile'),
      headers: await _getHeaders(),
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load user profile');
    }
  }
}