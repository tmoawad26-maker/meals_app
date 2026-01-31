import 'package:meals_app/core/global/network/dio_client.dart';

class ApiService
{
  final DioClient _dioClient = DioClient();
  // get method
  Future<dynamic> getData(String endPoint) async
  {
    final response = await _dioClient.dio.get(endPoint);
    return response.data;
  }
  // post method
  Future<dynamic> postData(String endPoint,Map<String,dynamic> body) async
  {
    final response = await _dioClient.dio.post(
      endPoint ,data: body
    );
    return response.data;
  }
  // update method
    Future<dynamic> updateData(String endPoint , Map<String ,dynamic> body) async
    {
      final response = await _dioClient.dio.put(
          endPoint,
            data: body
      );
      return response.data;
    }
    // delete method
      Future<void> deleteData(String endPoint) async
      {
        final response = await _dioClient.dio.delete(endPoint);
      }

}