import 'package:flutter/material.dart';
import 'package:smart_expnase_tracker/models/user_model.dart';
import 'package:smart_expnase_tracker/services/auth_services.dart';
import 'package:smart_expnase_tracker/services/user_services.dart';


class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  final UserServices _userServices = UserServices();
   String ?errormsg;
  bool isLoading = false;
 UserModel? currentUser;
 
 Future<void> login(String email, String password) async {
  isLoading = true;
  errormsg = null; 
  notifyListeners();

  errormsg = await _authService.login(email, password);
if(errormsg=='success'){
  currentUser = await _userServices.getCurrentUserData();
}
  isLoading = false;
  notifyListeners();
}

  Future<bool> signup(String email, String password,String name,String phone ) async {
    isLoading = true;
    notifyListeners();
    bool success=await _authService.signup(email, password,name,phone);
    if(success){
      currentUser = await _userServices.getCurrentUserData();
    }
     isLoading = false;
    notifyListeners();
    return success;
  }
}