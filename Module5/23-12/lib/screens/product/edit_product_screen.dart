import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jsoncrud11/blocs/product/product_bloc.dart';

class EditProductScreen extends StatefulWidget {
  final dynamic pid, pname, pcat, pprice;
  
  const EditProductScreen({
    super.key,
    required this.pid,
    required this.pname,
    required this.pcat,
    required this.pprice,
  });

  @override
  State<EditProductScreen> createState() => _EditProductScreenState();
}

class _EditProductScreenState extends State<EditProductScreen> {
  final TextEditingController name = TextEditingController();
  final TextEditingController category = TextEditingController();
  final TextEditingController price = TextEditingController();

  @override
  void initState() {
    super.initState();
    name.text = widget.pname?.toString() ?? "";
    category.text = widget.pcat?.toString() ?? "";
    price.text = widget.pprice?.toString() ?? "";
  }

  @override
  void dispose() {
    name.dispose();
    category.dispose();
    price.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit data")),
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
                    UpdateProduct(
                      id: widget.pid.toString(),
                      name: name.text.trim(),
                      category: category.text.trim(),
                      price: price.text.trim(),
                    ),
                  );
                  Navigator.pop(context);
                },
                child: const Text("Edit"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
