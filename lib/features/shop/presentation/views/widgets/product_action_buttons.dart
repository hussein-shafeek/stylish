import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:stylish/config/routes/routes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stylish/features/checkout/presentation/view_models/cart/cart_cubit.dart';
import 'package:stylish/features/shop/data/models/product_details_model.dart';
import 'package:stylish/features/shop/presentation/views/widgets/cart_success_dialog.dart';

class ProductActionButtons extends StatelessWidget {
  final ProductDetailsModel product;
  final String selectedSize;

  const ProductActionButtons({super.key, required this.product, required this.selectedSize});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {
                context.read<CartCubit>().addToCart(product, selectedSize);
                
                // Show transparent success dialog
                showDialog(
                  context: context,
                  barrierColor: Colors.black.withOpacity(0.4), // Background transparency
                  builder: (BuildContext context) {
                    return const CartSuccessDialog();
                  },
                );
                
                // Optional: Auto dismiss the dialog after 2 seconds
                Future.delayed(const Duration(seconds: 2), () {
                  if (context.mounted && Navigator.of(context, rootNavigator: true).canPop()) {
                    Navigator.of(context, rootNavigator: true).pop();
                  }
                });
              },
              icon: Icon(Icons.shopping_cart_outlined, color: Colors.white, size: 20.w),
              label: Text('Add to cart', style: TextStyle(color: Colors.white, fontSize: 14.sp)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2C59A5),
                padding: EdgeInsets.symmetric(vertical: 12.h),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {
                context.read<CartCubit>().addToCart(product, selectedSize);
                context.push(Routes.checkoutDeliveryView);
              },
              icon: Icon(Icons.touch_app_outlined, color: Colors.white, size: 20.w),
              label: Text('Buy Now', style: TextStyle(color: Colors.white, fontSize: 14.sp)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF83758),
                padding: EdgeInsets.symmetric(vertical: 12.h),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

