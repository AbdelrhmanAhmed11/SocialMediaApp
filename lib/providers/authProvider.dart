import 'package:flutter/material.dart';
import 'package:socialmedia_app/models/loginModel.dart';
import 'package:socialmedia_app/models/signupModel.dart';
import 'package:socialmedia_app/services/authService.dart';


class Authprovider extends ChangeNotifier{
  bool isLoading = false;
  Loginmodel? loginmodel;
  Signupmodel? signupmodel;

  Future<void> signup(
    String email,
    String username,
    String password,
    String confirmpassword,
  ) async {
    isLoading = true;
    signupmodel = await Authservice.signup_service(email: email, password: password, username: username, confirmpassword: confirmpassword);
    isLoading = false;
    notifyListeners();
  }

  Future<void> login(
    String email,
    String password,
  ) async {
    isLoading = true;
    loginmodel = await Authservice.login_service(email: email, password: password);
    isLoading = false;
    notifyListeners();
  }

}