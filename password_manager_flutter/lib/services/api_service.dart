import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/api_constants.dart';
import 'storage_service.dart';

class ApiService {
  final StorageService _storage = StorageService();

  Future<Map<String, String>> _headers() async {
    final token = await _storage.getToken();

    return {
      "Content-Type": "application/json",
      if (token != null) "Authorization": "Bearer $token",
    };
  }

  Future<dynamic> get(String endpoint) async {
    final response = await http.get(
      Uri.parse("${ApiConstants.baseUrl}$endpoint"),
      headers: await _headers(),
    );

    return jsonDecode(response.body);
  }

  Future<dynamic> post(String endpoint, Map<String, dynamic> body) async {
    final response = await http.post(
      Uri.parse("${ApiConstants.baseUrl}$endpoint"),
      headers: await _headers(),
      body: jsonEncode(body),
    );

    return jsonDecode(response.body);
  }

  Future<dynamic> put(String endpoint, Map<String, dynamic> body) async {
    final response = await http.put(
      Uri.parse("${ApiConstants.baseUrl}$endpoint"),
      headers: await _headers(),
      body: jsonEncode(body),
    );

    return jsonDecode(response.body);
  }

  Future<dynamic> delete(String endpoint) async {
    final response = await http.delete(
      Uri.parse("${ApiConstants.baseUrl}$endpoint"),
      headers: await _headers(),
    );

    return jsonDecode(response.body);
  }
}