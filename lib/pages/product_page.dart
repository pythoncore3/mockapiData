import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mock_api_app/model/product_model.dart';
import 'package:mock_api_app/pages/service/product_service.dart';

class ProductPage extends ConsumerWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(productProvider);
    return Scaffold(
      appBar: AppBar(title: Text('P R O D U C T S'), centerTitle: true),
      body: products.when(
        loading: () => Center(child: CircularProgressIndicator(),),
        error: (error, stackTrace) => Center(child: Text(error.toString()),),
        data: (data) {
          final products =data!.products;
          return ListView.builder(
              itemCount: products.length,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              itemBuilder: (context, index) {
                final product = products[index];

                return Container(
                  padding: EdgeInsets.all(15),
                  margin: EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade400),
                  ),
                  child: Row(
                    spacing: 12,
                    children: [
                      Container(
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Image.network(
                          product.thumbnail,
                          height: 60,
                          width: 60,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    product.title,
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 8),
                                Text(
                                  '\$${product.price}',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                            Text(product.description),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
        },
      ),
    );
  }
}

class ProductData extends AsyncNotifier<ProductResponse?> {
  final ProductService _service = ProductService();
  @override
  FutureOr<ProductResponse?> build() {
  return  _service.getProducts();
  }
}

final productProvider = AsyncNotifierProvider<ProductData,ProductResponse?>(ProductData.new);
