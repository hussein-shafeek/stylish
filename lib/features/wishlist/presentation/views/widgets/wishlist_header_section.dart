import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:stylish/core/utils/app_colors.dart';

class WishlistHeaderSection extends StatelessWidget {
  final int itemCount;
  final VoidCallback? onSortPressed;
  final VoidCallback? onFilterPressed;

  const WishlistHeaderSection({
    super.key,
    required this.itemCount,
    this.onSortPressed,
    this.onFilterPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '$itemCount Items',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.onBackground,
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
    );
  }

  Widget _buildActionButton(String label, String iconPath, VoidCallback? onPressed) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6.r),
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
            SizedBox(width: 6.w),
            SvgPicture.asset(
              iconPath,
              width: 12.w,
              height: 12.h,
              colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
            ),
          ],
        ),
      ),
    );
  }
}
