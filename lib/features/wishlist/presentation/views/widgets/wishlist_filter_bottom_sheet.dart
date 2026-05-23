import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/features/home/presentation/views/widgets/home_view_body/filter_header.dart';
import 'package:stylish/features/home/presentation/views/widgets/home_view_body/rating_filter_section.dart';
import 'package:stylish/features/home/presentation/views/widgets/home_view_body/filter_apply_button.dart';
import 'wishlist_price_filter_section.dart';

class WishlistFilterBottomSheet extends StatefulWidget {
  final String priceRange;
  final double minRating;
  final Function(String, double) onApply;

  const WishlistFilterBottomSheet({super.key, required this.priceRange, required this.minRating, required this.onApply});

  @override
  State<WishlistFilterBottomSheet> createState() => _WishlistFilterBottomSheetState();
}

class _WishlistFilterBottomSheetState extends State<WishlistFilterBottomSheet> {
  late String _tempPrice = widget.priceRange;
  late double _tempRating = widget.minRating;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FilterHeader(onClear: () => setState(() { _tempPrice = 'all'; _tempRating = 0.0; })),
          SizedBox(height: 16.h),
          WishlistPriceFilterSection(selectedPrice: _tempPrice, onChanged: (v) => setState(() => _tempPrice = v)),
          SizedBox(height: 16.h),
          RatingFilterSection(selectedRating: _tempRating, onChanged: (v) => setState(() => _tempRating = v)),
          SizedBox(height: 24.h),
          FilterApplyButton(onPressed: () { widget.onApply(_tempPrice, _tempRating); Navigator.pop(context); }),
        ],
      ),
    );
  }
}
