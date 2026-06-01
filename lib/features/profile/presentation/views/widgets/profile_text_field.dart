import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileTextField extends StatelessWidget {
  final String label;
  final String initialValue;
  final bool isPassword;
  final Widget? suffixIcon;
  final String? bottomActionText;
  final VoidCallback? onBottomActionPressed;

  const ProfileTextField({
    super.key,
    required this.label,
    required this.initialValue,
    this.isPassword = false,
    this.suffixIcon,
    this.bottomActionText,
    this.onBottomActionPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            color: const Color(0xFF575757), // Dark grey
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: const Color(0xFFE5E5E5)), // Light grey border
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                initialValue,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (suffixIcon != null) suffixIcon!,
            ],
          ),
        ),
        if (bottomActionText != null) ...[
          SizedBox(height: 8.h),
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: onBottomActionPressed,
              child: Text(
                bottomActionText!,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: const Color(0xFFF83758), // Pink/Red color from design
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
