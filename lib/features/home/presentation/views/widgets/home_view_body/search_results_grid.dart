import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/features/home/presentation/views/widgets/product_card.dart';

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
            rating: p['rating'],
            reviews: p['reviews'],
          );
        },
      ),
    );
  }
}
