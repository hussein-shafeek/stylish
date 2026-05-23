import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_colors.dart';

class WishlistEmptyState extends StatelessWidget {
  const WishlistEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border,
            size: 80.w,
            color: AppColors.grey4,
          ),
          SizedBox(height: 16.h),
          Text(
            'Your Wishlist is Empty',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.onBackground,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Explore products and add them to your wishlist!',
            style: TextStyle(
              fontSize: 12.sp,
              color: AppColors.grey4,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
