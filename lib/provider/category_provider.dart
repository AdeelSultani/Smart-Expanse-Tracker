import 'package:flutter/material.dart';
import 'package:smart_expnase_tracker/services/category_servies.dart';
import 'package:smart_expnase_tracker/services/user_services.dart';

class CategoryProvider extends ChangeNotifier {
  bool isLoading = false;
  String? errorMsg;
   List<String> _categories = [];

  List<String> get categories => _categories;
  final _service = UserServices();

  Future<void> addCategory(String name,String userid) async {
    isLoading = true;
    errorMsg = null;
    notifyListeners();

    errorMsg = await _service.addCategory(name,userid);

    isLoading = false;
    notifyListeners();
  }
   Future<void> fetchCategoryNames(String userId) async {
    _categories = await CategoryService().getCategories(userId);
    notifyListeners();
  }

}