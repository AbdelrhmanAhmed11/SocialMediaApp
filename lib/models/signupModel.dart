class Signupmodel {
  final String message;
  final bool status;
  final User? user;

  Signupmodel({required this.message, required this.status, required this.user});
  factory Signupmodel.fromJson(Map<String , dynamic> json)
  {
    return Signupmodel(message: json["message"], status: json["status"], user: User.fromJson(json["user"]));
  }
}


class User{
  final int? id;
  final String? email;
  final String? username;
  final String? bio;

  User({required this.id, required this.email, required this.username, required this.bio});
  factory User.fromJson(Map<String , dynamic> json)
  {
    return User(id: json["id"]??0, email: json["email"]??"", username: json["userName"]??"", bio: json["bio"]??"");
  }

}