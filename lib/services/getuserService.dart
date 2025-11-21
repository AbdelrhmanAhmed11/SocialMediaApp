import 'package:dio/dio.dart';
import 'package:socialmedia_app/models/getUsermodel.dart';

class Getuserservice {
  static Dio dio = Dio();

  static Future<Getusermodel> getuserService(int id)async{
    try{
      Response response = await dio.get("https://socialmediaapi.runasp.net/api/User/${id}");
      return Getusermodel.fromJson(response.data);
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