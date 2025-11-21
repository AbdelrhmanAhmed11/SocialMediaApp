import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:socialmedia_app/providers/authProvider.dart';
import 'package:socialmedia_app/providers/postProvider.dart';
import 'package:socialmedia_app/screens/addPostscreen.dart';
import 'package:socialmedia_app/screens/profileScreen.dart';
import 'package:socialmedia_app/widgets/customposts.dart';

class Postscreen extends StatelessWidget {
  const Postscreen({super.key});

  @override
  Widget build(BuildContext context) {
    var ob = Provider.of<Authprovider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: Text("Posts-Screen"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,

        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (context) => Profilescreen(
                        id:
                            ob.loginmodel?.user?.id ??
                            ob.signupmodel!.user!.id!,
                        user: ob.loginmodel?.user ?? ob.signupmodel!.user!,
                      ),
                ),
              );
            },
            icon: Icon(Icons.person_rounded),
          ),
        ],
      ),
      body: Consumer<Postprovider>(
        builder: (context, value, child) {
          var posts = value.postmodel?.posts;
          if (posts == null) {
            value.get_posts();
            return Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              itemBuilder: (context, index) {
                return Customposts(post: posts[index]);
              },
              reverse: true,
              itemCount: posts!.length,
            );
          }
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (context) => Addpostscreen(
                    id: ob.loginmodel?.user?.id ?? ob.signupmodel!.user!.id!,
                  ),
            ),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
