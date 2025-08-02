import 'package:flutter/material.dart';
import 'package:store_app/models/product_model.dart';
import 'package:store_app/services/category_services.dart';
import 'package:store_app/services/get_all_category.dart';
import '../generic_widget/main_card.dart';

class CategoryProductsPage extends StatefulWidget {
  const CategoryProductsPage({super.key});
  static String id = "CategoryProductsPage";

  @override
  State<CategoryProductsPage> createState() => _CategoryProductsPageState();
}

class _CategoryProductsPageState extends State<CategoryProductsPage> {
  List<dynamic> categories = [];
  String? selectedCategory;
  List<ProductModel> products = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    fetchCategories();
  }

  Future<void> fetchCategories() async {
    categories = await GetAllCategory().getAllCategory();
    setState(() {});
  }

  Future<void> fetchProducts(String category) async {
    setState(() {
      isLoading = true;
    });
    products =
        await CategoryServices().getCategoryProduct(categoryName: category);
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Category Products"),
        backgroundColor: Colors.grey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            categories.isEmpty
                ? const CircularProgressIndicator()
                : DropdownButton<String>(
                    value: selectedCategory,
                    hint: const Text("Select Category"),
                    isExpanded: true,
                    items: categories.map((cat) {
                      return DropdownMenuItem(
                        value: cat.toString(),
                        child: Text(cat.toString()),
                      );
                    }).toList(),
                    onChanged: (value) {
                      selectedCategory = value;
                      fetchProducts(value!);
                    },
                  ),
            const SizedBox(height: 20),
            isLoading
                ? const CircularProgressIndicator()
                : Expanded(
                    child: products.isEmpty
                        ? const Center(child: Text("No products available"))
                        : GridView.builder(
                            itemCount: products.length,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 5,
                              mainAxisSpacing: 20,
                              childAspectRatio: 0.9,
                            ),
                            itemBuilder: (context, index) {
                              return MainCard(product: products[index]);
                            },
                          ),
                  ),
          ],
        ),
      ),
    );
  }
}
