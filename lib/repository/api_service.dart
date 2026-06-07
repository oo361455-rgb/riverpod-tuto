import 'package:dio/dio.dart';

import '../model/product.dart';
import '../model/user_model.dart';
import 'package:path/path.dart' as path;
import '../utility/my_share.dart';


class ApiService {
  final _dio = Dio()
        ..options.baseUrl = 'https://dummyjson.com/'
        ..options.connectTimeout = Duration(seconds: 5)
        ..options.receiveTimeout = Duration(seconds: 5);

  final _login = 'auth/login';
  final _productRoute = 'auth/products';

  Future<UserModel> login(String email,String password)async{
      final response = await _dio.post(
        _login,
        data:{
        'username' : email,
        'password' : password
        }
      );
      return UserModel.fromJson(response.data);
  }

  Future<Product> getAllProducts() async{
    final token = MyShare.getToken();
    _dio.options.headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
    final response = await _dio.get(_productRoute);
    return Product.fromJson(response.data);
  }

  Future<ProductElement> getProductDetail(int id) async{
    final token = MyShare.getToken();
    _dio.options.headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
    final response = await _dio.get(path.join(_productRoute,id.toString()));
    return ProductElement.fromJson(response.data);
  }
}