import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/app_styles.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final Color? hintTextColor;
  final Color? prefixIconColor;
  final Color? suffixIconColor;
  final double? prefixIconSize;
  final double? suffixIconSize;
  const CustomTextField({
    super.key,
    required this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.controller,
    this.validator,
    this.hintTextColor,
    this.prefixIconColor,
    this.suffixIconColor,
    this.prefixIconSize,
    this.suffixIconSize,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      validator: validator,
      style: AppTextStyles.semiBold12.copyWith(color: AppColors.onBackground),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: AppTextStyles.semiBold12.copyWith(
          color: hintTextColor ?? AppColors.hintColor,
        ),
        prefixIcon: prefixIcon != null
            ? IconTheme(
                data: IconThemeData(
                  size: prefixIconSize ?? 24.w,
                  color: prefixIconColor ?? AppColors.iconsColor,
                ),
                child: prefixIcon!,
              )
            : null,
            
        suffixIcon: suffixIcon != null
            ? IconTheme(
                data: IconThemeData(
                  size: suffixIconSize ?? 24.w,
                  color: suffixIconColor ?? AppColors.iconsColor,
                ),
                child: suffixIcon!,
              )
            : null,
        filled: true,
        fillColor: const Color(0xFFF3F3F3), // Light grey background
        contentPadding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 16.w),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: const BorderSide(color: AppColors.grey4),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: const BorderSide(color: AppColors.grey4),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: const BorderSide(color: AppColors.primary),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: const BorderSide(color: AppColors.error),
        ),
      ),
    );
  }
}
