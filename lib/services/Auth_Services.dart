import 'package:dio/dio.dart';
import 'package:flutter_application_8/models/Auth_Model.dart';

class AuthServices {
  static Dio dio = Dio();
  static Future login(String email, String password) async {
    Response response = await dio.post(
      'https://librarysystemflutterteam.runasp.net/api/Registration/SignIn',
      data: {"Email": email, "Password": password},
    );
    return Auth_Model.fromjson(response.data);
  }

  static Future signup(
    String name,
    String email,
    String phone,
    String password,
  ) async {
    Response response = await dio.post(
      'https://librarysystemflutterteam.runasp.net/api/Registration/SignUp',
      data: {
        "Name": name,
        "Email": email,
        "Phone": phone,
        "Password": password,
      },
    );
    return Auth_Model.fromjson(response.data);
  }
}
