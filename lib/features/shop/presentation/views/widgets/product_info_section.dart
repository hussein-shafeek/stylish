import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/features/shop/data/models/product_details_model.dart';

class ProductInfoSection extends StatelessWidget {
  final ProductDetailsModel product;
  const ProductInfoSection({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(product.title, style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold)),
          SizedBox(height: 4.h),
          Text(product.subtitle, style: TextStyle(fontSize: 12.sp, color: Colors.grey[600])),
          SizedBox(height: 8.h),
          Row(
            children: [
              ...List.generate(5, (i) => Icon(i < product.rating.floor() ? Icons.star : Icons.star_border, color: const Color(0xFFEDB310), size: 16.w)),
              SizedBox(width: 4.w),
              Text('${product.reviewsCount}', style: TextStyle(fontSize: 12.sp, color: Colors.grey[600])),
            ],
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              Text('₹${product.originalPrice}', style: TextStyle(fontSize: 14.sp, decoration: TextDecoration.lineThrough, color: Colors.grey)),
              SizedBox(width: 8.w),
              Text('₹${product.price}', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
              SizedBox(width: 8.w),
              Text(product.discountPercentage, style: TextStyle(fontSize: 14.sp, color: const Color(0xFFFE735C))),
            ],
          ),
          SizedBox(height: 16.h),
          Text('Product Details', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
          SizedBox(height: 4.h),
          RichText(text: TextSpan(style: TextStyle(fontSize: 12.sp, color: Colors.grey[800]), children: [
            TextSpan(text: product.description),
            TextSpan(text: ' ...More', style: const TextStyle(color: Color(0xFFFE735C), fontWeight: FontWeight.bold)),
          ])),
          SizedBox(height: 12.h),
          Row(children: [ _buildTag(Icons.location_on_outlined, 'Nearest Store'), _buildTag(Icons.lock_outline, 'VIP'), _buildTag(Icons.replay, 'Return policy') ]),
        ],
      ),
    );
  }

  Widget _buildTag(IconData icon, String label) => Container(
    margin: EdgeInsets.only(right: 8.w), padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
    decoration: BoxDecoration(border: Border.all(color: Colors.grey[300]!), borderRadius: BorderRadius.circular(4.r)),
    child: Row(children: [Icon(icon, size: 12.w, color: Colors.grey[600]), SizedBox(width: 4.w), Text(label, style: TextStyle(fontSize: 10.sp, color: Colors.grey[600]))]),
  );
}
