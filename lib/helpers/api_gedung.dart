import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ApiGedung {
  static const String baseUrl = 'http://localhost:8080';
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

  Future<List<dynamic>> getGedung() async {
    final response = await http.get(
      Uri.parse('$baseUrl/gedung'),
      headers: await _getHeaders(),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> responseData = json.decode(response.body);
      return responseData['data'] ?? []; 
    } else {
      throw Exception('Failed to load gedung');
    }
  }

  Future<List<dynamic>> getGedungByKodeAndLantai(String kode, int lantai) async {
    final response = await http.get(
      Uri.parse('$baseUrl/gedung/kode/$kode/$lantai'),
      headers: await _getHeaders(),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> responseData = json.decode(response.body);
      return responseData['data'] ?? []; 
    } else {
      throw Exception('Failed to load gedung');
    }
  }

  Future<Map<String, dynamic>> createRuangan(Map<String, dynamic> data) async {
    final response = await http.post(
      Uri.parse('$baseUrl/gedung/'),
      headers: await _getHeaders(),
      body: json.encode(data),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return json.decode(response.body) as Map<String, dynamic>;
    } else {
      throw Exception('Failed to create ruangan');
    }
  }

  Future<Map<String, dynamic>> updateRuangan(int id, Map<String, dynamic> data) async {
    final response = await http.put(
      Uri.parse('$baseUrl/gedung/$id'),
      headers: await _getHeaders(),
      body: json.encode(data),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return json.decode(response.body) as Map<String, dynamic>;
    } else {
      throw Exception('Failed to update ruangan');
    }
  }

  Future<void> deleteRuangan(int id) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/gedung/$id'),
      headers: await _getHeaders(),
    );

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception('Failed to delete ruangan');
    }
  }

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