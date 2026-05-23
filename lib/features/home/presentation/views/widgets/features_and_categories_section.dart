import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FeaturesAndCategoriesSection extends StatelessWidget {
  final VoidCallback? onSortPressed;
  final VoidCallback? onFilterPressed;

  const FeaturesAndCategoriesSection({
    super.key,
    this.onSortPressed,
    this.onFilterPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'All Featured',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              Row(
                children: [
                  _buildActionButton('Sort', 'assets/icons/Sort.svg', onSortPressed),
                  SizedBox(width: 8.w),
                  _buildActionButton('Filter', 'assets/icons/filter.svg', onFilterPressed),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 16.h),
        SizedBox(
          height: 80.h,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            children: [
              _buildCategoryItem('Beauty', 'assets/images/Beauty.png'),
              _buildCategoryItem('Fashion', 'assets/images/Fashion.png'),
              _buildCategoryItem('Kids', 'assets/images/Kids.png'),
              _buildCategoryItem('Mens', 'assets/images/Mens.png'),
              _buildCategoryItem('Womens', 'assets/images/Womens.png'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton(String label, String iconPath, VoidCallback? onPressed) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(4.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 12.sp,
                color: Colors.black,
              ),
            ),
            SizedBox(width: 4.w),
            SvgPicture.asset(iconPath, width: 12.w, height: 12.h),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryItem(String title, String imagePath) {
    return Padding(
      padding: EdgeInsets.only(right: 16.w),
      child: Column(
        children: [
          CircleAvatar(
            radius: 28.r,
            backgroundImage: AssetImage(imagePath),
            backgroundColor: Colors.grey[200],
          ),
          SizedBox(height: 8.h),
          Text(
            title,
            style: TextStyle(
              fontSize: 10.sp,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
