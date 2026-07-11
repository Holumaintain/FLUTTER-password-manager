import 'api_service.dart';
import 'storage_service.dart';

class AuthService {
  final ApiService api = ApiService();
  final StorageService storage = StorageService();

  Future<bool> login(
    String email,
    String password,
  ) async {
    final response = await api.post(
      "/auth/login",
      {
        "email": email,
        "password": password,
      },
    );

    if (response["success"] == true) {
      await storage.saveToken(response["token"]);
      return true;
    }

    return false;
  }

  Future<bool> register(
    String name,
    String email,
    String password,
  ) async {
    final response = await api.post(
      "/auth/register",
      {
        "name": name,
        "email": email,
        "password": password,
      },
    );

    return response["success"] == true;
  }

  Future<void> logout() async {
    await storage.deleteToken();
  }
}