import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:socialmedia_app/models/signupModel.dart';
import 'package:socialmedia_app/providers/getuserProvider.dart';
import 'package:socialmedia_app/providers/postProvider.dart';

class Profilescreen extends StatelessWidget {
  final int id;
  final User user;
  const Profilescreen({super.key, required this.id, required this.user});

  @override
  Widget build(BuildContext context) {
    TextEditingController bioController = TextEditingController();
    var ob = Provider.of<Postprovider>(context, listen: false);
    var ob2 = Provider.of<Getuserprovider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile-Screen"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              Text("Name", style: TextStyle(fontWeight: FontWeight.bold)),
              Text("${user!.username}"),
              SizedBox(height: 20),
              Text("Email", style: TextStyle(fontWeight: FontWeight.bold)),
              Text("${user!.email}"),
              SizedBox(height: 20),
              Text("Bio", style: TextStyle(fontWeight: FontWeight.bold)),
              Consumer<Getuserprovider>(
                builder: (context, value, child) {
                  var bio = value.getusermodel?.bio ?? user.bio ?? "No Bio";
                  return Text(bio);
                },
              ),
          
              SizedBox(height: 30),
              TextField(
                controller: bioController,
                maxLines: 5,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Bio",
                  hintText: "Enter your bio",
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  await ob.update_post(bio: bioController.text, id: id);
                  if (ob.updated) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Bio Updated sucessfully")),
                    );
                  }
          
                  await ob2.getUser(id);
                },
                child: Text("Save"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
