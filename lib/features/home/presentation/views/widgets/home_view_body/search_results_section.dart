import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'search_results_grid.dart';
import 'search_empty_state.dart';

class SearchResultsSection extends StatelessWidget {
  final List<Map<String, dynamic>> filteredProducts;
  final VoidCallback onReset;

  const SearchResultsSection({
    super.key,
    required this.filteredProducts,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Search Results (${filteredProducts.length})',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: AppColors.onBackground),
              ),
              TextButton(
                onPressed: onReset,
                child: const Text('Reset', style: TextStyle(color: AppColors.primary)),
              ),
            ],
          ),
        ),
        SizedBox(height: 16.h),
        if (filteredProducts.isEmpty)
          const SearchEmptyState()
        else
          SearchResultsGrid(products: filteredProducts),
        SizedBox(height: 32.h),
      ],
    );
  }
}
