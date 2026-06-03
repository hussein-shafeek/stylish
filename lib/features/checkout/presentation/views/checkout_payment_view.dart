import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stylish/features/checkout/presentation/view_models/cart/cart_cubit.dart';
import 'package:stylish/features/checkout/presentation/views/widgets/payment_success_dialog.dart';

class CheckoutPaymentView extends StatelessWidget {
  const CheckoutPaymentView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDFDFD),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFDFDFD),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20.w),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Checkout',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
      body: SafeArea(
        child: BlocBuilder<CartCubit, CartState>(
          builder: (context, state) {
            final orderTotal = context.read<CartCubit>().calculateTotalOrder();
            final shippingFee = orderTotal > 0 ? 3000 : 0;
            final totalAmount = orderTotal + shippingFee;

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Order Summary
                  _buildSummaryRow('Order', '\$ ${(orderTotal / 100).toStringAsFixed(2)}'),
                  _buildSummaryRow('Shipping', '\$ ${(shippingFee / 100).toStringAsFixed(2)}'),
                  Divider(height: 32.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Total', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
                      Text('\$ ${(totalAmount / 100).toStringAsFixed(2)}', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  SizedBox(height: 40.h),

                  // Payment Methods
                  Text('Payment', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
                  SizedBox(height: 16.h),
                  
                  _buildPaymentOption('VISA', '*********2109', isSelected: true),
                  _buildPaymentOption('PayPal', '*********2109'),
                  _buildPaymentOption('Maestro', '*********2109'),
                  _buildPaymentOption('Apple Pay', '*********2109'),
                  SizedBox(height: 40.h),
                ],
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5)),
          ],
        ),
        child: ElevatedButton(
          onPressed: () {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) => const PaymentSuccessDialog(),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFF83758),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
            padding: EdgeInsets.symmetric(vertical: 16.h),
          ),
          child: Text('Continue', style: TextStyle(fontSize: 16.sp, color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String title, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: TextStyle(fontSize: 16.sp, color: Colors.grey[600])),
          Text(value, style: TextStyle(fontSize: 16.sp, color: Colors.grey[600])),
        ],
      ),
    );
  }

  Widget _buildPaymentOption(String name, String number, {bool isSelected = false}) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: isSelected ? const Color(0xFFF83758) : Colors.grey[200]!, width: isSelected ? 1.5 : 1),
      ),
      child: Row(
        children: [
          // Dummy icon placeholder for payment method
          Container(
            width: 40.w,
            height: 24.h,
            color: Colors.grey[200],
            alignment: Alignment.center,
            child: Text(name, style: TextStyle(fontSize: 10.sp, fontWeight: FontWeight.bold, color: Colors.indigo)),
          ),
          Spacer(),
          Text(number, style: TextStyle(fontSize: 14.sp, color: Colors.grey[600])),
        ],
      ),
    );
  }
}
