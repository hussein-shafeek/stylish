import 'package:stylish/features/wishlist/data/models/wishlist_item_model.dart';

List<WishlistItemModel> filterAndSortWishlist({
  required List<WishlistItemModel> allProducts,
  required String searchQuery,
  required String sortOption,
  required String selectedPriceRange,
  required double selectedMinRating,
}) {
  List<WishlistItemModel> list = allProducts.where((p) => p.isLiked).toList();
  if (searchQuery.isNotEmpty) {
    final query = searchQuery.toLowerCase();
    list = list.where((p) =>
        p.title.toLowerCase().contains(query) ||
        p.description.toLowerCase().contains(query)).toList();
  }
  if (selectedPriceRange == 'under_500') {
    list = list.where((p) => p.price < 500).toList();
  } else if (selectedPriceRange == '500_2000') {
    list = list.where((p) => p.price >= 500 && p.price <= 2000).toList();
  } else if (selectedPriceRange == 'over_2000') {
    list = list.where((p) => p.price > 2000).toList();
  }
  if (selectedMinRating > 0) {
    list = list.where((p) => p.rating >= selectedMinRating).toList();
  }
  if (sortOption == 'price_asc') {
    list.sort((a, b) => a.price.compareTo(b.price));
  } else if (sortOption == 'price_desc') {
    list.sort((a, b) => b.price.compareTo(a.price));
  } else if (sortOption == 'rating_desc') {
    list.sort((a, b) => b.rating.compareTo(a.rating));
  } else if (sortOption == 'alphabetical') {
    list.sort((a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));
  }
  return list;
}
