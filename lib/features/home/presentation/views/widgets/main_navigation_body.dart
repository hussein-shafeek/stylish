import 'package:flutter/material.dart';
import 'package:stylish/features/home/presentation/views/widgets/home_view_body.dart';
import 'package:stylish/features/wishlist/presentation/views/widgets/wishlist_view_body.dart';

class MainNavigationBody extends StatelessWidget {
  final int currentIndex;

  const MainNavigationBody({
    super.key,
    required this.currentIndex,
  });

  static const List<Widget> views = [
    HomeViewBody(),
    WishlistViewBody(),
    Center(
      child: Text(
        'Cart Screen',
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    ),
    Center(
      child: Text(
        'Search Screen',
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    ),
    Center(
      child: Text(
        'Settings Screen',
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return IndexedStack(
      index: currentIndex,
      children: views,
    );
  }
}
