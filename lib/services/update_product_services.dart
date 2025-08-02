import 'package:store_app/models/product_model.dart';
import '../helper/api.dart';

class UpdateProductServices {
  Future<ProductModel> addProduct({
    required String title,
    required String price,
    required String desc,
    required String image,
    required String category,
    required int id,
  }) async {
    final double parsedPrice = double.tryParse(price) ?? 0.0;

    final response = await Api().put(
      url: "https://fakestoreapi.com/products/$id",
      body: {
        "title": title,
        "price": parsedPrice,
        "description": desc,
        "image": image,
        "category": category
      },
    );

    return ProductModel.fromJson(response);
  }
}
