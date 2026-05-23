import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/features/home/presentation/views/widgets/banner_carousel_section.dart';
import 'package:stylish/features/home/presentation/views/widgets/deal_of_the_day_section.dart';
import 'package:stylish/features/home/presentation/views/widgets/special_offers_banner.dart';
import 'package:stylish/features/home/presentation/views/widgets/flat_and_heels_banner.dart';
import 'package:stylish/features/home/presentation/views/widgets/trending_products_section.dart';
import 'package:stylish/features/home/presentation/views/widgets/hot_summer_sale_banner.dart';
import 'package:stylish/features/home/presentation/views/widgets/new_arrivals_section.dart';
import 'package:stylish/features/home/presentation/views/widgets/sponsored_section.dart';

class HomeDefaultSections extends StatelessWidget {
  const HomeDefaultSections({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const BannerCarouselSection(),
        SizedBox(height: 16.h),
        const DealOfTheDaySection(),
        SizedBox(height: 16.h),
        const SpecialOffersBanner(),
        SizedBox(height: 16.h),
        const FlatAndHeelsBanner(),
        SizedBox(height: 16.h),
        const TrendingProductsSection(),
        SizedBox(height: 16.h),
        const HotSummerSaleBanner(),
        SizedBox(height: 16.h),
        const NewArrivalsSection(),
        SizedBox(height: 16.h),
        const SponsoredSection(),
        SizedBox(height: 32.h),
      ],
    );
  }
}
