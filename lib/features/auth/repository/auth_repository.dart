import 'package:dio/dio.dart';
import 'package:zyromate_app/core/network/dio_client.dart';
import 'package:zyromate_app/features/auth/model/login_model.dart';
import 'package:zyromate_app/features/auth/model/register_model.dart';

class AuthRepository {
  // Create new account
  Future<bool> register(RegisterModel model) async {
    try {
      final response = await DioClient.dio.post(
        "/register",
        data: model.toJson(),
      );
      return response.statusCode == 201;
    } on DioException catch (e) {
      final data = e.response?.data;
      if (data is Map<String, dynamic>) {
        final message = data["message"];
        if (message is Map<String, dynamic>) {
          if (message.containsKey("mobile_number")) {
            throw Exception(message["mobile_number"][0].toString());
          }
          if (message.containsKey("email")) {
            throw Exception(message["email"][0].toString());
          }
          final firstError = message.values.first;
          if (firstError is List && firstError.isNotEmpty) {
            throw Exception(firstError.first.toString());
          }
        }
        if (message is String) {
          throw Exception(message);
        }
      }
      throw Exception("Registration failed== $e");
    }
  }

  // Login
  Future<LoginModel> login({
    required String mobile,
    required String password,
  }) async {
    try {
      final response = await DioClient.dio.post(
        "/user-login",
        queryParameters: {"mobile_number": mobile, "password": password},
      );
      return LoginModel.fromJson(response.data);
    } on DioException catch (e) {
      final data = e.response?.data;
      if (data is Map<String, dynamic>) {
        if (data["message"] != null) {
          throw Exception(data["message"].toString());
        }
      }
      throw Exception("Login Failed");
    }
  }
}
