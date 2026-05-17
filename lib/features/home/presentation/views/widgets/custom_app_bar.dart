import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFFF2F2F2),
            ),
            child: SvgPicture.asset(
              'assets/icons/Component.svg', // Assuming this is the menu icon based on names
              width: 24.w,
              height: 24.h,
            ),
          ),
          Row(
            children: [
              Image.asset(
                'assets/images/logo_home.png', // Looking at git status, this seems to be the one
                width: 32.w,
                height: 32.h,
                errorBuilder: (context, error, stackTrace) => 
                  Image.asset('assets/images/stylish_logo.png', width: 32.w, height: 32.h),
              ),
              SizedBox(width: 8.w),
              Text(
                'Stylish',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF4392F9),
                ),
              ),
            ],
          ),
          CircleAvatar(
            radius: 20.r,
            backgroundImage: const AssetImage('assets/images/user_photo.png'), // Based on git status
            backgroundColor: Colors.grey[200],
          ),
        ],
      ),
    );
  }
}
