import '../models/password_model.dart';
import 'api_service.dart';

class PasswordService {
  final ApiService api = ApiService();

  Future<List<PasswordModel>> getPasswords() async {
    final response = await api.get("/passwords");

    if (response["success"] == true) {
      return (response["data"] as List)
          .map((e) => PasswordModel.fromJson(e))
          .toList();
    }

    return [];
  }

  Future<bool> addPassword(PasswordModel password) async {
    final response = await api.post(
      "/passwords",
      password.toJson(),
    );

    return response["success"] == true;
  }

  Future<bool> updatePassword(
      String id,
      PasswordModel password,
      ) async {

    final response = await api.put(
      "/passwords/$id",
      password.toJson(),
    );

    return response["success"] == true;
  }

  Future<bool> deletePassword(String id) async {
    final response = await api.delete(
      "/passwords/$id",
    );

    return response["success"] == true;
  }
}