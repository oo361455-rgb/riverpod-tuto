import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:inter_day12/model/product.dart';

import '../viewmodel/product_detail_view_model.dart';

class ProductDetail extends ConsumerWidget {
  final int id;
  const ProductDetail({super.key,required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productDetail = ref.watch(productDetailViewModelProvider(id));
    return Scaffold(
      appBar: AppBar(title: Text('Product list'),),
      body: productDetail.when(
        data: (productElement){
          return Column(
            spacing: 8,
            children: [
              Image.network(productElement.thumbnail??'',height: 200,),
              Text(productElement.title ?? 'title'),
              Text('\$${productElement.price}'),
              Text(productElement.description ?? 'des'),
            ],
          );
        },
        error: (err,stack) => Center(child: Text('Error: $err'),),
        loading: () => Center(child: CircularProgressIndicator(),)
      )
    );
  }
}