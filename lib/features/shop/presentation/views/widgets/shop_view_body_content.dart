import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/features/shop/data/mock_shop_data.dart';
import 'package:stylish/features/shop/presentation/views/widgets/shop_controller.dart';
import 'package:stylish/features/wishlist/presentation/views/widgets/wishlist_sort_bottom_sheet.dart';
import 'package:stylish/features/wishlist/presentation/views/widgets/wishlist_filter_bottom_sheet.dart';
import 'shop_view_body_layout.dart';

import 'package:stylish/features/shop/data/models/product_details_model.dart';

class ShopViewBodyContent extends StatefulWidget {
  final ProductDetailsModel? product;
  const ShopViewBodyContent({super.key, this.product});
  @override
  State<ShopViewBodyContent> createState() => _ShopViewBodyContentState();
}

class _ShopViewBodyContentState extends State<ShopViewBodyContent> {
  late final ShopController _c = ShopController(() => setState(() {}));
  late final ProductDetailsModel _p;

  @override
  void initState() { 
    super.initState(); 
    _p = widget.product ?? getMockProductDetails();
    _c.init(); 
  }

  void _showSort() => showModalBottomSheet(context: context, shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20.r))),
    builder: (_) => WishlistSortBottomSheet(sortOption: _c.sortOption, onSortChanged: (v) { _c.sortOption = v; _c.resetSimilar(); }));

  void _showFilter() => showModalBottomSheet(context: context, shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20.r))),
    builder: (_) => WishlistFilterBottomSheet(priceRange: _c.selectedPrice, minRating: _c.selectedRating, onApply: (p, r) { _c.selectedPrice = p; _c.selectedRating = r; _c.resetSimilar(); }));

  @override
  Widget build(BuildContext context) {
    return ShopViewBodyLayout(
      product: _p, currentImageIndex: _c.currentImageIndex, onImageChanged: _c.setImageIndex,
      selectedSize: _c.selectedSize, onSizeSelected: _c.setSize,
      displayedSimilarItems: _c.displayedSimilarItems,
      onSortPressed: _showSort, onFilterPressed: _showFilter, onLikeToggle: _c.toggleSimilarLike,
    );
  }
}
