import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'filter_header.dart';
import 'price_filter_section.dart';
import 'rating_filter_section.dart';
import 'filter_apply_button.dart';

class FilterBottomSheet extends StatefulWidget {
  final String priceRange;
  final double minRating;
  final Function(String, double) onApply;

  const FilterBottomSheet({super.key, required this.priceRange, required this.minRating, required this.onApply});

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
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
          PriceFilterSection(selectedPrice: _tempPrice, onChanged: (v) => setState(() => _tempPrice = v)),
          SizedBox(height: 16.h),
          RatingFilterSection(selectedRating: _tempRating, onChanged: (v) => setState(() => _tempRating = v)),
          SizedBox(height: 24.h),
          FilterApplyButton(onPressed: () { widget.onApply(_tempPrice, _tempRating); Navigator.pop(context); }),
        ],
      ),
    );
  }
}
