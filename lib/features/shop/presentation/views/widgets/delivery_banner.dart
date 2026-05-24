import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DeliveryBanner extends StatelessWidget {
  const DeliveryBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: const Color(0xFFFFD9E0), // Light pinkish color from screenshot
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        children: [
          Text('Delivery in ', style: TextStyle(fontSize: 14.sp, color: Colors.black)),
          Text('1 within Hour', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: Colors.black)),
        ],
      ),
    );
  }
}
