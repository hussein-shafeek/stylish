import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SimilarItemsHeader extends StatelessWidget {
  final int itemCount;
  final VoidCallback onSortPressed;
  final VoidCallback onFilterPressed;

  const SimilarItemsHeader({super.key, required this.itemCount, required this.onSortPressed, required this.onFilterPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Similar To', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: Colors.black)),
              Text('$itemCount+ Items', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600, color: Colors.black)),
            ],
          ),
          Row(
            children: [
              _buildActionButton(Icons.swap_vert, 'Sort', onSortPressed),
              SizedBox(width: 8.w),
              _buildActionButton(Icons.filter_alt_outlined, 'Filter', onFilterPressed),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label, VoidCallback onTap) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8.r), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 4, offset: const Offset(0, 2))]),
      child: Row(children: [Text(label, style: TextStyle(fontSize: 12.sp, color: Colors.black)), SizedBox(width: 4.w), Icon(icon, size: 16.w, color: Colors.black)]),
    ),
  );
}
