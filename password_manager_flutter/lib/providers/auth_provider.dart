import 'package:flutter/material.dart';

import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  bool _isLoggedIn = false;

  bool get isLoggedIn => _isLoggedIn;

  Future<bool> login(String email, String password) async {
    final success = await _authService.login(email, password);

    if (success) {
      _isLoggedIn = true;
      notifyListeners();
    }

    return success;
  }

  Future<bool> register(
    String name,
    String email,
    String password,
  ) async {
    return await _authService.register(
      name,
      email,
      password,
    );
  }

  Future<void> logout() async {
    await _authService.logout();

    _isLoggedIn = false;
    notifyListeners();
  }
}