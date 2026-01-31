import 'package:dio/dio.dart';
import 'package:meals_app/features/home/data/services/api_services/api_service.dart';

import '../models/category_model.dart';

class CategoryServices
{
  final Dio dio = Dio();

  Future<List<CategoryModel>> getAllCategories() async
  {
    try {
      Response response = await dio.get('${ApiService.baseUrl}/categories');
      List<CategoryModel> categories = [];
      Map<String,dynamic> jsonData = response.data;
      List<dynamic> data = jsonData['data'];
      for(var category in data)
      {
        categories.add(
          CategoryModel.fromJson(category)
        );
      }
      return categories;
    } on DioException catch(e)
    {
      Exception('oops there was an error:$e');
      return [];
    }
    catch(e)
    {
     print('oops there was an error:$e');
      return [];
    }
  }
}