import 'package:stylish/features/wishlist/data/models/wishlist_item_model.dart';
import 'package:stylish/features/wishlist/data/mock_wishlist_products.dart';
import 'wishlist_filter_helper.dart';

class WishlistPaginationController {
  final void Function() onUpdate;
  WishlistPaginationController(this.onUpdate);

  final List<WishlistItemModel> allProducts = getMockWishlistProducts(), displayedProducts = [];
  bool isLoading = false, hasMore = true;
  int nextIndex = 0;
  String searchQuery = '', sortOption = 'none', selectedPrice = 'all';
  double selectedRating = 0.0;

  void reset() {
    displayedProducts.clear(); nextIndex = 0; hasMore = true; loadMore();
  }

  Future<void> loadMore() async {
    final filtered = filterAndSortWishlist(
      allProducts: allProducts, searchQuery: searchQuery, sortOption: sortOption, selectedPriceRange: selectedPrice, selectedMinRating: selectedRating,
    );
    if (nextIndex >= filtered.length) { hasMore = false; onUpdate(); return; }
    isLoading = true; onUpdate();
    await Future.delayed(const Duration(milliseconds: 600));
    final items = filtered.skip(nextIndex).take(6).toList();
    displayedProducts.addAll(items);
    nextIndex += items.length;
    isLoading = false;
    if (displayedProducts.length >= filtered.length || items.isEmpty) hasMore = false;
    onUpdate();
  }

  void toggleLike(WishlistItemModel item) {
    displayedProducts.removeWhere((p) => p.id == item.id); nextIndex--;
    final idx = allProducts.indexWhere((p) => p.id == item.id);
    if (idx != -1) allProducts[idx] = allProducts[idx].copyWith(isLiked: false);
    onUpdate();
  }
}
