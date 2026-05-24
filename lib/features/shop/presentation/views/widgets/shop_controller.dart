import 'package:stylish/features/wishlist/data/models/wishlist_item_model.dart';
import 'package:stylish/features/wishlist/data/mock_wishlist_products.dart';
import 'package:stylish/features/wishlist/presentation/views/widgets/wishlist_filter_helper.dart';

class ShopController {
  final void Function() onUpdate;
  ShopController(this.onUpdate);

  int currentImageIndex = 0;
  String selectedSize = '7 UK';
  String sortOption = 'none', selectedPrice = 'all';
  double selectedRating = 0.0;
  
  final List<WishlistItemModel> allSimilarItems = getMockWishlistProducts();
  List<WishlistItemModel> displayedSimilarItems = [];

  void init() { resetSimilar(); }

  void setImageIndex(int index) { currentImageIndex = index; onUpdate(); }
  void setSize(String size) { selectedSize = size; onUpdate(); }

  void resetSimilar() {
    displayedSimilarItems = filterAndSortWishlist(
      allProducts: allSimilarItems, searchQuery: '', sortOption: sortOption,
      selectedPriceRange: selectedPrice, selectedMinRating: selectedRating,
    );
    onUpdate();
  }

  void toggleSimilarLike(WishlistItemModel item) {
    final dispIdx = displayedSimilarItems.indexWhere((p) => p.id == item.id);
    if (dispIdx != -1) {
      displayedSimilarItems[dispIdx] = item.copyWith(isLiked: !item.isLiked);
    }
    final allIdx = allSimilarItems.indexWhere((p) => p.id == item.id);
    if (allIdx != -1) {
      allSimilarItems[allIdx] = item.copyWith(isLiked: !item.isLiked);
    }
    onUpdate();
  }
}
