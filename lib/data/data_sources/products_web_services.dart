import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:project_using_bloc/core/constants/strings.dart';

class ProductsWebServices {

  Future<String> getProducts() async {
    Uri url = Uri.https(
      baseUrl,
      endPoint,
    );

    try {
      final response = await http.get(url);
      debugPrint(response.body);
      return response.body;
    } catch (e) {
      debugPrint(e.toString());
      rethrow;
    }
  }
}
