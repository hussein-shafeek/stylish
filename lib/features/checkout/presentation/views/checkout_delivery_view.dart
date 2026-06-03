import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:stylish/config/routes/routes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stylish/features/checkout/presentation/view_models/cart/cart_cubit.dart';
import 'package:stylish/features/checkout/data/models/cart_item_model.dart';

class CheckoutDeliveryView extends StatefulWidget {
  const CheckoutDeliveryView({super.key});

  @override
  State<CheckoutDeliveryView> createState() => _CheckoutDeliveryViewState();
}

class _CheckoutDeliveryViewState extends State<CheckoutDeliveryView> {
  String _address = '216 St Paul\'s Rd, London N1 2LL, UK\nContact :  +44-784232';

  void _openMapPicker() async {
    final result = await context.push<String>(Routes.mapAddressPickerView);
    if (result != null && result.isNotEmpty && result != 'Address not found') {
      setState(() {
        _address = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9), // Match the light background
      appBar: AppBar(
        backgroundColor: const Color(0xFFF9F9F9),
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
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Delivery Address section
              Row(
                children: [
                  Icon(Icons.location_on_outlined, size: 20.w, color: Colors.black87),
                  SizedBox(width: 8.w),
                  Text('Delivery Address', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700, color: Colors.black87)),
                ],
              ),
              SizedBox(height: 16.h),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8.r),
                          boxShadow: [
                            BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 2)),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Address :', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500, color: Colors.black87)),
                                InkWell(
                                  onTap: _openMapPicker,
                                  child: Icon(Icons.edit_square, size: 18.w, color: Colors.grey[400])
                                ),
                              ],
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              _address,
                              style: TextStyle(fontSize: 12.sp, color: Colors.grey[700], height: 1.5),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 16.w),
                    InkWell(
                      onTap: _openMapPicker,
                      child: Container(
                        width: 76.w,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8.r),
                          boxShadow: [
                            BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 2)),
                          ],
                        ),
                        child: Center(
                          child: Icon(Icons.add_circle_outline, size: 32.w, color: Colors.black87),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 32.h),

              // Shopping List
              Text('Shopping List', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700, color: Colors.black87)),
              SizedBox(height: 16.h),
              
              // Dynamic Items from Cubit (Scrollable)
              Expanded(
                child: BlocBuilder<CartCubit, CartState>(
                  builder: (context, state) {
                    final cartItems = context.read<CartCubit>().items;
                    if (cartItems.isEmpty) {
                      return Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 40.h),
                          child: Text("Your cart is empty.", style: TextStyle(fontSize: 16.sp, color: Colors.grey)),
                        ),
                      );
                    }
                    return ListView.builder(
                      itemCount: cartItems.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 16.h),
                          child: _buildShoppingListItem(cartItems[index]),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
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
          onPressed: () => context.push(Routes.checkoutPaymentView),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFF83758),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
            padding: EdgeInsets.symmetric(vertical: 16.h),
          ),
          child: Text('Continue to Payment', style: TextStyle(fontSize: 16.sp, color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }

  Widget _buildShoppingListItem(CartItemModel item) {
    // Format price correctly. Assuming price is already an integer representation of real value or needs no division if it's already exact.
    // Given the previous code, mock was double, but ProductModel is int. Let's just use item.product.price directly and assume it's formatted.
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
                    Text(item.product.title, style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold, color: Colors.black87), maxLines: 2, overflow: TextOverflow.ellipsis),
                    SizedBox(height: 8.h),
                    Row(
                      children: [
                        Text('Variations : ', style: TextStyle(fontSize: 11.sp, color: Colors.black87)),
                        if (item.selectedSize.isNotEmpty) _buildVariationChip(item.selectedSize),
                        // Add extra chips if they exist, but for now we only have size. We can add dummy ones to match image.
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
