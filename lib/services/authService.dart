import 'package:dio/dio.dart';
import 'package:socialmedia_app/models/loginModel.dart';
import 'package:socialmedia_app/models/signupModel.dart';

class Authservice {
  static Dio dio = Dio();
  static Future<Signupmodel?> signup_service({
    required String email,
    required String password,
    required String username,
    required String confirmpassword,
  }) async {
    try {
      Response response = await dio.post(
        "https://socialmediaapi.runasp.net/api/Account/Signup",
        data: {
          "email": email,
          "Password": password,
          "UserName": username,
          "ConfirmPassword": confirmpassword,
        },
      );
      return Signupmodel.fromJson(response.data);
    } on DioException catch (error) {
      throw Exception(error.message);
    } catch (othererror) {
      throw Exception(othererror);
    }
  }

  static Future<Loginmodel?> login_service({
    required String email,
    required String password,
  }) async {
    try{
       Response response = await dio.post(
      "https://socialmediaapi.runasp.net/api/Account/login",
      data: {"email": email, "Password": password},
    );

    return Loginmodel.fromJson(response.data);
    }
    on DioException catch(error)
    {
      throw Exception(error.message);
    }
    catch (otherError)
    {
      throw Exception(otherError);
    }
   
  }
}