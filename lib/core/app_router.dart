import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_using_bloc/data/data_sources/products_web_services.dart';
import 'package:project_using_bloc/data/models/get_products.dart';
import 'package:project_using_bloc/presentation/pages/products_view.dart';
import '../data/repositories/product_repository.dart';
import '../domain/products_cubit.dart';
import '../presentation/pages/products_details_Screen_view.dart';
import 'constants/strings.dart';

class AppRouter {

  ProductRepository? productRepository;
  ProductsCubit? productsCubit;

  AppRouter() {
    productRepository = ProductRepository(ProductsWebServices());
    productsCubit = ProductsCubit(productRepository!);
  }


  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case productsScreen:

        return MaterialPageRoute(builder: (_) => BlocProvider(
            create: (context) => ProductsCubit(productRepository!),
            child: ProductsView(),
          ),
        );

      case productsDetailsScreen:
        return MaterialPageRoute(builder: (_) => ProductsDetailsScreenView(),);

    }
  }
}