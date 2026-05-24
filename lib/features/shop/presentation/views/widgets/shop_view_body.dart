import 'package:flutter/material.dart';
import 'shop_view_body_content.dart';

import 'package:stylish/features/shop/data/models/product_details_model.dart';

class ShopViewBody extends StatelessWidget {
  final ProductDetailsModel? product;
  const ShopViewBody({super.key, this.product});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ShopViewBodyContent(product: product),
    );
  }
}
