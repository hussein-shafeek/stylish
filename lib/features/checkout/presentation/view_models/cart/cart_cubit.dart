import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stylish/features/checkout/data/models/cart_item_model.dart';
import 'package:stylish/features/shop/data/models/product_details_model.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  List<CartItemModel> items = [];

  void addToCart(ProductDetailsModel product, String size) {
    // Check if item already exists with same size
    final index = items.indexWhere(
      (item) => item.product.id == product.id && item.selectedSize == size,
    );

    if (index != -1) {
      items[index].quantity += 1;
    } else {
      items.add(CartItemModel(product: product, selectedSize: size));
    }

    emit(
      CartUpdated(
        items: List.from(items),
        totalOrderPrice: calculateTotalOrder(),
      ),
    );
  }

  void removeFromCart(CartItemModel item) {
    items.remove(item);
    emit(
      CartUpdated(
        items: List.from(items),
        totalOrderPrice: calculateTotalOrder(),
      ),
    );
  }

  int calculateTotalOrder() {
    int total = 0;
    for (var item in items) {
      total += item.totalPrice;
    }
    return total;
  }
}
