import 'package:inter_day12/repository/api_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../model/product.dart';

part 'product_detail_view_model.g.dart';

@riverpod
class ProductDetailViewModel extends _$ProductDetailViewModel{
  final ApiService _apiService = ApiService();
  @override
  FutureOr<ProductElement> build(int id) async => await _apiService.getProductDetail(id);
}