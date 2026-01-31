import 'package:dio/dio.dart';

import 'api_error.dart';

class ApiException
{
  ApiError apiHandle(DioException error)
  {
    switch(error.type)
        {
      case DioExceptionType.connectionTimeout:
        return ApiError(message: 'Bad Connection');
      case DioExceptionType.badResponse:
        return ApiError(message: 'Bad Response');
      case DioExceptionType.connectionError:
        return ApiError(message: 'Conncetion error');
      case DioExceptionType.receiveTimeout:
        return ApiError(message: 'receive timeout error');
      case DioExceptionType.sendTimeout:
        return ApiError(message: 'Send timeout error');
      case DioExceptionType.cancel:
          return ApiError(message: 'cancel error');
      default:
        return ApiError(message: 'Unkown');
        }
  }
}