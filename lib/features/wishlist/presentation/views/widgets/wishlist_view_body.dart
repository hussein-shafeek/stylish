import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/features/home/presentation/views/widgets/custom_app_bar.dart';
import 'package:stylish/features/home/presentation/views/widgets/search_section.dart';
import 'package:stylish/features/wishlist/data/models/wishlist_item_model.dart';
import 'package:stylish/features/wishlist/presentation/views/widgets/wishlist_empty_state.dart';
import 'package:stylish/features/wishlist/presentation/views/widgets/wishlist_header_section.dart';
import 'package:stylish/features/wishlist/presentation/views/widgets/wishlist_items_grid.dart';

class WishlistViewBody extends StatefulWidget {
  const WishlistViewBody({super.key});

  @override
  State<WishlistViewBody> createState() => _WishlistViewBodyState();
}

class _WishlistViewBodyState extends State<WishlistViewBody> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchControllerText = TextEditingController();

  // Search, Sort, Filter state parameters
  String _searchQuery = '';
  String _sortOption = 'none'; // 'none', 'price_asc', 'price_desc', 'rating_desc', 'alphabetical'
  String _selectedPriceRange = 'all'; // 'all', 'under_500', '500_2000', 'over_2000'
  double _selectedMinRating = 0.0; // 0.0, 4.0, 4.5

  // Entire repository list of mock items (16 products)
  final List<WishlistItemModel> _allProducts = [
    // Page 1
    const WishlistItemModel(
      id: '1',
      title: 'Black Winter Hoodie',
      description: 'Autumn And Winter Casual cotton-perfect jacket...',
      price: 499,
      rating: 4.5,
      reviewsCount: 1895,
      imagePath: 'assets/images/image4.png',
    ),
    const WishlistItemModel(
      id: '2',
      title: 'Mens Starry',
      description: 'Mens Starry Slg Printed Shirt 100% Cotton Fabric...',
      price: 299,
      rating: 4.2,
      reviewsCount: 152744,
      imagePath: 'assets/images/Mens.png',
    ),
    const WishlistItemModel(
      id: '3',
      title: 'Black Dress',
      description: 'Solid Black Dress for Women Sexy Short/Shorts Ladi...',
      price: 2000,
      rating: 4.5,
      reviewsCount: 323568,
      imagePath: 'assets/images/Fashion.png',
    ),
    const WishlistItemModel(
      id: '4',
      title: 'Pink Embroidered',
      description: 'MULTIPLE Rose Pink Embroidered Floral Max...',
      price: 1900,
      rating: 4.3,
      reviewsCount: 43979,
      imagePath: 'assets/images/image1.png',
    ),
    const WishlistItemModel(
      id: '5',
      title: 'Flare Dress',
      description: 'Antheaa Black & Rust Orange Floral Print Tiered Midi P...',
      price: 1990,
      rating: 4.2,
      reviewsCount: 223990,
      imagePath: 'assets/images/Womens.png',
    ),
    const WishlistItemModel(
      id: '6',
      title: 'Denim Dress',
      description: 'Blue cotton denim dress Look 2 Printed cotton d...',
      price: 999,
      rating: 4.1,
      reviewsCount: 78344,
      imagePath: 'assets/images/image2.png',
    ),
    // Page 2
    const WishlistItemModel(
      id: '7',
      title: 'Jordan Stay',
      description: 'The classic Air Jordan 12 to classic edition that is free...',
      price: 4999,
      rating: 3.8,
      reviewsCount: 83549,
      imagePath: 'assets/images/Kids.png',
    ),
    const WishlistItemModel(
      id: '8',
      title: 'Realme 7',
      description: '6 GB RAM | 64 GB ROM | Expandable Upto 256...',
      price: 13499,
      rating: 4.4,
      reviewsCount: 244091,
      imagePath: 'assets/images/Beauty.png',
    ),
    const WishlistItemModel(
      id: '9',
      title: 'HRX by Hrithik Roshan',
      description: 'Sporty and breathable trainers for everyday running...',
      price: 2499,
      rating: 4.0,
      reviewsCount: 34456,
      imagePath: 'assets/images/image2.png',
    ),
    const WishlistItemModel(
      id: '10',
      title: 'Women Printed Kurta',
      description: 'Neque porro quisquam est qui dolorem ipsum quia...',
      price: 1500,
      rating: 4.5,
      reviewsCount: 5689,
      imagePath: 'assets/images/image1.png',
    ),
    // Page 3
    const WishlistItemModel(
      id: '11',
      title: 'Labbin White Sneakers',
      description: 'Stylish unisex sneakers with cushioned insoles...',
      price: 650,
      rating: 4.0,
      reviewsCount: 344567,
      imagePath: 'assets/images/image5.png',
    ),
    const WishlistItemModel(
      id: '12',
      title: 'IWC Schaffhausen Watch',
      description: '2021 Pilot\'s Watch "SIHH 2019" 44mm premium leather...',
      price: 650,
      rating: 4.5,
      reviewsCount: 56890,
      imagePath: 'assets/images/image4.png',
    ),
    const WishlistItemModel(
      id: '13',
      title: 'Kids Casual Set',
      description: 'Comfortable cotton shirt and shorts set for kids...',
      price: 899,
      rating: 4.6,
      reviewsCount: 1245,
      imagePath: 'assets/images/Kids.png',
    ),
    const WishlistItemModel(
      id: '14',
      title: 'Summer Heels',
      description: 'Elegant strappy heels for formal and casual summer parties...',
      price: 2199,
      rating: 4.2,
      reviewsCount: 890,
      imagePath: 'assets/images/image3.png',
    ),
    // Page 4
    const WishlistItemModel(
      id: '15',
      title: 'Cotton T-Shirt',
      description: '100% organic cotton plain tee with regular fit...',
      price: 450,
      rating: 4.1,
      reviewsCount: 7890,
      imagePath: 'assets/images/Mens.png',
    ),
    const WishlistItemModel(
      id: '16',
      title: 'Denim Jacket',
      description: 'Classic blue denim jacket with metallic buttons and pockets...',
      price: 1899,
      rating: 4.4,
      reviewsCount: 4520,
      imagePath: 'assets/images/image5.png',
    ),
  ];

  final List<WishlistItemModel> _displayedProducts = [];
  bool _isLoadingMore = false;
  bool _hasMore = true;
  final int _pageSize = 6;
  int _nextIndexToLoad = 0;

  @override
  void initState() {
    super.initState();
    _loadMoreProducts(); // Load initial page
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchControllerText.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 100.h) {
      if (!_isLoadingMore && _hasMore) {
        _loadMoreProducts();
      }
    }
  }

  List<WishlistItemModel> _getFilteredAndSortedList() {
    // Start with liked products only
    List<WishlistItemModel> list = _allProducts.where((p) => p.isLiked).toList();

    // 1. Search Query Filter
    if (_searchQuery.isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      list = list.where((p) =>
          p.title.toLowerCase().contains(query) ||
          p.description.toLowerCase().contains(query)).toList();
    }

    // 2. Price Range Filter
    if (_selectedPriceRange == 'under_500') {
      list = list.where((p) => p.price < 500).toList();
    } else if (_selectedPriceRange == '500_2000') {
      list = list.where((p) => p.price >= 500 && p.price <= 2000).toList();
    } else if (_selectedPriceRange == 'over_2000') {
      list = list.where((p) => p.price > 2000).toList();
    }

    // 3. Min Rating Filter
    if (_selectedMinRating > 0) {
      list = list.where((p) => p.rating >= _selectedMinRating).toList();
    }

    // 4. Sorting
    if (_sortOption == 'price_asc') {
      list.sort((a, b) => a.price.compareTo(b.price));
    } else if (_sortOption == 'price_desc') {
      list.sort((a, b) => b.price.compareTo(a.price));
    } else if (_sortOption == 'rating_desc') {
      list.sort((a, b) => b.rating.compareTo(a.rating));
    } else if (_sortOption == 'alphabetical') {
      list.sort((a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));
    }

    return list;
  }

  void _resetPaginationAndReload() {
    setState(() {
      _displayedProducts.clear();
      _nextIndexToLoad = 0;
      _hasMore = true;
    });
    _loadMoreProducts();
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
    });
    _resetPaginationAndReload();
  }

  Future<void> _loadMoreProducts() async {
    final filteredList = _getFilteredAndSortedList();

    if (_nextIndexToLoad >= filteredList.length) {
      setState(() {
        _hasMore = false;
      });
      return;
    }

    setState(() {
      _isLoadingMore = true;
    });

    // Simulate network delay for pagination
    await Future.delayed(const Duration(milliseconds: 600));

    if (!mounted) return;

    final itemsToLoad = filteredList
        .skip(_nextIndexToLoad)
        .take(_pageSize)
        .toList();

    setState(() {
      _displayedProducts.addAll(itemsToLoad);
      _nextIndexToLoad += itemsToLoad.length;
      _isLoadingMore = false;
      
      if (_displayedProducts.length >= filteredList.length || itemsToLoad.isEmpty) {
        _hasMore = false;
      }
    });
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
                      _resetPaginationAndReload();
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
                      _resetPaginationAndReload();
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
                      _resetPaginationAndReload();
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
                      _resetPaginationAndReload();
                      Navigator.pop(context);
                    },
                  ),
                  _buildSortOption(
                    title: 'Alphabetical: A-Z',
                    value: 'alphabetical',
                    icon: Icons.sort_by_alpha,
                    selectedOption: _sortOption,
                    onTap: (val) {
                      setBottomSheetState(() => _sortOption = val);
                      setState(() => _sortOption = val);
                      _resetPaginationAndReload();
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
                          _resetPaginationAndReload();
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
                        label: 'Under ₹500',
                        value: 'under_500',
                        selectedValue: _selectedPriceRange,
                        onTap: (val) {
                          setBottomSheetState(() => _selectedPriceRange = val);
                        },
                      ),
                      _buildFilterChip(
                        label: '₹500 - ₹2000',
                        value: '500_2000',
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
                        // Apply active state filters to main page
                        setState(() {});
                        _resetPaginationAndReload();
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16.h),
        const CustomAppBar(),
        SizedBox(height: 16.h),
        SearchSection(
          onChanged: _onSearchChanged,
          controller: _searchControllerText,
        ),
        SizedBox(height: 16.h),
        // Header Section showing actual matching count in database
        WishlistHeaderSection(
          itemCount: _getFilteredAndSortedList().length,
          onSortPressed: _showSortBottomSheet,
          onFilterPressed: _showFilterBottomSheet,
        ),
        SizedBox(height: 16.h),
        // Items grid or empty state
        Expanded(
          child: _displayedProducts.isEmpty && !_isLoadingMore
              ? const WishlistEmptyState()
              : WishlistItemsGrid(
                  products: _displayedProducts,
                  isLoadingMore: _isLoadingMore,
                  scrollController: _scrollController,
                  onItemTap: (product) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Clicked ${product.title}'),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  },
                  onLikeToggle: (product) {
                    setState(() {
                      // Toggle in displayed list
                      final dispIndex = _displayedProducts.indexWhere(
                        (p) => p.id == product.id,
                      );
                      if (dispIndex != -1) {
                        _displayedProducts.removeAt(dispIndex);
                        _nextIndexToLoad--; // Adjust loading index offset
                      }
                      
                      // Toggle in main list
                      final originalIndex = _allProducts.indexWhere(
                        (p) => p.id == product.id,
                      );
                      if (originalIndex != -1) {
                        _allProducts[originalIndex] =
                            _allProducts[originalIndex].copyWith(
                          isLiked: false,
                        );
                      }
                    });
                  },
                ),
        ),
      ],
    );
  }
}
