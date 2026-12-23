import 'package:equatable/equatable.dart';

abstract class ProductEvent extends Equatable {
  const ProductEvent();
  @override
  List<Object> get props => [];
}

class FetchProducts extends ProductEvent {}

class AddProduct extends ProductEvent {
  final String name;
  final String category;
  final String price;

  const AddProduct({required this.name, required this.category, required this.price});

  @override
  List<Object> get props => [name, category, price];
}

class UpdateProduct extends ProductEvent {
  final String id;
  final String name;
  final String category;
  final String price;

  const UpdateProduct({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
  });

  @override
  List<Object> get props => [id, name, category, price];
}

class DeleteProduct extends ProductEvent {
  final String id;

  const DeleteProduct({required this.id});

  @override
  List<Object> get props => [id];
}
