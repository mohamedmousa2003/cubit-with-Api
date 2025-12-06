import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/constants/my_colors.dart';
import '../../data/models/get_products.dart';
import '../../domain/products_cubit.dart';
import '../widgets/product_item.dart';

class ProductsView extends StatefulWidget {
  const ProductsView({super.key});

  @override
  State<ProductsView> createState() => _ProductsViewState();
}

class _ProductsViewState extends State<ProductsView> {
  late GetProducts getProducts; // البيانات الكاملة من Cubit
  List<Products> searchForProducts = []; // نتائج البحث
  bool _isSearching = false;
  final _searchTextController = TextEditingController();

  @override
  void initState() {
    super.initState();
    BlocProvider.of<ProductsCubit>(context).getProducts();
  }

  // ------------------- Search Field -------------------
  Widget _buildSearchField() {
    return TextField(
      controller: _searchTextController,
      cursorColor: MyColors.myGrey,
      decoration: InputDecoration(
        hintText: 'Search products...',
        border: InputBorder.none,
        hintStyle: TextStyle(color: MyColors.myGrey, fontSize: 18),
      ),
      style: TextStyle(color: MyColors.myGrey, fontSize: 18),
      onChanged: (searchedProducts) {
        final query = searchedProducts.toLowerCase().trim();
        final all = getProducts.products ?? [];

        setState(() {
          _isSearching = query.isNotEmpty;
          searchForProducts = all
              .where((product) =>
              (product.title ?? '').toLowerCase().contains(query))
              .toList();
        });
      },
    );
  }

  void _clearSearch() {
    _searchTextController.clear();
    setState(() {
      _isSearching = false;
      searchForProducts = [];
    });
  }

  void _startSearch() {
    ModalRoute.of(context)!
        .addLocalHistoryEntry(LocalHistoryEntry(onRemove: _stopSearching));
    setState(() {
      _isSearching = true;
    });
  }

  void _stopSearching() {
    _clearSearch();
  }

  List<Widget> _buildAppBarActions() {
    return _isSearching
        ? [
      IconButton(
        onPressed: _clearSearch,
        icon: Icon(Icons.clear, color: MyColors.myGrey),
      ),
    ]
        : [
      IconButton(
        onPressed: _startSearch,
        icon: Icon(Icons.search, color: MyColors.myGrey),
      ),
    ];
  }

  Widget buildBlocWidget() {
    return BlocBuilder<ProductsCubit, ProductsState>(
      builder: (context, state) {
        if (state is ProductsLoaded) {
          getProducts = state.products;
          return buildLoadedListWidgets();
        } else {
          return Center(
            child: CircularProgressIndicator(color: MyColors.myYellow),
          );
        }
      },
    );
  }

  Widget buildLoadedListWidgets() {
    return SingleChildScrollView(
      child: Container(
        color: MyColors.myGrey,
        child: Column(
          children: [
            // Search Field فوق القائمة
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: _isSearching ? _buildSearchField() : Container(),
            ),
            buildProductsList(),
          ],
        ),
      ),
    );
  }

  Widget buildProductsList() {
    // final listToShow = _isSearching ? searchForProducts : (getProducts.products ?? []);
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 2 / 3,
        crossAxisSpacing: 1,
        mainAxisSpacing: 1,
      ),
      shrinkWrap: true,
      physics: const ClampingScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: _searchTextController.text.isEmpty
          ? getProducts.products?.length
          : searchForProducts.length,
      itemBuilder: (ctx, index) {
        return ProductItem(getProducts: getProducts.products![index]);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: MyColors.myYellow,
        leading: _isSearching ? BackButton(color: MyColors.myGrey) : null,
        title: _isSearching ? _buildSearchField() : Text('Products'),
        actions: _buildAppBarActions(),
      ),
      body: buildBlocWidget(),
    );
  }
}
