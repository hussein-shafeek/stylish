import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'wishlist_sort_bottom_sheet.dart';
import 'wishlist_filter_bottom_sheet.dart';
import 'wishlist_pagination_controller.dart';
import 'wishlist_view_body_layout.dart';
import 'wishlist_filter_helper.dart';
import 'package:stylish/features/shop/presentation/views/shop_screen.dart';
import 'package:stylish/features/shop/data/models/product_details_model.dart';

class WishlistViewBodyContent extends StatefulWidget {
  const WishlistViewBodyContent({super.key});
  @override
  State<WishlistViewBodyContent> createState() => _WishlistViewBodyContentState();
}
class _WishlistViewBodyContentState extends State<WishlistViewBodyContent> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  late final WishlistPaginationController _controller = WishlistPaginationController(() => setState(() {}));
  @override
  void initState() {
    super.initState();
    _controller.reset();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 100.h && !_controller.isLoading && _controller.hasMore) {
        _controller.loadMore();
      }
    });
  }
  @override
  void dispose() { _scrollController.dispose(); _searchController.dispose(); super.dispose(); }
  void _showSort() => showModalBottomSheet(context: context, shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20.r))),
    builder: (_) => WishlistSortBottomSheet(sortOption: _controller.sortOption, onSortChanged: (v) { _controller.sortOption = v; _controller.reset(); }));
  void _showFilter() => showModalBottomSheet(context: context, shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20.r))),
    builder: (_) => WishlistFilterBottomSheet(priceRange: _controller.selectedPrice, minRating: _controller.selectedRating, onApply: (p, r) {
      _controller.selectedPrice = p; _controller.selectedRating = r; _controller.reset(); }));

  @override
  Widget build(BuildContext context) {
    final count = filterAndSortWishlist(allProducts: _controller.allProducts, searchQuery: _controller.searchQuery, sortOption: _controller.sortOption, selectedPriceRange: _controller.selectedPrice, selectedMinRating: _controller.selectedRating).length;
    return WishlistViewBodyLayout(
      searchController: _searchController, onSearchChanged: (v) { _controller.searchQuery = v; _controller.reset(); }, totalCount: count,
      onSortPressed: _showSort, onFilterPressed: _showFilter, displayedProducts: _controller.displayedProducts, isLoadingMore: _controller.isLoading,
      scrollController: _scrollController, onLikeToggle: _controller.toggleLike,
      onItemTap: (p) {
        final newProduct = ProductDetailsModel(
          id: p.id,
          title: p.title,
          subtitle: 'Vision Alta Men\'s Shoes Size (All Colours)',
          description: p.description,
          price: p.price,
          originalPrice: p.price + (p.price ~/ 2),
          discountPercentage: '50% Off',
          rating: p.rating,
          reviewsCount: p.reviewsCount,
          images: [p.imagePath, 'assets/images/image2.png', 'assets/images/image3.png'],
          availableSizes: ['6 UK', '7 UK', '8 UK', '9 UK', '10 UK'],
        );
        Navigator.push(context, MaterialPageRoute(builder: (_) => ShopScreen(product: newProduct)));
      },
    );
  }
}
