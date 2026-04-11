import 'package:flutter/material.dart';
import 'package:smart_expnase_tracker/models/expanse_model.dart';
import 'package:smart_expnase_tracker/services/expanse_services.dart';

class ExpanseProvider extends ChangeNotifier {
  bool isLoading = false;
  String? errorMsg;
  List<ExpenseModel> _expenses = [];
  List<ExpenseModel> get expenses => _expenses;

Future<bool> addExpanse(
  String userId,
  double amount,
  String categoryName,
  String note,
  String date,
  String? imagePath,
) async {

  isLoading = true;
  notifyListeners();

  bool success = false;

  try {
    await ExpanseServices().addExpenseWithImage(
      ExpenseModel(
        userId: userId,
        categoryName: categoryName,
        amount: amount,
        date: date,
        note: note,
      ),
      imagePath!,
    );

    errorMsg = "Data Saved Successfully";
    success = true;

  } catch (e) {
    errorMsg = e.toString();
    success = false;
  }

  isLoading = false;
  notifyListeners();

  return success;
}
 Future<void> fetchExpenses(String userId) async {
    isLoading = true;
    notifyListeners();

    try {
      _expenses = await ExpanseServices().getExpensesWithImages(userId);

    } catch (e) {
      errorMsg = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }
}