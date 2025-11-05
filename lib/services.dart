import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;

class LoginApi {
  Future<void> login(String email, String password) async {
    final url = "https://jsonplaceholder.typicode.com/users";

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        print('Successful');
        print("Email: ${data['email']}");
        print("Password: ${data['password']}");
        print("ID: ${data['id']}");

        print("=========================  The End  ======================");
      } else {
        print(' Login Failed');
        print('Status Code: ${response.statusCode}');
        print('Response Body: ${response.body}');
      }
    } catch (e) {
      print(e);
    }
  }
}
