import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/features/home/presentation/views/widgets/product_card.dart';
import 'package:stylish/features/shop/presentation/views/shop_screen.dart';
import 'package:stylish/features/shop/data/models/product_details_model.dart';

class TrendingProductsSection extends StatelessWidget {
  const TrendingProductsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: const Color(0xFFFD6E87), // Pink background
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Trending Products',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today,
                          color: Colors.white,
                          size: 14.w,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          'Last Date 29/02/22',
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white),
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: Row(
                    children: [
                      Text(
                        'View all',
                        style: TextStyle(color: Colors.white, fontSize: 12.sp),
                      ),
                      SizedBox(width: 4.w),
                      Icon(
                        Icons.arrow_forward,
                        color: Colors.white,
                        size: 14.w,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 16.h),
        SizedBox(
          height: 260.h,
          child: Stack(
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.only(left: 16.w),
                child: Row(
                  children: [
                    ProductCard(
                      imagePath: 'assets/images/image4.png',
                      title: 'IWC Schaffhausen',
                      description: '2021 Pilot\'s Watch "SIHH 2019" 44mm',
                      price: 650,
                      originalPrice: 1599,
                      discount: '60%Off',
                      rating: 4.5,
                      reviews: 56890,
                      onTap: () {
                        final newProduct = ProductDetailsModel(
                          id: 'tp1',
                          title: 'IWC Schaffhausen',
                          subtitle: 'Vision Alta Men\'s Shoes Size (All Colours)',
                          description: '2021 Pilot\'s Watch "SIHH 2019" 44mm',
                          price: 650,
                          originalPrice: 1599,
                          discountPercentage: '60% Off',
                          rating: 4.5,
                          reviewsCount: 56890,
                          images: ['assets/images/image4.png', 'assets/images/image2.png'],
                          availableSizes: ['6 UK', '7 UK', '8 UK'],
                        );
                        Navigator.push(context, MaterialPageRoute(builder: (_) => ShopScreen(product: newProduct)));
                      },
                    ),
                    ProductCard(
                      imagePath: 'assets/images/image5.png',
                      title: 'Labbin White Sneakers',
                      description: 'For Men and Female',
                      price: 650,
                      originalPrice: 1250,
                      discount: '70%Off',
                      rating: 4.0,
                      reviews: 344567,
                      onTap: () {
                        final newProduct = ProductDetailsModel(
                          id: 'tp2',
                          title: 'Labbin White Sneakers',
                          subtitle: 'Vision Alta Men\'s Shoes Size (All Colours)',
                          description: 'For Men and Female',
                          price: 650,
                          originalPrice: 1250,
                          discountPercentage: '70% Off',
                          rating: 4.0,
                          reviewsCount: 344567,
                          images: ['assets/images/image5.png', 'assets/images/image3.png'],
                          availableSizes: ['6 UK', '7 UK', '8 UK'],
                        );
                        Navigator.push(context, MaterialPageRoute(builder: (_) => ShopScreen(product: newProduct)));
                      },
                    ),
                  ],
                ),
              ),
              Positioned(
                right: 8.w,
                top: 42.h, // Centered vertically on the product image (120.h)
                child: Container(
                  width: 36.w,
                  height: 36.h,
                  decoration: BoxDecoration(
                    color: const Color(
                      0xFFE5E9EF,
                    ), // Light grey matching design
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.chevron_right,
                    color: const Color(0xFF5A667A), // Darker grey icon
                    size: 22.w,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
