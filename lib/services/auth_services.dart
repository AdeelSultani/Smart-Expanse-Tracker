import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:smart_expnase_tracker/models/user_model.dart';
class AuthService {
    final FirebaseAuth _auth = FirebaseAuth.instance;
    final FirebaseFirestore _db = FirebaseFirestore.instance;
  
Future<String> login(String email, String password) async {
  try {
    await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return "success";
  } on FirebaseAuthException catch (e) {
    if (e.code == 'user-not-found') {
      return 'No user found';
    } else if (e.code == 'wrong-password') {
      return 'Wrong password';
    } else {
      return 'Login failed';
    }
  }
}

  Future<bool> signup(String email, String password, String name,String phone) async {
    try{
      
    UserCredential userCredential =
        await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    String uid = userCredential.user!.uid;

    UserModel user = UserModel(
      uid: uid,
      name: name,
      email: email,
      phone: phone
    );

    // 🔥 Save to Firestore
    await _db.collection('users').doc(uid).set(user.toMap());
    return true;
    }
  catch(e){
     print("Login Error: $e");
    return false;
  }
}
 
}