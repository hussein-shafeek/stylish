import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/features/home/presentation/views/widgets/custom_app_bar.dart';
import 'package:stylish/features/home/presentation/views/widgets/search_section.dart';
import 'wishlist_header_section.dart';
import 'wishlist_empty_state.dart';
import 'wishlist_items_grid.dart';
import 'package:stylish/features/wishlist/data/models/wishlist_item_model.dart';

class WishlistViewBodyLayout extends StatelessWidget {
  final TextEditingController searchController;
  final ValueChanged<String> onSearchChanged;
  final int totalCount;
  final VoidCallback onSortPressed, onFilterPressed;
  final List<WishlistItemModel> displayedProducts;
  final bool isLoadingMore;
  final ScrollController scrollController;
  final Function(WishlistItemModel) onItemTap, onLikeToggle;

  const WishlistViewBodyLayout({
    super.key, required this.searchController, required this.onSearchChanged, required this.totalCount,
    required this.onSortPressed, required this.onFilterPressed, required this.displayedProducts,
    required this.isLoadingMore, required this.scrollController, required this.onItemTap, required this.onLikeToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16.h),
        const CustomAppBar(),
        SizedBox(height: 16.h),
        SearchSection(controller: searchController, onChanged: onSearchChanged),
        SizedBox(height: 16.h),
        WishlistHeaderSection(itemCount: totalCount, onSortPressed: onSortPressed, onFilterPressed: onFilterPressed),
        SizedBox(height: 16.h),
        Expanded(
          child: displayedProducts.isEmpty && !isLoadingMore
              ? const WishlistEmptyState()
              : WishlistItemsGrid(
                  products: displayedProducts, isLoadingMore: isLoadingMore,
                  scrollController: scrollController, onItemTap: onItemTap, onLikeToggle: onLikeToggle,
                ),
        ),
      ],
    );
  }
}
