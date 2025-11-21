class Getusermodel {
  final String bio;

  Getusermodel({required this.bio});

  factory Getusermodel.fromJson(Map<String , dynamic> json)
  {
    return Getusermodel(bio: json["bio" ?? ""]);
  }
  
}