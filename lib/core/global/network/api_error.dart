class ApiError
{
  final String message;
  final int? statusCode;

  ApiError({required this.message, this.statusCode});
  @override
  String toString() {
   return 'oops there was an error:$message and status code:$statusCode';
  }
}