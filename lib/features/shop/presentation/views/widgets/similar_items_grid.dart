import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/features/wishlist/data/models/wishlist_item_model.dart';
import 'package:stylish/features/wishlist/presentation/views/widgets/wishlist_product_card.dart';

class SimilarItemsGrid extends StatelessWidget {
  final List<WishlistItemModel> products;
  final Function(WishlistItemModel) onItemTap;
  final Function(WishlistItemModel) onLikeToggle;

  const SimilarItemsGrid({
    super.key, required this.products, required this.onItemTap, required this.onLikeToggle,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, mainAxisSpacing: 16.h, crossAxisSpacing: 16.w, childAspectRatio: 164 / 236,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return WishlistProductCard(
          product: product,
          onTap: () => onItemTap(product), onLikeToggle: () => onLikeToggle(product),
        );
      },
    );
  }
}
