class ExpenseModel {
  String? id;
  String userId;
  String categoryName;
  double amount;
  String date;
  String note;
  String? imagePath;

  ExpenseModel({
    this.id,
    required this.userId,
    required this.categoryName,
    required this.amount,
    required this.date,
    required this.note,
    this.imagePath
  });

  // 🔥 Convert Object → Firebase Map
  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'categoryName': categoryName,
      'amount': amount,
      'date': date,
      'note': note,
    };
  }

  // 🔥 Convert Firebase Map → Object
  factory ExpenseModel.fromMap(String id, Map<String, dynamic> map) {
    return ExpenseModel(
      id: id,
      userId: map['userId'] ?? '',
      categoryName: map['categoryName'] ?? '',
      amount: (map['amount'] as num).toDouble(),
      date: map['date'] ?? '',
      note: map['note'] ?? '',
    );
  }
}