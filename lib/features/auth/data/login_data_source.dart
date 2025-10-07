import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:my_gym/core/errors/failures.dart';

class LoginDataSource {
  final http.Client client;

  LoginDataSource(this.client);

  Future<Map<String, dynamic>> login(String uid, String password, String sig) async {
    final response = await client.post(
      Uri.parse('https://mygymbd.com/api/v2/login'),
      body: json.encode({
        'uid': uid,
        'password': password,
        'sig': sig,
      }),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> responseBody = json.decode(response.body);
      return responseBody; // Should contain 'data' and 'token'
    } else {
      throw ServerFailure(message: 'Failed to login, please try again later.');
    }
  }
}