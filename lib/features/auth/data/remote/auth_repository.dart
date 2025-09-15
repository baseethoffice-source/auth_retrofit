import 'package:dio/dio.dart';
import '../models/auth_models.dart';
import 'auth_api.dart';

class AuthRepository {
  final AuthApi _api;

  AuthRepository(this._api);

  Future<AuthResponse> login(String email, String password) async {
    try {
      return await _api.login(LoginRequest(email: email, password: password));
    } on DioException catch (e) {
      final data = e.response?.data;
      final message = (data is Map && (data['error'] ?? data['message']) != null)
          ? (data['error'] ?? data['message']).toString()
          : 'Error occurred';
      return AuthResponse(error: message);
    }
  }

  Future<AuthResponse> register(
      String username, String email, String password) async {
    try {
      return await _api.register(
        RegisterRequest(username: username, email: email, password: password),
      );
    } on DioException catch (e) {
      final data = e.response?.data;
      final message = (data is Map && (data['error'] ?? data['message']) != null)
          ? (data['error'] ?? data['message']).toString()
          : 'Error occurred';
      return AuthResponse(error: message);
    }
  }
}
