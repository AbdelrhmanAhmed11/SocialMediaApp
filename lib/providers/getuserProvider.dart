import 'package:flutter/material.dart';
import 'package:socialmedia_app/models/getUsermodel.dart';
import 'package:socialmedia_app/services/getuserService.dart';

class Getuserprovider extends ChangeNotifier{
  Getusermodel? getusermodel;
  Future<void> getUser(int id) async
  {
    getusermodel = await Getuserservice.getuserService(id);
    notifyListeners();
  }
}