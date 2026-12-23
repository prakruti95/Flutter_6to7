import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jsoncrud11/blocs/product/product_bloc.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final TextEditingController name = TextEditingController();
  final TextEditingController category = TextEditingController();
  final TextEditingController price = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add data")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextFormField(
                controller: name,
                decoration: const InputDecoration(hintText: "Enter Product Name"),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: category,
                decoration: const InputDecoration(hintText: "Enter Product Category"),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: price,
                decoration: const InputDecoration(hintText: "Enter Product Price"),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  context.read<ProductBloc>().add(
                    AddProduct(
                      name: name.text.trim(),
                      category: category.text.trim(),
                      price: price.text.trim(),
                    ),
                  );
                  Navigator.pop(context);
                },
                child: const Text("Add"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
