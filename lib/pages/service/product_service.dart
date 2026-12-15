import 'package:http/http.dart' as http;
import 'package:mock_api_app/model/product_model.dart';


import 'dart:convert';

class ProductService {
  Future<ProductResponse?> getProducts() async {
    try {
      final productResponse = await http.get(
        Uri.parse('https://dummyjson.com/products'),
      );

      if (productResponse.statusCode == 200) {
        // Step 1: JSON decode
        final products = jsonDecode(productResponse.body);
        print(productResponse.body);

        // Step 2: Convert JSON into Model Object
        return ProductResponse.fromJson(products);
      } else {
        throw Exception('Some Error Occurred');
      }
    } catch (e) {
      print('Error: $e');
      return null;
    }
  }
}