import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'rating_chip_widget.dart';

class RatingFilterSection extends StatelessWidget {
  final double selectedRating;
  final ValueChanged<double> onChanged;

  const RatingFilterSection({super.key, required this.selectedRating, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Minimum Rating', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold)),
        SizedBox(height: 8.h),
        Row(
          children: [
            RatingChipWidget(label: 'All', value: 0.0, selected: selectedRating, onTap: onChanged),
            SizedBox(width: 8.w),
            RatingChipWidget(label: '4.0+ ★', value: 4.0, selected: selectedRating, onTap: onChanged),
            SizedBox(width: 8.w),
            RatingChipWidget(label: '4.5+ ★', value: 4.5, selected: selectedRating, onTap: onChanged),
          ],
        ),
      ],
    );
  }
}
