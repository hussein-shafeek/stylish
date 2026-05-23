import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/features/home/presentation/views/widgets/filter_chip_widget.dart';

class WishlistPriceFilterSection extends StatelessWidget {
  final String selectedPrice;
  final ValueChanged<String> onChanged;

  const WishlistPriceFilterSection({super.key, required this.selectedPrice, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Price Range', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold)),
        SizedBox(height: 8.h),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              FilterChipWidget(label: 'All', value: 'all', selected: selectedPrice, onTap: onChanged),
              SizedBox(width: 8.w),
              FilterChipWidget(label: 'Under ₹500', value: 'under_500', selected: selectedPrice, onTap: onChanged),
              SizedBox(width: 8.w),
              FilterChipWidget(label: '₹500 - ₹2000', value: '500_2000', selected: selectedPrice, onTap: onChanged),
              SizedBox(width: 8.w),
              FilterChipWidget(label: 'Over ₹2000', value: 'over_2000', selected: selectedPrice, onTap: onChanged),
            ],
          ),
        ),
      ],
    );
  }
}
