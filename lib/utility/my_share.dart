import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../model/user_model.dart';

class MyShare{

  static SharedPreferences? _sharedPreferences;
  static void init() async{
    _sharedPreferences = await SharedPreferences.getInstance();
  }

  static void saveUserData(UserModel userModel){
    _sharedPreferences?.setString('userModel', jsonEncode(userModel));
  }

  static void saveToken(String token){
    _sharedPreferences?.setString('token', token);
  }

  static String getToken(){
    return _sharedPreferences?.getString('token') ?? '';
  }
}