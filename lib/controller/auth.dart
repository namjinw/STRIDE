import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:stride/model/user.dart';
import 'package:stride/util.dart';

class AuthController {
  static User? user;
  static String token = '';
  
  static Future<String?> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('${baseUrl}/api/auth/login'),
      body: jsonEncode({
        'email' : email,
        'password' : password
      }),
      headers: header,
    );

    print(response.statusCode);

    final json = jsonDecode(response.body);
    if (response.statusCode == 200) {
      token = json['token'];
      user = User.fromJson(json['user']);
      return null;
    } else {
      return json['message'] ?? '';
    }
  }
}