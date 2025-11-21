class Postmodel {
 final List<postaya> posts;

  Postmodel({required this.posts});

  factory Postmodel.fromJson(Map<String,dynamic> json)
  {
    List<postaya> temp = json["results"].map<postaya>((post)
    {
      return postaya(id: post["id"], contnet: post["content"], createdAt: post["createdAt"], name: post["userName"]);
    }).toList();

    return Postmodel(posts: temp);
  }
}

class postaya{
  final int id;
  final String contnet;
  final String createdAt;
  final String name;

  postaya({required this.id, required this.contnet, required this.createdAt, required this.name});
}