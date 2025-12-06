import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_using_bloc/data/models/get_products.dart';

import '../../domain/products_cubit.dart';

class ProductsDetailsScreenView extends StatefulWidget {
  const ProductsDetailsScreenView({super.key});

  @override
  State<ProductsDetailsScreenView> createState() => _ProductsDetailsScreenViewState();
}

class _ProductsDetailsScreenViewState extends State<ProductsDetailsScreenView> {


  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
