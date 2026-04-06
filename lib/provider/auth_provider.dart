import 'package:flutter/material.dart';
import 'package:smart_expnase_tracker/services/auth_services.dart';


class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  bool isLoading = false;

  Future<void> login(String email, String password) async {
    isLoading = true;
    notifyListeners();

    await _authService.login(email, password);

    isLoading = false;
    notifyListeners();
  }

  Future<void> signup(String email, String password) async {
    await _authService.signup(email, password,'');
  }
}