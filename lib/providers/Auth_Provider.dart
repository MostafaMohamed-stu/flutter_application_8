import 'package:flutter/material.dart';
import 'package:flutter_application_8/models/Auth_Model.dart';
import 'package:flutter_application_8/services/Auth_Services.dart';

class AuthProvider extends ChangeNotifier {
  Auth_Model? auth_model;

  Future<void> login(String email, String password) async {
    auth_model = await AuthServices.login(email, password);
  }

  Future<void> signup(
    String name,
    String email,
    String phone,
    String password,
  ) async {
    auth_model = await AuthServices.signup(name, email, phone, password);
  }
}
