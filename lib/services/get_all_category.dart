import 'package:flutter/foundation.dart';
import '../helper/api.dart';

class GetAllCategory {
  Future<List<dynamic>> getAllCategory() async {
    final List<dynamic> data = await Api().get(
      url: "https://fakestoreapi.com/products/categories",
    );

    debugPrint("📦 Categories from API: $data");

    return data;
  }
}
