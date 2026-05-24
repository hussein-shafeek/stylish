import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/features/home/presentation/views/widgets/product_card.dart';
import 'package:stylish/features/shop/presentation/views/shop_screen.dart';
import 'package:stylish/features/shop/data/models/product_details_model.dart';

class DealOfTheDaySection extends StatelessWidget {
  const DealOfTheDaySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: const Color(0xFF4392F9), // Blue color
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Deal of the Day',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        Icon(Icons.access_time, color: Colors.white, size: 14.w),
                        SizedBox(width: 4.w),
                        Text(
                          '22h 55m 20s remaining',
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
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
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
                      Icon(Icons.arrow_forward, color: Colors.white, size: 14.w),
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
              ListView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.only(left: 16.w),
                children: [
                  ProductCard(
                    imagePath: 'assets/images/image1.png',
                    title: 'Women Printed Kurta',
                    description: 'Neque porro quisquam est qui dolorem ipsum quia',
                    price: 1500,
                    originalPrice: 2499,
                    discount: '40%Off',
                    rating: 4.5,
                    reviews: 56890,
                    onTap: () {
                      final newProduct = ProductDetailsModel(
                        id: 'Women Printed Kurta',
                        title: 'Women Printed Kurta',
                        subtitle: 'Vision Alta Men\'s Shoes Size (All Colours)',
                        description: 'Neque porro quisquam est qui dolorem ipsum quia',
                        price: 1500,
                        originalPrice: 2499,
                        discountPercentage: '40%Off',
                        rating: 4.5,
                        reviewsCount: 56890,
                        images: ['assets/images/image1.png', 'assets/images/image2.png', 'assets/images/image3.png'],
                        availableSizes: ['S', 'M', 'L', 'XL'],
                      );
                      Navigator.push(context, MaterialPageRoute(builder: (_) => ShopScreen(product: newProduct)));
                    },
                  ),
                  ProductCard(
                    imagePath: 'assets/images/image2.png',
                    title: 'HRX by Hrithik Roshan',
                    description: 'Neque porro quisquam est qui dolorem ipsum quia',
                    price: 2499,
                    originalPrice: 4999,
                    discount: '50%Off',
                    rating: 4.0,
                    reviews: 344567,
                    onTap: () {
                      final newProduct = ProductDetailsModel(
                        id: 'HRX by Hrithik Roshan',
                        title: 'HRX by Hrithik Roshan',
                        subtitle: 'Vision Alta Men\'s Shoes Size (All Colours)',
                        description: 'Neque porro quisquam est qui dolorem ipsum quia',
                        price: 2499,
                        originalPrice: 4999,
                        discountPercentage: '50%Off',
                        rating: 4.0,
                        reviewsCount: 344567,
                        images: ['assets/images/image2.png', 'assets/images/image3.png', 'assets/images/image4.png'],
                        availableSizes: ['S', 'M', 'L', 'XL'],
                      );
                      Navigator.push(context, MaterialPageRoute(builder: (_) => ShopScreen(product: newProduct)));
                    },
                  ),
                ],
              ),
              Positioned(
                right: 8.w,
                top: 42.h, // Centered vertically on the product image (120.h)
                child: Container(
                  width: 36.w,
                  height: 36.h,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE5E9EF), // Light grey matching design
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
