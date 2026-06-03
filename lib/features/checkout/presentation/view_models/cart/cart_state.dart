part of 'cart_cubit.dart';

abstract class CartState {}

class CartInitial extends CartState {}

class CartUpdated extends CartState {
  final List<CartItemModel> items;
  final int totalOrderPrice;

  CartUpdated({required this.items, required this.totalOrderPrice});
}
