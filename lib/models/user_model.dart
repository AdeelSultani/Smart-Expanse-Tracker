class UserModel {
  String uid;
  String name;
  String email;
   String phone;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.phone
  });

  // Convert to Map (for Firestore)
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'phone':phone
    };
  }

  // Convert from Firestore
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ??''
    );
  }
}