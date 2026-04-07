import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:smart_expnase_tracker/models/user_model.dart';

class UserServices{

  final FirebaseFirestore _db = FirebaseFirestore.instance;
   // GET CURRENT USER DATA
  Future<UserModel?> getCurrentUserData() async {
    try {
      String uid = FirebaseAuth.instance.currentUser!.uid;

      DocumentSnapshot doc =
          await _db.collection('users').doc(uid).get();

      return UserModel.fromMap(doc.data() as Map<String, dynamic>);
    } catch (e) {
      print("Fetch Error: $e");
      return null;
    }
  }
  Future<String> addCategory(String name) async {
  try {
    await FirebaseFirestore.instance.collection('categories').add({
      'name': name,
      'createdAt': DateTime.now(),
    });

    return "success";
  } catch (e) {
    print("Error adding category: $e");
    return "Failed to add category";
  }
}
}