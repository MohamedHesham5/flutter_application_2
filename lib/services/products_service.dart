import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/products_model.dart';

class ApiService {
  Future<Products> fetchProducts() async {
    final response = await http.get(
      Uri.parse("https://dummyjson.com/products"),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return Products.fromJson(data);
    } else {
      throw Exception("Failed to load products");
    }
  }
}
