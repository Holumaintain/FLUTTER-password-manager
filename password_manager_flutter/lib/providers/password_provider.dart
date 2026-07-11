import 'package:flutter/material.dart';

import '../models/password_model.dart';
import '../services/password_service.dart';

class PasswordProvider extends ChangeNotifier {
  final PasswordService _service = PasswordService();

  List<PasswordModel> passwords = [];

  bool loading = false;

  Future<void> loadPasswords() async {
    loading = true;
    notifyListeners();

    passwords = await _service.getPasswords();

    loading = false;
    notifyListeners();
  }

  Future<bool> addPassword(PasswordModel password) async {
    final success = await _service.addPassword(password);

    if (success) {
      await loadPasswords();
    }

    return success;
  }

  Future<bool> updatePassword(
      String id,
      PasswordModel password,
      ) async {

    final success = await _service.updatePassword(
      id,
      password,
    );

    if (success) {
      await loadPasswords();
    }

    return success;
  }

  Future<bool> deletePassword(String id) async {
    final success = await _service.deletePassword(id);

    if (success) {
      passwords.removeWhere((e) => e.id == id);
      notifyListeners();
    }

    return success;
  }
}