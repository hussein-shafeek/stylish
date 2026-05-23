import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_colors.dart';

class FilterHeader extends StatelessWidget {
  final VoidCallback onClear;

  const FilterHeader({super.key, required this.onClear});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Filter Options',
          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.onBackground),
        ),
        TextButton(
          onPressed: onClear,
          child: const Text('Clear All', style: TextStyle(color: Colors.red)),
        )
      ],
    );
  }
}
