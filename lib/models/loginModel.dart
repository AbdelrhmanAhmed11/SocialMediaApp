
import 'package:socialmedia_app/models/signupModel.dart';

class Loginmodel {
  final String message;
  final bool status;
  final User? user;

  Loginmodel({required this.message, required this.status, required this.user});
  factory Loginmodel.fromJson(Map<String , dynamic> json)
  {
    return Loginmodel(message: json["message"], status: json["status"], user: User.fromJson(json["user"] ?? {})); 
  }

}