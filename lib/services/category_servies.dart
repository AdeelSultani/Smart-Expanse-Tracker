import 'package:cloud_firestore/cloud_firestore.dart';

class CategoryService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Get all categories of user
  Future<List<String>> getCategories(String userId) async {
    final snapshot = await _db
        .collection('categories')
        .where('userid', isEqualTo: userId)
        .get();
      print("DOCS: ${snapshot.docs.length}");
     return snapshot.docs
        .map((doc) => doc['name'] as String)
        .toList();
  }
}