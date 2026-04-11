import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:smart_expnase_tracker/database/expnasedb.dart';
import 'package:smart_expnase_tracker/models/expanse_model.dart';

class ExpanseServices {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
Future<bool> addExpenseWithImage(
  ExpenseModel expense,
  String imagePath,
) async {
  try {
   
    DocumentReference docRef = await FirebaseFirestore.instance
        .collection('expenses')
        .add(expense.toMap());

    String expenseId = docRef.id;

  
    await ExpenseImageDB.instance.insertImage(
      expenseId: expenseId,
      imagePath: imagePath,
    );

    print(" Expense saved with ID: $expenseId");
    return true;

  } catch (e) {
    print("Error saving expense: $e");
    return false;
  }
}
 Future<List<ExpenseModel>> getExpensesWithImages(String userId) async {
    try {
      final snapshot = await _db
          .collection('expenses')
          .where('userId', isEqualTo: userId)
          .get();

      List<ExpenseModel> expenses = [];

      for (var doc in snapshot.docs) {
        ExpenseModel expense =
            ExpenseModel.fromMap(doc.id, doc.data());

        String? imagePath =
            await ExpenseImageDB.instance.getImagePath(doc.id);
        

        // 🔥 MERGE DATA
        expense.imagePath = imagePath;

        expenses.add(expense);
      }

      return expenses;

    } catch (e) {
      throw Exception("Error fetching expenses: $e");
    }
  }
}