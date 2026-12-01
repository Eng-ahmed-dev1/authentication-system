import 'dart:convert';

import 'package:authentication_system/Models/product.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static const baseUrl = "http://localhost:5072/api/products";
  static Future<List<Product>> getProducts() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));
      if (response.statusCode == 200) {
        final List<dynamic> productList = jsonDecode(response.body);
        return productList.map((e) => Product.fromJson(e)).toList();
      } else {
        throw Exception("Failed to load products: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching products: $e");
    }
  }
}
