import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'product_event.dart';
import 'product_state.dart';

export 'product_event.dart';
export 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductBloc() : super(ProductInitial()) {
    on<FetchProducts>(_onFetchProducts);
    on<AddProduct>(_onAddProduct);
    on<UpdateProduct>(_onUpdateProduct);
    on<DeleteProduct>(_onDeleteProduct);
  }

  Future<void> _onFetchProducts(FetchProducts event, Emitter<ProductState> emit) async {
    emit(ProductLoading());
    try {
      var url = Uri.parse("https://shivaay.us.cc/hetvi/view.php");
      var response = await http.get(url);
      var data = jsonDecode(response.body);
      emit(ProductLoaded(data));
    } catch (e) {
      emit(ProductError("Failed to fetch products: ${e.toString()}"));
    }
  }

  Future<void> _onAddProduct(AddProduct event, Emitter<ProductState> emit) async {
    emit(ProductLoading());
    try {
      var url = Uri.parse("https://shivaay.us.cc/hetvi/insert.php");
      await http.post(url, body: {
        "ProductName": event.name,
        "Category": event.category,
        "Price": event.price,
      });
      emit(const ProductOperationSuccess("Product added successfully"));
    } catch (e) {
      emit(ProductError("Failed to add product: ${e.toString()}"));
    }
  }

  Future<void> _onUpdateProduct(UpdateProduct event, Emitter<ProductState> emit) async {
    emit(ProductLoading());
    try {
      var url = Uri.parse("https://shivaay.us.cc/hetvi/update.php");
      await http.post(url, body: {
        "ProductID": event.id,
        "ProductName": event.name,
        "Category": event.category,
        "Price": event.price,
      });
      emit(const ProductOperationSuccess("Product updated successfully"));
    } catch (e) {
      emit(ProductError("Failed to update product: ${e.toString()}"));
    }
  }

  Future<void> _onDeleteProduct(DeleteProduct event, Emitter<ProductState> emit) async {
    emit(ProductLoading());
    try {
      var url = Uri.parse("https://shivaay.us.cc/hetvi/delete.php");
      await http.post(url, body: {
        "ProductID": event.id,
      });
      emit(const ProductOperationSuccess("Product deleted successfully"));
    } catch (e) {
      emit(ProductError("Failed to delete product: ${e.toString()}"));
    }
  }
}
