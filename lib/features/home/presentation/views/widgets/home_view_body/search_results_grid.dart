import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/features/home/presentation/views/widgets/product_card.dart';
import 'package:stylish/features/shop/presentation/views/shop_screen.dart';
import 'package:stylish/features/shop/data/models/product_details_model.dart';

class SearchResultsGrid extends StatelessWidget {
  final List<Map<String, dynamic>> products;

  const SearchResultsGrid({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16.w,
          mainAxisSpacing: 16.h,
          childAspectRatio: 164.w / 240.h,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final p = products[index];
          return ProductCard(
            imagePath: p['imagePath'],
            title: p['title'],
            description: p['description'],
            price: p['price'],
            originalPrice: p['originalPrice'],
            discount: p['discount'],
            rating: p['rating'].toDouble(),
            reviews: p['reviews'],
            onTap: () {
              final newProduct = ProductDetailsModel(
                id: p['title'],
                title: p['title'],
                subtitle: 'Vision Alta Men\'s Shoes Size (All Colours)',
                description: p['description'],
                price: p['price'],
                originalPrice: p['originalPrice'],
                discountPercentage: p['discount'],
                rating: p['rating'].toDouble(),
                reviewsCount: p['reviews'],
                images: [p['imagePath'], 'assets/images/image2.png', 'assets/images/image3.png'],
                availableSizes: ['6 UK', '7 UK', '8 UK', '9 UK', '10 UK'],
              );
              Navigator.push(context, MaterialPageRoute(builder: (_) => ShopScreen(product: newProduct)));
            },
          );
        },
      ),
    );
  }
}
