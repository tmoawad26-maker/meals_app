import 'package:dio/dio.dart';
import 'package:meals_app/core/global/pref_helper.dart';

class DioClient {
  final Dio _dio = Dio(
      BaseOptions(
          baseUrl: 'https://sonic-zdi0.onrender.com/api',
          headers: {}
      )
  );
  DioClient() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler)async {
           final token =await SharedPreferenceHelper.getToken();
          if(token != null && token.isNotEmpty)
            {
              options.headers['Authorization'] = 'Bearer$token';
            }
          return handler.next(options);
        },
      )
    );
  }
  Dio get dio => _dio;
}
