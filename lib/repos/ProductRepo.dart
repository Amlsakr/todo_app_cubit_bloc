import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:todo_app_cubit/model/product_model.dart';

class ProductRepo {
  Future<List<ProductModel>> getData() async {
    // var url = Uri.parse(
    //   'https://kolzsticks.github.io/Free-Ecommerce-Products-Api/main/products.json',
    // );
    var url = Uri.https(
      'kolzsticks.github.io',
      '/Free-Ecommerce-Products-Api/main/products.json',
    );
    var response = await http.get(url);
    if (response.statusCode == 200) {
      final List list = jsonDecode(response.body);
      print(list);
      return list.map((json) => ProductModel.fromMap(json)).toList();
    } else {
      throw Exception("Failed to get data");
    }
  }
}
