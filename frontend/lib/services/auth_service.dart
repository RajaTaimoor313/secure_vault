import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_service.dart';

class AuthService {
  Future<bool> masterPasswordExists() async {
    final response = await http.get(
      Uri.parse(
        '${ApiService.baseUrl}/auth/master-password-exists',
      ),
    );

    final data =
        jsonDecode(response.body);

    return data['exists'];
  }
}