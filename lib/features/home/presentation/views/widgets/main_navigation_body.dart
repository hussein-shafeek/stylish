import 'package:flutter/material.dart';
import 'package:stylish/features/home/presentation/views/widgets/home_view_body.dart';
import 'package:stylish/features/wishlist/presentation/views/widgets/wishlist_view_body.dart';
import 'package:stylish/features/shop/presentation/views/shop_screen.dart';
import 'package:stylish/features/profile/presentation/views/profile_screen.dart';

class MainNavigationBody extends StatelessWidget {
  final int currentIndex;
  final VoidCallback? onProfileTap;

  const MainNavigationBody({
    super.key,
    required this.currentIndex,
    this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    final List<Widget> views = [
      HomeViewBody(onProfileTap: onProfileTap),
      const WishlistViewBody(),
      const ShopScreen(),
      const Center(
        child: Text(
          'Search Screen',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      const ProfileScreen(),
    ];

    return IndexedStack(
      index: currentIndex,
      children: views,
    );
  }
}
