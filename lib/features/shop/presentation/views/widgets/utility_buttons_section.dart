import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UtilityButtonsSection extends StatelessWidget {
  const UtilityButtonsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          Expanded(
            child: _buildButton(Icons.remove_red_eye_outlined, 'View Similar'),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: _buildButton(Icons.compare_arrows_outlined, 'Add to Compare'),
          ),
        ],
      ),
    );
  }

  Widget _buildButton(IconData icon, String label) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 20.w, color: Colors.black87),
          SizedBox(width: 8.w),
          Text(label, style: TextStyle(fontSize: 14.sp, color: Colors.black87)),
        ],
      ),
    );
  }
}
