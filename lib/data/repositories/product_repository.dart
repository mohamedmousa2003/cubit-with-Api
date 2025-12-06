import 'dart:convert';

import 'package:project_using_bloc/data/data_sources/products_web_services.dart';
import '../models/get_products.dart';


class ProductRepository {

  final ProductsWebServices productsWebServices;

  ProductRepository(this.productsWebServices);

  Future<GetProducts> getProducts() async {
    final productBody = await productsWebServices.getProducts();

    try {
      final jsonData = jsonDecode(productBody);  // ده لازم يكون JSON
      return GetProducts.fromJson(jsonData);
    } catch (e) {
      print("JSON Error: $e");
      rethrow;
    }
  }
}

