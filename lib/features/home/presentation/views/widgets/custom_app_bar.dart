import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:stylish/core/utils/profile_image_notifier.dart';

class CustomAppBar extends StatelessWidget {
  final VoidCallback? onProfileTap;

  const CustomAppBar({super.key, this.onProfileTap});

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
              'assets/icons/Component.svg',
              width: 24.w,
              height: 24.h,
            ),
          ),
          Image.asset(
            'assets/images/logo_home.png',
            height: 32.h,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) =>
                Image.asset('assets/images/stylish_logo.png', height: 32.h),
          ),
          GestureDetector(
            onTap: onProfileTap,
            child: ValueListenableBuilder<String?>(
              valueListenable: profileImageNotifier,
              builder: (context, imagePath, _) {
                return CircleAvatar(
                  radius: 20.r,
                  backgroundColor: Colors.grey[200],
                  backgroundImage: imagePath != null
                      ? FileImage(File(imagePath)) as ImageProvider
                      : const AssetImage('assets/images/user_photo.png'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
