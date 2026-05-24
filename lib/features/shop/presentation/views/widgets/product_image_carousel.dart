import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductImageCarousel extends StatelessWidget {
  final List<String> images;
  final int currentIndex;
  final ValueChanged<int> onPageChanged;

  const ProductImageCarousel({super.key, required this.images, required this.currentIndex, required this.onPageChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 250.h,
          child: PageView.builder(
            onPageChanged: onPageChanged,
            itemCount: images.length,
            itemBuilder: (context, index) => Container(
              margin: EdgeInsets.symmetric(horizontal: 16.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                image: DecorationImage(image: AssetImage(images[index]), fit: BoxFit.cover),
              ),
            ),
          ),
        ),
        SizedBox(height: 12.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(images.length, (index) => Container(
            margin: EdgeInsets.symmetric(horizontal: 4.w),
            width: 8.w, height: 8.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: currentIndex == index ? const Color(0xFFFE735C) : Colors.grey[300],
            ),
          )),
        ),
      ],
    );
  }
}
