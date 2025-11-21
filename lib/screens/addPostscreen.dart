import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:socialmedia_app/providers/postProvider.dart';
import 'package:socialmedia_app/screens/postscreen.dart';

class Addpostscreen extends StatelessWidget {
  final int id;
  const Addpostscreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    TextEditingController contentController = TextEditingController();
    var ob = Provider.of<Postprovider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: Text("Add-Post"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.only(top: 20),
              child: TextField(
                controller: contentController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Content",
                  hintText: "Enter the content",
                ),
              ),
            ),

            SizedBox(height: 20,),

            ElevatedButton(onPressed: () async{
              
                await ob.make_post(id: id, content: contentController.text);
                if(ob.added)
                {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Post Added Successfully")));
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Postscreen()));
                }
            }, child: Text("Add-Content"))
          ],
        ),
      ),
    );
  }
}
