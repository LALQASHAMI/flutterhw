import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ProductsApi {
  static const String _url = 'https://dummyjson.com/products/category/beauty';

  static Future<List<Product>> fetchProducts() async {
    final response = await http.get(Uri.parse(_url));

    if (response.statusCode != 200) {
      throw Exception('Failed to load products');
    }

    final decoded = jsonDecode(response.body);
    final List list = decoded['products'];

    return list.map((e) => Product.fromJson(e)).toList();
  }
}
