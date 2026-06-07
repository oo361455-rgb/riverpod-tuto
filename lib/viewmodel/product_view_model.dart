import 'package:inter_day12/repository/api_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../model/product.dart';

part 'product_view_model.g.dart';

@riverpod
class ProductViewModel extends _$ProductViewModel{
  final ApiService _apiService = ApiService();

  @override
  FutureOr<Product> build() async => await _apiService.getAllProducts();
}