import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:stride/controller/auth.dart';
import 'package:stride/model/product.dart';
import 'package:stride/util.dart';

class ProductController {
  static List<Product> products = [];

  static Future<String?> deleteProduct(int id) async {
    final response = await http.delete(
      Uri.parse('${baseUrl}/api/products/$id'),
      headers: header2(AuthController.token),
    );

    print(response.statusCode);

    if (response.statusCode == 204) {
      return null;
    } else {
      final json = jsonDecode(response.body);
      return json['message'];
    }
  }

  static Future<String?> updateProduct(
    int id,
    String name,
    int price,
    int stock,
  ) async {
    final response = await http.put(
      Uri.parse('${baseUrl}/api/products/$id'),
      body: jsonEncode({'name': name, 'price': price, 'stock': stock}),
      headers: header2(AuthController.token),
    );

    print(response.statusCode);

    final json = jsonDecode(response.body);
    if (response.statusCode == 200) {
      return null;
    } else {
      return json['message'];
    }
  }

  static Future<String?> registerProduct(String name, int price, int stock) async {
    final response = await http.post(
      Uri.parse('${baseUrl}/api/products'),
      body: jsonEncode({"name": name, "price": price, "stock": stock}),
      headers: header2(AuthController.token),
    );

    print(response.statusCode);

    final json = jsonDecode(response.body);
    if (response.statusCode == 201) {
      return null;
    } else {
      return json['message'];
    }
  }

  static Future<void> getProducts() async {
    final response = await http.get(
      Uri.parse('${baseUrl}/api/products'),
      headers: header2(AuthController.token),
    );

    print(response.statusCode);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body)['items'] as List<dynamic>;
      products = (json)
          .map((e) => Product.fromJson(e))
          .toList();
    }
  }
}
