  import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferenceHelper
  {
    static const String _tokenKey = 'auth token';
    Future<void> saveToken(String token) async
    {
      final  prefs =  await  SharedPreferences.getInstance();
      prefs.setString(_tokenKey, token);
    }
   static Future<String?> getToken() async
    {
      final prefs = await SharedPreferences.getInstance();
    final token =   prefs.getString(_tokenKey);
      return token;
    }
    Future<void> clearToken() async
    {
      final prefs = await SharedPreferences.getInstance();
      prefs.remove(_tokenKey);
    }
  }