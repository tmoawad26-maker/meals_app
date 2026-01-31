import 'package:dio/dio.dart';
import 'package:meals_app/features/home/data/services/api_services/api_service.dart';
import 'package:meals_app/features/product/data/models/product_details_model.dart';
class ProductToppingsServices
{
  final Dio dio = Dio();
  String endPoints = '/toppings';
  Future<List<ProductDetailsModel>> getProductToppings() async
  {
    try {
      Response response = await dio.get('${ApiService.baseUrl}$endPoints');
      Map<String ,dynamic> jsonData = response.data;
      List<dynamic> data = jsonData['data'];
      List<ProductDetailsModel> productToppings = [];
      for(var productTopping in data)
      {
        productToppings.add(
            ProductDetailsModel.fromJson(productTopping)
        );
      }
      return productToppings;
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