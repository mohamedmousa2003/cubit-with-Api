import 'package:flutter/material.dart';

import '../../core/constants/my_colors.dart';
import '../../core/constants/strings.dart';
import '../../data/models/get_products.dart';

class ProductItem extends StatelessWidget {
  final Products getProducts;
  const ProductItem({super.key, required this.getProducts});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsetsDirectional.fromSTEB(8, 8, 8, 8),
      padding: const EdgeInsetsDirectional.all(4),
      decoration: BoxDecoration(
        color: MyColors.myWhite,
        borderRadius: BorderRadius.circular(8),
      ),
      child: InkWell(
        onTap: () => Navigator.pushNamed(
          context,
          productsDetailsScreen,
          arguments: getProducts,
        ),
        child: GridTile(
          footer: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            color: Colors.black54,
            alignment: Alignment.bottomCenter,
            child: Text(
              getProducts.title ?? '',
              style: const TextStyle(
                height: 1.3,
                fontSize: 16,
                color: MyColors.myWhite,
                fontWeight: FontWeight.bold,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              textAlign: TextAlign.center,
            ),
          ),

          // ----------- IMAGE + HERO -----------
          child: Hero(
            tag: getProducts.id.toString(),
            child: Container(
              color: MyColors.myGrey,
              child: (getProducts.images != null &&
                  getProducts.images!.isNotEmpty)
                  ? FadeInImage.assetNetwork(
                width: double.infinity,
                height: double.infinity,
                placeholder: 'assets/loading.gif',
                image: getProducts.images!.first, // ⭐ أهم تعديل
                fit: BoxFit.cover,
              )
                  : SizedBox.shrink(),
            ),
          ),
        ),
      ),
    );
  }
}
