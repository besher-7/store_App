import 'package:store_app/models/product_model.dart';

import '../helper/api.dart';

class CategoryServices {
  Future<List<ProductModel>> getCategoryProduct(
      {required String categoryName}) async {
    List<dynamic> data = await Api()
        .get(url: "https://fakestoreapi.com/products/category/$categoryName");

    List<ProductModel> productList = [];
    for (int i = 0; i < data.length; i++) {
      productList.add(
        ProductModel.fromJson(data[i]),
      );
    }
    return productList;
  }
}
