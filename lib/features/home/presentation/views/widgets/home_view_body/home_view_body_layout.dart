import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/features/home/presentation/views/widgets/custom_app_bar.dart';
import 'package:stylish/features/home/presentation/views/widgets/search_section.dart';
import 'package:stylish/features/home/presentation/views/widgets/features_and_categories_section.dart';
import 'home_default_sections.dart';
import 'search_results_section.dart';

class HomeViewBodyLayout extends StatelessWidget {
  final TextEditingController searchController;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onSortPressed;
  final VoidCallback onFilterPressed;
  final bool hasActiveFilters;
  final List<Map<String, dynamic>> filteredProducts;
  final VoidCallback onReset;
  final VoidCallback? onProfileTap;

  const HomeViewBodyLayout({
    super.key,
    required this.searchController,
    required this.onSearchChanged,
    required this.onSortPressed,
    required this.onFilterPressed,
    required this.hasActiveFilters,
    required this.filteredProducts,
    required this.onReset,
    this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 16.h),
          CustomAppBar(onProfileTap: onProfileTap),
          SizedBox(height: 16.h),
          SearchSection(controller: searchController, onChanged: onSearchChanged),
          SizedBox(height: 16.h),
          FeaturesAndCategoriesSection(onSortPressed: onSortPressed, onFilterPressed: onFilterPressed),
          SizedBox(height: 16.h),
          if (hasActiveFilters)
            SearchResultsSection(filteredProducts: filteredProducts, onReset: onReset)
          else
            const HomeDefaultSections(),
        ],
      ),
    );
  }
}
