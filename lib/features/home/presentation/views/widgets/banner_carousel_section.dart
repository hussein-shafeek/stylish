import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class BannerCarouselSection extends StatefulWidget {
  const BannerCarouselSection({super.key});

  @override
  State<BannerCarouselSection> createState() => _BannerCarouselSectionState();
}

class _BannerCarouselSectionState extends State<BannerCarouselSection> {
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 180.h,
          child: PageView(
            controller: _pageController,
            children: [
              _buildBanner('assets/images/2.0x/sale.png'), // Assume sale.png is the 50-40% OFF banner
              _buildBanner('assets/images/2.0x/sale.png'),
              _buildBanner('assets/images/2.0x/sale.png'),
            ],
          ),
        ),
        SizedBox(height: 12.h),
        SmoothPageIndicator(
          controller: _pageController,
          count: 3,
          effect: SlideEffect(
            dotHeight: 8.h,
            dotWidth: 8.w,
            activeDotColor: const Color(0xFFF83758), // Pink color
            dotColor: const Color(0xFFD9D9D9),
          ),
        ),
      ],
    );
  }

  Widget _buildBanner(String imagePath) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12.r),
        child: Image.asset(
          imagePath,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            color: Colors.pink[100],
            child: const Center(child: Text("Banner Placeholder")),
          ),
        ),
      ),
    );
  }
}
