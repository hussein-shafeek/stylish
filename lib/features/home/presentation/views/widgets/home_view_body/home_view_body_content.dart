import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'sort_bottom_sheet.dart';
import 'filter_bottom_sheet.dart';
import 'package:stylish/features/home/data/mock_home_products.dart';
import 'product_filter_helper.dart';
import 'home_view_body_layout.dart';
class HomeViewBodyContent extends StatefulWidget {
  final VoidCallback? onProfileTap;
  const HomeViewBodyContent({super.key, this.onProfileTap});
  @override
  State<HomeViewBodyContent> createState() => _HomeViewBodyContentState();
}
class _HomeViewBodyContentState extends State<HomeViewBodyContent> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '', _sortOption = 'none', _selectedPrice = 'all';
  double _selectedRating = 0.0;
  @override
  void dispose() { _searchController.dispose(); super.dispose(); }
  void _showSort() => showModalBottomSheet(
    context: context,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20.r))),
    builder: (_) => SortBottomSheet(sortOption: _sortOption, onSortChanged: (v) => setState(() => _sortOption = v)),
  );
  void _showFilter() => showModalBottomSheet(
    context: context,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20.r))),
    builder: (_) => FilterBottomSheet(
      priceRange: _selectedPrice, minRating: _selectedRating,
      onApply: (p, r) => setState(() { _selectedPrice = p; _selectedRating = r; }),
    ),
  );
  void _reset() => setState(() {
    _searchController.clear(); _searchQuery = ''; _sortOption = 'none'; _selectedPrice = 'all'; _selectedRating = 0.0;
  });
  @override
  Widget build(BuildContext context) {
    final hasActive = _searchQuery.isNotEmpty || _sortOption != 'none' || _selectedPrice != 'all' || _selectedRating > 0.0;
    return HomeViewBodyLayout(
      searchController: _searchController,
      onSearchChanged: (v) => setState(() => _searchQuery = v),
      onSortPressed: _showSort, onFilterPressed: _showFilter,
      hasActiveFilters: hasActive, onReset: _reset,
      onProfileTap: widget.onProfileTap,
      filteredProducts: filterAndSortProducts(
        products: mockHomeProducts, searchQuery: _searchQuery, sortOption: _sortOption, selectedPriceRange: _selectedPrice, selectedMinRating: _selectedRating,
      ),
    );
  }
}
