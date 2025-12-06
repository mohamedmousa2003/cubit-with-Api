import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:project_using_bloc/data/models/get_products.dart';
import '../data/repositories/product_repository.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final ProductRepository productRepository;

  ProductsCubit(this.productRepository) : super(ProductsInitial());

  Future<GetProducts> getProducts() async {

    emit(ProductsLoading());

    try {
      final products = await productRepository.getProducts();
      emit(ProductsLoaded(products));
      return products;
    } catch (e) {
      emit(ProductsError(e.toString()));
      rethrow;
    }
  }
}
