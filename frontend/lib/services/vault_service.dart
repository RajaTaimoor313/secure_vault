import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_service.dart';

class VaultService {

  Future<bool> addPassword({
    required String siteName,
    required String username,
    required String email,
    required String password,
    required String category,
  }) async {

    final response = await http.post(
      Uri.parse(
        '${ApiService.baseUrl}/vault/add-password',
      ),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'site_name': siteName,
        'username': username,
        'email': email,
        'password': password,
        'category': category,
      }),
    );

    return response.statusCode == 200;
  }

  Future<List<dynamic>> getPasswords()
  async {

    final response = await http.get(
      Uri.parse(
        '${ApiService.baseUrl}/vault/all-passwords',
      ),
    );

    if (response.statusCode == 200) {

      return jsonDecode(
        response.body,
      );
    }

    return [];
  }

  Future<bool> deletePassword(
      int id) async {

    final response =
        await http.delete(
      Uri.parse(
        '${ApiService.baseUrl}/vault/delete-password/$id',
      ),
    );

    return response.statusCode == 200;
  }
}