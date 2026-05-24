import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:mid_term/state_module/product_model.dart';

class ProductService {
  static const String _baseUrl = 'https://dummyjson.com';

  Future<List<ProductModel>> getByCategory(String category) async {
    try {
      http.Response response = await http.get(
        Uri.parse("$_baseUrl/products/category/$category"),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return compute(productModelFromJson, jsonEncode(data['products']));
      } else {
        throw Exception("Error: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }
  Future<List<ProductModel>> searchProducts(String query) async {
    try {
      http.Response response = await http.get(
        Uri.parse("$_baseUrl/products/search?q=$query"),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return compute(productModelFromJson, jsonEncode(data['products']));
      } else {
        throw Exception("Error: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  
}
