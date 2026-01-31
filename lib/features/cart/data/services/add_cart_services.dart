import 'package:dio/dio.dart';
import 'package:meals_app/core/utils/endpoints_api.dart';
import 'package:meals_app/features/cart/data/models/cart_model.dart';
import 'package:meals_app/features/home/data/services/api_services/api_service.dart';

class  AddCardService
{
  final Dio dio = Dio();
  Future<void> postCardItems() async
  {
    try {
      final response = await dio.
      post('${ApiService.baseUrl}${EndPoints.addCart}');
      Map<String,dynamic> jsonData = response.data;
      List<dynamic> data = jsonData['items'];
      List<CartModel> carts = [];
      for(var item in data)
        {
          carts.add(
            ListCardItems(items: item).toJson() as CartModel
          );
        }
    } on DioException catch(e)
    {
      throw Exception('oops there was an error:$e');
    } catch(e)
    {
      throw Exception('oops there was an error:$e');
    }
  }
}