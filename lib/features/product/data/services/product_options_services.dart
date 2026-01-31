import 'package:dio/dio.dart';
import 'package:meals_app/features/home/data/services/api_services/api_service.dart';
import 'package:meals_app/core/utils/endpoints_api.dart';
import 'package:meals_app/features/product/data/models/product_details_model.dart';
class ProductOptionsServices
{
  final Dio dio = Dio();
  Future<List<ProductDetailsModel>> getProductOptions() async
  {
    try {
      final response = await
      dio.get('${ApiService.baseUrl}${EndPoints.productOptions}');
      Map<String,dynamic> jsonData = response.data;
      List<dynamic> data = jsonData['data'];
      List<ProductDetailsModel> options = [];
     for(var productOption in data)
       {
         options.add(
           ProductDetailsModel.fromJson(productOption)
         );
       }
      return options;
    } on DioException catch(e)
    {
      print('oops there was an error:$e');
      return [];
    } catch(e)
    {
      print('oops there was an error:$e');
      return [];
    }
  }
}