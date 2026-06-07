import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:inter_day12/viewmodel/auth_view_model.dart';
import '../viewmodel/product_view_model.dart';

class ProductList extends ConsumerWidget {
  const ProductList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final product = ref.watch(productViewModelProvider);
    final user = ref.watch(authViewModelProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome, ${user?.firstName??'Unknown User'}'),actions: [
        IconButton(onPressed: (){
          ref.read(authViewModelProvider.notifier).logout();
        }, icon: Icon(Icons.logout))
      ]),
      body: product.when(
        data: (product){
          final productList = product.products;
          return ListView.builder(
            itemCount: productList?.length??0,
            itemBuilder: (BuildContext context, int index){
              return Card(
                child: ListTile(
                  leading: Image.network(productList?[index].thumbnail ?? '',width: 50,height: 50),
                  title: Text(productList?[index].title ?? ''),
                  subtitle: Text('\$${productList?[index].price}'),
                  onTap:()=> context.push('/product/${productList?[index].id}')
                ),
              );
            },);
        },
        error: (err,stack) => Center(child: Text('Error: $err'),),
        loading: () => Center(child: CircularProgressIndicator(),)
      )
    );
  }
}