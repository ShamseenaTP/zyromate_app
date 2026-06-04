import 'package:flutter/material.dart';
import 'package:zyromate_app/core/services/storage_service.dart';
import 'package:zyromate_app/features/auth/model/login_model.dart';
import 'package:zyromate_app/features/auth/model/register_model.dart';
import 'package:zyromate_app/features/auth/repository/auth_repository.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthRepository repository;

  AuthViewModel(this.repository);

  LoginModel? loginData;

  bool isLoading = false;

  // Create new account
  Future<bool> register(RegisterModel model) async {
    try {
      isLoading = true;
      notifyListeners();
      return await repository.register(model);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Login
  Future<bool> login(String mobile, String password) async {
    try {
      isLoading = true;
      notifyListeners();
      loginData = await repository.login(mobile: mobile, password: password);
      await LocalStorage.saveToken(loginData!.token);
      await LocalStorage.saveUserName(loginData!.user.firstName);
      await LocalStorage.saveUserId(loginData!.user.userId);
      await LocalStorage.saveMobile(loginData!.user.mobileNumber);
      return true;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
