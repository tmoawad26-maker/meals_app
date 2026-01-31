import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:meals_app/features/home/data/models/product_model.dart';
import 'package:meals_app/features/home/data/services/api_services/api_service.dart';

import '../../models/category_model.dart';

class ProductServices
{

  Future<List<ProductModel>> getAllProducts() async
  {
    try{
      final Response response = await ApiService.getResponseAllProducts();
      Map<String ,dynamic> jsonData = response.data;
      List<dynamic> data = jsonData['data'];
      List<ProductModel> products= [];
      for(var product in data )
      {
        products.add(ProductModel.fromJson(product));
      }
      return products;
    }   catch(e)
    {
      print('oops there was an error:${e.toString()}');
      return [];
    }
  }
  late ProductModel? productModel;
  Future<ProductModel?> getProductsWithId() async
  {
    try {
      Response response = await ApiService.getResponseProductWithId(
          id: productModel!.id);
      Map<String ,dynamic> data = response.data['data'];
          for(var product in data.values)
            {
            productModel =   ProductModel.fromJson(product);
            }
          return productModel;
    } catch(e)
    {
      print('Error:${e.toString()}');
    }
  }
}