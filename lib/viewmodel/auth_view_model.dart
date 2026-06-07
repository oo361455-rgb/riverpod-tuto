
import 'package:inter_day12/repository/api_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../model/user_model.dart';
import '../utility/my_share.dart';

part 'auth_view_model.g.dart';

@Riverpod(keepAlive: true)
class AuthViewModel extends _$AuthViewModel{
  final ApiService _apiService = ApiService();
  @override
  UserModel? build()=>null;

  bool get isAuth => state != null;
  Future<void> login(String email, String password)async {
    try{
      state = await _apiService.login(email, password);
      MyShare.saveToken(state?.accessToken ?? '');
      MyShare.saveUserData(state!);
    }catch(e){
      state = null;
      rethrow;
    }
  }

  void logout() => state = null;
}