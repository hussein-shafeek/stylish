import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HotSummerSaleBanner extends StatelessWidget {
  const HotSummerSaleBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8.r),
        child: Image.asset(
          'assets/images/2.0x/sale2.png', // Assuming sale2 is Hot Summer Sale
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            height: 150.h,
            width: double.infinity,
            color: Colors.orange[100],
            child: const Center(child: Text("Hot Summer Sale Banner")),
          ),
        ),
      ),
    );
  }
}
