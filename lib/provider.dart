import 'package:flutter/material.dart';
import 'package:api/model.dart';
import 'package:api/services.dart';

class UserProvider with ChangeNotifier {
  List<User>? _users;
  bool _isLoading = false;

  List<User>? get users => _users;
  bool get isLoading => _isLoading;

  Future<void> fetchUsers() async {
    _isLoading = true;
    notifyListeners();

    _users = await ApiServices().getModel();

    _isLoading = false;
    notifyListeners();
  }
}
