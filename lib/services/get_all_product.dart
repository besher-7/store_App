import 'package:flutter/cupertino.dart';
import 'package:store_app/models/product_model.dart';

import '../helper/api.dart';

class GetAllProduct {
  Future<List<ProductModel>> getAllProducts() async {
    final List<dynamic> data =
        await Api().get(url: "https://fakestoreapi.com/products");
    debugPrint("API Response: $data");
    List<ProductModel> productList = [];
    for (int i = 0; i < data.length; i++) {
      productList.add(ProductModel.fromJson(data[i]));
    }
    return productList;
  }
}
