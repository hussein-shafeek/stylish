import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/features/shop/data/models/product_details_model.dart';
import 'package:stylish/features/wishlist/data/models/wishlist_item_model.dart';
import 'shop_app_bar.dart';
import 'product_image_carousel.dart';
import 'size_selection_section.dart';
import 'product_info_section.dart';
import 'product_action_buttons.dart';
import 'delivery_banner.dart';
import 'utility_buttons_section.dart';
import 'similar_items_header.dart';
import 'similar_items_grid.dart';
import 'package:stylish/features/shop/presentation/views/shop_screen.dart';
class ShopViewBodyLayout extends StatelessWidget {
  final ProductDetailsModel product;
  final int currentImageIndex;
  final ValueChanged<int> onImageChanged;
  final String selectedSize;
  final ValueChanged<String> onSizeSelected;
  final List<WishlistItemModel> displayedSimilarItems;
  final VoidCallback onSortPressed, onFilterPressed;
  final Function(WishlistItemModel) onLikeToggle;

  const ShopViewBodyLayout({
    super.key, required this.product, required this.currentImageIndex, required this.onImageChanged, required this.selectedSize, required this.onSizeSelected,
    required this.displayedSimilarItems, required this.onSortPressed, required this.onFilterPressed, required this.onLikeToggle,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ShopAppBar(),
          ProductImageCarousel(images: product.images, currentIndex: currentImageIndex, onPageChanged: onImageChanged),
          SizedBox(height: 16.h),
          SizeSelectionSection(availableSizes: product.availableSizes, selectedSize: selectedSize, onSizeSelected: onSizeSelected),
          SizedBox(height: 16.h),
          ProductInfoSection(product: product),
          SizedBox(height: 16.h),
          ProductActionButtons(product: product, selectedSize: selectedSize),
          SizedBox(height: 16.h),
          const DeliveryBanner(),
          SizedBox(height: 16.h),
          const UtilityButtonsSection(),
          SizedBox(height: 24.h),
          SimilarItemsHeader(itemCount: displayedSimilarItems.length, onSortPressed: onSortPressed, onFilterPressed: onFilterPressed),
          SizedBox(height: 16.h),
          SimilarItemsGrid(
            products: displayedSimilarItems,
            onItemTap: (p) {
              final newProduct = ProductDetailsModel(
                id: p.id,
                title: p.title,
                subtitle: 'Vision Alta Men\'s Shoes Size (All Colours)', // Dummy subtitle
                description: p.description,
                price: p.price,
                originalPrice: p.price + (p.price ~/ 2), // Dummy original price
                discountPercentage: '50% Off', // Dummy discount
                rating: p.rating,
                reviewsCount: p.reviewsCount,
                images: [p.imagePath, 'assets/images/image2.png', 'assets/images/image3.png'], // Dummy images
                availableSizes: ['6 UK', '7 UK', '8 UK', '9 UK', '10 UK'], // Dummy sizes
              );
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ShopScreen(product: newProduct)),
              );
            },
            onLikeToggle: onLikeToggle,
          ),
          SizedBox(height: 32.h),
        ],
      ),
    );
  }
}
