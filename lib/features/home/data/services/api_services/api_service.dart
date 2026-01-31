import 'package:dio/dio.dart';
import 'package:meals_app/core/utils/endpoints_api.dart';

class ApiService
{
  static  Dio dio = Dio();

  static String baseUrl = 'https://sonic-zdi0.onrender.com/api';


   static Future<Response> getResponseAllProducts() async
    {
      Response response = await dio.get('$baseUrl${EndPoints.getProducts}');
      return response;
    }
    static Future<Response> getResponseProductWithId({required int id}) async
    {
      Response response = await dio.get('$baseUrl${EndPoints.getProducts}/$id');
      return response;
    }
}