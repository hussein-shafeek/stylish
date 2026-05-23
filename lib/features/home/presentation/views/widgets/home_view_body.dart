import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/features/home/presentation/views/widgets/custom_app_bar.dart';
import 'package:stylish/features/home/presentation/views/widgets/search_section.dart';
import 'package:stylish/features/home/presentation/views/widgets/features_and_categories_section.dart';
import 'package:stylish/features/home/presentation/views/widgets/banner_carousel_section.dart';
import 'package:stylish/features/home/presentation/views/widgets/deal_of_the_day_section.dart';
import 'package:stylish/features/home/presentation/views/widgets/special_offers_banner.dart';
import 'package:stylish/features/home/presentation/views/widgets/flat_and_heels_banner.dart';
import 'package:stylish/features/home/presentation/views/widgets/trending_products_section.dart';
import 'package:stylish/features/home/presentation/views/widgets/hot_summer_sale_banner.dart';
import 'package:stylish/features/home/presentation/views/widgets/new_arrivals_section.dart';
import 'package:stylish/features/home/presentation/views/widgets/sponsored_section.dart';
import 'package:stylish/features/home/presentation/views/widgets/product_card.dart';

class HomeViewBody extends StatefulWidget {
  const HomeViewBody({super.key});

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<HomeViewBody> {
  final TextEditingController _searchController = TextEditingController();
  
  // Search, Sort, Filter states
  String _searchQuery = '';
  String _sortOption = 'none'; // 'none', 'price_asc', 'price_desc', 'rating_desc'
  String _selectedPriceRange = 'all'; // 'all', 'under_1000', '1000_2000', 'over_2000'
  double _selectedMinRating = 0.0;

  // Mock list of all home products
  final List<Map<String, dynamic>> _allHomeProducts = [
    {
      'imagePath': 'assets/images/image1.png',
      'title': 'Women Printed Kurta',
      'description': 'Neque porro quisquam est qui dolorem ipsum quia',
      'price': 1500,
      'originalPrice': 2499,
      'discount': '40%Off',
      'rating': 4.5,
      'reviews': 56890,
    },
    {
      'imagePath': 'assets/images/image2.png',
      'title': 'HRX by Hrithik Roshan',
      'description': 'Neque porro quisquam est qui dolorem ipsum quia',
      'price': 2499,
      'originalPrice': 4999,
      'discount': '50%Off',
      'rating': 4.0,
      'reviews': 344567,
    },
    {
      'imagePath': 'assets/images/image4.png',
      'title': 'IWC Schaffhausen',
      'description': '2021 Pilot\'s Watch "SIHH 2019" 44mm',
      'price': 650,
      'originalPrice': 1599,
      'discount': '60%Off',
      'rating': 4.5,
      'reviews': 56890,
    },
    {
      'imagePath': 'assets/images/image5.png',
      'title': 'Labbin White Sneakers',
      'description': 'For Men and Female',
      'price': 650,
      'originalPrice': 1250,
      'discount': '70%Off',
      'rating': 4.0,
      'reviews': 344567,
    },
    {
      'imagePath': 'assets/images/image3.png',
      'title': 'Flat & Heels',
      'description': 'Elegant and comfortable footwear for women',
      'price': 1800,
      'originalPrice': 2999,
      'discount': '40%Off',
      'rating': 4.2,
      'reviews': 1205,
    },
    {
      'imagePath': 'assets/images/Mens.png',
      'title': 'Mens Cotton Shirt',
      'description': 'Casual printed shirt 100% cotton fabric',
      'price': 899,
      'originalPrice': 1799,
      'discount': '50%Off',
      'rating': 4.1,
      'reviews': 897,
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> _getFilteredAndSortedProducts() {
    List<Map<String, dynamic>> list = List.from(_allHomeProducts);

    // 1. Search query
    if (_searchQuery.isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      list = list.where((p) =>
          p['title'].toString().toLowerCase().contains(query) ||
          p['description'].toString().toLowerCase().contains(query)).toList();
    }

    // 2. Price range
    if (_selectedPriceRange == 'under_1000') {
      list = list.where((p) => (p['price'] as int) < 1000).toList();
    } else if (_selectedPriceRange == '1000_2000') {
      list = list.where((p) => (p['price'] as int) >= 1000 && (p['price'] as int) <= 2000).toList();
    } else if (_selectedPriceRange == 'over_2000') {
      list = list.where((p) => (p['price'] as int) > 2000).toList();
    }

    // 3. Min rating
    if (_selectedMinRating > 0.0) {
      list = list.where((p) => (p['rating'] as double) >= _selectedMinRating).toList();
    }

    // 4. Sorting
    if (_sortOption == 'price_asc') {
      list.sort((a, b) => (a['price'] as int).compareTo(b['price'] as int));
    } else if (_sortOption == 'price_desc') {
      list.sort((a, b) => (b['price'] as int).compareTo(a['price'] as int));
    } else if (_sortOption == 'rating_desc') {
      list.sort((a, b) => (b['rating'] as double).compareTo(a['rating'] as double));
    }

    return list;
  }

  void _showSortBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setBottomSheetState) {
            return Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Sort By',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.onBackground,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  _buildSortOption(
                    title: 'None (Default)',
                    value: 'none',
                    icon: Icons.refresh,
                    selectedOption: _sortOption,
                    onTap: (val) {
                      setBottomSheetState(() => _sortOption = val);
                      setState(() => _sortOption = val);
                      Navigator.pop(context);
                    },
                  ),
                  _buildSortOption(
                    title: 'Price: Low to High',
                    value: 'price_asc',
                    icon: Icons.trending_up,
                    selectedOption: _sortOption,
                    onTap: (val) {
                      setBottomSheetState(() => _sortOption = val);
                      setState(() => _sortOption = val);
                      Navigator.pop(context);
                    },
                  ),
                  _buildSortOption(
                    title: 'Price: High to Low',
                    value: 'price_desc',
                    icon: Icons.trending_down,
                    selectedOption: _sortOption,
                    onTap: (val) {
                      setBottomSheetState(() => _sortOption = val);
                      setState(() => _sortOption = val);
                      Navigator.pop(context);
                    },
                  ),
                  _buildSortOption(
                    title: 'Customer Rating',
                    value: 'rating_desc',
                    icon: Icons.star_outline,
                    selectedOption: _sortOption,
                    onTap: (val) {
                      setBottomSheetState(() => _sortOption = val);
                      setState(() => _sortOption = val);
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildSortOption({
    required String title,
    required String value,
    required IconData icon,
    required String selectedOption,
    required ValueChanged<String> onTap,
  }) {
    final isSelected = selectedOption == value;
    return ListTile(
      leading: Icon(icon, color: isSelected ? AppColors.primary : Colors.grey),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected ? AppColors.primary : AppColors.onBackground,
        ),
      ),
      trailing: isSelected
          ? const Icon(Icons.check_circle, color: AppColors.primary)
          : null,
      onTap: () => onTap(value),
    );
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setBottomSheetState) {
            return Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Filter Options',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.onBackground,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          setBottomSheetState(() {
                            _selectedPriceRange = 'all';
                            _selectedMinRating = 0.0;
                          });
                          setState(() {
                            _selectedPriceRange = 'all';
                            _selectedMinRating = 0.0;
                          });
                          Navigator.pop(context);
                        },
                        child: const Text('Clear All', style: TextStyle(color: Colors.red)),
                      )
                    ],
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'Price Range',
                    style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildFilterChip(
                        label: 'All',
                        value: 'all',
                        selectedValue: _selectedPriceRange,
                        onTap: (val) {
                          setBottomSheetState(() => _selectedPriceRange = val);
                        },
                      ),
                      _buildFilterChip(
                        label: 'Under ₹1000',
                        value: 'under_1000',
                        selectedValue: _selectedPriceRange,
                        onTap: (val) {
                          setBottomSheetState(() => _selectedPriceRange = val);
                        },
                      ),
                      _buildFilterChip(
                        label: '₹1000 - ₹2000',
                        value: '1000_2000',
                        selectedValue: _selectedPriceRange,
                        onTap: (val) {
                          setBottomSheetState(() => _selectedPriceRange = val);
                        },
                      ),
                      _buildFilterChip(
                        label: 'Over ₹2000',
                        value: 'over_2000',
                        selectedValue: _selectedPriceRange,
                        onTap: (val) {
                          setBottomSheetState(() => _selectedPriceRange = val);
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'Minimum Rating',
                    style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      _buildRatingChip(
                        label: 'All',
                        value: 0.0,
                        selectedValue: _selectedMinRating,
                        onTap: (val) {
                          setBottomSheetState(() => _selectedMinRating = val);
                        },
                      ),
                      SizedBox(width: 8.w),
                      _buildRatingChip(
                        label: '4.0+ ★',
                        value: 4.0,
                        selectedValue: _selectedMinRating,
                        onTap: (val) {
                          setBottomSheetState(() => _selectedMinRating = val);
                        },
                      ),
                      SizedBox(width: 8.w),
                      _buildRatingChip(
                        label: '4.5+ ★',
                        value: 4.5,
                        selectedValue: _selectedMinRating,
                        onTap: (val) {
                          setBottomSheetState(() => _selectedMinRating = val);
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {});
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                      ),
                      child: Text(
                        'Apply Filters',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildFilterChip({
    required String label,
    required String value,
    required String selectedValue,
    required ValueChanged<String> onTap,
  }) {
    final isSelected = selectedValue == value;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => onTap(value),
      selectedColor: AppColors.primary.withValues(alpha: 0.1),
      labelStyle: TextStyle(
        color: isSelected ? AppColors.primary : AppColors.onBackground,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
      side: BorderSide(
        color: isSelected ? AppColors.primary : Colors.grey[300]!,
      ),
    );
  }

  Widget _buildRatingChip({
    required String label,
    required double value,
    required double selectedValue,
    required ValueChanged<double> onTap,
  }) {
    final isSelected = selectedValue == value;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => onTap(value),
      selectedColor: AppColors.primary.withValues(alpha: 0.1),
      labelStyle: TextStyle(
        color: isSelected ? AppColors.primary : AppColors.onBackground,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
      side: BorderSide(
        color: isSelected ? AppColors.primary : Colors.grey[300]!,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredProducts = _getFilteredAndSortedProducts();
    final hasSearchOrFilters = _searchQuery.isNotEmpty ||
        _sortOption != 'none' ||
        _selectedPriceRange != 'all' ||
        _selectedMinRating > 0.0;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 16.h),
          const CustomAppBar(),
          SizedBox(height: 16.h),
          SearchSection(
            controller: _searchController,
            onChanged: (val) {
              setState(() {
                _searchQuery = val;
              });
            },
          ),
          SizedBox(height: 16.h),
          FeaturesAndCategoriesSection(
            onSortPressed: _showSortBottomSheet,
            onFilterPressed: _showFilterBottomSheet,
          ),
          SizedBox(height: 16.h),
          if (hasSearchOrFilters) ...[
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Search Results (${filteredProducts.length})',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.onBackground,
                    ),
                  ),
                  if (_searchQuery.isNotEmpty ||
                      _sortOption != 'none' ||
                      _selectedPriceRange != 'all' ||
                      _selectedMinRating > 0.0)
                    TextButton(
                      onPressed: () {
                        setState(() {
                          _searchController.clear();
                          _searchQuery = '';
                          _sortOption = 'none';
                          _selectedPriceRange = 'all';
                          _selectedMinRating = 0.0;
                        });
                      },
                      child: const Text('Reset', style: TextStyle(color: AppColors.primary)),
                    ),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            if (filteredProducts.isEmpty)
              Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 40.h),
                  child: Column(
                    children: [
                      Icon(Icons.search_off, size: 64.w, color: Colors.grey),
                      SizedBox(height: 16.h),
                      Text(
                        'No results found',
                        style: TextStyle(fontSize: 16.sp, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              )
            else
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16.w,
                    mainAxisSpacing: 16.h,
                    childAspectRatio: 164.w / 240.h,
                  ),
                  itemCount: filteredProducts.length,
                  itemBuilder: (context, index) {
                    final p = filteredProducts[index];
                    return ProductCard(
                      imagePath: p['imagePath'],
                      title: p['title'],
                      description: p['description'],
                      price: p['price'],
                      originalPrice: p['originalPrice'],
                      discount: p['discount'],
                      rating: p['rating'],
                      reviews: p['reviews'],
                    );
                  },
                ),
              ),
            SizedBox(height: 32.h),
          ] else ...[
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
        ],
      ),
    );
  }
}
