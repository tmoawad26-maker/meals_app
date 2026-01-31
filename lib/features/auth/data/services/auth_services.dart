
import 'package:meals_app/core/global/network/api_error.dart';
import 'package:meals_app/core/global/network/api_service.dart';
import 'package:meals_app/core/global/pref_helper.dart';
import 'package:meals_app/core/utils/endpoints_api.dart';

import '../models/user_model.dart';

class AuthRepo {
  // login
  Future<UserModel?> login(
      {required String email, required String password}) async
  {
    try {
      final response = await ApiService().
      postData(EndPoints.login, {
        'email': email,
        'password': password
      }
      );
      List<dynamic> data = response['data'];
      UserModel user = UserModel.fromJson(data);
      // save token
      if (user.token != null) {
        SharedPreferenceHelper().saveToken(user.token!);
      }
      return user;
    } catch (e) {
      ApiError(message: 'oops there was an error:$e');
      return null;
    }
  }

  // get profile
  Future<List<UserModel>> getProfileData() async
  {
    try {
      final response = await ApiService().getData(EndPoints.getProfile);
      List<dynamic> data = response['products'];
      List<UserModel> user = [];
      for (var profile in data) {
        user.add(UserModel.fromJson(profile));
      }
      return user;
    } catch(e)
    {
      ApiError(message: 'oops there was an error:$e');
        return [];
    }

  }
  }
