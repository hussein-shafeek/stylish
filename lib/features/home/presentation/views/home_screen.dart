import 'package:flutter/material.dart';
import 'package:stylish/features/home/presentation/views/widgets/home_view_body.dart';
import 'package:stylish/features/home/presentation/views/widgets/custom_bottom_nav_bar.dart';
import 'package:stylish/features/wishlist/presentation/views/widgets/wishlist_view_body.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _views = const [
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
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(index: _currentIndex, children: _views),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _currentIndex = 2; // Switch to the Cart page placeholder
          });
        },
        backgroundColor: Colors.white,
        elevation: 4,
        shape: const CircleBorder(),
        child: SvgPicture.asset(
          'assets/icons/shopping-cart.svg',
          width: 24,
          height: 24,
          colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
