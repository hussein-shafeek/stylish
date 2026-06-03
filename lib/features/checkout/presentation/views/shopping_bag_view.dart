import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:stylish/config/routes/routes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stylish/features/checkout/presentation/view_models/cart/cart_cubit.dart';
import 'package:stylish/features/checkout/data/models/cart_item_model.dart';

class ShoppingBagView extends StatelessWidget {
  const ShoppingBagView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9), 
      appBar: AppBar(
        backgroundColor: const Color(0xFFF9F9F9),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20.w),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Shopping Bag',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.favorite_border, color: Colors.black, size: 24.w),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: BlocBuilder<CartCubit, CartState>(
          builder: (context, state) {
            final cartItems = context.read<CartCubit>().items;
            final orderTotal = context.read<CartCubit>().calculateTotalOrder();
            final totalAmount = orderTotal > 0 ? orderTotal + 3000 : 0; // 30.00 represented in cents

            // Formatting for total order summary
            String formattedOrderAmount = orderTotal.toString();
            if (orderTotal % 100 != 0 && orderTotal > 100) {
              formattedOrderAmount = (orderTotal / 100).toStringAsFixed(2);
            } else if (orderTotal < 100) {
              formattedOrderAmount = "$orderTotal.00";
            }

            String formattedTotalAmount = totalAmount.toString();
            if (totalAmount % 100 != 0 && totalAmount > 100) {
              formattedTotalAmount = (totalAmount / 100).toStringAsFixed(2);
            } else if (totalAmount < 100) {
              formattedTotalAmount = "$totalAmount.00";
            }

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (cartItems.isEmpty)
                    Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 40.h),
                        child: Text("Your shopping bag is empty.", style: TextStyle(fontSize: 16.sp, color: Colors.grey)),
                      ),
                    )
                  else
                    Column(
                      children: cartItems.map((item) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 16.h),
                          child: _buildShoppingListItem(context, item),
                        );
                      }).toList(),
                    ),
                  
                  SizedBox(height: 16.h),
                  // Apply Coupons
                  Row(
                    children: [
                      Icon(Icons.local_offer_outlined, size: 20.w),
                      SizedBox(width: 8.w),
                      Text('Apply Coupons', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500)),
                      const Spacer(),
                      TextButton(
                        onPressed: () {},
                        child: Text('Select', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  Divider(height: 32.h),

                  // Order Payment Details
                  Text('Order Payment Details', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
                  SizedBox(height: 16.h),
                  _buildSummaryRow('Order Amounts', '\$ $formattedOrderAmount'),
                  _buildSummaryRow('Convenience', 'Apply Coupon', valueColor: Colors.red),
                  _buildSummaryRow('Delivery Fee', orderTotal > 0 ? '\$ 30.00' : '\$ 0.00', valueColor: Colors.red),
                  Divider(height: 32.h),

                  // Order Total
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Order Total', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
                      Text('\$ $formattedTotalAmount', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Text('EMI Available ', style: TextStyle(fontSize: 12.sp, color: Colors.grey)),
                      Text('Details', style: TextStyle(fontSize: 12.sp, color: Colors.red, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  SizedBox(height: 40.h),
                ],
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          final orderTotal = context.read<CartCubit>().calculateTotalOrder();
          final totalAmount = orderTotal > 0 ? orderTotal + 3000 : 0;
          
          String formattedTotalAmount = totalAmount.toString();
          if (totalAmount % 100 != 0 && totalAmount > 100) {
            formattedTotalAmount = (totalAmount / 100).toStringAsFixed(2);
          } else if (totalAmount < 100) {
            formattedTotalAmount = "$totalAmount.00";
          }

          return Container(
            padding: EdgeInsets.all(24.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('\$ $formattedTotalAmount', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
                    Text('View Details', style: TextStyle(fontSize: 12.sp, color: Colors.red, fontWeight: FontWeight.bold)),
                  ],
                ),
                ElevatedButton(
                  onPressed: orderTotal > 0 ? () => context.push(Routes.checkoutDeliveryView) : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF83758),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                    padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 16.h),
                  ),
                  child: Text('Proceed to Payment', style: TextStyle(fontSize: 16.sp, color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSummaryRow(String title, String value, {Color valueColor = Colors.black}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: TextStyle(fontSize: 14.sp, color: Colors.grey[700])),
          Text(value, style: TextStyle(fontSize: 14.sp, color: valueColor, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildShoppingListItem(BuildContext context, CartItemModel item) {
    String formattedPrice = item.product.price.toString();
    if (item.product.price % 100 != 0 && item.product.price > 100) {
      formattedPrice = (item.product.price / 100).toStringAsFixed(2);
    } else if (item.product.price < 100) {
      formattedPrice = "${item.product.price}.00";
    }

    String formattedTotal = item.totalPrice.toString();
    if (item.totalPrice % 100 != 0 && item.totalPrice > 100) {
      formattedTotal = (item.totalPrice / 100).toStringAsFixed(2);
    } else if (item.totalPrice < 100) {
      formattedTotal = "${item.totalPrice}.00";
    }

    String formattedOriginal = item.product.originalPrice.toString();
    if (item.product.originalPrice % 100 != 0 && item.product.originalPrice > 100) {
      formattedOriginal = (item.product.originalPrice / 100).toStringAsFixed(2);
    } else if (item.product.originalPrice < 100) {
      formattedOriginal = "${item.product.originalPrice}.00";
    }

    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 16.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: item.product.images.isNotEmpty
                    ? Image.asset(
                        item.product.images[0],
                        width: 110.w,
                        height: 110.h,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(width: 110.w, height: 110.h, color: Colors.grey[200]),
                      )
                    : Container(width: 110.w, height: 110.h, color: Colors.grey[200]),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(item.product.title, style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold, color: Colors.black87), maxLines: 2, overflow: TextOverflow.ellipsis),
                        ),
                        InkWell(
                          onTap: () {
                            context.read<CartCubit>().removeFromCart(item);
                          },
                          child: Icon(Icons.delete_outline, color: Colors.red, size: 20.w),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      children: [
                        Text('Variations : ', style: TextStyle(fontSize: 11.sp, color: Colors.black87)),
                        if (item.selectedSize.isNotEmpty) _buildVariationChip(item.selectedSize),
                        if (item.selectedSize.isEmpty) ...[
                          _buildVariationChip('Black'),
                          _buildVariationChip('Red'),
                        ]
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      children: [
                        Text('${item.product.rating} ', style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600, color: Colors.black87)),
                        Icon(Icons.star, color: Colors.amber, size: 14.w),
                        Icon(Icons.star, color: Colors.amber, size: 14.w),
                        Icon(Icons.star, color: Colors.amber, size: 14.w),
                        Icon(Icons.star, color: Colors.amber, size: 14.w),
                        Icon(Icons.star_half, color: Colors.amber, size: 14.w),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey[300]!),
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          child: Text('\$ $formattedPrice', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w700, color: Colors.black)),
                        ),
                        SizedBox(width: 12.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.product.discountPercentage, style: TextStyle(fontSize: 9.sp, color: const Color(0xFFF83758), fontWeight: FontWeight.w500)),
                            Text('\$ $formattedOriginal', style: TextStyle(fontSize: 9.sp, color: Colors.grey[400], decoration: TextDecoration.lineThrough, fontWeight: FontWeight.w500)),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Divider(height: 1, color: Colors.grey[300], thickness: 0.8),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total Order (${item.quantity})  :', style: TextStyle(fontSize: 12.sp, color: Colors.black87, fontWeight: FontWeight.w500)),
              Text('\$ $formattedTotal', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold, color: Colors.black87)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildVariationChip(String label) {
    return Container(
      margin: EdgeInsets.only(right: 4.w),
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(2.r),
      ),
      child: Text(label, style: TextStyle(fontSize: 10.sp, color: Colors.black87)),
    );
  }
}
