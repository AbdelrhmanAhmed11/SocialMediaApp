import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:socialmedia_app/models/postmodel.dart';

class Postservice {
  static Dio dio = Dio();

  static Future<Postmodel> get_postsService()async{
    try
    {

    Response response = await dio.get("https://socialmediaapi.runasp.net/api/Post");
    return Postmodel.fromJson(response.data);
    }
    on DioException catch(error)
    {
      throw Exception(error.message);
    }
    catch(otherError)
    {
      throw Exception(otherError);
    }
  }

  static Future<bool> addPost_Service({
    required int id,
    required String content,
  }) async
  {
    try{
        Response response = await dio.post("https://socialmediaapi.runasp.net/api/Post", data: {
        "content" : content,
        "UserId": id,
    });
        return response.statusCode == 201;
    }
    on DioException catch (error)
    {
      throw Exception(error.message);
    }
    catch(otherError)
    {
      throw Exception(otherError);
    }
  }

  static Future<bool> delete_post({
    required int uid,
    required int pid,
  }) async{
    try{

      Response response = await dio.delete("https://socialmediaapi.runasp.net/api/Post/${pid}/User/${uid}");
      return response.statusCode == 200 || response.statusCode == 204;
    }
    on DioException catch(error)
    {
      throw Exception(error.message);
    }
    catch(otherError)
    {
      throw Exception(otherError);
    }
  }

  static Future<bool>editPost_Service({required String bio , required int id}) async{
    try
    {
      Response response = await dio.put("https://socialmediaapi.runasp.net/api/User/${id}" ,data: {
        "bio" : bio,
      });

      return response.statusCode == 200 || response.statusCode == 204;
    }
    on DioException catch(error)
    {
      throw Exception(error.message);
    }
    catch(otherError)
    {
      throw Exception(otherError);
    }
  }
}