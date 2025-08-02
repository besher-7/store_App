import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import '../generic_widget/main_textfield.dart';
import '../models/product_model.dart';
import '../services/update_product_services.dart';

class UpdateProductPage extends StatefulWidget {
  const UpdateProductPage({super.key});

  static String id = "UpdateProductPage";

  @override
  State<UpdateProductPage> createState() => _UpdateProductPageState();
}

class _UpdateProductPageState extends State<UpdateProductPage> {
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  final _priceController = TextEditingController();
  final _imageController = TextEditingController();

  bool isLoading = false;

  late ProductModel product;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (ModalRoute.of(context)!.settings.arguments != null) {
      product = ModalRoute.of(context)!.settings.arguments as ProductModel;

      _nameController.text = product.title;
      _descController.text = product.description;
      _priceController.text = product.price.toString();
      _imageController.text = product.image;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    _priceController.dispose();
    _imageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Update Product",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          backgroundColor: Colors.grey,
          elevation: 0,
        ),
        body: Padding(
          padding: const EdgeInsets.only(top: 50, left: 20, right: 20),
          child: Column(
            children: [
              MainTextfield(
                inputType: TextInputType.text,
                hinttext: "Product Name",
                text: "Product Name",
                controller: _nameController,
                onChanged: (String value) {},
              ),
              const SizedBox(height: 20),
              MainTextfield(
                inputType: TextInputType.text,
                hinttext: "Description",
                text: "Description",
                controller: _descController,
                onChanged: (String value) {},
              ),
              const SizedBox(height: 20),
              MainTextfield(
                hinttext: "Price",
                text: "Price",
                inputType: TextInputType.number,
                controller: _priceController,
                onChanged: (String value) {},
              ),
              const SizedBox(height: 20),
              MainTextfield(
                hinttext: "Image",
                text: "Image",
                inputType: TextInputType.text,
                controller: _imageController,
                onChanged: (String value) {},
              ),
              const SizedBox(height: 20),
              MaterialButton(
                minWidth: double.infinity,
                height: 60,
                onPressed: () async {
                  setState(() {
                    isLoading = true;
                  });
                  if (_nameController.text.isEmpty ||
                      _priceController.text.isEmpty ||
                      _descController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text("Please fill in all fields")),
                    );
                    setState(() {
                      isLoading = false;
                    });
                    return;
                  }
                  if (double.tryParse(_priceController.text) == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text("Please enter a valid price")),
                    );
                    setState(() {
                      isLoading = false;
                    });
                    return;
                  }

                  try {
                    await updateProduct();
                    debugPrint("✅ Product updated successfully");
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Product updated!")),
                    );
                  } catch (e) {
                    debugPrint("❌ Error updating product: $e");
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Update failed")),
                    );
                  }
                  setState(() {
                    isLoading = false;
                  });
                },
                color: Colors.grey,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  "Update",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> updateProduct() async {
    await UpdateProductServices().addProduct(
      id: product.id,
      title: _nameController.text,
      price: _priceController.text,
      desc: _descController.text,
      image: _imageController.text,
      category: product.category,
    );
  }
}
