import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SizeSelectionSection extends StatelessWidget {
  final List<String> availableSizes;
  final String selectedSize;
  final ValueChanged<String> onSizeSelected;

  const SizeSelectionSection({super.key, required this.availableSizes, required this.selectedSize, required this.onSizeSelected});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Text('Size: $selectedSize', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
        ),
        SizedBox(height: 8.h),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            children: availableSizes.map((size) {
              final isSelected = size == selectedSize;
              return GestureDetector(
                onTap: () => onSizeSelected(size),
                child: Container(
                  margin: EdgeInsets.only(right: 8.w),
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFFFE735C) : Colors.white,
                    borderRadius: BorderRadius.circular(4.r),
                    border: Border.all(color: const Color(0xFFFE735C)),
                  ),
                  child: Text(size, style: TextStyle(color: isSelected ? Colors.white : const Color(0xFFFE735C), fontWeight: FontWeight.bold)),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
