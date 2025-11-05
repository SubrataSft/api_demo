import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:your_app_name/services.dart';

class LoginProvider with ChangeNotifier {
  bool isLoading = false;
  final LoginApi _loginApi = LoginApi();

  Future<void> login(String email, String password) async {
    isLoading = true;
    notifyListeners();

    try {
      final response = await _loginApi.login(email, password);
      isLoading = false;
      notifyListeners();

    } catch (e) {
      isLoading = false;
      notifyListeners();
      print('Error: $e');
    }
  }
}
