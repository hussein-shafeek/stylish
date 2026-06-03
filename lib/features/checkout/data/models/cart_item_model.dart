import 'package:stylish/features/shop/data/models/product_details_model.dart';

class CartItemModel {
  final ProductDetailsModel product;
  final String selectedSize;
  int quantity;

  CartItemModel({
    required this.product,
    required this.selectedSize,
    this.quantity = 1,
  });

  int get totalPrice => product.price * quantity;
}
