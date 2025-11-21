import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:socialmedia_app/models/postmodel.dart';
import 'package:socialmedia_app/providers/authProvider.dart';
import 'package:socialmedia_app/providers/postProvider.dart';

class Customposts extends StatelessWidget {
  const Customposts({super.key, required this.post});
  final postaya post;

  @override
  Widget build(BuildContext context) {
    var ob = Provider.of<Authprovider>(context, listen:  false);
    var ob2 = Provider.of<Postprovider>(context,listen: false);
    var userId = ob.loginmodel?.user?.id ?? ob.signupmodel!.user!.id!;
    var userName = ob.loginmodel?.user?.username ?? ob.signupmodel!.user!.username!;
    var postId = post.id;


    return Padding(padding: EdgeInsets.all(15),
    child: Card(
      elevation: 15,
      child: ListTile(
        title: Text(post.contnet),
        subtitle: Text(post.name),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(onPressed: () async{

              if(post.name != userName)
              {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("You cant delted others posts")));
                return;
              }


              await ob2.remove_post(uid: userId, pid: postId);
              if(ob2.removed)
              {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Deleted Succesfully")));
              }
            }, icon: Icon(Icons.remove)),
            Text(post.createdAt),
          ],
        ),
      ),
    ),
    );
  }
}