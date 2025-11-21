import 'package:flutter/material.dart';
import 'package:socialmedia_app/models/postmodel.dart';
import 'package:socialmedia_app/services/postService.dart';

class Postprovider extends ChangeNotifier{
  Postmodel? postmodel;
  bool added=false;
  bool removed = false;
  bool updated = false;

  Future<void> get_posts()async{
    postmodel = await Postservice.get_postsService();
    notifyListeners();
  }

  Future<void> make_post({required int id, required String content}) async
  {
    added = await Postservice.addPost_Service(id: id, content: content);
    if(added)
    {
      get_posts();
      notifyListeners();
    }
  }


  Future<void> remove_post({required int uid, required int pid}) async
  {
    removed = await Postservice.delete_post(uid: uid, pid: pid);
    if(removed)
    {
      get_posts();
      notifyListeners();
    }
  }

  Future<void> update_post({required String bio , required int id}) async{
    updated = await Postservice.editPost_Service(bio: bio, id: id);
    if(updated)
    {
      notifyListeners();
    }
  }
}