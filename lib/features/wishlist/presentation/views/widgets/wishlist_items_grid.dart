import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/features/wishlist/data/models/wishlist_item_model.dart';
import 'package:stylish/features/wishlist/presentation/views/widgets/wishlist_product_card.dart';

class WishlistItemsGrid extends StatelessWidget {
  final List<WishlistItemModel> products;
  final Function(WishlistItemModel) onLikeToggle;
  final Function(WishlistItemModel) onItemTap;
  final bool isLoadingMore;
  final ScrollController scrollController;

  const WishlistItemsGrid({
    super.key,
    required this.products,
    required this.onLikeToggle,
    required this.onItemTap,
    required this.isLoadingMore,
    required this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    // If loading more, we show two additional cards as loaders at the bottom
    final displayCount = products.length + (isLoadingMore ? 2 : 0);

    return GridView.builder(
      controller: scrollController,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.w,
        mainAxisSpacing: 16.h,
        childAspectRatio: 164.w / 236.h,
      ),
      itemCount: displayCount,
      itemBuilder: (context, index) {
        if (index >= products.length) {
          return _buildLoadingCard();
        }

        final product = products[index];
        return WishlistProductCard(
          key: ValueKey(product.id),
          product: product,
          onTap: () => onItemTap(product),
          onLikeToggle: () => onLikeToggle(product),
        );
      },
    );
  }

  Widget _buildLoadingCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: const Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFF83758)),
        ),
      ),
    );
  }
}
