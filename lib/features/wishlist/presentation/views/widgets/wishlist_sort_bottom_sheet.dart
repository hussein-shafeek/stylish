import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/features/home/presentation/views/widgets/sort_option_tile.dart';

class WishlistSortBottomSheet extends StatelessWidget {
  final String sortOption;
  final ValueChanged<String> onSortChanged;

  const WishlistSortBottomSheet({super.key, required this.sortOption, required this.onSortChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Sort By', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.onBackground)),
          SizedBox(height: 16.h),
          SortOptionTile(title: 'None (Default)', value: 'none', icon: Icons.refresh, selected: sortOption, onTap: onSortChanged),
          SortOptionTile(title: 'Price: Low to High', value: 'price_asc', icon: Icons.trending_up, selected: sortOption, onTap: onSortChanged),
          SortOptionTile(title: 'Price: High to Low', value: 'price_desc', icon: Icons.trending_down, selected: sortOption, onTap: onSortChanged),
          SortOptionTile(title: 'Customer Rating', value: 'rating_desc', icon: Icons.star_outline, selected: sortOption, onTap: onSortChanged),
          SortOptionTile(title: 'Alphabetical: A-Z', value: 'alphabetical', icon: Icons.sort_by_alpha, selected: sortOption, onTap: onSortChanged),
        ],
      ),
    );
  }
}
