import 'package:flutter/material.dart';
import 'package:stylish/features/shop/presentation/views/widgets/shop_view_body.dart';

import 'package:stylish/features/shop/data/models/product_details_model.dart';

class ShopScreen extends StatelessWidget {
  final ProductDetailsModel? product;

  const ShopScreen({super.key, this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      body: ShopViewBody(product: product),
    );
  }
}
