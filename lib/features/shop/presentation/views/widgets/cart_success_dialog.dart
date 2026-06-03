import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class CartSuccessDialog extends StatelessWidget {
  const CartSuccessDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 32.h, horizontal: 24.w),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.95), // Slight transparency for the dialog background
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: const Color(0xFF2196F3), width: 3), // Blue border as per image
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Ensure the SVG is loaded. Using sucess.svg as per directory.
            SvgPicture.asset(
              'assets/icons/sucess.svg',
              width: 100.w,
              height: 100.w,
              fit: BoxFit.contain,
            ),
            SizedBox(height: 24.h),
            Text(
              'Added to cart successfully.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }
}
