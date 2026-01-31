import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:meals_app/features/product/data/models/product_model_data.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../home/data/models/item_model.dart';

class ProductApi
{
   final Dio dio = Dio();
   static String baseUrl = 'https://fakestoreapi.com/products';
   ProductApi() {
     dio.options = BaseOptions(
       baseUrl: baseUrl,
       connectTimeout: const Duration(seconds: 30),
       receiveTimeout: const Duration(seconds: 30),
       sendTimeout: const Duration(seconds: 30)
     );
     dio.interceptors.add(
       PrettyDioLogger(
         request: true,
         error: true,
         requestBody: true,
         responseBody: true,
       )
     );
   }


  Future<List<ItemModel?>> getProducts() async
  {
    List<ItemModel> listItems = [];
    try
        {
       final res = await  dio.get(baseUrl);
       if(res.statusCode == 200)
         {
           List<dynamic> data = res.data;
           for(var product in data)
             {
              listItems.add(product);

             }
         }
        }
        catch(e)
    {
        const Text('oops there was an error');
    }
    return listItems;
  }

}