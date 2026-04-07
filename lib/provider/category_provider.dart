import 'package:flutter/material.dart';
import 'package:smart_expnase_tracker/services/user_services.dart';

class CategoryProvider extends ChangeNotifier {
  bool isLoading = false;
  String? errorMsg;

  final _service = UserServices();

  Future<void> addCategory(String name) async {
    isLoading = true;
    errorMsg = null;
    notifyListeners();

    errorMsg = await _service.addCategory(name);

    isLoading = false;
    notifyListeners();
  }
}